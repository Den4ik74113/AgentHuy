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
 * hooks that method and calls {@link #onFrame(Object)} after the camera frame
 * (and the stock blur/watermark pass) has been drawn, but before
 * eglSwapBuffers.  The encoder EGL context is current on that thread.</p>
 *
 * <p>The mask itself is rendered by the same {@link MaskEngine} instance the
 * live preview uses and is driven by the same {@link MaskPose} history.  The
 * preview is therefore the single source of truth: the sent circle cannot
 * disagree with what the user saw while recording.  Every encoded frame is
 * warped from the pose the texture was rendered at to the freshest predicted
 * pose, so the mask follows the head between engine updates.</p>
 */
public final class EncoderMaskOverlay {

    private static final Object LOCK = new Object();

    /** Re-render the mask texture at most this often. */
    private static final long FRAME_MS = 33;

    /**
     * The texture is rendered at the pose that was current on the worker and
     * then warped on every encoded frame to the fresh pose.  This removes the
     * jump that appeared when the worker (10-20 Hz) was slower than the
     * encoder (30 Hz): the mask can no longer be "baked" at an old position.
     */
    private static final String VERTEX =
            "attribute vec2 aPos;\n" +
            "uniform mat3 uWarp;\n" +
            "varying vec2 vUv;\n" +
            "void main() {\n" +
            "  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n" +
            "  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n" +
            // q and the pose use image coordinates with y growing down, and
            // the mask texture stores its top row at v=0.
            "  vUv = vec2(p.x, p.y);\n" +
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

    /** Fullscreen white quad used by the {@code effect:flash} scenario. */
    private static final String FLASH_FRAGMENT =
            "precision mediump float;\n" +
            "uniform float uAlpha;\n" +
            "void main() {\n" +
            "  gl_FragColor = vec4(1.0, 1.0, 1.0, uAlpha);\n" +
            "}\n";

    private static volatile boolean enabled;
    /**
     * False while the camera selected in exteraGram is disabled in the plugin
     * settings.  The worker and all GL resources stay alive: closing the gate
     * only stops drawing, so switching back to an allowed camera resumes the
     * mask without re-initialising MediaPipe.
     */
    private static volatile boolean cameraAllowed = true;
    private static volatile String error = "";
    private static volatile int generation;
    private static int videoW;
    private static int videoH;
    private static int texSize;
    private static int program;
    private static int aPos;
    private static int uTex;
    private static int uAlpha;
    private static int uWarp;
    private static int texture;
    private static int flashProgram;
    private static int flashPos;
    private static int flashAlpha;
    private static boolean texAllocated;
    /** Config currently used by the worker; setConfig only restarts on change. */
    private static volatile String activeConfig = "";
    private static int uploadedVersion = -1;
    private static float uploadedAlpha;
    private static boolean uploadedVisible;
    private static final float[] uploadedPose = new float[7];
    private static final float[] drawPose = new float[7];
    private static final float[] warp = new float[9];
    private static FloatBuffer quad;
    private static volatile Worker worker;

    /**
     * True once the preview published at least one pose after the encoder
     * overlay started.  It proves that the preview is the active pose source,
     * so an empty pose stream means "no face", not "preview is unavailable".
     */
    private static volatile boolean previewSeen;
    private static volatile long latestFrameMs;
    /**
     * The encoder frame snapshot carries the camera timestamp of the encoded
     * frame ({@code sourceTimestampNs}) in the same {@link System#nanoTime()}
     * timebase as the preview SurfaceTexture.  Using it for {@link MaskPose}
     * sampling makes the encoder follow exactly the pose the live preview
     * showed on that frame instead of predicting towards the (later) render
     * time, which used to put the mask slightly ahead of the face while the
     * head was moving.
     */
    private static volatile java.lang.reflect.Field frameTimeField;
    private static volatile boolean frameTimeFieldTried;

    private static volatile long drawnFrames;
    private static volatile long renderedPoses;
    private static volatile long visiblePoses;
    private static volatile long emptyPoses;
    private static volatile int lastRenderMs;
    private static volatile int lastDrawMs;
    private static volatile long statsStartMs;

    private static ByteBuffer ready;
    private static int readyVersion = -1;
    private static float readyAlpha;
    private static boolean readyVisible;
    private static final float[] readyPose = new float[7];

    private EncoderMaskOverlay() {
    }

    /**
     * Called after the encoder surface was created.  Must run on the encoder
     * thread (the EGL context is current there).
     */
    public static void configure(int width, int height, String cfg) {
        // configure() may be called while the recording is already running
        // (encoder surface recreated after a camera switch).  release() would
        // open the gate unconditionally; keep the current camera decision and
        // let the caller re-apply it after this method returns.
        boolean gate = cameraAllowed;
        release();
        cameraAllowed = gate;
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
        int requestedTex = cfgInt(cfg, "ovTex", 0);
        if (requestedTex >= 192) {
            texSize = Math.min(Math.min(requestedTex, 512), (Math.min(width, height) / 8) * 8);
        } else {
            // Match the encoded square 1:1 up to 512 px.  The worker updates
            // this texture on its own ~30 Hz cadence, not once per encoder
            // frame; every encoder frame only samples the latest texture and
            // warps it to the fresh pose.  A 512x512 circle therefore gets a
            // 512x512 mask instead of the previous visibly softer 320x320
            // texture, without adding resolution-dependent work to the
            // encoder thread.
            texSize = Math.min(512, (Math.min(width, height) / 8) * 8);
        }
        texSize = Math.max(128, (texSize / 8) * 8);
        int renderIntervalMs = Math.max(0, Math.min(100, cfgInt(cfg, "ovRefresh", 0)));
        try {
            initGl();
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
        activeConfig = cfg;
        int gen = ++generation;
        // The worker only renders the mask at poses measured by the preview;
        // it never detects a face.  "skin" makes MaskEngine skip the detector
        // backend entirely, so starting the overlay does not open a second
        // MediaPipe session (or reload the .task model).
        worker = new Worker(cfg + ";detector=skin", texSize, gen, renderIntervalMs);
        worker.setName("facemask-overlay");
        worker.setDaemon(true);
        worker.start();
        Diag.log("overlay: surface " + width + "x" + height + " tex=" + texSize
                + " poses=preview");
    }

    /**
     * Called after every encoded frame, on the encoder thread.  {@code frame}
     * is the encoder's frame snapshot; only its camera timestamp is read, so
     * the overlay stays driven by the live-preview poses.
     */
    public static void onFrame(Object frame) {
        long now = SystemClock.uptimeMillis();
        long stamp = frameTimeMs(frame, now);
        // The worker renders the mask texture at this capture time; onFrame()
        // below samples the same time for the warp, so both use one clock.
        latestFrameMs = stamp != 0 ? stamp : now;
        if (!cameraAllowed) {
            return;
        }
        // Scenario flash is independent of the mask: it must be visible even
        // when no face is found (or the mask texture is still empty).
        float flash = TrackSignals.flashAlpha();
        if (flash > 0.003f && flashProgram != 0) {
            try {
                drawFlash(flash);
            } catch (Throwable t) {
                flashProgram = 0;
                Diag.log("overlay: flash " + t);
            }
        }
        if (!enabled || texture == 0) {
            return;
        }

        ByteBuffer buffer = null;
        int version = -1;
        float alpha = 0.0f;
        boolean visible = false;
        float[] pose = null;
        synchronized (LOCK) {
            if (ready != null) {
                buffer = ready;
                version = readyVersion;
                alpha = readyAlpha;
                visible = readyVisible;
                pose = new float[7];
                System.arraycopy(readyPose, 0, pose, 0, 7);
                ready = null;
                readyVersion = -1;
            }
        }
        if (buffer != null && version != uploadedVersion) {
            try {
                upload(buffer);
                uploadedVersion = version;
                uploadedAlpha = alpha;
                uploadedVisible = visible;
                if (pose != null) {
                    System.arraycopy(pose, 0, uploadedPose, 0, 7);
                }
            } catch (Throwable t) {
                error = "upload " + t;
                Diag.log("overlay: " + error);
                enabled = false;
                return;
            }
        }
        // Re-sample the pose for this exact encoded frame and warp the mask
        // texture from the pose it was rendered at.  The worker may update
        // only ~10 times per second, but the mask now follows every frame.
        long frameMs = latestFrameMs != 0 ? latestFrameMs : now;
        int ok = 0;
        try {
            ok = MaskPose.sample(frameMs, drawPose);
            if (ok == 1) {
                // Preview poses use the preview sample size; the texture and
                // the warp matrix use texSize coordinates.
                float ps = texSize / (float) MaskPose.sourceSize();
                drawPose[0] *= ps;
                drawPose[1] *= ps;
                drawPose[2] *= ps;
            }
        } catch (Throwable ignored) {
        }
        if (uploadedVersion >= 0 && uploadedAlpha > 0.003f && uploadedVisible
                && ok == 1) {
            try {
                float a = drawPose[6];
                if (a < 0f) {
                    a = 0f;
                } else if (a > 1f) {
                    a = 1f;
                }
                long t0 = SystemClock.uptimeMillis();
                draw(a, uploadedPose, drawPose);
                lastDrawMs = (int) (SystemClock.uptimeMillis() - t0);
                drawnFrames++;
            } catch (Throwable t) {
                error = "draw " + t;
                Diag.log("overlay: " + error);
                enabled = false;
            }
        }
    }

    /**
     * Camera timestamp of an encoded frame in uptime milliseconds, or 0 when
     * the snapshot does not expose a plausible timestamp.
     */
    private static long frameTimeMs(Object frame, long nowMs) {
        if (frame == null) {
            return 0;
        }
        try {
            java.lang.reflect.Field field = frameTimeField;
            if (field == null && !frameTimeFieldTried) {
                field = findFrameTimeField(frame.getClass());
                frameTimeField = field;
                frameTimeFieldTried = true;
            }
            if (field == null) {
                return 0;
            }
            long ns = field.getLong(frame);
            if (ns <= 0) {
                return 0;
            }
            long nowNsMs = System.nanoTime() / 1000000L;
            long ms = ns / 1000000L + (nowMs - nowNsMs);
            long age = nowMs - ms;
            // Ignore a foreign clock or a frame that is far outside the
            // preview history; the caller falls back to the current time.
            if (age < -80 || age > 500) {
                return 0;
            }
            return ms;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static java.lang.reflect.Field findFrameTimeField(Class<?> cls) {
        String[] names = {"sourceTimestampNs", "sourceTimestamp", "timestampNs", "timestamp"};
        for (String name : names) {
            try {
                java.lang.reflect.Field field = cls.getField(name);
                Class<?> type = field.getType();
                if (type == long.class || type == Long.class) {
                    return field;
                }
            } catch (Throwable ignored) {
            }
            try {
                java.lang.reflect.Field field = cls.getDeclaredField(name);
                field.setAccessible(true);
                Class<?> type = field.getType();
                if (type == long.class || type == Long.class) {
                    return field;
                }
            } catch (Throwable ignored) {
            }
        }
        return null;
    }

    /**
     * Stops drawing immediately without touching GL resources.
     *
     * <p>Called when the camera switches to one that is disabled in the
     * settings.  The encoder EGL context is not current on the settings/UI
     * thread, so this method must not delete textures or programs; the next
     * {@link #configure(int, int, String)} (or {@link #release()}) does that on
     * the encoder thread.</p>
     */
    public static void reset() {
        enabled = false;
        cameraAllowed = true;
        previewSeen = false;
        activeConfig = "";
        generation++;
        Worker w = worker;
        if (w != null) {
            // Keep the reference: the next configure()/release() joins it.
            w.running = false;
            w.interrupt();
        }
        MaskPose.clear();
        synchronized (LOCK) {
            ready = null;
            readyVersion = -1;
            readyAlpha = 0.0f;
            readyVisible = false;
            LOCK.notifyAll();
        }
        uploadedVersion = -1;
        uploadedAlpha = 0.0f;
        uploadedVisible = false;
        Arrays.fill(uploadedPose, 0f);
        Arrays.fill(readyPose, 0f);
    }

    /**
     * Replaces the mask configuration while the encoder keeps running.
     *
     * <p>Scenario actions (next mask, ...) call this from the Python thread.
     * GL resources stay on the encoder thread: only the worker that renders
     * the mask texture is restarted with the new config, and its generation
     * gate prevents a late frame from the old worker from being uploaded.</p>
     */
    public static void setConfig(String cfg) {
        if (cfg == null || cfg.length() == 0 || !enabled) {
            return;
        }
        if (cfg.equals(activeConfig)) {
            return;
        }
        activeConfig = cfg;
        int gen = ++generation;
        Worker old = worker;
        if (old != null) {
            old.running = false;
            old.interrupt();
        }
        Worker next = new Worker(cfg + ";detector=skin", texSize, gen,
                old != null ? old.refreshMs : 0);
        next.setName("facemask-overlay");
        next.setDaemon(true);
        worker = next;
        next.start();
        Diag.log("overlay: config updated");
    }

    /**
     * Opens or closes the camera gate without restarting the worker.
     *
     * <p>Called from the settings/UI thread after switchCamera/setFrontface.
     * Closing the gate invalidates the ready texture and the pose history so
     * the encoder stops drawing on the very next frame; the worker keeps its
     * engine and MediaPipe session.  Opening it again resumes publishing.</p>
     */
    public static void setCameraAllowed(boolean allowed) {
        boolean changed = cameraAllowed != allowed;
        cameraAllowed = allowed;
        if (!allowed) {
            invalidateFrames();
            // Keep the worker but drop stale poses: the forbidden camera must
            // not inherit the last allowed frame.
            MaskPose.clear();
            Diag.log("overlay: camera gate closed");
        } else {
            // Rebuild the first frame after opening the gate.  Do not touch
            // the pose history: the preview may already have published fresh
            // poses for the allowed camera while the gate was opening, and
            // clearing them left the worker waiting for the next pose that
            // (with a stopped preview) never arrived.
            invalidateFrames();
            latestFrameMs = 0;
            Diag.log(changed ? "overlay: camera gate open"
                    : "overlay: camera gate refreshed");
        }
    }

    /** Drops the ready/uploaded texture without touching GL resources. */
    private static void invalidateFrames() {
        synchronized (LOCK) {
            ready = null;
            readyVersion = -1;
            readyAlpha = 0.0f;
            readyVisible = false;
            LOCK.notifyAll();
        }
        uploadedVersion = -1;
        uploadedAlpha = 0.0f;
        uploadedVisible = false;
        Arrays.fill(uploadedPose, 0f);
    }

    /** Called after the encoder surface was destroyed, on the encoder thread. */
    public static void release() {
        enabled = false;
        cameraAllowed = true;
        previewSeen = false;
        activeConfig = "";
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
            readyVisible = false;
            LOCK.notifyAll();
        }
        uploadedVersion = -1;
        uploadedAlpha = 0.0f;
        uploadedVisible = false;
        Arrays.fill(uploadedPose, 0f);
        Arrays.fill(readyPose, 0f);
        try {
            if (texture != 0) {
                GLES20.glDeleteTextures(1, new int[]{texture}, 0);
            }
            if (program != 0) {
                GLES20.glDeleteProgram(program);
            }
            if (flashProgram != 0) {
                GLES20.glDeleteProgram(flashProgram);
            }
        } catch (Throwable ignored) {
        }
        texture = 0;
        program = 0;
        flashProgram = 0;
        flashPos = 0;
        flashAlpha = 0;
        texAllocated = false;
        quad = null;
        latestFrameMs = 0;
    }

    /** Clears per-recording counters without touching GL resources. */
    public static void resetStats() {
        drawnFrames = 0;
        renderedPoses = 0;
        visiblePoses = 0;
        emptyPoses = 0;
        lastRenderMs = 0;
        lastDrawMs = 0;
        previewSeen = false;
        latestFrameMs = 0;
        statsStartMs = SystemClock.uptimeMillis();
    }

    /**
     * True when the recording already contains the mask (or when the preview
     * proved there was no drawable face).  Post-processing would either
     * double-apply the mask or add nothing, so the recorded file is used as is
     * whenever the overlay ran healthy and the preview was alive.
     */
    public static boolean isReady() {
        return error.length() == 0 && (drawnFrames > 0 || previewSeen);
    }

    public static boolean isEnabled() {
        return enabled;
    }

    public static String stats() {
        String s = "overlay " + (enabled ? "on" : "off")
                + (cameraAllowed ? "" : " camera=off")
                + " " + videoW + "x" + videoH + " tex=" + texSize
                + " poses=" + renderedPoses + " visible=" + visiblePoses
                + " empty=" + emptyPoses + " frames=" + drawnFrames;
        if (lastRenderMs > 0) {
            s += " render=" + lastRenderMs + "ms";
        }
        if (lastDrawMs > 0) {
            s += " draw=" + lastDrawMs + "ms";
        }
        long span = SystemClock.uptimeMillis() - statsStartMs;
        if (span > 1000) {
            s += " poseHz=" + (renderedPoses * 1000 / span)
                    + " drawHz=" + (drawnFrames * 1000 / span);
        }
        int lead = AudioSync.leadMs();
        if (lead >= 0) {
            s += " sync=" + lead + "ms";
        }
        if (error.length() > 0) {
            s += " err=" + error;
        }
        return s;
    }

    private static int cfgInt(String cfg, String key, int def) {
        String prefix = key + "=";
        try {
            String[] parts = cfg.split(";");
            for (String part : parts) {
                part = part.trim();
                if (part.startsWith(prefix)) {
                    return (int) Float.parseFloat(part.substring(prefix.length()).trim());
                }
            }
        } catch (Throwable ignored) {
        }
        return def;
    }

    private static void initGl() {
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
        uTex = GLES20.glGetUniformLocation(program, "uTex");
        uAlpha = GLES20.glGetUniformLocation(program, "uAlpha");
        uWarp = GLES20.glGetUniformLocation(program, "uWarp");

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

        // Optional flash program (scenario effect).  A failed compile only
        // disables the effect: the mask overlay keeps working.
        int fvs = compile(GLES20.GL_VERTEX_SHADER, VERTEX);
        int ffs = compile(GLES20.GL_FRAGMENT_SHADER, FLASH_FRAGMENT);
        if (fvs != 0 && ffs != 0) {
            flashProgram = GLES20.glCreateProgram();
            GLES20.glAttachShader(flashProgram, fvs);
            GLES20.glAttachShader(flashProgram, ffs);
            GLES20.glLinkProgram(flashProgram);
            GLES20.glGetProgramiv(flashProgram, GLES20.GL_LINK_STATUS, status, 0);
            GLES20.glDeleteShader(fvs);
            GLES20.glDeleteShader(ffs);
            if (status[0] == 0) {
                GLES20.glDeleteProgram(flashProgram);
                flashProgram = 0;
            } else {
                flashPos = GLES20.glGetAttribLocation(flashProgram, "aPos");
                flashAlpha = GLES20.glGetUniformLocation(flashProgram, "uAlpha");
            }
        }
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

    /**
     * Builds the UV matrix that maps the current frame back into the mask
     * texture rendered at {@code from}.  Both poses use the same square
     * coordinate space, so translation, scale and roll are enough to track
     * the head between worker updates.
     */
    private static void setWarp(float[] from, float[] to) {
        float hw0 = from[2] > 1f ? from[2] : 1f;
        float hw1 = to[2] > 1f ? to[2] : 1f;
        // The texture was rendered at the face size hw0; the current frame
        // has hw1.  Sampling the texture therefore needs the inverse scale.
        float s = hw0 / hw1;
        if (s < 0.25f) {
            s = 0.25f;
        } else if (s > 4f) {
            s = 4f;
        }
        // Inverse of the rotation the renderer applied from `from` to `to`.
        float roll = from[3] - to[3];
        float cos = (float) Math.cos(roll);
        float sin = (float) Math.sin(roll);
        float c0x = from[0] / texSize;
        float c0y = from[1] / texSize;
        float c1x = to[0] / texSize;
        float c1y = to[1] / texSize;
        float m00 = s * cos;
        float m01 = -s * sin;
        float m10 = s * sin;
        float m11 = s * cos;
        // GLES2 has no transpose flag: the matrix must be column-major.
        // Column 2 carries the translation, so it has to live in 6 and 7.
        warp[0] = m00;
        warp[1] = m10;
        warp[2] = 0f;
        warp[3] = m01;
        warp[4] = m11;
        warp[5] = 0f;
        warp[6] = c0x - (m00 * c1x + m01 * c1y);
        warp[7] = c0y - (m10 * c1x + m11 * c1y);
        warp[8] = 1f;
    }

    private static void draw(float alpha, float[] from, float[] to) {
        setWarp(from, to);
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
            GLES20.glUniformMatrix3fv(uWarp, 1, false, warp, 0);
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, 0);

            quad.position(0);
            GLES20.glVertexAttribPointer(aPos, 2, GLES20.GL_FLOAT, false, 0, quad);
            GLES20.glEnableVertexAttribArray(aPos);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
            GLES20.glDisableVertexAttribArray(aPos);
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

    /**
     * Paints a fullscreen white flash over the encoded frame.  State is saved
     * and restored exactly like {@link #draw(float, float[], float[])} so the
     * stock renderer keeps its own GL setup.
     */
    private static void drawFlash(float alpha) {
        int[] saved = new int[3];
        int[] blend = new int[4];
        GLES20.glGetIntegerv(GLES20.GL_CURRENT_PROGRAM, saved, 0);
        GLES20.glGetIntegerv(GLES20.GL_ARRAY_BUFFER_BINDING, saved, 1);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_SRC_RGB, blend, 0);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_DST_RGB, blend, 1);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_SRC_ALPHA, blend, 2);
        GLES20.glGetIntegerv(GLES20.GL_BLEND_DST_ALPHA, blend, 3);
        boolean wasBlend = GLES20.glIsEnabled(GLES20.GL_BLEND);
        boolean depth = GLES20.glIsEnabled(GLES20.GL_DEPTH_TEST);
        boolean scissor = GLES20.glIsEnabled(GLES20.GL_SCISSOR_TEST);
        boolean cull = GLES20.glIsEnabled(GLES20.GL_CULL_FACE);
        boolean stencil = GLES20.glIsEnabled(GLES20.GL_STENCIL_TEST);
        try {
            GLES20.glUseProgram(flashProgram);
            GLES20.glDisable(GLES20.GL_DEPTH_TEST);
            GLES20.glDisable(GLES20.GL_SCISSOR_TEST);
            GLES20.glDisable(GLES20.GL_CULL_FACE);
            GLES20.glDisable(GLES20.GL_STENCIL_TEST);
            GLES20.glEnable(GLES20.GL_BLEND);
            GLES20.glBlendFuncSeparate(GLES20.GL_SRC_ALPHA, GLES20.GL_ONE_MINUS_SRC_ALPHA,
                    GLES20.GL_ONE, GLES20.GL_ONE_MINUS_SRC_ALPHA);
            GLES20.glUniform1f(flashAlpha, alpha);
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, 0);
            quad.position(0);
            GLES20.glVertexAttribPointer(flashPos, 2, GLES20.GL_FLOAT, false, 0, quad);
            GLES20.glEnableVertexAttribArray(flashPos);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
            GLES20.glDisableVertexAttribArray(flashPos);
        } finally {
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, saved[1]);
            GLES20.glUseProgram(saved[0]);
            GLES20.glBlendFuncSeparate(blend[0], blend[1], blend[2], blend[3]);
            setEnabled(GLES20.GL_BLEND, wasBlend);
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

    private static void publish(ByteBuffer buffer, int version, float alpha,
                                boolean visible, float[] pose) {
        synchronized (LOCK) {
            ready = buffer;
            readyVersion = version;
            readyAlpha = alpha;
            readyVisible = visible;
            if (pose != null) {
                System.arraycopy(pose, 0, readyPose, 0, 7);
            } else {
                Arrays.fill(readyPose, 0f);
            }
            LOCK.notifyAll();
        }
    }

    private static final class Worker extends Thread {

        private final String config;
        private final int size;
        private final int gen;
        private final int refreshMs;
        private volatile boolean running = true;

        Worker(String config, int size, int gen, int refreshMs) {
            this.config = config;
            this.size = size;
            this.gen = gen;
            this.refreshMs = refreshMs;
        }

        @Override
        public void run() {
            MaskEngine engine = null;
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                engine = new MaskEngine(cfg);
                if (engine.lastError != null && engine.lastError.length() > 0) {
                    throw new IllegalStateException(engine.lastError);
                }
                Diag.log("overlay: engine ready (" + size + "x" + size
                        + ", preview poses)");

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
                long visibleCount = 0;
                long emptyCount = 0;
                long invisibleStreak = 0;
                int publishSeq = 0;
                long lastRenderAt = 0;

                while (running && gen == generation) {
                    if (!cameraAllowed) {
                        waitBrief(40);
                        continue;
                    }
                    long now = SystemClock.uptimeMillis();
                    int version = MaskPose.version();
                    if (MaskPose.published() > 0) {
                        previewSeen = true;
                    }

                    // Render the texture at the freshest known frame.  Every
                    // encoded frame is then warped by onFrame(), so a fixed
                    // lookahead would only overshoot the head.
                    long target = latestFrameMs != 0 ? latestFrameMs : now;
                    if (refreshMs > 0 && now - lastRenderAt < refreshMs - 2) {
                        waitBrief(refreshMs - (now - lastRenderAt));
                        continue;
                    }
                    boolean due = now >= nextDue;
                    if (!due && version == lastVersion) {
                        waitBrief(Math.max(1L, nextDue - now));
                        continue;
                    }
                    if (version == 0 && !emptyPublished) {
                        ByteBuffer empty = pool[next];
                        next = (next + 1) % pool.length;
                        fillEmpty(empty, n);
                        if (gen == generation) {
                            publish(empty, ++publishSeq, 0.0f, false, null);
                            emptyPoses = ++emptyCount;
                        }
                        emptyPublished = true;
                        lastVersion = version;
                        nextDue = now + FRAME_MS;
                        continue;
                    }
                    if (emptyPublished && version == lastVersion) {
                        waitBrief(40);
                        continue;
                    }
                    lastVersion = version;
                    nextDue = now + FRAME_MS;

                    int ok = MaskPose.sample(target, pose);
                    if (ok == 0) {
                        if (!emptyPublished) {
                            ByteBuffer empty = pool[next];
                            next = (next + 1) % pool.length;
                            fillEmpty(empty, n);
                            if (gen == generation) {
                                publish(empty, ++publishSeq, 0.0f, false, null);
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
                    int visiblePixels = 0;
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
                        visiblePixels++;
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
                    // A handful of stray opaque pixels is not a usable mask.
                    // Requiring ~0.1% of the texture catches broken custom
                    // PNG/OBJ renders without rejecting small real masks.
                    boolean visible = visiblePixels >= Math.max(8, n / 1000);
                    // The texture is texSize x texSize and onFrame() warps in
                    // that space.  Preview poses may come from a smaller
                    // sample, so publish everything in texture coordinates.
                    pose[0] *= scale;
                    pose[1] *= scale;
                    pose[2] *= scale;
                    if (gen == generation) {
                        publish(out, ++publishSeq, pose[6], visible, pose);
                        EncoderMaskOverlay.lastRenderMs = (int) (SystemClock.uptimeMillis() - t0);
                        renderedPoses = ++rendered;
                        if (visible) {
                            visiblePoses = ++visibleCount;
                            invisibleStreak = 0;
                        } else {
                            invisibleStreak++;
                        }
                        lastRenderAt = now;
                    } else {
                        continue;
                    }

                    int ms = EncoderMaskOverlay.lastRenderMs;
                    now = SystemClock.uptimeMillis();
                    if (now - lastLog > 2000) {
                        lastLog = now;
                        Diag.log("overlay: pose " + rendered + " visible=" + visibleCount
                                + " empty=" + emptyCount + " render=" + ms + "ms");
                    }
                    // A valid face pose whose texture is completely empty means
                    // the mask renderer produced nothing (seen with some
                    // imported PNG masks).  Stop claiming the encoder already
                    // has the mask: post-processing will apply it instead.
                    if (invisibleStreak >= 24 && drawnFrames == 0 && gen == generation) {
                        error = "mask rendered no visible pixels";
                        Diag.log("overlay: " + error + " -> post-processing");
                        enabled = false;
                        running = false;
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

        private void waitBrief(long ms) {
            synchronized (LOCK) {
                try {
                    LOCK.wait(Math.max(1L, Math.min(40L, ms)));
                } catch (InterruptedException e) {
                    running = false;
                }
            }
        }
    }

    private static void fillEmpty(ByteBuffer buffer, int n) {
        buffer.clear();
        for (int i = 0; i < n * 4; i++) {
            buffer.put((byte) 0);
        }
        buffer.flip();
    }
}
