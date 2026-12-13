package wq.facemask;

import android.graphics.Bitmap;
import android.graphics.RectF;
import android.os.Process;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.List;
import java.util.Optional;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Fast MediaPipe backend for round videos.
 *
 * <p>The expensive 478-point FaceLandmarker is refreshed on a worker thread
 * every few frames and supplies accurate eye anchors plus yaw/pitch.  The
 * small BlazeFace detector that ships inside face_landmarker.task runs on
 * every frame and supplies fresh eye positions and roll.  Between landmark
 * refreshes the fast eyes are applied as a delta to the last landmark eyes,
 * so the mask keeps the landmark model's accuracy while moving at camera
 * frame rate.</p>
 *
 * <p>The landmark worker is the only thread that touches the FaceLandmarker
 * task, so MediaPipe is never used concurrently.  The first frame runs the
 * landmark model synchronously so the very first mask already has correct
 * angles; after that the main pipeline never waits for the expensive model.</p>
 */
final class MpFastBackend implements FaceBackend {

    private static final String TAG = "facemask-fast";

    /** Run the heavy model on every call until the pitch baseline settles. */
    private static final int WARMUP_HEAVY = 16;
    /** Heavy refresh cadence for recorded circles (30 fps -> 5 Hz). */
    private static final int VIDEO_LANDMARK_EVERY = 6;
    /** Default heavy refresh cadence for the live preview. */
    private static final int LIVE_LANDMARK_EVERY = 4;
    /**
     * Preview quality selector override.  Smaller values refresh the accurate
     * landmark model more often; 0 keeps the default.
     */
    private static volatile int liveLandmarkEvery;
    /** How many failed fast detections may reuse the last good result. */
    private static final int FAIL_BRIDGE = 4;
    /** Disable the fast stage after this many consecutive exceptions. */
    private static final int FAST_FAIL_LIMIT = 3;

    private final MpDetector landmarks;
    private final Object context;
    private final File taskFile;
    private final int landmarkEvery;
    private final boolean fastOnly;

    private final Object lock = new Object();
    private final Object heavyLock = new Object();
    private final Thread heavyThread;

    private ByteBuffer jobBuffer;
    private int[] jobPixels;
    private int jobSrcW;
    private int jobSrcH;
    private int jobOutW;
    private int jobOutH;
    private float jobTimestamp;
    private FastSample jobSample;
    private boolean jobReady;
    private boolean heavyBusy;
    private boolean closed;
    private boolean firstCall = true;

    private Anchor anchor;
    private Result lastResult;
    private long calls;
    private long lastGoodCall = -100;
    private long heavySubmitted;
    private long lastSubmitCall = -100;

    private Bitmap fastBitmap;
    private long lastFastTs = -1;
    private boolean fastTried;
    private boolean fastBroken;
    private int fastFailures;
    private String fastError;

    private Object fast;
    private Method fastDetectVideo;
    private Method fastClose;
    private Constructor<?> imageCtor;
    private Method imageBuild;
    private ByteBuffer modelBuffer;

    private Method detectionsM;
    private Method keypointsM;
    private Method boundingBoxM;
    private Method categoriesM;
    private Method scoreM;
    private Method kpXM;
    private Method kpYM;

    MpFastBackend(MpDetector landmarks, Object context, File taskFile, boolean live,
                  boolean fastOnly) {
        this.landmarks = landmarks;
        this.context = context;
        this.taskFile = taskFile;
        this.fastOnly = fastOnly;
        int every = live && liveLandmarkEvery > 0 ? liveLandmarkEvery : LIVE_LANDMARK_EVERY;
        this.landmarkEvery = live ? every : VIDEO_LANDMARK_EVERY;
        if (fastOnly) {
            // BlazeFace-only mode: no landmark worker, no heavy refresh.  The
            // detector is still the same neural network, just without the
            // per-frame 478-point model that made the precise mode expensive.
            this.heavyThread = null;
        } else {
            this.heavyThread = new Thread(new HeavyWorker());
            this.heavyThread.setName("facemask-mp-landmarks");
            this.heavyThread.setDaemon(true);
            this.heavyThread.start();
        }
    }

    @Override
    public Result detect(int[] rgba, int width, int height, float timestamp) {
        return process(rgba, null, width, height, width, height, timestamp);
    }

