package wq.facemask;

/**
 * Latest face pose from the live preview, shared with the encoder overlay.
 *
 * <p>The preview engine works on a square sample (256x256 by default).  Its
 * returned pose is already anchored and smoothed, so the encoder only has to
 * scale the coordinates to its own square frame.  Poses are timestamped with
 * the camera frame time, and a short history hides the display/processing
 * delay: the encoder runs at 30 fps while the preview produces a pose roughly
 * every 33-66 ms.</p>
 */
public final class MaskPose {

    private static final int CAP = 8;
    /**
     * Preview poses are timestamped with the camera frame time, so they are
     * already 50-150 ms old when the encoder samples them (display pipeline +
     * CPU processing + upload).  A linear prediction hides that delay.  Keep
     * the window limited so a sudden stop does not overshoot for long.
     */
    private static final long PREVIEW_PREDICT_MS = 180;
    private static final float PREVIEW_PREDICT_FACTOR = 4.0f;
    /**
     * Encoder-frame poses arrive with the encoded frame, so they are much
     * fresher than preview poses.  Cap the prediction tighter: overshooting a
     * fast head turn is what made the mask look like it was jittering.
     */
    private static final long ENCODER_PREDICT_MS = 100;
    private static final float ENCODER_PREDICT_FACTOR = 2.0f;
    /**
     * A short tracking miss must not blank the mask.  Hold the last pose for
     * this long while the detector recovers; after that the mask disappears
     * instead of sticking to a stale face position.
     */
    private static final long HOLD_MS = 300;
    private static long maxPredictMs = PREVIEW_PREDICT_MS;
    private static float maxPredictFactor = PREVIEW_PREDICT_FACTOR;
    private static final float[] CX = new float[CAP];
    private static final float[] CY = new float[CAP];
    private static final float[] HW = new float[CAP];
    private static final float[] ROLL = new float[CAP];
    private static final float[] YAW = new float[CAP];
    private static final float[] PITCH = new float[CAP];
    private static final float[] FADE = new float[CAP];
    private static final long[] TIME = new long[CAP];

    private static int count;
    private static int head;
    private static int source = 192;
    private static int previewSource = 192;
    private static long originMs = android.os.SystemClock.uptimeMillis();
    private static String config = "";
    private static int drawablePublished;
    private static volatile int version;
    /**
     * When the encoder tracker owns the pose history, preview poses are
     * ignored: the two sources use different sample sizes and orientations.
     */
    private static volatile boolean encoderMode;

    private MaskPose() {
    }

    public static synchronized void configure(int sourceSize, String cfg) {
        previewSource = sourceSize > 0 ? sourceSize : 192;
        if (encoderMode) {
            // The encoder tracker already fixed the coordinate space.  Keep
            // the preview's sample size so a later fallback scales correctly.
            config = cfg != null ? cfg : "";
            return;
        }
        source = previewSource;
        config = cfg != null ? cfg : "";
        originMs = android.os.SystemClock.uptimeMillis();
        count = 0;
        head = 0;
        drawablePublished = 0;
        version = 0;
    }

    /** Switches the history to poses measured on the encoder frame. */
    public static synchronized void useEncoder(int sourceSize, String cfg) {
        encoderMode = true;
        source = sourceSize > 0 ? sourceSize : 224;
        config = cfg != null ? cfg : "";
        maxPredictMs = ENCODER_PREDICT_MS;
        maxPredictFactor = ENCODER_PREDICT_FACTOR;
        originMs = android.os.SystemClock.uptimeMillis();
        count = 0;
        head = 0;
        drawablePublished = 0;
        version++;
    }

    /** Restores preview poses when encoder tracking is unavailable. */
    public static synchronized void releaseEncoder() {
        if (!encoderMode) {
            return;
        }
        encoderMode = false;
        source = previewSource;
        maxPredictMs = PREVIEW_PREDICT_MS;
        maxPredictFactor = PREVIEW_PREDICT_FACTOR;
        count = 0;
        head = 0;
        version++;
    }

    public static synchronized boolean encoderMode() {
        return encoderMode;
    }

    public static synchronized String config() {
        return config;
    }

    public static synchronized int sourceSize() {
        return source;
    }

    public static synchronized int version() {
        return version;
    }

    /** Number of published poses that actually carried a visible mask. */
    public static synchronized int drawablePublished() {
        return drawablePublished;
    }

    public static synchronized float animationTime() {
        return (android.os.SystemClock.uptimeMillis() - originMs) / 1000.0f;
    }

    /** Drops the preview history so the encoder stops drawing the old pose. */
    public static synchronized void clear() {
        if (encoderMode) {
            return;
        }
        clearLocked();
    }

    /** Encoder tracker variant that is not suppressed by encoderMode. */
    public static synchronized void clearEncoder() {
        clearLocked();
    }

    private static void clearLocked() {
        count = 0;
        head = 0;
        version++;
    }

