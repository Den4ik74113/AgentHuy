package wq.facemask;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.SurfaceTexture;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.view.TextureView;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;

import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * Live preview for round videos.  Samples Telegram's existing camera
 * TextureView (no second camera session), runs the normal mask engine with
 * the same settings as the final render and paints the processed frame over
 * the camera view.
 *
 * <p>The overlay is attached to the TextureView's real parent, so it always
 * covers exactly the same pixels as the camera texture.  Timestamps are real
 * elapsed seconds (the smoothing filter must not receive a constant time),
 * and the engine config is not altered here: preview and final video use the
 * same detector cadence, anti-aliasing and mask parameters.</p>
 */
public final class LivePreview implements Runnable {

    private static final String TAG = "facemask-preview";
    private static final int DEFAULT_SIZE = 192;
    private static final int DEFAULT_INTERVAL_MS = 50;
    private static final int MIN_SIZE = 160;
    private static final int MAX_SIZE = 384;
    private static final int MIN_INTERVAL_MS = 28;
    private static final int MAX_INTERVAL_MS = 100;

    private static LivePreview current;

    private final TextureView texture;
    private final ViewGroup parent;
    private final ImageView view;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ArrayBlockingQueue<Frame> queue = new ArrayBlockingQueue<Frame>(1);
    private final String config;
    private final int size;
    private final int intervalMs;
    private final Thread worker;
    private final Bitmap[] buffers = new Bitmap[2];

    private volatile MaskEngine engine;
    private volatile boolean running = true;
    private volatile boolean busy;
    private int bufferIndex;
    private boolean logged;
    private long processed;
    private long lastStatsMs;
    /** Last timestamp handed to the pose history (UI thread only). */
    private long lastFrameStamp;
    /** Smoothed camera-preview latency; -1 until a usable timestamp arrives. */
    private long latencyMs = -1;

    private LivePreview(TextureView textureView, ViewGroup fallback, String cfg,
                        int sampleSize, int sampleIntervalMs) {
        texture = textureView;
        config = cfg;
        size = sampleSize;
        intervalMs = sampleIntervalMs;
        MaskPose.configure(size, cfg);
        ViewGroup actual = null;
        if (textureView.getParent() instanceof ViewGroup) {
            actual = (ViewGroup) textureView.getParent();
        }
        parent = actual != null ? actual : fallback;
        buffers[0] = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        buffers[1] = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);

        view = new ImageView(parent.getContext());
        view.setScaleType(ImageView.ScaleType.FIT_XY);
        view.setClickable(false);
        view.setFocusable(false);
        view.setAdjustViewBounds(false);
        parent.addView(view, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        view.bringToFront();

        worker = new Thread(new Worker());
        worker.setName("facemask-preview");
        worker.setDaemon(true);
        worker.start();
    }

