package wq.facemask;

import android.opengl.GLES11Ext;
import android.opengl.GLES20;
import android.os.SystemClock;

import java.lang.reflect.Field;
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
 * <p>The helper captures the exact encoder frame into a small FBO, runs the
 * normal mask engine on it on a worker thread and renders the mask texture for
 * the encoder surface.  Detection therefore sees the same square crop and the
 * same orientation that end up in the video, and it keeps working when the
 * live preview is disabled.  When the FBO capture is unavailable the worker
 * falls back to poses published by {@link LivePreview} through
 * {@link MaskPose}, so older devices still get the best-effort overlay.</p>
 */
public final class EncoderMaskOverlay {

    private static final Object LOCK = new Object();
    private static final Object CAP_LOCK = new Object();

    /** Re-render the mask texture at most this often. */
    private static final long FRAME_MS = 33;
    private static final int DEFAULT_CAPTURE_SIZE = 224;
    private static final int DEFAULT_CAPTURE_POOL = 3;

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

    private static final String CAP_VERTEX =
            "attribute vec3 aPos;\n" +
            "attribute vec2 aUv;\n" +
            "uniform mat4 uMvp;\n" +
            "uniform mat4 uSt;\n" +
            "varying vec2 vUv;\n" +
            "void main() {\n" +
            "  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n" +
            // Render exactly what the encoder draws.  Flipping the texture
            // here used to break the orientation whenever extera rotated the
            // frame in mvpMatrix (90/270 degrees): a texture-space flip does
            // not commute with a position-space rotation.  The readback is
            // flipped row-by-row after glReadPixels instead.
            "  vUv = t.xy;\n" +
            "  gl_Position = uMvp * vec4(aPos, 1.0);\n" +
            "}\n";

    private static final String CAP_FRAGMENT =
            "#extension GL_OES_EGL_image_external : require\n" +
            "precision highp float;\n" +
            "uniform samplerExternalOES uTex;\n" +
            "varying vec2 vUv;\n" +
            "void main() {\n" +
            "  gl_FragColor = texture2D(uTex, vUv);\n" +
            "}\n";

    private static volatile boolean enabled;
    /**
     * False while the camera selected in exteraGram is disabled in the plugin
     * settings.  The worker and all GL resources stay alive: closing the gate
     * only stops capture/draw, so switching back to an allowed camera resumes
     * the mask without re-initialising MediaPipe.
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
    private static boolean texAllocated;
    private static int uploadedVersion = -1;
    private static float uploadedAlpha;
    private static boolean uploadedVisible;
    private static final float[] uploadedPose = new float[7];
    private static final float[] drawPose = new float[7];
    private static final float[] warp = new float[9];
    private static FloatBuffer quad;
    private static volatile Worker worker;

    // Encoder-frame capture (headless tracking).
    private static volatile boolean captureReady;
    private static volatile boolean headless;
    private static volatile boolean encoderTracking;
    /** True while the worker is idle and wants the next encoded frame. */
    private static volatile boolean wantCapture = true;
    private static volatile int skipFrames;
    private static int captureSize;
    private static int trackEvery;
    private static int renderIntervalMs;
    private static int capProgram;
    private static int capPos;
    private static int capUv;
    private static int capMvp;
    private static int capSt;
    private static int capTex;
    private static int capFbo;
    private static int capTexture;
    private static FloatBuffer capQuad;
    private static FloatBuffer capUvBuffer;
    private static Capture[] captures;
    private static int captureCursor;
    private static volatile long lastCaptureMs;
    private static volatile long latestFrameMs;
    private static Class<?> snapshotClass;
    private static Field fTextureId;
    private static Field fStMatrix;
    private static Field fMvpMatrix;
    private static Field fTextureCoords;
    private static final float[] IDENTITY4 = {
            1f, 0f, 0f, 0f,
            0f, 1f, 0f, 0f,
            0f, 0f, 1f, 0f,
            0f, 0f, 0f, 1f};
    private static final float[] DEFAULT_UV = {0f, 0f, 1f, 0f, 0f, 1f, 1f, 1f};
    private static int captureFailures;
    private static String lastCaptureError = "";

