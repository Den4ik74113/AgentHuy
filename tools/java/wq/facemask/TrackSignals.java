package wq.facemask;

import android.os.SystemClock;

import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Lightweight bridge between the MediaPipe helpers and the Python scenario
 * engine.
 *
 * <p>The face landmarker already produces blendshape scores for every detected
 * face.  Instead of duplicating emotion recognition in Java, this class only
 * forwards a compact set of raw scores; the Python side owns all thresholds,
 * debouncing and user rules.  Hand gestures use the same contract: the Java
 * helper publishes the best gesture name and its confidence, Python decides
 * what to do with it.</p>
 *
 * <p>Everything here is optional.  When the corresponding toggle is off the
 * helpers keep working exactly as before and the extra work is skipped.</p>
 */
public final class TrackSignals {

    private static final Object LOCK = new Object();
    /**
     * A published gesture stays visible for this long after its last
     * detection.  The recogniser runs at 150 ms cadence and a single missed
     * frame must not reset the scenario hold timer, so the Python scenario
     * engine sees a gap shorter than this as the same gesture.
     */
    public static final long GESTURE_TTL_MS = 550L;

    private static final String[] KEYS = {
            "smileL", "smileR", "frownL", "frownR",
            "browDownL", "browDownR", "browInnerUp",
            "jawOpen", "jawLeft", "jawRight",
            "eyeWideL", "eyeWideR", "eyeSquintL", "eyeSquintR",
            "blinkL", "blinkR", "pucker", "mouthFunnel",
            "sneerL", "sneerR", "cheekL", "cheekR", "cheekPuff",
            "stretchL", "stretchR", "upperUpL", "upperUpR",
            "dimpleL", "dimpleR", "shrugUpper", "shrugLower",
            "rollLower", "rollUpper", "tongueOut", "mouthClose",
    };

    private static final String[] SOURCES = {
            "mouthSmileLeft", "mouthSmileRight", "mouthFrownLeft", "mouthFrownRight",
            "browDownLeft", "browDownRight", "browInnerUp",
            "jawOpen", "jawLeft", "jawRight",
            "eyeWideLeft", "eyeWideRight", "eyeSquintLeft", "eyeSquintRight",
            "eyeBlinkLeft", "eyeBlinkRight", "mouthPucker", "mouthFunnel",
            "noseSneerLeft", "noseSneerRight", "cheekSquintLeft", "cheekSquintRight",
            "cheekPuff",
            "mouthStretchLeft", "mouthStretchRight",
            "mouthUpperUpLeft", "mouthUpperUpRight",
            "mouthDimpleLeft", "mouthDimpleRight",
            "mouthShrugUpper", "mouthShrugLower",
            "mouthRollLower", "mouthRollUpper", "tongueOut", "mouthClose",
    };

    private static final Map<String, Integer> INDEX = new HashMap<String, Integer>();
    static {
        for (int i = 0; i < SOURCES.length; i++) {
            INDEX.put(SOURCES[i], i);
        }
    }

    private static volatile boolean emotionsEnabled;
    private static volatile boolean gesturesEnabled;
    private static volatile boolean hudEnabled;
    /** Absolute path of gesture_recognizer.task, set from Python. */
    private static volatile String gestureModelPath = "";

    /** face=key:permille,... ; empty when no face was found. */
    private static volatile String faceScores = "";
    private static volatile String gestureName = "";
    private static volatile float gestureScore;
    /** uptimeMillis() of the last publishGesture call, 0 when cleared. */
    private static volatile long gestureStampMs;
    /** Best category from MediaPipe, including "None"; diagnostics only. */
    private static volatile String gestureRawName = "";
    private static volatile float gestureRawScore;
    private static volatile boolean gestureModelReady;
    private static volatile String gestureError = "";
    /** 21 normalized hand points (x0,y0,x1,y1,...), empty when no hand. */
    private static volatile float[] handLandmarks = new float[0];
    /** uptimeMillis() of the last published hand, 0 when cleared. */
    private static volatile long handStampMs;
    private static volatile String hudText = "";
    private static volatile String status = "";
    private static volatile long flashUntilMs;

    private static volatile Method blendshapeMethod;
    private static volatile Method optionalPresent;
    private static volatile Method optionalGet;
    private static volatile Method categoryName;
    private static volatile Method categoryScore;
    private static volatile String lastFaceError = "";

    private TrackSignals() {
    }