    /**
     * Returns an empty string on success, otherwise a short error description.
     *
     * <p>The quality string is "size,interval,heavy": the sample resolution,
     * the sampling interval in milliseconds and the heavy-landmark refresh
     * cadence.  All three are plain Strings so Chaquopy never has to pass a
     * primitive through a reflected call.</p>
     */
    public static synchronized String start(TextureView textureView, ViewGroup container,
                                            String cfg, String quality) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            return "preview must be started on the UI thread";
        }
        if (current != null && current.running && current.texture == textureView) {
            return "";
        }
        stopLocked();
        if (textureView == null || container == null) {
            return "camera texture is not ready";
        }
        int size = DEFAULT_SIZE;
        int interval = DEFAULT_INTERVAL_MS;
        int heavy = 0;
        try {
            if (quality != null) {
                String[] parts = quality.split(",");
                if (parts.length > 0) {
                    size = Integer.parseInt(parts[0].trim());
                }
                if (parts.length > 1) {
                    interval = Integer.parseInt(parts[1].trim());
                }
                if (parts.length > 2) {
                    heavy = Integer.parseInt(parts[2].trim());
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "bad preview quality '" + quality + "', using defaults", t);
            size = DEFAULT_SIZE;
            interval = DEFAULT_INTERVAL_MS;
            heavy = 0;
        }
        size = Math.max(MIN_SIZE, Math.min(MAX_SIZE, size));
        interval = Math.max(MIN_INTERVAL_MS, Math.min(MAX_INTERVAL_MS, interval));
        try {
            MpFastBackend.setLiveLandmarkEvery(heavy);
            LivePreview preview = new LivePreview(textureView, container, cfg, size, interval);
            current = preview;
            preview.ui.post(preview);
            return "";
        } catch (Throwable t) {
            Log.e(TAG, "start", t);
            return t.toString();
        }
    }

    public static synchronized void stop() {
        stopLocked();
    }

    private static void stopLocked() {
        LivePreview preview = current;
        current = null;
        if (preview != null) {
            preview.shutdown();
        }
    }

    private void shutdown() {
        running = false;
        MaskPose.clear();
        ui.removeCallbacks(this);
        queue.clear();
        worker.interrupt();
        if (Looper.myLooper() == Looper.getMainLooper()) {
            detach();
        } else {
            ui.post(new Runnable() {
                @Override
                public void run() {
                    detach();
                }
            });
        }
    }

    private void detach() {
        view.setImageBitmap(null);
        parent.removeView(view);
    }

    @Override
    public void run() {
        if (!running) {
            return;
        }
        if (!texture.isAttachedToWindow() || !texture.isAvailable()) {
            stopLocked();
            return;
        }
        if (!logged) {
            logged = true;
            String line = "preview: parent=" + parent.getClass().getName()
                    + " parentSize=" + parent.getWidth() + "x" + parent.getHeight()
                    + " textureSize=" + texture.getWidth() + "x" + texture.getHeight()
                    + " sample=" + size + " interval=" + intervalMs + "ms";
            Log.i(TAG, line);
            Diag.log(line);
        }
        if (!busy && engine != null) {
            Bitmap target = buffers[bufferIndex];
            bufferIndex ^= 1;
            boolean ok = false;
            // The camera preview surface runs one or two frames behind the
            // encoder.  The pose must be stamped with the time the captured
            // image was produced, otherwise the encoder overlay predicts
            // from a timestamp that is already too new and the mask trails
            // the face.  getTimestamp() is in System.nanoTime() timebase on
            // conforming cameras; implausible values fall back to wall time.
            long nowMs = SystemClock.uptimeMillis();
            long frameMs = frameStamp(nowMs);
            try {
                if (Build.VERSION.SDK_INT >= 24) {
                    ok = texture.getBitmap(target) != null;
                } else {
                    Bitmap full = texture.getBitmap();
                    if (full != null) {
                        Canvas canvas = new Canvas(target);
                        canvas.drawBitmap(full, null, new Rect(0, 0, size, size),
                                filterPaint());
                        full.recycle();
                        ok = true;
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "sample", t);
            }
            if (ok) {
                if (queue.offer(new Frame(target, frameMs, nowMs))) {
                    busy = true;
                }
            }
        }
        ui.postDelayed(this, intervalMs);
    }

    private static Paint filterPaint() {
        Paint paint = new Paint();
        paint.setFilterBitmap(true);
        paint.setDither(true);
        return paint;
    }

    /**
     * Estimated timestamp of the frame that {@link TextureView#getBitmap} is
     * about to copy.
     *
     * <p>The camera SurfaceTexture timestamp shares the
     * {@code System.nanoTime()} clock on conforming devices.  The offset
     * between that frame time and uptime is the preview pipeline latency; it
     * is smoothed so pose timestamps stay monotonic even if one frame has a
     * bad timestamp.  When the producer uses an unknown timebase the offset
     * stays at zero and the old behaviour (pose stamped at sample time) is
     * kept.</p>
     */
    private long frameStamp(long nowMs) {
        try {
            SurfaceTexture surface = texture.getSurfaceTexture();
            if (surface != null) {
                long ns = surface.getTimestamp();
                if (ns > 0) {
                    long ms = ns / 1000000L;
                    long age = nowMs - ms;
                    if (age >= 0 && age <= 400) {
                        if (latencyMs < 0) {
                            latencyMs = age;
                        } else {
                            latencyMs += (age - latencyMs) / 8;
                        }
                        if (latencyMs < 0) {
                            latencyMs = 0;
                        } else if (latencyMs > 300) {
                            latencyMs = 300;
                        }
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "timestamp", t);
        }
        long stamp = latencyMs > 0 ? nowMs - latencyMs : nowMs;
        if (stamp <= lastFrameStamp) {
            stamp = lastFrameStamp + 1;
        }
        lastFrameStamp = stamp;
        return stamp;
    }

    private static final class Frame {
        final Bitmap bitmap;
        /** Estimated camera frame time, used for encoder pose prediction. */
        final long stampMs;
        /** Actual sample time, used for the engine's smoothing clock. */
        final long sampleMs;

        Frame(Bitmap bitmap, long stampMs, long sampleMs) {
            this.bitmap = bitmap;
            this.stampMs = stampMs;
            this.sampleMs = sampleMs;
        }
    }

    private final class Worker implements Runnable {
        @Override
        public void run() {
            Process.setThreadPriority(Process.THREAD_PRIORITY_DISPLAY);
            MaskEngine local = null;
            int[] pixels = new int[size * size];
            long startMs = SystemClock.uptimeMillis();
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                cfg.detector = "mediapipe_hybrid_live";
                local = new MaskEngine(cfg);
                if (local.lastError != null && !local.lastError.isEmpty()) {
                    throw new IllegalStateException(local.lastError);
                }
                engine = local;
                while (running) {
                    Frame item;
                    try {
                        item = queue.poll(200, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException e) {
                        break;
                    }
                    if (item == null) {
                        continue;
                    }
                    if (!running) {
                        break;
                    }
                    Bitmap frame = item.bitmap;
                    long began = SystemClock.uptimeMillis();
                    try {
                        frame.getPixels(pixels, 0, size, 0, 0, size, size);
                        // The engine needs monotonically increasing real
                        // elapsed time; the predicted camera time is only
                        // for the encoder overlay.
                        float timestamp = (item.sampleMs - startMs) / 1000f;
                        FaceTracker.Pose pose = local.process(pixels, size, size, timestamp);
                        frame.setPixels(pixels, 0, size, 0, 0, size, size);
                        if (pose != null) {
                            MaskPose.publish(pose.cx, pose.cy, pose.hw,
                                    pose.roll, pose.yaw, pose.pitch,
                                    pose.fade, item.stampMs);
                        } else {
                            MaskPose.clear();
                        }
                        // The display post can wait behind other UI work.  Do
                        // not let that stall camera sampling: the worker is
                        // free as soon as the processed bitmap is handed off.
                        busy = false;
                        ui.post(new Show(frame));
                        processed++;
                        long now = SystemClock.uptimeMillis();
                        if (now - lastStatsMs >= 2000) {
                            lastStatsMs = now;
                            String line = "preview: poses=" + processed
                                    + " process=" + (now - began) + "ms"
                                    + " age=" + (now - item.stampMs) + "ms";
                            Log.i(TAG, line);
                            Diag.log(line);
                        }
                    } catch (Throwable t) {
                        busy = false;
                        Log.e(TAG, "process", t);
                        Diag.log("preview: process " + t);
                        ui.post(new Show(null));
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "init", t);
                running = false;
                ui.post(new Show(null));
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        detach();
                    }
                });
            } finally {
                engine = null;
                if (local != null) {
                    try {
                        local.close();
                    } catch (Throwable t) {
                        Log.e(TAG, "close", t);
                    }
                }
                final Bitmap[] frames = buffers;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        for (Bitmap bitmap : frames) {
                            if (bitmap != null && !bitmap.isRecycled()) {
                                bitmap.recycle();
                            }
                        }
                    }
                });
            }
        }
    }

    private final class Show implements Runnable {
        private final Bitmap frame;

        Show(Bitmap bitmap) {
            frame = bitmap;
        }

        @Override
        public void run() {
            if (!running || frame == null || frame.isRecycled()) {
                return;
            }
            view.setImageBitmap(frame);
        }
    }
}