    @Override
    public Result detectBuffer(ByteBuffer buffer, int srcWidth, int srcHeight,
                               int outWidth, int outHeight, float timestamp) {
        return process(null, buffer, srcWidth, srcHeight, outWidth, outHeight, timestamp);
    }

    private Result process(int[] rgba, ByteBuffer buffer, int srcW, int srcH,
                           int outW, int outH, float timestamp) {
        if (srcW <= 0 || srcH <= 0 || outW <= 0 || outH <= 0) {
            return null;
        }
        long call;
        boolean first;
        boolean drop;
        synchronized (lock) {
            drop = closed;
            first = firstCall;
            firstCall = false;
            call = ++calls;
        }
        if (drop) {
            return null;
        }

        FastSample sample = null;
        if (!fastBroken) {
            try {
                ensureFast();
                sample = detectFast(rgba, buffer, srcW, srcH, outW, outH, timestamp);
            } catch (Throwable t) {
                noteFastFailure(t);
            }
        }

        if (fastOnly) {
            // Fast neural mode: one BlazeFace pass per frame, no landmark
            // model in the loop.  If BlazeFace itself is unavailable, use the
            // precise model as a synchronous fallback so the mask still works.
            Result out = sample != null ? sample.toResult() : null;
            if (out == null && fastBroken) {
                out = heavyCall(rgba, buffer, srcW, srcH, outW, outH, timestamp);
            }
            Result stale;
            long goodAge;
            synchronized (lock) {
                stale = lastResult;
                goodAge = call - lastGoodCall;
            }
            if (out == null && stale != null && goodAge <= FAIL_BRIDGE) {
                out = stale;
            }
            if (out != null) {
                synchronized (lock) {
                    lastResult = out;
                    lastGoodCall = call;
                }
            }
            return out;
        }

        // MediaPipe could not provide the cheap stage: fall back to the
        // original synchronous landmark backend so masks keep working.
        if (fastBroken) {
            Result heavy = heavyCall(rgba, buffer, srcW, srcH, outW, outH, timestamp);
            synchronized (lock) {
                if (heavy != null && heavy.hasEyes()) {
                    lastResult = heavy;
                    lastGoodCall = call;
                }
            }
            return heavy;
        }

        Result firstHeavy = null;
        if (first) {
            firstHeavy = heavyCall(rgba, buffer, srcW, srcH, outW, outH, timestamp);
            synchronized (lock) {
                heavySubmitted++;
                lastSubmitCall = call;
                if (firstHeavy != null && firstHeavy.hasEyes() && sample != null
                        && Math.hypot(firstHeavy.rx - firstHeavy.lx,
                                firstHeavy.ry - firstHeavy.ly) >= 4f) {
                    anchor = new Anchor(firstHeavy, sample, outW, outH);
                }
            }
        }

        Anchor a;
        Result stale;
        long goodAge;
        synchronized (lock) {
            a = anchor;
            stale = lastResult;
            goodAge = call - lastGoodCall;
        }

        Result out = null;
        boolean forceHeavy = false;
        if (sample != null && a != null && a.outW == outW && a.outH == outH) {
            out = anchored(sample, a);
            if (out == null) {
                // The fast face jumped or changed size too much; do not map
                // it through the old anchor, but ask for a fresh heavy frame.
                forceHeavy = true;
            }
        }
        if (out == null && sample != null) {
            out = sample.toResult();
        }
        if (out == null && firstHeavy != null && firstHeavy.hasEyes()) {
            out = firstHeavy;
        }
        if (out == null && sample == null && stale != null && goodAge <= FAIL_BRIDGE) {
            // Short detector dropouts (profile, part of the face covered)
            // keep the mask on the last good pose.  FaceTracker's own hold
            // takes over after that.
            out = stale;
        }

        if (out != null && (sample != null || firstHeavy != null)) {
            synchronized (lock) {
                lastResult = out;
                lastGoodCall = call;
            }
        }

        if (!first) {
            scheduleHeavy(sample, rgba, buffer, srcW, srcH, outW, outH, timestamp,
                    call, forceHeavy || sample == null || a == null);
        }
        return out;
    }

