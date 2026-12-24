package wq.facemask;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.Log;

import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Optional MediaPipe GestureRecognizer wrapper for the live preview.
 *
 * <p>The MediaPipe classes live in {@code mp.jar} and are loaded by the same
 * class loader as the plugin dex, but they are not on the compile-time
 * classpath.  Everything is therefore reflective, exactly like
 * {@link MpDetector}.  The recogniser runs in IMAGE mode on the already
 * sampled square preview frame; it does not open a camera or a second graph
 * session.</p>
 *
 * <p>Recognition is deliberately cheap: the live preview calls it at most
 * every {@code GESTURE_INTERVAL_MS}.  The result is published through
 * {@link TrackSignals}; all thresholds and scenarios stay in Python.</p>
 */
public final class GestureTracker {

    private static final String TAG = "facemask-gesture";
    /**
     * One recognizer call per ~150 ms is enough for scenario triggers: the
     * default rules hold a gesture for at least 0.35 s, while the MediaPipe
     * graph is the most expensive part of the preview.  The pause probe uses
     * the same cadence, so battery use stays predictable.
     */
    public static final long GESTURE_INTERVAL_MS = 150;
    private static final long MIN_MODEL_BYTES = 100000L;
    /**
     * Landmark fallback confidence.  MediaPipe's classifier sometimes reports
     * "None" for a clear hand pose (lighting, rotation, partial hand).  When
     * the 21 points form a known gesture, publish it with enough confidence
     * for the default scenario thresholds, while the HUD keeps showing the
     * raw MediaPipe category.
     */
    private static final float FALLBACK_SCORE = 0.72f;

    private final Object recognizer;
    private final Constructor<?> imageBuilderCtor;
    private final Method imageBuild;
    private final Method recognize;
    private final Method gesturesMethod;
    private final Method categoryName;
    private final Method categoryScore;
    private final Method landmarksMethod;
    private final Method landmarkX;
    private final Method landmarkY;
    private final Method closeMethod;
    private String lastDiag = "";
    /** Sticky: a broken native recognizer must be recreated, not reused. */
    private volatile boolean failed;

    public boolean isFailed() {
        return failed;
    }

