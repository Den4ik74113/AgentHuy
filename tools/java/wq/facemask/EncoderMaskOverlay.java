package wq.facemask;

import android.opengl.GLES20;
import android.os.SystemClock;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.Arrays;

/**
 * Draws the mask on top of the round-video encoder surface.
 *
 * <p>exteraGram renders every encoded frame in
 * {@code InstantCameraView$EncoderRenderer.onDrawEncoderFrame}.  The plugin
 * hooks that method and calls {@link #onFrame()} after the camera frame (and
 * the stock blur/watermark pass) has been drawn, but before eglSwapBuffers.
 * The encoder EGL context is current on that thread.</p>
 *
 * <p>The preview engine publishes its anchored pose through {@link MaskPose}.
 * A worker thread renders the mask twice, on a black and on a white
 * background.  The difference recovers the mask alpha independently of how
 * the native renderer writes alpha, then the encoder thread uploads the
 * resulting RGBA texture and draws one textured quad.</p>
 */
public final class EncoderMaskOverlay {

    private static final Object LOCK = new Object();

    /** Re-render the mask for every encoded frame, not only on pose updates. */
    private static final long FRAME_MS = 33;
    /** Compensates for worker render + upload + draw latency. */
    private static final long LOOKAHEAD_MS = 18;

    private static final String VERTEX =
            "attribute vec2 aPos;\n" +
            "attribute vec2 aUv;\n" +
            "varying vec2 vUv;\n" +
            "void main() {\n" +
            "  vUv = aUv;\n" +
            "  gl_Position = vec4(aPos, 0.0, 1.0);\n" +
            "}\n";

    private static final String FRAGMENT =
            "precision mediump float;\n" +
            "uniform sampler2D uTex;\n" +
            "uniform float uAlpha;\n" +
            "varying vec2 vUv;\n" +
            "void main() {\n" +
            "  vec4 c = texture2D(uTex, vUv);\n" +
            "  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n" +
            "}\n";

    private static boolean enabled;
    private static volatile String error = "";
    private static volatile int generation;
    private static int videoW;
    private static int videoH;
    private static int texSize;
    private static int program;
    private static int aPos;
    private static int aUv;
    private static int uTex;
    private static int uAlpha;
    private static int texture;
    private static boolean texAllocated;
    private static int uploadedVersion = -1;
    private static float uploadedAlpha;
    private static FloatBuffer quad;
    private static FloatBuffer uvs;
    private static Worker worker;

    private static volatile long drawnFrames;
    private static volatile long renderedPoses;
    private static volatile long emptyPoses;
    private static volatile int lastRenderMs;

    private static ByteBuffer ready;
    private static int readyVersion = -1;
    private static float readyAlpha;

    private EncoderMaskOverlay() {
    }

    /**
     * Called after the encoder surface was created.  Must run on the encoder
     * thread (the EGL context is current there).
     */
    public static void configure(int width, int height, String cfg, boolean mirrorX) {
        release();
        resetStats();
        error = "";
        videoW = width;
        videoH = height;
        if (width <= 0 || height <= 0 || cfg == null || cfg.length() == 0) {
            enabled = false;
            return;
        }
        // Round videos are encoded square.  A rectangular surface means the
        // preview crop and the encoded crop differ, so fail closed and let
        // the regular post-processing path run instead of drawing a mask in
        // the wrong place.
        if (Math.abs(width - height) > Math.max(4, width / 50)) {
            error = "non-square " + width + "x" + height;
            enabled = false;
            Diag.log("overlay: " + error);
            return;
        }
        // The mask is drawn over the full encoder frame.  256 px was visibly
        // soft on 720-1000 px surfaces; half the surface, rounded to a
        // multiple of 8 and capped at 448, keeps it sharp without making the
        // 30 fps alpha-recovery pass too expensive.
        texSize = Math.min(448, Math.max(256, (Math.min(width, height) / 2 / 8) * 8));
        try {
            initGl(mirrorX);
        } catch (Throwable t) {
            error = "gl " + t;
            enabled = false;
            Diag.log("overlay: " + error);
            return;
        }
        if (program == 0 || texture == 0) {
            enabled = false;
            return;
        }
        enabled = true;
        int gen = ++generation;
        worker = new Worker(cfg, texSize, gen);
        worker.setName("facemask-overlay");
        worker.setDaemon(true);
        worker.start();
        Diag.log("overlay: surface " + width + "x" + height + " tex=" + texSize
                + " mirror=" + mirrorX);
    }

