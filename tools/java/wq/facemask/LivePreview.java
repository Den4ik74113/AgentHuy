package wq.facemask;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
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
    private static final int SIZE = 192;
    private static final int INTERVAL_MS = 66;

    private static LivePreview current;

    private final TextureView texture;
    private final ViewGroup parent;
    private final ImageView view;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ArrayBlockingQueue<Bitmap> queue = new ArrayBlockingQueue<Bitmap>(1);
    private final String config;
    private final Thread worker;
    private final Bitmap[] buffers = new Bitmap[2];

    private volatile MaskEngine engine;
    private volatile boolean running = true;
    private volatile boolean busy;
    private int bufferIndex;
    private boolean logged;

    private LivePreview(TextureView textureView, ViewGroup fallback, String cfg) {
        texture = textureView;
        config = cfg;
        ViewGroup actual = null;
        if (textureView.getParent() instanceof ViewGroup) {
            actual = (ViewGroup) textureView.getParent();
        }
        parent = actual != null ? actual : fallback;
        buffers[0] = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);
        buffers[1] = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);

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

    /** Returns an empty string on success, otherwise a short error description. */
    public static synchronized String start(TextureView textureView, ViewGroup container, String cfg) {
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
        try {
            LivePreview preview = new LivePreview(textureView, container, cfg);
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
            Log.i(TAG, "overlay parent=" + parent.getClass().getName()
                    + " parentSize=" + parent.getWidth() + "x" + parent.getHeight()
                    + " textureSize=" + texture.getWidth() + "x" + texture.getHeight()
                    + " sample=" + SIZE);
        }
        if (!busy && engine != null) {
            Bitmap target = buffers[bufferIndex];
            bufferIndex ^= 1;
            boolean ok = false;
            try {
                if (Build.VERSION.SDK_INT >= 24) {
                    ok = texture.getBitmap(target) != null;
                } else {
                    Bitmap full = texture.getBitmap();
                    if (full != null) {
                        Canvas canvas = new Canvas(target);
                        canvas.drawBitmap(full, null, new Rect(0, 0, SIZE, SIZE),
                                filterPaint());
                        full.recycle();
                        ok = true;
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "sample", t);
            }
            if (ok) {
                if (queue.offer(target)) {
                    busy = true;
                }
            }
        }
        ui.postDelayed(this, INTERVAL_MS);
    }

    private static Paint filterPaint() {
        Paint paint = new Paint();
        paint.setFilterBitmap(true);
        paint.setDither(true);
        return paint;
    }

    private final class Worker implements Runnable {
        @Override
        public void run() {
            Process.setThreadPriority(Process.THREAD_PRIORITY_DISPLAY);
            MaskEngine local = null;
            int[] pixels = new int[SIZE * SIZE];
            long startMs = SystemClock.uptimeMillis();
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                cfg.detector = "mediapipe_cpu_live";
                local = new MaskEngine(cfg);
                if (local.lastError != null && !local.lastError.isEmpty()) {
                    throw new IllegalStateException(local.lastError);
                }
                engine = local;
                while (running) {
                    Bitmap frame;
                    try {
                        frame = queue.poll(200, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException e) {
                        break;
                    }
                    if (frame == null) {
                        continue;
                    }
                    if (!running) {
                        break;
                    }
                    try {
                        frame.getPixels(pixels, 0, SIZE, 0, 0, SIZE, SIZE);
                        float timestamp = (SystemClock.uptimeMillis() - startMs) / 1000f;
                        local.process(pixels, SIZE, SIZE, timestamp);
                        frame.setPixels(pixels, 0, SIZE, 0, 0, SIZE, SIZE);
                        ui.post(new Show(frame));
                    } catch (Throwable t) {
                        Log.e(TAG, "process", t);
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
            busy = false;
            if (!running || frame == null || frame.isRecycled()) {
                return;
            }
            view.setImageBitmap(frame);
        }
    }
}