    /** Called from Python before opening the camera / changing the settings. */
    public static void configure(boolean emotions, boolean gestures, boolean hud) {
        boolean wasGestures = gesturesEnabled;
        emotionsEnabled = emotions;
        gesturesEnabled = gestures;
        hudEnabled = hud;
        if (!emotions) {
            faceScores = "";
        }
        if (!gestures) {
            gestureName = "";
            gestureScore = 0f;
            gestureStampMs = 0L;
            gestureRawName = "";
            gestureRawScore = 0f;
            gestureError = "";
            gestureModelReady = false;
            handLandmarks = new float[0];
            handStampMs = 0L;
        } else if (!wasGestures) {
            // A new preview session starts a new GestureTracker.
            gestureModelReady = false;
            gestureError = "";
        }
        if (!hud) {
            hudText = "";
        }
    }

    public static void setGestureModelPath(String path) {
        gestureModelPath = path == null ? "" : path;
    }

    public static String gestureModelPath() {
        return gestureModelPath;
    }

    public static String gestureError() {
        return gestureError;
    }

    public static boolean emotionsEnabled() {
        return emotionsEnabled;
    }

    public static boolean gesturesEnabled() {
        return gesturesEnabled;
    }

    public static boolean hudEnabled() {
        return hudEnabled;
    }

    /** Drops the last gesture without claiming that the model is missing. */
    public static void clearGesture() {
        gestureName = "";
        gestureScore = 0f;
        gestureStampMs = 0L;
        gestureRawName = "";
        gestureRawScore = 0f;
    }

    /** Raw top category (may be "None") for diagnostics/HUD. */
    public static void publishGestureRaw(String name, float score) {
        gestureRawName = name == null ? "" : name;
        if (score < 0f) {
            score = 0f;
        } else if (score > 1f) {
            score = 1f;
        }
        gestureRawScore = score;
    }

    /**
     * Publishes the 21 normalized hand landmarks (x0,y0,...) so the live
     * preview can paint them as tracking dots.  An empty array means that no
     * hand was found in the last processed frame.
     */
    public static void publishHand(float[] points) {
        if (points == null || points.length < 42) {
            handLandmarks = new float[0];
            handStampMs = 0L;
            return;
        }
        float[] copy = new float[42];
        System.arraycopy(points, 0, copy, 0, 42);
        handLandmarks = copy;
        handStampMs = SystemClock.uptimeMillis();
    }

    public static void clearHand() {
        handLandmarks = new float[0];
        handStampMs = 0L;
    }

    public static float[] handLandmarks() {
        return handLandmarks;
    }

    public static long handStampMs() {
        return handStampMs;
    }

    /**
     * Consumes one {@code FaceLandmarkerResult} and stores the blendshape
     * scores.  Called from {@code MpDetector.runOnBitmap} through the dex
     * patch; the result class is not available at compile time, so every
     * lookup is reflective.
     */
    public static void publishFaceResult(Object result) {
        if (!emotionsEnabled) {
            faceScores = "";
            return;
        }
        if (result == null) {
            faceScores = "";
            return;
        }
        try {
            Method method = blendshapeMethod;
            if (method == null) {
                method = result.getClass().getMethod("faceBlendshapes");
                blendshapeMethod = method;
            }
            Object optional = method.invoke(result);
            if (optional == null) {
                faceScores = "";
                return;
            }
            Method present = optionalPresent;
            if (present == null) {
                present = optional.getClass().getMethod("isPresent");
                optionalPresent = present;
            }
            Object has = present.invoke(optional);
            if (!(has instanceof Boolean) || !((Boolean) has).booleanValue()) {
                faceScores = "";
                return;
            }
            Method get = optionalGet;
            if (get == null) {
                get = optional.getClass().getMethod("get");
                optionalGet = get;
            }
            Object outer = get.invoke(optional);
            if (!(outer instanceof List)) {
                faceScores = "";
                return;
            }
            List<?> faces = (List<?>) outer;
            if (faces.isEmpty() || !(faces.get(0) instanceof List)) {
                faceScores = "";
                return;
            }
            List<?> categories = (List<?>) faces.get(0);
            int[] values = new int[KEYS.length];
            for (Object item : categories) {
                if (item == null) {
                    continue;
                }
                Method nameMethod = categoryName;
                if (nameMethod == null) {
                    nameMethod = item.getClass().getMethod("categoryName");
                    categoryName = nameMethod;
                }
                Method scoreMethod = categoryScore;
                if (scoreMethod == null) {
                    scoreMethod = item.getClass().getMethod("score");
                    categoryScore = scoreMethod;
                }
                Object nameValue = nameMethod.invoke(item);
                if (!(nameValue instanceof String)) {
                    continue;
                }
                Integer index = INDEX.get((String) nameValue);
                if (index == null) {
                    continue;
                }
                Object scoreValue = scoreMethod.invoke(item);
                if (!(scoreValue instanceof Number)) {
                    continue;
                }
                int permille = (int) (((Number) scoreValue).floatValue() * 1000f + 0.5f);
                if (permille < 0) {
                    permille = 0;
                } else if (permille > 1000) {
                    permille = 1000;
                }
                values[index.intValue()] = permille;
            }
            StringBuilder out = new StringBuilder(KEYS.length * 12);
            for (int i = 0; i < KEYS.length; i++) {
                if (i > 0) {
                    out.append(',');
                }
                out.append(KEYS[i]).append(':').append(values[i]);
            }
            faceScores = out.toString();
            lastFaceError = "";
        } catch (Throwable t) {
            String error = "face " + t;
            faceScores = "";
            if (!error.equals(lastFaceError)) {
                lastFaceError = error;
                Diag.log("tracking: " + error);
            }
        }
    }

