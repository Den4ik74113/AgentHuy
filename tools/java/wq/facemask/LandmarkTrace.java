package wq.facemask;

import java.lang.reflect.Method;
import java.util.List;

/**
 * Last MediaPipe face landmarks, used by the "face point trace" debug switch.
 *
 * <p>{@link MpDetector} is patched to call {@link #capture(List)} with the
 * normalized landmark list before it converts the mesh to a pose.  The trace
 * is disabled by default: capture() returns immediately unless the user turned
 * the switch on, so the reflection cost is not paid in normal recordings.</p>
 */
public final class LandmarkTrace {

    private static volatile boolean enabled;
    private static volatile float[] points;
    private static Method xMethod;
    private static Method yMethod;
    private static boolean logged;

    private LandmarkTrace() {
    }

    public static void setEnabled(boolean on) {
        enabled = on;
        if (!on) {
            points = null;
        }
    }

    public static boolean enabled() {
        return enabled;
    }

    /** Returns x,y pairs in normalized image coordinates, or null. */
    public static float[] snapshot() {
        return points;
    }

    /**
     * Called from the patched MpDetector with the per-face landmark list.
     * The list contains MediaPipe NormalizedLandmark objects (x(), y()).
     */
    @SuppressWarnings({"rawtypes", "unchecked"})
    public static synchronized void capture(List landmarks) {
        if (!enabled || landmarks == null) {
            return;
        }
        int n = landmarks.size();
        if (n <= 0) {
            points = null;
            return;
        }
        try {
            Object first = landmarks.get(0);
            if (first == null) {
                points = null;
                return;
            }
            if (xMethod == null || yMethod == null) {
                Class<?> type = first.getClass();
                xMethod = type.getMethod("x");
                yMethod = type.getMethod("y");
            }
            float[] out = new float[n * 2];
            for (int i = 0; i < n; i++) {
                Object point = landmarks.get(i);
                if (point == null) {
                    continue;
                }
                float x = ((Float) xMethod.invoke(point)).floatValue();
                float y = ((Float) yMethod.invoke(point)).floatValue();
                out[i * 2] = x;
                out[i * 2 + 1] = y;
            }
            points = out;
            if (!logged) {
                logged = true;
                Diag.log("trace: " + n + " landmark points");
            }
        } catch (Throwable t) {
            // The MediaPipe class can disappear after a pack update.  Keep the
            // feature quiet instead of failing detection or spamming the log.
            points = null;
            xMethod = null;
            yMethod = null;
        }
    }
}