    /** Called after every encoded frame, on the encoder thread. */
    public static void onFrame() {
        if (!enabled || texture == 0) {
            return;
        }
        ByteBuffer buffer = null;
        int version = -1;
        float alpha = 0.0f;
        synchronized (LOCK) {
            if (ready != null) {
                buffer = ready;
                version = readyVersion;
                alpha = readyAlpha;
                ready = null;
                readyVersion = -1;
            }
        }
        if (buffer != null && version != uploadedVersion) {
            try {
                upload(buffer);
                uploadedVersion = version;
                uploadedAlpha = alpha;
            } catch (Throwable t) {
                error = "upload " + t;
                Diag.log("overlay: " + error);
                enabled = false;
                return;
            }
        }
        if (uploadedVersion >= 0 && uploadedAlpha > 0.003f) {
            try {
                draw(uploadedAlpha);
                drawnFrames++;
            } catch (Throwable t) {
                error = "draw " + t;
                Diag.log("overlay: " + error);
                enabled = false;
            }
        }
    }

    /** Called after the encoder surface was destroyed, on the encoder thread. */
    public static void release() {
        enabled = false;
        generation++;
        Worker w = worker;
        worker = null;
        if (w != null) {
            w.running = false;
            w.interrupt();
            try {
                w.join(800);
            } catch (InterruptedException ignored) {
                Thread.currentThread().interrupt();
            }
        }
        synchronized (LOCK) {
            ready = null;
            readyVersion = -1;
            readyAlpha = 0.0f;
        }
        uploadedVersion = -1;
        uploadedAlpha = 0.0f;
        try {
            if (texture != 0) {
                GLES20.glDeleteTextures(1, new int[]{texture}, 0);
            }
            if (program != 0) {
                GLES20.glDeleteProgram(program);
            }
        } catch (Throwable ignored) {
        }
        texture = 0;
        program = 0;
        texAllocated = false;
        quad = null;
        uvs = null;
    }

    /** Clears per-recording counters without touching GL resources. */
    public static void resetStats() {
        drawnFrames = 0;
        renderedPoses = 0;
        emptyPoses = 0;
        lastRenderMs = 0;
    }

    /**
     * True when the recording already contains the mask.  Once at least one
     * frame was drawn we must never post-process the file again: that would
     * double-apply the mask.  A recording where the face was never visible
     * also needs no post-processing, but only when the worker ended cleanly.
     */
    public static boolean isReady() {
        if (drawnFrames > 0) {
            return true;
        }
        // Poses with no visible mask (no face / fade-out) need no
        // post-processing either, as long as the worker stayed healthy and
        // the preview never published a drawable face.  A visible pose that
        // was never drawn means the hook did not run, so fall back to the
        // normal post-processing path.
        return renderedPoses == 0 && emptyPoses > 0
                && MaskPose.drawablePublished() == 0
                && error.length() == 0;
    }

    public static boolean isEnabled() {
        return enabled;
    }

    public static String stats() {
        String s = "overlay " + (enabled ? "on" : "off")
                + " " + videoW + "x" + videoH + " tex=" + texSize
                + " poses=" + renderedPoses + " empty=" + emptyPoses
                + " frames=" + drawnFrames;
        if (lastRenderMs > 0) {
            s += " render=" + lastRenderMs + "ms";
        }
        if (error.length() > 0) {
            s += " err=" + error;
        }
        return s;
    }