    private Result anchored(FastSample fastSample, Anchor a) {
        float ratio = fastSample.dist / a.fastDist;
        if (ratio < 0.5f || ratio > 2.0f) {
            return null;
        }
        Result out = new Result();
        out.lx = a.heavyLx + (fastSample.lx - a.fastLx);
        out.ly = a.heavyLy + (fastSample.ly - a.fastLy);
        out.rx = a.heavyRx + (fastSample.rx - a.fastRx);
        out.ry = a.heavyRy + (fastSample.ry - a.fastRy);
        out.roll = a.heavyRoll + (fastSample.roll - a.fastRoll);
        out.hw = Float.isNaN(a.heavyHw) ? Float.NaN : a.heavyHw * ratio;
        out.yaw = a.yaw;
        out.pitch = a.pitch;
        out.bx = fastSample.bx;
        out.by = fastSample.by;
        out.bw = fastSample.bw;
        out.conf = fastSample.conf;
        return out;
    }

    private void scheduleHeavy(FastSample sample, int[] rgba, ByteBuffer buffer,
                               int srcW, int srcH, int outW, int outH, float timestamp,
                               long call, boolean urgent) {
        boolean warmup;
        boolean due;
        synchronized (lock) {
            if (closed || heavyBusy || jobReady) {
                return;
            }
            warmup = heavySubmitted < WARMUP_HEAVY;
            due = warmup || call % landmarkEvery == 0 || urgent;
            if (!due) {
                return;
            }
            if (sample == null && call - lastSubmitCall < 3 && !warmup) {
                return;
            }

            FastSample sampleCopy = sample;
            if (buffer != null) {
                int need = srcW * srcH * 4;
                buffer.rewind();
                if (buffer.remaining() < need) {
                    return;
                }
                ByteBuffer copy = ByteBuffer.allocateDirect(need);
                ByteBuffer slice = buffer.slice();
                slice.limit(need);
                copy.put(slice);
                copy.flip();
                jobBuffer = copy;
                jobPixels = null;
            } else if (rgba != null) {
                jobPixels = rgba.clone();
                jobBuffer = null;
            } else {
                return;
            }
            jobSrcW = srcW;
            jobSrcH = srcH;
            jobOutW = outW;
            jobOutH = outH;
            jobTimestamp = timestamp;
            jobSample = sampleCopy;
            jobReady = true;
            heavySubmitted++;
            lastSubmitCall = call;
            lock.notifyAll();
        }
    }

    private Result heavyCall(int[] rgba, ByteBuffer buffer, int srcW, int srcH,
                             int outW, int outH, float timestamp) {
        MpDetector detector = landmarks;
        if (detector == null) {
            // BlazeFace-only mode: there is no landmark model to fall back to.
            return null;
        }
        synchronized (heavyLock) {
            try {
                if (buffer != null) {
                    buffer.rewind();
                    return detector.detectBuffer(buffer, srcW, srcH, outW, outH, timestamp);
                }
                return detector.detect(rgba, srcW, srcH, timestamp);
            } catch (Throwable t) {
                Log.e(TAG, "landmark detection failed", t);
                return null;
            }
        }
    }

    private final class HeavyWorker implements Runnable {
        @Override
        public void run() {
            // The heavy model is a refresh, not a deadline task: keep it below
            // the camera/video pipeline so its CPU burst never stalls a frame.
            Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
            while (true) {
                ByteBuffer buffer;
                int[] pixels;
                int srcW;
                int srcH;
                int outW;
                int outH;
                float timestamp;
                FastSample sample;
                synchronized (lock) {
                    while (!jobReady && !closed) {
                        try {
                            lock.wait();
                        } catch (InterruptedException e) {
                            return;
                        }
                    }
                    if (closed) {
                        return;
                    }
                    buffer = jobBuffer;
                    pixels = jobPixels;
                    srcW = jobSrcW;
                    srcH = jobSrcH;
                    outW = jobOutW;
                    outH = jobOutH;
                    timestamp = jobTimestamp;
                    sample = jobSample;
                    jobBuffer = null;
                    jobPixels = null;
                    jobSample = null;
                    jobReady = false;
                    heavyBusy = true;
                }

                Result result = null;
                Throwable failure = null;
                try {
                    synchronized (heavyLock) {
                        if (buffer != null) {
                            result = landmarks.detectBuffer(
                                    buffer, srcW, srcH, outW, outH, timestamp);
                        } else {
                            result = landmarks.detect(pixels, srcW, srcH, timestamp);
                        }
                    }
                } catch (Throwable t) {
                    failure = t;
                }

                synchronized (lock) {
                    heavyBusy = false;
                    if (result != null && result.hasEyes() && sample != null && !closed
                            && Math.hypot(result.rx - result.lx, result.ry - result.ly) >= 4f) {
                        anchor = new Anchor(result, sample, outW, outH);
                    }
                    lock.notifyAll();
                }
                if (failure != null) {
                    Log.e(TAG, "heavy landmark refresh failed", failure);
                }
            }
        }
    }