    public GestureTracker(Context context, String modelPath) throws Exception {
        if (context == null) {
            throw new IllegalArgumentException("context is null");
        }
        if (modelPath == null || modelPath.length() == 0) {
            throw new IllegalStateException("не задана модель gesture_recognizer.task");
        }
        File model = new File(modelPath);
        if (!model.isFile() || model.length() < MIN_MODEL_BYTES) {
            throw new IllegalStateException("нет модели gesture_recognizer.task");
        }
        ClassLoader loader = GestureTracker.class.getClassLoader();

        Class<?> baseOptionsClass = Class.forName(
                "com.google.mediapipe.tasks.core.BaseOptions", true, loader);
        Class<?> baseBuilderClass = Class.forName(
                "com.google.mediapipe.tasks.core.BaseOptions$Builder", true, loader);
        Object baseBuilder = baseOptionsClass.getMethod("builder").invoke(null);
        baseBuilderClass.getMethod("setModelAssetPath", String.class)
                .invoke(baseBuilder, modelPath);
        Class<?> delegateClass = Class.forName(
                "com.google.mediapipe.tasks.core.Delegate", true, loader);
        Object cpu = delegateClass.getField("CPU").get(null);
        baseBuilderClass.getMethod("setDelegate", delegateClass)
                .invoke(baseBuilder, cpu);
        Object baseOptions = baseBuilderClass.getMethod("build").invoke(baseBuilder);

        Class<?> optionsClass = Class.forName(
                "com.google.mediapipe.tasks.vision.gesturerecognizer."
                        + "GestureRecognizer$GestureRecognizerOptions", true, loader);
        Class<?> optionsBuilderClass = Class.forName(
                "com.google.mediapipe.tasks.vision.gesturerecognizer."
                        + "GestureRecognizer$GestureRecognizerOptions$Builder", true, loader);
        Object optionsBuilder = optionsClass.getMethod("builder").invoke(null);
        optionsBuilderClass.getMethod("setBaseOptions", baseOptionsClass)
                .invoke(optionsBuilder, baseOptions);
        Class<?> runningModeClass = Class.forName(
                "com.google.mediapipe.tasks.vision.core.RunningMode", true, loader);
        Object imageMode = runningModeClass.getField("IMAGE").get(null);
        optionsBuilderClass.getMethod("setRunningMode", runningModeClass)
                .invoke(optionsBuilder, imageMode);
        optionsBuilderClass.getMethod("setNumHands", Integer.class)
                .invoke(optionsBuilder, Integer.valueOf(1));
        optionsBuilderClass.getMethod("setMinHandDetectionConfidence", Float.class)
                .invoke(optionsBuilder, Float.valueOf(0.5f));
        optionsBuilderClass.getMethod("setMinHandPresenceConfidence", Float.class)
                .invoke(optionsBuilder, Float.valueOf(0.5f));
        optionsBuilderClass.getMethod("setMinTrackingConfidence", Float.class)
                .invoke(optionsBuilder, Float.valueOf(0.5f));
        Object options = optionsBuilderClass.getMethod("build").invoke(optionsBuilder);

        Class<?> recognizerClass = Class.forName(
                "com.google.mediapipe.tasks.vision.gesturerecognizer."
                        + "GestureRecognizer", true, loader);
        recognizer = recognizerClass.getMethod("createFromOptions",
                Context.class, optionsClass).invoke(null, context, options);
        if (recognizer == null) {
            throw new IllegalStateException("GestureRecognizer.createFromOptions вернул null");
        }

        Class<?> imageClass = Class.forName(
                "com.google.mediapipe.framework.image.MPImage", true, loader);
        Class<?> imageBuilderClass = Class.forName(
                "com.google.mediapipe.framework.image.BitmapImageBuilder", true, loader);
        imageBuilderCtor = imageBuilderClass.getConstructor(Bitmap.class);
        imageBuild = imageBuilderClass.getMethod("build");
        recognize = recognizerClass.getMethod("recognize", imageClass);

        Class<?> resultClass = Class.forName(
                "com.google.mediapipe.tasks.vision.gesturerecognizer."
                        + "GestureRecognizerResult", true, loader);
        Class<?> categoryClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.Category", true, loader);
        gesturesMethod = resultClass.getMethod("gestures");
        categoryName = categoryClass.getMethod("categoryName");
        categoryScore = categoryClass.getMethod("score");
        // The result also carries the 21 hand points used by the preview dots
        // and by the landmark fallback classifier below.
        landmarksMethod = resultClass.getMethod("landmarks");
        Class<?> landmarkClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.NormalizedLandmark",
                true, loader);
        landmarkX = landmarkClass.getMethod("x");
        landmarkY = landmarkClass.getMethod("y");
        closeMethod = recognizerClass.getMethod("close");
        TrackSignals.setGestureReady(true);
    }

    /**
     * Recognises one frame and publishes the best non-"None" gesture.
     * Returns the gesture name or an empty string when no hand/gesture was
     * found.  Never throws: a broken model disables gestures with a readable
     * error instead of spamming the preview loop.
     */
    public String detect(Bitmap bitmap, long timestampMs) {
        if (bitmap == null || bitmap.isRecycled()) {
            TrackSignals.clearGesture();
            TrackSignals.clearHand();
            return "";
        }
        try {
            // BitmapImageBuilder wraps the caller's bitmap without copying
            // it, and MPImage.close() closes the container, which calls
            // Bitmap.recycle() on that bitmap.  LivePreview reuses one
            // gestureBitmap for every frame, so closing the image here would
            // destroy the next frame ("Can't call setPixels() on a recycled
            // bitmap").  The MPImage/BitmapImageContainer wrappers hold no
            // native resources: recognize() copies the pixels into a native
            // packet, so letting the wrappers be garbage-collected is safe.
            Object image = imageBuilderCtor.newInstance(bitmap);
            image = imageBuild.invoke(image);
            Object result = recognize.invoke(recognizer, image);
            String bestName = "";
            float bestScore = 0f;
            String rawName = "";
            float rawScore = 0f;
            float[] hand = null;
            if (result != null) {
                hand = readHand(result);
                Object outerValue = gesturesMethod.invoke(result);
                if (outerValue instanceof List) {
                    List<?> outer = (List<?>) outerValue;
                    if (!outer.isEmpty() && outer.get(0) instanceof List) {
                        List<?> categories = (List<?>) outer.get(0);
                        for (Object item : categories) {
                            if (item == null) {
                                continue;
                            }
                            Object nameValue = categoryName.invoke(item);
                            Object scoreValue = categoryScore.invoke(item);
                            if (!(nameValue instanceof String) || !(scoreValue instanceof Number)) {
                                continue;
                            }
                            String name = (String) nameValue;
                            float score = ((Number) scoreValue).floatValue();
                            // "None" is still useful diagnostics: it proves
                            // the hand reached the model but the pose did not
                            // match a trained category.
                            if (name.length() > 0 && score > rawScore) {
                                rawName = name;
                                rawScore = score;
                            }
                            if (name.length() == 0 || "None".equals(name)) {
                                continue;
                            }
                            if (score > bestScore) {
                                bestScore = score;
                                bestName = name;
                            }
                        }
                    }
                }
            }
            if (hand != null) {
                TrackSignals.publishHand(hand);
            } else {
                TrackSignals.clearHand();
            }
            // The preview can request hand points without gesture scenarios
            // (Fruit Ninja); never publish a gesture the user disabled.
            if (!TrackSignals.gesturesEnabled()) {
                return "";
            }
            String fallback = hand == null ? "" : classifyHand(hand);
            // The neural category wins when it is confident.  When it is
            // missing, unsure, or agrees with the points, use the geometric
            // result and its scenario-ready confidence.  Custom gestures are
            // not part of MediaPipe's training set, so the model often calls
            // them Closed_Fist/Pointing_Up/Open_Palm; the hand geometry is
            // the only reliable source for those and must win.
            boolean useFallback = fallback.length() > 0
                    && (isCustomGesture(fallback)
                        || bestName.length() == 0
                        || bestScore < 0.5f
                        || fallback.equals(bestName));
            if (useFallback) {
                bestName = fallback;
                // Keep a higher median score when MediaPipe already agreed.
                if (bestScore < FALLBACK_SCORE) {
                    bestScore = FALLBACK_SCORE;
                }
                TrackSignals.publishGesture(bestName, bestScore);
            } else if (bestName.length() == 0) {
                // Do not clear immediately: one missed frame during the
                // scenario hold would reset its timer.  TrackSignals expires
                // the gesture after GESTURE_TTL_MS of silence instead.
            } else {
                TrackSignals.publishGesture(bestName, bestScore);
            }
            // clearGesture() drops the published name, so publish the raw
            // category afterwards; the HUD uses it to explain "—".
            TrackSignals.publishGestureRaw(rawName, rawScore);
            String diag = "raw=" + rawName + " " + rawScore
                    + " hand=" + (hand != null) + " best=" + bestName;
            if (!diag.equals(lastDiag)) {
                lastDiag = diag;
                Diag.log("gesture: " + diag);
            }
            return bestName;
        } catch (Throwable t) {
            failed = true;
            Log.w(TAG, "recognize", t);
            TrackSignals.setGestureError("gesture " + t);
            Diag.log("gesture: " + t);
            return "";
        }
    }

    /** Reads the first hand's 21 normalized points as x0,y0,x1,y1,... */
    private float[] readHand(Object result) {
        try {
            Object outerValue = landmarksMethod.invoke(result);
            if (!(outerValue instanceof List)) {
                return null;
            }
            List<?> outer = (List<?>) outerValue;
            if (outer.isEmpty() || !(outer.get(0) instanceof List)) {
                return null;
            }
            List<?> points = (List<?>) outer.get(0);
            if (points.size() < 21) {
                return null;
            }
            float[] out = new float[42];
            for (int i = 0; i < 21; i++) {
                Object landmark = points.get(i);
                if (landmark == null) {
                    return null;
                }
                Object x = landmarkX.invoke(landmark);
                Object y = landmarkY.invoke(landmark);
                if (!(x instanceof Number) || !(y instanceof Number)) {
                    return null;
                }
                out[i * 2] = ((Number) x).floatValue();
                out[i * 2 + 1] = ((Number) y).floatValue();
            }
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "landmarks", t);
            return null;
        }
    }

    /**
     * Landmark-only fallback used when the neural classifier says "None".
     * Fingers are extended when their tip is farther from the wrist than the
     * PIP joint; the thumb uses its distance from the pinky MCP.  The result
     * uses the same MediaPipe category names as the model so Python keeps
     * owning labels, thresholds and scenario rules.
     */
    private static String classifyHand(float[] p) {
        boolean index = extended(p, 8, 6);
        boolean middle = extended(p, 12, 10);
        boolean ring = extended(p, 16, 14);
        boolean pinky = extended(p, 20, 18);
        boolean thumb = thumbExtended(p);
        // The pinky-MCP span is a rotation-independent palm size, used by all
        // distance thresholds below.  It also handles hands close to the
        // camera without a separate calibration.
        float palm = distance(p, 5, 17);
        boolean fist = !index && !middle && !ring && !pinky;
        if (fist) {
            // Compare the wrist->thumb-tip vector with the wrist->middle-MCP
            // palm axis, so thumbs up/down works for a rotated hand too.
            float ux = p[9 * 2] - p[0];
            float uy = p[9 * 2 + 1] - p[1];
            float tx = p[4 * 2] - p[0];
            float ty = p[4 * 2 + 1] - p[1];
            float ul = (float) Math.sqrt(ux * ux + uy * uy);
            float tl = (float) Math.sqrt(tx * tx + ty * ty);
            if (thumb && ul > 0.0001f && tl > 0.0001f) {
                float dot = (ux * tx + uy * ty) / (ul * tl);
                if (dot > 0.55f) {
                    return "Thumb_Up";
                }
                if (dot < -0.55f) {
                    return "Thumb_Down";
                }
            }
            return "Closed_Fist";
        }
        // OK sign: the thumb tip touches the index tip while the other three
        // fingers stay extended.  Checked before Open_Palm because the index
        // PIP joint still looks "extended" in this pose.
        if (middle && ring && pinky && palm > 0.0001f
                && distance(p, 4, 8) < palm * 0.45f) {
            return "OK";
        }
        if (index && middle && ring && pinky) {
            return "Open_Palm";
        }
        // Middle finger: only the middle finger is up.  The thumb may be
        // folded or resting on the ring finger; both are accepted.
        if (middle && !index && !ring && !pinky) {
            return "Middle_Finger";
        }
        // "I love you": thumb, index and pinky; checked before Rock_On so a
        // spread thumb keeps its sign meaning.
        if (thumb && index && pinky && !middle && !ring) {
            return "ILoveYou";
        }
        // Rock/horns: index and pinky up.  A folded thumb is the usual pose.
        if (index && pinky && !middle && !ring) {
            return "Rock_On";
        }
        // Shaka/hang loose: thumb and pinky only.
        if (thumb && pinky && !index && !middle && !ring) {
            return "Shaka";
        }
        // Finger gun: thumb and index extended, the two tips clearly apart.
        // Without the spread check this is just Pointing_Up.
        if (thumb && index && !middle && !ring && !pinky
                && distance(p, 4, 8) > palm * 0.55f) {
            return "Pistol";
        }
        // Three fingers: index, middle and ring up, pinky folded.
        if (index && middle && ring && !pinky) {
            return "Three_Fingers";
        }
        if (index && middle && !ring && !pinky) {
            float spread = distance(p, 8, 12);
            return spread > palm * 0.35f ? "Victory" : "";
        }
        if (index && !middle && !ring && !pinky) {
            return "Pointing_Up";
        }
        return "";
    }

    /** True for the geometric categories absent from MediaPipe's model. */
    private static boolean isCustomGesture(String name) {
        return "Middle_Finger".equals(name)
                || "Rock_On".equals(name)
                || "Shaka".equals(name)
                || "OK".equals(name)
                || "Pistol".equals(name)
                || "Three_Fingers".equals(name);
    }

    private static boolean extended(float[] p, int tip, int pip) {
        return distance(p, tip, 0) > distance(p, pip, 0) * 1.15f;
    }

    private static boolean thumbExtended(float[] p) {
        return distance(p, 4, 17) > distance(p, 2, 17) * 1.25f;
    }

    private static float distance(float[] p, int a, int b) {
        float dx = p[a * 2] - p[b * 2];
        float dy = p[a * 2 + 1] - p[b * 2 + 1];
        return (float) Math.sqrt(dx * dx + dy * dy);
    }

    /** Releases the MediaPipe graph.  Safe to call more than once. */
    public void close() {
        try {
            closeMethod.invoke(recognizer);
        } catch (Throwable ignored) {
        }
    }
}