    /** Called by {@link GestureTracker} after a successful recognise call. */
    public static void publishGesture(String name, float score) {
        gestureModelReady = true;
        gestureError = "";
        gestureName = name == null ? "" : name;
        if (score < 0f) {
            score = 0f;
        } else if (score > 1f) {
            score = 1f;
        }
        gestureScore = score;
        gestureStampMs = SystemClock.uptimeMillis();
    }

    public static void setGestureReady(boolean ready) {
        gestureModelReady = ready;
        if (ready) {
            gestureError = "";
        }
    }

    public static void setGestureError(String error) {
        gestureModelReady = false;
        gestureName = "";
        gestureScore = 0f;
        gestureStampMs = 0L;
        gestureRawName = "";
        gestureRawScore = 0f;
        handLandmarks = new float[0];
        handStampMs = 0L;
        gestureError = error == null ? "" : error;
    }

    /** Short text painted over the preview in the tracking test mode. */
    public static void setHudText(String text) {
        hudText = text == null ? "" : text;
    }

    public static String hudText() {
        return hudText;
    }

    /** Last trigger/action description, shown in diagnostics. */
    public static void setStatus(String value) {
        status = value == null ? "" : value;
    }

    /** Screen flash effect used by the {@code effect:flash} scenario action. */
    public static void triggerFlash(long durationMs) {
        long duration = durationMs <= 0 ? 220L : Math.min(1500L, durationMs);
        flashUntilMs = SystemClock.uptimeMillis() + duration;
    }

    /** 0..0.85 alpha for the screen flash, 0 when inactive. */
    public static float flashAlpha() {
        long left = flashUntilMs - SystemClock.uptimeMillis();
        if (left <= 0) {
            return 0f;
        }
        float a = left / 260f;
        if (a > 0.85f) {
            a = 0.85f;
        }
        return a;
    }

    /**
     * One line consumed by the Python poller:
     * {@code face=key:permille,...|g=Name|gs=0.93|gr=1|ge=error}.
     */
    public static String snapshot() {
        // Let the last gesture survive a short recognition gap (flicker or a
        // dropped frame) and expire it after GESTURE_TTL_MS of silence.
        long now = SystemClock.uptimeMillis();
        boolean expired = gestureName.length() > 0
                && (gestureStampMs == 0L || now - gestureStampMs > GESTURE_TTL_MS);
        String name = expired ? "" : gestureName;
        float score = expired ? 0f : gestureScore;
        StringBuilder out = new StringBuilder(256);
        out.append("face=").append(faceScores)
                .append("|g=").append(name)
                .append("|gs=").append(score)
                .append("|gr=").append(gestureModelReady ? 1 : 0)
                .append("|ge=").append(gestureError)
                .append("|gt=").append(gestureRawName)
                .append("|gts=").append(gestureRawScore)
                .append("|gh=").append(handLandmarks.length >= 42 ? 1 : 0);
        return out.toString();
    }

    public static String status() {
        return status;
    }

    /** Drops stale values when a new preview/recording starts. */
    public static void reset() {
        synchronized (LOCK) {
            faceScores = "";
            gestureName = "";
            gestureScore = 0f;
            gestureStampMs = 0L;
            gestureRawName = "";
            gestureRawScore = 0f;
            gestureError = "";
            gestureModelReady = false;
            handLandmarks = new float[0];
            handStampMs = 0L;
            status = "";
            hudText = "";
            flashUntilMs = 0;
            lastFaceError = "";
        }
    }
}