    private void noteFastFailure(Throwable t) {
        fastFailures++;
        fastError = String.valueOf(t);
        if (fastFailures < FAST_FAIL_LIMIT) {
            Log.w(TAG, "BlazeFace frame failed (" + fastFailures + "/"
                    + FAST_FAIL_LIMIT + ")", t);
            return;
        }
        fastBroken = true;
        Log.e(TAG, "BlazeFace unavailable, using landmarks only", t);
    }

    private void ensureFast() throws Exception {
        if (fast != null || fastTried) {
            if (fast == null) {
                throw new IllegalStateException("fast detector is not available");
            }
            return;
        }
        fastTried = true;
        ClassLoader loader = MpFastBackend.class.getClassLoader();
        Thread.currentThread().setContextClassLoader(loader);

        modelBuffer = readModel(taskFile);

        Class<?> baseBuilderClass = Class.forName(
                "com.google.mediapipe.tasks.core.BaseOptions$Builder", true, loader);
        Class<?> baseClass = Class.forName(
                "com.google.mediapipe.tasks.core.BaseOptions", true, loader);
        Object baseBuilder = baseClass.getMethod("builder").invoke(null);
        baseBuilder = baseBuilderClass.getMethod("setModelAssetBuffer", ByteBuffer.class)
                .invoke(baseBuilder, modelBuffer);
        Object baseOptions = baseBuilderClass.getMethod("build").invoke(baseBuilder);

        Class<?> optionsClass = Class.forName(
                "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions",
                true, loader);
        Class<?> optionsBuilderClass = Class.forName(
                "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions$Builder",
                true, loader);
        Class<?> runningModeClass = Class.forName(
                "com.google.mediapipe.tasks.vision.core.RunningMode", true, loader);
        Object videoMode = runningModeClass.getField("VIDEO").get(null);
        Object optionsBuilder = optionsClass.getMethod("builder").invoke(null);
        optionsBuilder = optionsBuilderClass.getMethod("setBaseOptions", baseClass)
                .invoke(optionsBuilder, baseOptions);
        optionsBuilder = optionsBuilderClass.getMethod("setRunningMode", runningModeClass)
                .invoke(optionsBuilder, videoMode);
        optionsBuilder = optionsBuilderClass.getMethod("setMinDetectionConfidence", float.class)
                .invoke(optionsBuilder, 0.4f);
        optionsBuilder = optionsBuilderClass.getMethod("setMinSuppressionThreshold", float.class)
                .invoke(optionsBuilder, 0.3f);
        Object options = optionsBuilderClass.getMethod("build").invoke(optionsBuilder);

        Class<?> contextClass = Class.forName("android.content.Context", false, loader);
        Class<?> detectorClass = Class.forName(
                "com.google.mediapipe.tasks.vision.facedetector.FaceDetector", true, loader);
        fast = detectorClass.getMethod("createFromOptions", contextClass, optionsClass)
                .invoke(null, context, options);
        fastDetectVideo = detectorClass.getMethod("detectForVideo",
                Class.forName("com.google.mediapipe.framework.image.MPImage", true, loader),
                long.class);
        fastClose = detectorClass.getMethod("close");

        Class<?> imageBuilderClass = Class.forName(
                "com.google.mediapipe.framework.image.BitmapImageBuilder", true, loader);
        imageCtor = imageBuilderClass.getConstructor(Bitmap.class);
        imageBuild = imageBuilderClass.getMethod("build");

        Class<?> resultClass = Class.forName(
                "com.google.mediapipe.tasks.vision.facedetector.FaceDetectorResult", true, loader);
        Class<?> detectionClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.Detection", true, loader);
        Class<?> keypointClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.NormalizedKeypoint", true, loader);
        Class<?> categoryClass = Class.forName(
                "com.google.mediapipe.tasks.components.containers.Category", true, loader);
        detectionsM = resultClass.getMethod("detections");
        keypointsM = detectionClass.getMethod("keypoints");
        boundingBoxM = detectionClass.getMethod("boundingBox");
        categoriesM = detectionClass.getMethod("categories");
        scoreM = categoryClass.getMethod("score");
        kpXM = keypointClass.getMethod("x");
        kpYM = keypointClass.getMethod("y");
        Log.i(TAG, "BlazeFace stage ready");
    }