    /** Preview pose: ignored while encoder-frame tracking is active. */
    public static synchronized void publish(float cx, float cy, float hw,
                                            float roll, float yaw, float pitch,
                                            float fade, long stampMs) {
        if (encoderMode) {
            return;
        }
        publishLocked(cx, cy, hw, roll, yaw, pitch, fade, stampMs);
    }

    /** Encoder-frame pose: always accepted. */
    public static synchronized void publishEncoder(float cx, float cy, float hw,
                                                   float roll, float yaw, float pitch,
                                                   float fade, long stampMs) {
        publishLocked(cx, cy, hw, roll, yaw, pitch, fade, stampMs);
    }

    private static void publishLocked(float cx, float cy, float hw,
                                      float roll, float yaw, float pitch,
                                      float fade, long stampMs) {
        int i = head;
        CX[i] = cx;
        CY[i] = cy;
        HW[i] = hw;
        ROLL[i] = roll;
        YAW[i] = yaw;
        PITCH[i] = pitch;
        FADE[i] = fade;
        TIME[i] = stampMs;
        head = (head + 1) % CAP;
        if (count < CAP) {
            count++;
        }
        if (hw > 1.0f && fade > 0.001f) {
            drawablePublished++;
        }
        version++;
    }

    /**
     * Fills {@code out} with cx, cy, hw, roll, yaw, pitch, fade.
     * Returns 1 when the pose can be drawn, 0 otherwise.
     */
    public static synchronized int sample(long nowMs, float[] out) {
        if (count == 0 || out == null || out.length < 7) {
            return 0;
        }
        int newest = (head - 1 + CAP) % CAP;
        int oldest = (head - count + CAP) % CAP;
        if (nowMs - TIME[newest] > HOLD_MS) {
            // The tracker has not produced a pose for too long.  Keeping the
            // last one would leave the mask frozen on a moving head.
            return 0;
        }

        int before = -1;
        int after = -1;
        for (int k = 0; k < count; k++) {
            int idx = (oldest + k) % CAP;
            if (TIME[idx] <= nowMs) {
                before = idx;
            }
            if (TIME[idx] >= nowMs && after == -1) {
                after = idx;
            }
        }

        if (before == -1) {
            copy(oldest, out);
            return drawable(out) ? 1 : 0;
        }
        if (after == -1) {
            int prev = (newest - 1 + CAP) % CAP;
            long dt = TIME[newest] - TIME[prev];
            long ahead = nowMs - TIME[newest];
            if (count >= 2 && dt >= 16 && dt < 180 && ahead > 0) {
                // Extrapolate even when the frame is older than the normal
                // window: holding the newest pose trails the face, while a
                // capped prediction at least follows the current motion.
                float f = Math.min(ahead, maxPredictMs) / (float) dt;
                if (f > maxPredictFactor) {
                    f = maxPredictFactor;
                }
                out[0] = CX[newest] + (CX[newest] - CX[prev]) * f;
                out[1] = CY[newest] + (CY[newest] - CY[prev]) * f;
                out[2] = HW[newest] + (HW[newest] - HW[prev]) * f;
                out[3] = ROLL[newest] + (ROLL[newest] - ROLL[prev]) * f;
                out[4] = YAW[newest] + (YAW[newest] - YAW[prev]) * f;
                out[5] = PITCH[newest] + (PITCH[newest] - PITCH[prev]) * f;
                out[6] = FADE[newest] + (FADE[newest] - FADE[prev]) * f;
                if (out[6] < 0) {
                    out[6] = 0;
                }
                return drawable(out) ? 1 : 0;
            }
            copy(newest, out);
            return drawable(out) ? 1 : 0;
        }
        if (before == after) {
            copy(before, out);
            return drawable(out) ? 1 : 0;
        }

        long dt = TIME[after] - TIME[before];
        float t = dt > 0 ? (nowMs - TIME[before]) / (float) dt : 0.0f;
        if (t < 0.0f) {
            t = 0.0f;
        } else if (t > 1.0f) {
            t = 1.0f;
        }
        out[0] = CX[before] + (CX[after] - CX[before]) * t;
        out[1] = CY[before] + (CY[after] - CY[before]) * t;
        out[2] = HW[before] + (HW[after] - HW[before]) * t;
        out[3] = ROLL[before] + (ROLL[after] - ROLL[before]) * t;
        out[4] = YAW[before] + (YAW[after] - YAW[before]) * t;
        out[5] = PITCH[before] + (PITCH[after] - PITCH[before]) * t;
        out[6] = FADE[before] + (FADE[after] - FADE[before]) * t;
        return drawable(out) ? 1 : 0;
    }

    private static void copy(int idx, float[] out) {
        out[0] = CX[idx];
        out[1] = CY[idx];
        out[2] = HW[idx];
        out[3] = ROLL[idx];
        out[4] = YAW[idx];
        out[5] = PITCH[idx];
        out[6] = FADE[idx];
    }

    private static boolean drawable(float[] out) {
        return out[2] > 1.0f && out[6] > 0.001f;
    }
}