    private static volatile long drawnFrames;
    private static volatile long renderedPoses;
    private static volatile long visiblePoses;
    private static volatile long emptyPoses;
    private static volatile int lastRenderMs;
    private static volatile int lastDrawMs;
    private static volatile long capturedFrames;
    private static volatile long droppedCaptures;
    private static volatile long processedFrames;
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
        release();
        resetStats();
        cameraAllowed = true;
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
            texSize = Math.min(Math.min(requestedTex, 448), (Math.min(width, height) / 8) * 8);
        } else {
            // The mask is drawn over the full encoder frame.  256 px was
            // visibly soft on 720-1000 px surfaces; half the surface,
            // rounded to a multiple of 8 and capped at 448, keeps it sharp
            // without making the alpha-recovery pass too expensive.
            texSize = Math.min(448, Math.max(256, (Math.min(width, height) / 2 / 8) * 8));
        }
        texSize = Math.max(128, (texSize / 8) * 8);
        captureSize = Math.max(96, Math.min(384, cfgInt(cfg, "ovCap", DEFAULT_CAPTURE_SIZE)));
        captureSize = Math.min(captureSize, (Math.min(width, height) / 8) * 8);
        captureSize = Math.max(96, (captureSize / 8) * 8);
        // The capture is only a tracking source; reading back more pixels
        // than the overlay texture would waste bandwidth.
        captureSize = Math.min(captureSize, texSize);
        // A fixed ovLook is obsolete: the pose history predicts ahead of the
        // newest measured pose itself, and every frame is warped separately.
        trackEvery = Math.max(1, Math.min(4, cfgInt(cfg, "ovEvery", 1)));
        renderIntervalMs = Math.max(0, Math.min(100, cfgInt(cfg, "ovRefresh", 0)));
        wantCapture = true;
        skipFrames = 0;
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
        boolean cap = false;
        try {
            cap = initCapture();
        } catch (Throwable t) {
            Diag.log("overlay: capture disabled: " + t);
        }
        captureReady = cap;
        // Capture only starts once the worker finished loading the engine:
        // stale frames queued during MediaPipe init would only add lag.
        headless = false;
        enabled = true;
        int gen = ++generation;
        worker = new Worker(cfg, texSize, captureSize, gen, cap,
                renderIntervalMs);
        worker.setName("facemask-overlay");
        worker.setDaemon(true);
        worker.start();
        Diag.log("overlay: surface " + width + "x" + height + " tex=" + texSize
                + " capture=" + captureSize + " mode=" + (cap ? "encoder" : "preview"));
    }

    /**
     * Called after every encoded frame, on the encoder thread.  {@code frame}
     * is extera's reusable {@code RoundVideoEncoder.FrameSnapshot} (passed as
     * Object so this helper does not need a compile-time dependency on the
     * app classes); it is only read synchronously.
     */
    public static void onFrame(Object frame) {
        if (!enabled || texture == 0 || !cameraAllowed) {
            return;
        }
        long now = SystemClock.uptimeMillis();
        if (headless && frame != null) {
            capture(frame);
        } else if (!headless) {
            // Preview fallback and engine warm-up still need a live frame
            // clock: the pose history is sampled against it every frame.
            latestFrameMs = now;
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
        headless = false;
        captureReady = false;
        wantCapture = false;
        generation++;
        Worker w = worker;
        if (w != null) {
            // Keep the reference: the next configure()/release() joins it.
            w.running = false;
            w.interrupt();
        }
        // Let the live preview own the pose history again.
        MaskPose.releaseEncoder();
        synchronized (LOCK) {
            ready = null;
            readyVersion = -1;
            readyAlpha = 0.0f;
            readyVisible = false;
        }
        synchronized (CAP_LOCK) {
            if (captures != null) {
                for (Capture c : captures) {
                    if (c != null) {
                        c.state = 0;
                    }
                }
            }
            CAP_LOCK.notifyAll();
        }
        uploadedVersion = -1;
        uploadedAlpha = 0.0f;
        uploadedVisible = false;
        Arrays.fill(uploadedPose, 0f);
        Arrays.fill(readyPose, 0f);
    }

    /**
     * Opens or closes the camera gate without restarting the worker.
     *
     * <p>Called from the settings/UI thread after switchCamera/setFrontface.
     * Closing the gate invalidates the ready texture and the pose history so
     * the encoder stops drawing on the very next frame; the worker keeps its
     * engine and MediaPipe session.  Opening it again asks for a fresh frame
     * and the same worker resumes publishing poses.</p>
     */
    public static void setCameraAllowed(boolean allowed) {
        if (cameraAllowed == allowed) {
            return;
        }
        cameraAllowed = allowed;
        if (!allowed) {
            wantCapture = false;
            skipFrames = 0;
            synchronized (LOCK) {
                ready = null;
                readyVersion = -1;
                readyAlpha = 0.0f;
                readyVisible = false;
            }
            synchronized (CAP_LOCK) {
                if (captures != null) {
                    for (Capture c : captures) {
                        if (c != null) {
                            c.state = 0;
                        }
                    }
                }
                CAP_LOCK.notifyAll();
            }
            uploadedVersion = -1;
            uploadedAlpha = 0.0f;
            uploadedVisible = false;
            Arrays.fill(uploadedPose, 0f);
            // Keep encoder mode (and the engine) but drop stale poses: the
            // forbidden camera must not inherit the last allowed frame.
            MaskPose.clearEncoder();
            Diag.log("overlay: camera gate closed");
        } else {
            MaskPose.clearEncoder();
            skipFrames = 0;
            wantCapture = true;
            Diag.log("overlay: camera gate open");
        }
    }

    /** Called after the encoder surface was destroyed, on the encoder thread. */
    public static void release() {
        enabled = false;
        cameraAllowed = true;
        headless = false;
        captureReady = false;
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
        // The worker may exit through the generation check instead of its
        // finally block, so restore the preview pose history here as well.
        // Otherwise encoder mode stays on after the first circle and every
        // later live-preview publish is silently ignored.
        MaskPose.releaseEncoder();
        synchronized (LOCK) {
            ready = null;
            readyVersion = -1;
            readyAlpha = 0.0f;
            readyVisible = false;
        }
        synchronized (CAP_LOCK) {
            if (captures != null) {
                for (Capture c : captures) {
                    if (c != null) {
                        c.state = 0;
                    }
                }
            }
            CAP_LOCK.notifyAll();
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
            if (capTexture != 0) {
                GLES20.glDeleteTextures(1, new int[]{capTexture}, 0);
            }
            if (program != 0) {
                GLES20.glDeleteProgram(program);
            }
            if (capProgram != 0) {
                GLES20.glDeleteProgram(capProgram);
            }
            if (capFbo != 0) {
                GLES20.glDeleteFramebuffers(1, new int[]{capFbo}, 0);
            }
        } catch (Throwable ignored) {
        }
        texture = 0;
        capTexture = 0;
        capFbo = 0;
        program = 0;
        capProgram = 0;
        texAllocated = false;
        quad = null;
        capQuad = null;
        capUvBuffer = null;
        captures = null;
        snapshotClass = null;
        fTextureId = null;
        fStMatrix = null;
        fMvpMatrix = null;
        fTextureCoords = null;
    }

    /** Clears per-recording counters without touching GL resources. */
    public static void resetStats() {
        drawnFrames = 0;
        renderedPoses = 0;
        visiblePoses = 0;
        emptyPoses = 0;
        lastRenderMs = 0;
        lastDrawMs = 0;
        capturedFrames = 0;
        droppedCaptures = 0;
        processedFrames = 0;
        captureFailures = 0;
        lastCaptureError = "";
        latestFrameMs = 0;
        lastCaptureMs = 0;
        encoderTracking = false;
        wantCapture = true;
        skipFrames = 0;
        statsStartMs = SystemClock.uptimeMillis();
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
        if (encoderTracking) {
            // Encoder-frame tracking saw every encoded frame.  Empty poses
            // mean there was no drawable face at all, so post-processing
            // would not add anything.  Require at least one processed frame
            // so a send during engine warm-up still falls back safely.
            return renderedPoses == 0 && emptyPoses > 0
                    && processedFrames > 0 && error.length() == 0;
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
                + (cameraAllowed ? "" : " camera=off")
                + " " + videoW + "x" + videoH + " tex=" + texSize
                + " cap=" + (captureReady ? captureSize : 0)
                + " poses=" + renderedPoses + " visible=" + visiblePoses
                + " empty=" + emptyPoses + " frames=" + drawnFrames;
        if (captureReady || capturedFrames > 0) {
            s += " captured=" + capturedFrames + " processed=" + processedFrames;
        }
        if (droppedCaptures > 0) {
            s += " dropped=" + droppedCaptures;
        }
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
            if (captureReady || capturedFrames > 0) {
                s += " trackHz=" + (processedFrames * 1000 / span);
            }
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
    }

    private static boolean initCapture() {
        int vs = compile(GLES20.GL_VERTEX_SHADER, CAP_VERTEX);
        int fs = compile(GLES20.GL_FRAGMENT_SHADER, CAP_FRAGMENT);
        if (vs == 0 || fs == 0) {
            return false;
        }
        capProgram = GLES20.glCreateProgram();
        GLES20.glAttachShader(capProgram, vs);
        GLES20.glAttachShader(capProgram, fs);
        GLES20.glLinkProgram(capProgram);
        int[] status = new int[1];
        GLES20.glGetProgramiv(capProgram, GLES20.GL_LINK_STATUS, status, 0);
        GLES20.glDeleteShader(vs);
        GLES20.glDeleteShader(fs);
        if (status[0] == 0) {
            Diag.log("overlay: capture link " + GLES20.glGetProgramInfoLog(capProgram));
            GLES20.glDeleteProgram(capProgram);
            capProgram = 0;
            return false;
        }
        capPos = GLES20.glGetAttribLocation(capProgram, "aPos");
        capUv = GLES20.glGetAttribLocation(capProgram, "aUv");
        capMvp = GLES20.glGetUniformLocation(capProgram, "uMvp");
        capSt = GLES20.glGetUniformLocation(capProgram, "uSt");
        capTex = GLES20.glGetUniformLocation(capProgram, "uTex");

        int[] tex = new int[1];
        GLES20.glGenTextures(1, tex, 0);
        capTexture = tex[0];
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, capTexture);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES20.GL_RGBA,
                captureSize, captureSize, 0, GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, null);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, 0);

        int[] fbo = new int[1];
        GLES20.glGenFramebuffers(1, fbo, 0);
        capFbo = fbo[0];
        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, capFbo);
        GLES20.glFramebufferTexture2D(GLES20.GL_FRAMEBUFFER, GLES20.GL_COLOR_ATTACHMENT0,
                GLES20.GL_TEXTURE_2D, capTexture, 0);
        int check = GLES20.glCheckFramebufferStatus(GLES20.GL_FRAMEBUFFER);
        GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, 0);
        if (check != GLES20.GL_FRAMEBUFFER_COMPLETE) {
            Diag.log("overlay: capture FBO incomplete 0x" + Integer.toHexString(check));
            return false;
        }

        capQuad = floatBuffer(new float[]{
                -1f, -1f, 0f, 1f, -1f, 0f, -1f, 1f, 0f, 1f, 1f, 0f});
        capUvBuffer = ByteBuffer.allocateDirect(8 * 4)
                .order(ByteOrder.nativeOrder()).asFloatBuffer();

        captures = new Capture[DEFAULT_CAPTURE_POOL];
        int bytes = captureSize * captureSize * 4;
        for (int i = 0; i < captures.length; i++) {
            Capture c = new Capture();
            c.buffer = ByteBuffer.allocateDirect(bytes).order(ByteOrder.nativeOrder());
            c.pixels = new int[captureSize * captureSize];
            c.state = 0;
            captures[i] = c;
        }
        return true;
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

    // ------------------------------------------------------------------
    // Encoder frame capture
    // ------------------------------------------------------------------

    private static void capture(Object frame) {
        long now = SystemClock.uptimeMillis();
        latestFrameMs = now;
        if (!cameraAllowed || !captureReady || !headless || !wantCapture) {
            return;
        }
        if (skipFrames > 0) {
            skipFrames--;
            return;
        }
        Capture slot = reserveCapture();
        if (slot == null) {
            droppedCaptures++;
            return;
        }
        // Exactly one readback is in flight.  glReadPixels is synchronous on
        // GLES2, so doing it on every encoded frame would stall the encoder
        // thread and can starve the audio queue.
        wantCapture = false;
        boolean posted = false;
        try {
            int tex = readSnapshot(frame);
            if (tex <= 0) {
                wantCapture = true;
                return;
            }
            slot.buffer.position(0);
            drawCapture(tex, slot.buffer);
            slot.stampMs = now;
            lastCaptureMs = now;
            skipFrames = trackEvery - 1;
            capturedFrames++;
            synchronized (CAP_LOCK) {
                slot.state = 2;
                posted = true;
                CAP_LOCK.notifyAll();
            }
        } catch (Throwable t) {
            // A single unreadable frame (or an OEM field rename) must not
            // disable encoder tracking for the whole recording.  Only give up
            // after several consecutive failures, and then fall back to the
            // preview pose history instead of blanking the mask.
            captureFailures++;
            lastCaptureError = String.valueOf(t);
            if (captureFailures >= 8) {
                failHeadless(t);
            } else {
                wantCapture = true;
            }
        } finally {
            if (!posted) {
                synchronized (CAP_LOCK) {
                    slot.state = 0;
                    CAP_LOCK.notifyAll();
                }
            }
        }
    }

    private static Capture reserveCapture() {
        synchronized (CAP_LOCK) {
            if (captures == null) {
                return null;
            }
            for (int i = 0; i < captures.length; i++) {
                int idx = (captureCursor + i) % captures.length;
                Capture c = captures[idx];
                if (c != null && c.state == 0) {
                    c.state = 1;
                    captureCursor = (idx + 1) % captures.length;
                    return c;
                }
            }
            return null;
        }
    }

    private static int readSnapshot(Object frame) throws Exception {
        Class<?> cls = frame.getClass();
        if (snapshotClass != cls) {
            // FrameSnapshot is app-private and differs between exteraGram
            // builds.  Look the fields up by several known names and walk the
            // superclass chain instead of assuming the 1.10.8 layout.
            fTextureId = findField(cls, "textureId", "texId", "texture");
            fStMatrix = findField(cls, "stMatrix", "transformMatrix",
                    "texMatrix", "surfaceTransform", "surfaceTextureMatrix");
            fMvpMatrix = findField(cls, "mvpMatrix", "mvp", "vertexMatrix",
                    "transform");
            fTextureCoords = findField(cls, "textureCoords", "texCoords",
                    "textureCoordinates", "uv", "uvCoords");
            snapshotClass = cls;
        }
        if (fTextureId == null) {
            throw new NoSuchFieldException("textureId");
        }
        int tex = fTextureId.getInt(frame);
        if (tex <= 0) {
            return 0;
        }
        float[] st = readFloatArray(fStMatrix, frame, 16);
        float[] mvp = readFloatArray(fMvpMatrix, frame, 16);
        float[] uv = readFloatArray(fTextureCoords, frame, 8);
        // A missing transform is not fatal.  Identity keeps the capture alive;
        // a mirrored or rotated frame is still far better than a mask that
        // disappears for the rest of the recording.
        capStData = st != null && st.length >= 16 ? st : IDENTITY4;
        capMvpData = mvp != null && mvp.length >= 16 ? mvp : IDENTITY4;
        if (uv == null || uv.length < 8) {
            uv = DEFAULT_UV;
        }
        capUvBuffer.clear();
        capUvBuffer.put(uv, 0, 8);
        capUvBuffer.position(0);
        captureFailures = 0;
        return tex;
    }

    private static Field findField(Class<?> cls, String... names) {
        for (String name : names) {
            Class<?> c = cls;
            while (c != null && c != Object.class) {
                try {
                    Field f = c.getDeclaredField(name);
                    f.setAccessible(true);
                    return f;
                } catch (Throwable ignored) {
                }
                c = c.getSuperclass();
            }
        }
        return null;
    }

    private static float[] readFloatArray(Field field, Object target, int min)
            throws Exception {
        if (field == null) {
            return null;
        }
        Object value = field.get(target);
        if (value instanceof float[]) {
            float[] data = (float[]) value;
            return data.length >= min ? data : null;
        }
        return null;
    }

    private static float[] capMvpData;
    private static float[] capStData;

    private static void drawCapture(int texId, ByteBuffer out) {
        int[] saved = new int[10];
        GLES20.glGetIntegerv(GLES20.GL_CURRENT_PROGRAM, saved, 0);
        GLES20.glGetIntegerv(GLES20.GL_ACTIVE_TEXTURE, saved, 1);
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
        GLES20.glGetIntegerv(GLES20.GL_TEXTURE_BINDING_2D, saved, 2);
        GLES20.glGetIntegerv(0x8D67, saved, 3); // GL_TEXTURE_BINDING_EXTERNAL_OES
        GLES20.glGetIntegerv(GLES20.GL_FRAMEBUFFER_BINDING, saved, 4);
        GLES20.glGetIntegerv(GLES20.GL_VIEWPORT, saved, 5);
        boolean blend = GLES20.glIsEnabled(GLES20.GL_BLEND);
        boolean depth = GLES20.glIsEnabled(GLES20.GL_DEPTH_TEST);
        boolean scissor = GLES20.glIsEnabled(GLES20.GL_SCISSOR_TEST);
        boolean cull = GLES20.glIsEnabled(GLES20.GL_CULL_FACE);
        boolean stencil = GLES20.glIsEnabled(GLES20.GL_STENCIL_TEST);

        try {
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, capFbo);
            GLES20.glViewport(0, 0, captureSize, captureSize);
            GLES20.glDisable(GLES20.GL_BLEND);
            GLES20.glDisable(GLES20.GL_DEPTH_TEST);
            GLES20.glDisable(GLES20.GL_SCISSOR_TEST);
            GLES20.glDisable(GLES20.GL_CULL_FACE);
            GLES20.glDisable(GLES20.GL_STENCIL_TEST);
            GLES20.glClearColor(0f, 0f, 0f, 1f);
            GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);

            GLES20.glUseProgram(capProgram);
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, texId);
            GLES20.glUniform1i(capTex, 0);
            GLES20.glUniformMatrix4fv(capMvp, 1, false, capMvpData, 0);
            GLES20.glUniformMatrix4fv(capSt, 1, false, capStData, 0);
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER, 0);
            capQuad.position(0);
            GLES20.glVertexAttribPointer(capPos, 3, GLES20.GL_FLOAT, false, 0, capQuad);
            GLES20.glEnableVertexAttribArray(capPos);
            capUvBuffer.position(0);
            GLES20.glVertexAttribPointer(capUv, 2, GLES20.GL_FLOAT, false, 0, capUvBuffer);
            GLES20.glEnableVertexAttribArray(capUv);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
            GLES20.glDisableVertexAttribArray(capPos);
            GLES20.glDisableVertexAttribArray(capUv);
            // Read while the capture FBO is still bound.
            out.position(0);
            GLES20.glReadPixels(0, 0, captureSize, captureSize,
                    GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, out);
        } finally {
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, saved[4]);
            GLES20.glViewport(saved[5], saved[6], saved[7], saved[8]);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, saved[2]);
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, saved[3]);
            GLES20.glActiveTexture(saved[1]);
            GLES20.glUseProgram(saved[0]);
            setEnabled(GLES20.GL_BLEND, blend);
            setEnabled(GLES20.GL_DEPTH_TEST, depth);
            setEnabled(GLES20.GL_SCISSOR_TEST, scissor);
            setEnabled(GLES20.GL_CULL_FACE, cull);
            setEnabled(GLES20.GL_STENCIL_TEST, stencil);
        }
    }

    private static void failHeadless(Throwable t) {
        if (headless) {
            headless = false;
            captureReady = false;
            error = "capture " + (lastCaptureError.length() > 0 ? lastCaptureError : t);
            Diag.log("overlay: " + error);
            MaskPose.releaseEncoder();
        }
    }

    // ------------------------------------------------------------------
    // Mask texture upload / draw
    // ------------------------------------------------------------------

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

    private static void setEnabled(int cap, boolean enabled) {
        if (enabled) {
            GLES20.glEnable(cap);
        } else {
            GLES20.glDisable(cap);
        }
    }

    /**
     * Nearest-neighbour RGBA scale.  Used once per tracked frame when the
     * capture resolution differs from the overlay size.  The capture has
     * already been filtered by the GL texture unit, so this only changes the
     * coordinate space; the mask itself is still rendered at the full size.
     */
    private static void scaleRgba(int[] src, int sw, int sh,
                                  int[] dst, int dw, int dh) {
        if (sw == dw && sh == dh) {
            System.arraycopy(src, 0, dst, 0, sw * sh);
            return;
        }
        int yStep = (sh << 16) / Math.max(1, dh);
        int xStep = (sw << 16) / Math.max(1, dw);
        int sy = 0;
        for (int y = 0; y < dh; y++) {
            int row = Math.min(sh - 1, sy >> 16) * sw;
            int drow = y * dw;
            int sx = 0;
            for (int x = 0; x < dw; x++) {
                dst[drow + x] = src[row + Math.min(sw - 1, sx >> 16)];
                sx += xStep;
            }
            sy += yStep;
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

    private static final class Capture {
        ByteBuffer buffer;
        int[] pixels;
        long stampMs;
        int state;
    }

    private static final class Worker extends Thread {

        private final String config;
        private final int size;
        private final int capSize;
        private final int gen;
        private final boolean headlessMode;
        private final int refreshMs;
        private volatile boolean running = true;

        Worker(String config, int size, int capSize, int gen, boolean headlessMode,
               int refreshMs) {
            this.config = config;
            this.size = size;
            this.capSize = capSize;
            this.gen = gen;
            this.headlessMode = headlessMode;
            this.refreshMs = refreshMs;
        }

        @Override
        public void run() {
            MaskEngine engine = null;
            boolean encoderPoses = false;
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                if (headlessMode) {
                    // Keep the preview quality cadence for the encoder
                    // tracker as well; it is read by the backend constructor.
                    MpFastBackend.setLiveLandmarkEvery(cfgInt(config, "ovHeavy", 0));
                }
                engine = new MaskEngine(cfg);
                if (engine.lastError != null && engine.lastError.length() > 0) {
                    if (headlessMode) {
                        // The detector pack is missing/broken.  The engine
                        // can still render preview poses.
                        throw new IllegalStateException(engine.lastError);
                    }
                    throw new IllegalStateException(engine.lastError);
                }
                if (headlessMode) {
                    // Tracking and rendering must share one native session
                    // size.  MaskEngine re-creates its session (and re-uploads
                    // every mask texture) whenever prepareSession() sees a
                    // different width/height; alternating capSize and size
                    // used to do that twice per tracked frame, which was slow
                    // and could make large custom PNG sprite masks vanish.
                    MaskPose.useEncoder(size, config);
                    encoderTracking = true;
                    encoderPoses = true;
                    headless = true;
                    wantCapture = true;
                }
                Diag.log("overlay: engine ready (" + size + "x" + size
                        + (headlessMode ? ", encoder tracking " + capSize + "x" + capSize
                        : ", preview poses") + ")");

                int n = size * size;
                int[] black = new int[n];
                int[] white = new int[n];
                int[] trackPixels = capSize == size ? null : new int[n];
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
                long lastValidPoseMs = 0;
                boolean hadPose = false;
                long trackOrigin = SystemClock.uptimeMillis();

                while (running && gen == generation) {
                    long now = SystemClock.uptimeMillis();
                    if (!cameraAllowed) {
                        // Keep the worker (engine + MediaPipe session) alive,
                        // but drain any readback queued before the gate closed
                        // so it cannot be rendered on the new camera.
                        Capture staleShot = takeCapture(20);
                        if (staleShot != null) {
                            releaseCapture(staleShot);
                        }
                        continue;
                    }
                    Capture shot = takeCapture(40);
                    if (shot != null) {
                        try {
                            if (encoderPoses && headless) {
                                readPixels(shot);
                                int[] frame = shot.pixels;
                                if (trackPixels != null) {
                                    // One session size for both tracking and
                                    // rendering: upscale the small capture into
                                    // the overlay's working size.  The face
                                    // detector only needs the same content, and
                                    // the mask itself is still rendered sharp.
                                    scaleRgba(shot.pixels, capSize, capSize,
                                            trackPixels, size, size);
                                    frame = trackPixels;
                                }
                                float ts = (shot.stampMs - trackOrigin) / 1000f;
                                FaceTracker.Pose tracked = engine.process(
                                        frame, size, size, ts);
                                processedFrames++;
                                if (gen == generation) {
                                    if (tracked != null && tracked.valid
                                            && tracked.hw > 1f && tracked.fade > 0.001f) {
                                        MaskPose.publishEncoder(tracked.cx, tracked.cy, tracked.hw,
                                                tracked.roll, tracked.yaw, tracked.pitch,
                                                tracked.fade, shot.stampMs);
                                        lastValidPoseMs = shot.stampMs;
                                        hadPose = true;
                                    } else if (hadPose
                                            && shot.stampMs - lastValidPoseMs > 300) {
                                        // A single miss is normal.  Only drop
                                        // the pose after a longer loss, and
                                        // then exactly once.
                                        MaskPose.clearEncoder();
                                        hadPose = false;
                                    }
                                }
                            }
                        } finally {
                            releaseCapture(shot);
                            // Ask for the next frame while the pose is being
                            // rendered; the encoder thread then does its one
                            // readback in parallel with this worker.
                            wantCapture = true;
                        }
                    }
                    if (!running) {
                        break;
                    }
                    if (!cameraAllowed) {
                        continue;
                    }

                    // Render the texture at the freshest known frame.  Every
                    // encoded frame is then warped by onFrame(), so a fixed
                    // lookahead would only overshoot the head.
                    int version = MaskPose.version();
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
                                + " captured=" + capturedFrames
                                + " processed=" + processedFrames + " render=" + ms + "ms");
                    }
                    // A valid face pose whose texture is completely empty means
                    // the mask renderer produced nothing (seen with some
                    // imported PNG masks).  Stop claiming the encoder already
                    // has the mask: post-processing will apply it instead.
                    if (invisibleStreak >= 24 && drawnFrames == 0 && gen == generation) {
                        error = "mask rendered no visible pixels";
                        Diag.log("overlay: " + error + " -> post-processing");
                        enabled = false;
                        headless = false;
                        captureReady = false;
                        MaskPose.releaseEncoder();
                        running = false;
                    }
                }
            } catch (Throwable t) {
                if (gen == generation) {
                    error = "worker " + t;
                    Diag.log("overlay: " + error);
                }
            } finally {
                if (gen == generation && encoderPoses) {
                    MaskPose.releaseEncoder();
                }
                if (gen == generation) {
                    headless = false;
                }
                if (engine != null) {
                    try {
                        engine.close();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }

        private void readPixels(Capture shot) {
            shot.buffer.position(0);
            java.nio.IntBuffer ints = shot.buffer.asIntBuffer();
            int[] out = shot.pixels;
            int w = capSize;
            // glReadPixels returns the bottom GL row first while the mask
            // engine and FaceTracker use top-down image rows.  Flip here, in
            // one place, instead of rotating/flipping the capture texture in
            // the shader (that broke frames rotated by mvpMatrix).
            for (int y = 0; y < capSize; y++) {
                int src = (capSize - 1 - y) * w;
                int dst = y * w;
                for (int x = 0; x < w; x++) {
                    int c = ints.get(src + x);
                    // GL returns R,G,B,A bytes; Android ints are 0xAARRGGBB.
                    out[dst + x] = (c & 0xFF00FF00)
                            | ((c & 0xFF) << 16) | ((c >> 16) & 0xFF);
                }
            }
        }

        private void waitBrief(long ms) {
            synchronized (CAP_LOCK) {
                try {
                    CAP_LOCK.wait(Math.max(1L, Math.min(40L, ms)));
                } catch (InterruptedException e) {
                    running = false;
                }
            }
        }
    }

    private static Capture takeCapture(long waitMs) {
        synchronized (CAP_LOCK) {
            Capture shot = newestCaptureLocked();
            if (shot != null) {
                return shot;
            }
            try {
                CAP_LOCK.wait(waitMs);
            } catch (InterruptedException ignored) {
            }
            return newestCaptureLocked();
        }
    }

    /**
     * Picks the freshest completed readback.  The old code took the first one
     * in pool order; when the worker fell behind, it processed a backlog of
     * two-to-three old frames and the mask visibly trailed the head.
     */
    private static Capture newestCaptureLocked() {
        Capture best = null;
        Capture[] pool = captures;
        if (pool == null) {
            return null;
        }
        for (Capture c : pool) {
            if (c != null && c.state == 2
                    && (best == null || c.stampMs > best.stampMs)) {
                best = c;
            }
        }
        if (best != null) {
            for (Capture c : pool) {
                if (c != null && c != best && c.state == 2) {
                    c.state = 0;
                    droppedCaptures++;
                }
            }
            best.state = 3;
        }
        return best;
    }

    private static void releaseCapture(Capture c) {
        synchronized (CAP_LOCK) {
            if (c != null) {
                c.state = 0;
            }
            CAP_LOCK.notifyAll();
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