    private FastSample detectFast(int[] rgba, ByteBuffer buffer, int srcW, int srcH,
                                  int outW, int outH, float timestamp) throws Exception {
        if (fastBitmap == null || fastBitmap.getWidth() != srcW
                || fastBitmap.getHeight() != srcH) {
            fastBitmap = Bitmap.createBitmap(srcW, srcH, Bitmap.Config.ARGB_8888);
        }
        if (buffer != null) {
            buffer.rewind();
            fastBitmap.copyPixelsFromBuffer(buffer);
        } else {
            fastBitmap.setPixels(rgba, 0, srcW, 0, 0, srcW, srcH);
        }

        Object image = imageBuild.invoke(imageCtor.newInstance(fastBitmap));
        long ts = (long) (timestamp * 1000f);
        if (ts <= lastFastTs) {
            ts = lastFastTs + 1;
        }
        lastFastTs = ts;

        Object result = fastDetectVideo.invoke(fast, image, ts);
        List<?> detections = (List<?>) detectionsM.invoke(result);
        if (detections == null || detections.isEmpty()) {
            return null;
        }

        List<?> bestKeypoints = null;
        RectF bestBox = null;
        float bestScore = -1f;
        for (Object detection : detections) {
            float score = 1f;
            try {
                List<?> categories = (List<?>) categoriesM.invoke(detection);
                if (categories != null && !categories.isEmpty()) {
                    score = ((Number) scoreM.invoke(categories.get(0))).floatValue();
                }
            } catch (Throwable ignored) {
                // A missing score is not fatal: the first face is still usable.
            }
            Optional<?> keypointsOptional = (Optional<?>) keypointsM.invoke(detection);
            if (keypointsOptional == null || !keypointsOptional.isPresent()) {
                continue;
            }
            List<?> keypoints = (List<?>) keypointsOptional.get();
            if (keypoints == null || keypoints.size() < 2) {
                continue;
            }
            if (score > bestScore) {
                bestScore = score;
                bestKeypoints = keypoints;
                try {
                    bestBox = (RectF) boundingBoxM.invoke(detection);
                } catch (Throwable ignored) {
                    bestBox = null;
                }
            }
        }
        if (bestKeypoints == null) {
            return null;
        }

        // BlazeFace keypoints are normalized; the first two are the eyes.
        float lx = ((Number) kpXM.invoke(bestKeypoints.get(0))).floatValue() * outW;
        float ly = ((Number) kpYM.invoke(bestKeypoints.get(0))).floatValue() * outH;
        float rx = ((Number) kpXM.invoke(bestKeypoints.get(1))).floatValue() * outW;
        float ry = ((Number) kpYM.invoke(bestKeypoints.get(1))).floatValue() * outH;
        if (lx > rx) {
            float t = lx;
            lx = rx;
            rx = t;
            t = ly;
            ly = ry;
            ry = t;
        }
        float dx = rx - lx;
        float dy = ry - ly;
        float dist = (float) Math.hypot(dx, dy);
        if (dist < 4f) {
            return null;
        }

        FastSample sample = new FastSample();
        sample.lx = lx;
        sample.ly = ly;
        sample.rx = rx;
        sample.ry = ry;
        sample.roll = (float) Math.atan2(dy, dx);
        sample.dist = dist;
        sample.conf = bestScore < 0f ? 1f : bestScore;
        // BlazeFace keypoints are [right eye, left eye, nose, mouth, ears].
        // The nose offset from the eye midpoint is a cheap, stable yaw cue;
        // it is enough to turn the mask with the head in the fast mode.
        if (bestKeypoints.size() >= 3) {
            try {
                float nx = ((Number) kpXM.invoke(bestKeypoints.get(2))).floatValue() * outW;
                float mid = (lx + rx) * 0.5f;
                sample.yaw = (float) -Math.atan2(nx - mid, Math.max(1f, dist * 0.65f));
            } catch (Throwable ignored) {
                sample.yaw = 0f;
            }
        }
        if (bestBox != null && srcW > 0 && srcH > 0) {
            sample.bx = bestBox.centerX() * outW / srcW;
            sample.by = bestBox.centerY() * outH / srcH;
            sample.bw = bestBox.width() * outW / srcW;
        } else {
            sample.bx = lx;
            sample.by = ly;
            sample.bw = dist * 2.1f;
        }
        return sample;
    }

