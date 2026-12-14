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
    /** One recognizer call per ~90 ms is enough for scenario triggers. */
    public static final long GESTURE_INTERVAL_MS = 90;
    private static final long MIN_MODEL_BYTES = 100000L;

    private final Object recognizer;
    private final Constructor<?> imageBuilderCtor;
    private final Method imageBuild;
    private final Method recognize;
    private final Method imageClose;
    private final Method gesturesMethod;
    private final Method categoryName;
    private final Method categoryScore;
    private final Method closeMethod;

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
        imageClose = imageClass.getMethod("close");
        recognize = recognizerClass.getMethod("recognize", imageClass);

        Class<?> resultClass = Class.forName(
                "com.google.mediapipe.tasks.vision.gesturerecognizer."
                        + "GestureRecognizerResult", true, loader);
        Class<?> categoryClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.Category", true, loader);
        gesturesMethod = resultClass.getMethod("gestures");
        categoryName = categoryClass.getMethod("categoryName");
        categoryScore = categoryClass.getMethod("score");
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
            return "";
        }
        Object image = null;
        try {
            image = imageBuilderCtor.newInstance(bitmap);
            image = imageBuild.invoke(image);
            Object result = recognize.invoke(recognizer, image);
            String bestName = "";
            float bestScore = 0f;
            if (result != null) {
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
            if (bestName.length() == 0) {
                TrackSignals.clearGesture();
            } else {
                TrackSignals.publishGesture(bestName, bestScore);
            }
            return bestName;
        } catch (Throwable t) {
            Log.w(TAG, "recognize", t);
            TrackSignals.setGestureError("gesture " + t);
            Diag.log("gesture: " + t);
            return "";
        } finally {
            if (image != null) {
                try {
                    imageClose.invoke(image);
                } catch (Throwable ignored) {
                }
            }
        }
    }

    /** Releases the MediaPipe graph.  Safe to call more than once. */
    public void close() {
        try {
            closeMethod.invoke(recognizer);
        } catch (Throwable ignored) {
        }
    }
}