    private static void initGl(boolean mirrorX) {
        int vs = compile(GLES20.GL_VERTEX_SHADER, VERTEX);
        int fs = compile(GLES20.GL_FRAGMENT_SHADER, FRAGMENT);
        if (vs == 0 || fs == 0) {
            throw new IllegalStateException("shader compile failed");
        }
        program = GLES20.glCreateProgram();
        GLES20.glAttachShader(program, vs);
        GLES20.glAttachShader(program, fs);
        GLES20.glLinkProgram(program);
        int[] status = new int[1];
        GLES20.glGetProgramiv(program, GLES20.GL_LINK_STATUS, status, 0);
        GLES20.glDeleteShader(vs);
        GLES20.glDeleteShader(fs);
        if (status[0] == 0) {
            String log = GLES20.glGetProgramInfoLog(program);
            GLES20.glDeleteProgram(program);
            program = 0;
            throw new IllegalStateException("link " + log);
        }
        aPos = GLES20.glGetAttribLocation(program, "aPos");
        aUv = GLES20.glGetAttribLocation(program, "aUv");
        uTex = GLES20.glGetUniformLocation(program, "uTex");
        uAlpha = GLES20.glGetUniformLocation(program, "uAlpha");

        int[] tex = new int[1];
        GLES20.glGenTextures(1, tex, 0);
        texture = tex[0];
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texture);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, 0);

        quad = floatBuffer(new float[]{-1f, -1f, 1f, -1f, -1f, 1f, 1f, 1f});
        float u0 = mirrorX ? 1f : 0f;
        float u1 = mirrorX ? 0f : 1f;
        // GL texture row 0 is the bottom, our byte buffer stores the top row first.
        uvs = floatBuffer(new float[]{u0, 1f, u1, 1f, u0, 0f, u1, 0f});
    }

    private static FloatBuffer floatBuffer(float[] data) {
        ByteBuffer bb = ByteBuffer.allocateDirect(data.length * 4)
                .order(ByteOrder.nativeOrder());
        FloatBuffer fb = bb.asFloatBuffer();
        fb.put(data);
        fb.position(0);
        return fb;
    }

    private static int compile(int type, String source) {
        int shader = GLES20.glCreateShader(type);
        GLES20.glShaderSource(shader, source);
        GLES20.glCompileShader(shader);
        int[] status = new int[1];
        GLES20.glGetShaderiv(shader, GLES20.GL_COMPILE_STATUS, status, 0);
        if (status[0] == 0) {
            Diag.log("overlay: shader " + GLES20.glGetShaderInfoLog(shader));
            GLES20.glDeleteShader(shader);
            return 0;
        }
        return shader;
    }

    private static int[] bindTextureUnit0() {
        int[] saved = new int[2];
        GLES20.glGetIntegerv(GLES20.GL_ACTIVE_TEXTURE, saved, 0);
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
        GLES20.glGetIntegerv(GLES20.GL_TEXTURE_BINDING_2D, saved, 1);
        return saved;
    }

    private static void unbindTextureUnit0(int[] saved) {
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, saved[1]);
        GLES20.glActiveTexture(saved[0]);
    }

    private static void upload(ByteBuffer buffer) {
        int[] tex = bindTextureUnit0();
        try {
            buffer.position(0);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texture);
            if (!texAllocated) {
                GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES20.GL_RGBA,
                        texSize, texSize, 0, GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, buffer);
                texAllocated = true;
            } else {
                GLES20.glTexSubImage2D(GLES20.GL_TEXTURE_2D, 0, 0, 0,
                        texSize, texSize, GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, buffer);
            }
        } finally {
            unbindTextureUnit0(tex);
        }
    }

    private static void draw(float alpha) {
        int[] saved = new int[8];
        GLES20.glGetIntegerv(GLES20.GL_CURRENT_PROGRAM, saved, 0);
        int[] tex = bindTextureUnit0();
        GLES20.glGetIntegerv(GLES20.GL_ARRAY_BUFFER_BINDING, saved, 2);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_SRC_RGB, saved, 3);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_DST_RGB, saved, 4);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_SRC_ALPHA, saved, 5);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_DST_ALPHA, saved, 6);
        boolean blend = GLES20.glIsEnabled(GLES20.GL_BLEND);
        boolean depth = GLES20.glIsEnabled(GLES20.GL_DEPTH_TEST);
        boolean scissor = GLES20.glIsEnabled(GLES20.GL_SCISSOR_TEST);
        boolean cull = GLES20.glIsEnabled(GLES20.GL_CULL_FACE);
        boolean stencil = GLES20.glIsEnabled(GLES20.GL_STENCIL_TEST);

        try {
            GLES20.glUseProgram(program);
            GLES20.glDisable(GLES20.GL_DEPTH_TEST);
            GLES20.glDisable(GLES20.GL_SCISSOR_TEST);
            GLES20.glDisable(GLES20.GL_CULL_FACE);
            GLES20.glDisable(GLES20.GL_STENCIL_TEST);
            GLES20.glEnable(GLES20.GL_BLEND);
            GLES20.glBlendFuncSeparate(GLES20.GL_SRC_ALPHA, GLES20.GL_ONE_MINUS_SRC_ALPHA,
                    GLES20.GL_ONE, GLES20.GL_ONE_MINUS_SRC_ALPHA);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texture);
            GLES20.glUniform1i(uTex, 0);
            GLES20.glUniform1f(uAlpha, alpha);
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, 0);

            quad.position(0);
            GLES20.glVertexAttribPointer(aPos, 2, GLES20.GL_FLOAT, false, 0, quad);
            GLES20.glEnableVertexAttribArray(aPos);
            uvs.position(0);
            GLES20.glVertexAttribPointer(aUv, 2, GLES20.GL_FLOAT, false, 0, uvs);
            GLES20.glEnableVertexAttribArray(aUv);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
            GLES20.glDisableVertexAttribArray(aPos);
            GLES20.glDisableVertexAttribArray(aUv);
        } finally {
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, saved[2]);
            unbindTextureUnit0(tex);
            GLES20.glUseProgram(saved[0]);
            GLES20.glBlendFuncSeparate(saved[3], saved[4], saved[5], saved[6]);
            setEnabled(GLES20.GL_BLEND, blend);
            setEnabled(GLES20.GL_DEPTH_TEST, depth);
            setEnabled(GLES20.GL_SCISSOR_TEST, scissor);
            setEnabled(GLES20.GL_CULL_FACE, cull);
            setEnabled(GLES20.GL_STENCIL_TEST, stencil);
        }
    }

    private static void setEnabled(int cap, boolean enabled) {
        if (enabled) {
            GLES20.glEnable(cap);
        } else {
            GLES20.glDisable(cap);
        }
    }

    private static void publish(ByteBuffer buffer, int version, float alpha) {
        synchronized (LOCK) {
            ready = buffer;
            readyVersion = version;
            readyAlpha = alpha;
            LOCK.notifyAll();
        }
    }

    private static final class Worker extends Thread {

        private final String config;
        private final int size;
        private final int gen;
        private volatile boolean running = true;

        Worker(String config, int size, int gen) {
            this.config = config;
            this.size = size;
            this.gen = gen;
        }

        @Override
        public void run() {
            MaskEngine engine = null;
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                // Rendering does not need a detector.  "builtin" makes
                // openBackend return before it touches MediaPipe.
                cfg.detector = "builtin";
                engine = new MaskEngine(cfg);
                if (engine.lastError != null && engine.lastError.length() > 0) {
                    throw new IllegalStateException(engine.lastError);
                }
                Diag.log("overlay: render engine ready (" + size + "x" + size + ")");

                int n = size * size;
                int[] black = new int[n];
                int[] white = new int[n];
                ByteBuffer[] pool = new ByteBuffer[4];
                for (int i = 0; i < pool.length; i++) {
                    pool[i] = ByteBuffer.allocateDirect(n * 4).order(ByteOrder.nativeOrder());
                }
                int next = 0;
                int lastVersion = -1;
                long nextDue = 0;
                boolean emptyPublished = false;
                float[] pose = new float[7];
                long lastLog = 0;
                long rendered = 0;
                long emptyCount = 0;
                // MaskPose.version() only changes when the preview publishes
                // a new pose.  The texture itself changes every FRAME_MS, so
                // it needs its own sequence or the GL thread would skip the
                // interpolated frames as "already uploaded".
                int publishSeq = 0;

                while (running) {
                    long now = SystemClock.uptimeMillis();
                    int version = MaskPose.version();

                    // No preview pose at all: sleep until the preview
                    // publishes one instead of re-rendering an empty frame.
                    if (version == 0 && !emptyPublished) {
                        synchronized (LOCK) {
                            try {
                                LOCK.wait(100);
                            } catch (InterruptedException e) {
                                break;
                            }
                        }
                        continue;
                    }
                    // Nothing to interpolate between: one empty texture is
                    // enough until the preview state changes.
                    if (emptyPublished && version == lastVersion) {
                        synchronized (LOCK) {
                            try {
                                LOCK.wait(100);
                            } catch (InterruptedException e) {
                                break;
                            }
                        }
                        continue;
                    }
                    boolean due = now >= nextDue;
                    if (!due && version == lastVersion) {
                        synchronized (LOCK) {
                            try {
                                LOCK.wait(Math.max(1L, nextDue - now));
                            } catch (InterruptedException e) {
                                break;
                            }
                        }
                        continue;
                    }
                    lastVersion = version;
                    nextDue = now + FRAME_MS;

                    // Sample at the time the next encoded frame will be
                    // drawn, not at the time the preview pose arrived.
                    int ok = MaskPose.sample(now + LOOKAHEAD_MS, pose);
                    if (ok == 0) {
                        if (!emptyPublished) {
                            ByteBuffer empty = pool[next];
                            next = (next + 1) % pool.length;
                            empty.clear();
                            for (int i = 0; i < n * 4; i++) {
                                empty.put((byte) 0);
                            }
                            empty.flip();
                            if (gen == generation) {
                                publish(empty, ++publishSeq, 0.0f);
                                emptyPoses = ++emptyCount;
                            }
                            emptyPublished = true;
                        }
                        continue;
                    }
                    emptyPublished = false;

                    long t0 = SystemClock.uptimeMillis();
                    Arrays.fill(black, 0xFF000000);
                    Arrays.fill(white, 0xFFFFFFFF);
                    float scale = size / (float) MaskPose.sourceSize();
                    float time = MaskPose.animationTime();
                    engine.renderAt(black, size, size,
                            pose[0] * scale, pose[1] * scale, pose[2] * scale,
                            pose[3], pose[4], pose[5], time);
                    engine.renderAt(white, size, size,
                            pose[0] * scale, pose[1] * scale, pose[2] * scale,
                            pose[3], pose[4], pose[5], time);

                    ByteBuffer out = pool[next];
                    next = (next + 1) % pool.length;
                    out.clear();
                    for (int i = 0; i < n; i++) {
                        int c0 = black[i];
                        int c1 = white[i];
                        int dr = ((c1 >> 16) & 0xff) - ((c0 >> 16) & 0xff);
                        int dg = ((c1 >> 8) & 0xff) - ((c0 >> 8) & 0xff);
                        int db = (c1 & 0xff) - (c0 & 0xff);
                        if (dr < 0) dr = -dr;
                        if (dg < 0) dg = -dg;
                        if (db < 0) db = -db;
                        int diff = dr > dg ? dr : dg;
                        if (db > diff) diff = db;
                        int a = 255 - diff;
                        if (a <= 2) {
                            out.put((byte) 0).put((byte) 0).put((byte) 0).put((byte) 0);
                            continue;
                        }
                        if (a >= 250) {
                            a = 255;
                        }
                        int r = ((c0 >> 16) & 0xff) * 255 / a;
                        int g = ((c0 >> 8) & 0xff) * 255 / a;
                        int b = (c0 & 0xff) * 255 / a;
                        if (r > 255) r = 255;
                        if (g > 255) g = 255;
                        if (b > 255) b = 255;
                        out.put((byte) r).put((byte) g).put((byte) b).put((byte) a);
                    }
                    out.flip();
                    if (gen == generation) {
                        publish(out, ++publishSeq, pose[6]);
                        lastRenderMs = (int) (SystemClock.uptimeMillis() - t0);
                        renderedPoses = ++rendered;
                    } else {
                        continue;
                    }

                    int ms = lastRenderMs;
                    now = SystemClock.uptimeMillis();
                    if (now - lastLog > 2000) {
                        lastLog = now;
                        Diag.log("overlay: pose " + rendered + " render=" + ms + "ms");
                    }
                }
            } catch (Throwable t) {
                if (gen == generation) {
                    error = "worker " + t;
                    Diag.log("overlay: " + error);
                }
            } finally {
                if (engine != null) {
                    try {
                        engine.close();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
    }
}