    /** Sets the preview heavy-model cadence; 0 restores the default. */
    static void setLiveLandmarkEvery(int every) {
        liveLandmarkEvery = every > 0 ? every : 0;
    }

    private static ByteBuffer readModel(File task) throws Exception {
        if (task == null || !task.isFile()) {
            throw new IllegalStateException("no face_landmarker.task");
        }
        ZipFile zip = new ZipFile(task);
        try {
            ZipEntry entry = zip.getEntry("face_detector.tflite");
            if (entry == null) {
                throw new IllegalStateException("task has no face_detector.tflite");
            }
            InputStream in = zip.getInputStream(entry);
            try {
                int size = (int) entry.getSize();
                ByteArrayOutputStream out = new ByteArrayOutputStream(size > 0 ? size : 8192);
                byte[] chunk = new byte[16384];
                int n;
                while ((n = in.read(chunk)) > 0) {
                    out.write(chunk, 0, n);
                }
                byte[] data = out.toByteArray();
                ByteBuffer direct = ByteBuffer.allocateDirect(data.length);
                direct.put(data);
                direct.rewind();
                return direct;
            } finally {
                in.close();
            }
        } finally {
            zip.close();
        }
    }

    @Override
    public boolean supportsDirectBuffer() {
        return true;
    }

    @Override
    public String name() {
        if (fastOnly) {
            return fastBroken ? "BlazeFace (fallback: " + fastError + ")" : "BlazeFace fast";
        }
        String base = landmarks.name();
        if (fastBroken) {
            return base + " (fast: " + fastError + ")";
        }
        return base + " fast";
    }

    @Override
    public void close() {
        synchronized (lock) {
            closed = true;
            jobBuffer = null;
            jobPixels = null;
            jobSample = null;
            jobReady = false;
            lock.notifyAll();
        }
        if (heavyThread != null) {
            try {
                heavyThread.join(1500);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }
        if (landmarks != null) {
            synchronized (heavyLock) {
                try {
                    landmarks.close();
                } catch (Throwable t) {
                    Log.e(TAG, "landmark close", t);
                }
            }
        }
        if (fast != null) {
            try {
                fastClose.invoke(fast);
            } catch (Throwable t) {
                Log.e(TAG, "fast close", t);
            }
            fast = null;
        }
        fastBitmap = null;
        modelBuffer = null;
    }

    private static final class FastSample {
        float lx;
        float ly;
        float rx;
        float ry;
        float roll;
        float dist;
        float bx;
        float by;
        float bw;
        float conf;
        float yaw;

        Result toResult() {
            Result out = new Result();
            out.lx = lx;
            out.ly = ly;
            out.rx = rx;
            out.ry = ry;
            out.roll = roll;
            out.hw = Float.NaN;
            out.bx = bx;
            out.by = by;
            out.bw = bw;
            out.conf = conf;
            out.yaw = yaw;
            return out;
        }
    }

    private static final class Anchor {
        final float heavyLx;
        final float heavyLy;
        final float heavyRx;
        final float heavyRy;
        final float heavyRoll;
        final float heavyHw;
        final float yaw;
        final float pitch;
        final float fastLx;
        final float fastLy;
        final float fastRx;
        final float fastRy;
        final float fastRoll;
        final float fastDist;
        final int outW;
        final int outH;

        Anchor(Result heavy, FastSample fast, int outW, int outH) {
            heavyLx = heavy.lx;
            heavyLy = heavy.ly;
            heavyRx = heavy.rx;
            heavyRy = heavy.ry;
            heavyRoll = heavy.roll;
            heavyHw = heavy.hw;
            yaw = heavy.yaw;
            pitch = heavy.pitch;
            fastLx = fast.lx;
            fastLy = fast.ly;
            fastRx = fast.rx;
            fastRy = fast.ry;
            fastRoll = fast.roll;
            fastDist = fast.dist;
            this.outW = outW;
            this.outH = outH;
        }
    }
}
