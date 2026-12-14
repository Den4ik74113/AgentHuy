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
    private static final long PREVIEW_PREDICT_MS = 150;
    private static final float PREVIEW_PREDICT_FACTOR = 2.5f;
    /**
     * A short tracking miss must not blank the mask.  Hold the last pose for
     * this long while the detector recovers; after that the mask disappears
     * instead of sticking to a stale face position.
     */
    private static final long HOLD_MS = 300;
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
    private static long originMs = android.os.SystemClock.uptimeMillis();
    private static int drawablePublished;
    /** Faces actually detected by the preview (cleared with the history). */
    private static int published;
    private static volatile int version;

    private MaskPose() {
    }

    public static synchronized void configure(int sourceSize, String cfg) {
        source = sourceSize > 0 ? sourceSize : 192;
        originMs = android.os.SystemClock.uptimeMillis();
        count = 0;
        head = 0;
        drawablePublished = 0;
        published = 0;
        version = 0;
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

    /** Number of face poses published by the preview. */
    public static synchronized int published() {
        return published;
    }

    public static synchronized float animationTime() {
        return (android.os.SystemClock.uptimeMillis() - originMs) / 1000.0f;
    }

    /** Drops the preview history so the encoder stops drawing the old pose. */
    public static synchronized void clear() {
        count = 0;
        head = 0;
        version++;
    }

    /** Latest preview pose, shared with the encoder overlay. */
    public static synchronized void publish(float cx, float cy, float hw,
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
        published++;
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
                // Blend the last two deltas so a single noisy detector frame
                // does not throw the mask ahead of the face.
                float f = Math.min(ahead, PREVIEW_PREDICT_MS) / (float) dt;
                if (f > PREVIEW_PREDICT_FACTOR) {
                    f = PREVIEW_PREDICT_FACTOR;
                }
                float vx = CX[newest] - CX[prev];
                float vy = CY[newest] - CY[prev];
                float vw = HW[newest] - HW[prev];
                float vr = ROLL[newest] - ROLL[prev];
                float vyaw = YAW[newest] - YAW[prev];
                float vp = PITCH[newest] - PITCH[prev];
                float vf = FADE[newest] - FADE[prev];
                if (count >= 3) {
                    int prev2 = (prev - 1 + CAP) % CAP;
                    long dt2 = TIME[prev] - TIME[prev2];
                    if (dt2 >= 16 && dt2 < 180) {
                        float w = 0.5f;
                        float k2 = dt / (float) dt2;
                        vx += w * ((CX[prev] - CX[prev2]) * k2 - vx);
                        vy += w * ((CY[prev] - CY[prev2]) * k2 - vy);
                        vw += w * ((HW[prev] - HW[prev2]) * k2 - vw);
                        vr += w * ((ROLL[prev] - ROLL[prev2]) * k2 - vr);
                        vyaw += w * ((YAW[prev] - YAW[prev2]) * k2 - vyaw);
                        vp += w * ((PITCH[prev] - PITCH[prev2]) * k2 - vp);
                        vf += w * ((FADE[prev] - FADE[prev2]) * k2 - vf);
                    }
                }
                out[0] = CX[newest] + vx * f;
                out[1] = CY[newest] + vy * f;
                out[2] = HW[newest] + vw * f;
                out[3] = ROLL[newest] + vr * f;
                out[4] = YAW[newest] + vyaw * f;
                out[5] = PITCH[newest] + vp * f;
                out[6] = FADE[newest] + vf * f;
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
