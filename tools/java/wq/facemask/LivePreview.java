package wq.facemask;

import android.graphics.Bitmap;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.util.Log;
import android.view.TextureView;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;

import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * Small live preview for round videos.  It samples Telegram's existing camera
 * TextureView (no second camera session), runs the normal mask engine on a
 * background thread and paints the processed frame into a round-clipped
 * ImageView inside the camera container.
 */
public final class LivePreview implements Runnable {

    private static final String TAG = "facemask-preview";
    private static final int SIZE = 224;
    private static final int INTERVAL_MS = 120;

    private static LivePreview current;

    private final TextureView texture;
    private final ViewGroup parent;
    private final ImageView view;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ArrayBlockingQueue<Bitmap> queue = new ArrayBlockingQueue<Bitmap>(1);
    private final String config;
    private final Thread worker;

    private volatile MaskEngine engine;
    private volatile boolean running = true;
    private volatile boolean busy;

    private LivePreview(TextureView textureView, ViewGroup container, String cfg) {
        texture = textureView;
        parent = container;
        config = cfg;
        view = new ImageView(container.getContext());
        view.setScaleType(ImageView.ScaleType.FIT_XY);
        view.setClickable(false);
        view.setFocusable(false);
        view.setAdjustViewBounds(false);
        parent.addView(view, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        worker = new Thread(new Worker());
        worker.setName("facemask-preview");
        worker.setDaemon(true);
        worker.start();
    }

    /** Returns an empty string on success, otherwise a short error description. */
    public static synchronized String start(TextureView textureView, ViewGroup container, String cfg) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            return "предпросмотр нужно запускать из UI-потока";
        }
        if (current != null && current.running && current.parent == container) {
            return "";
        }
        stopLocked();
        if (textureView == null || container == null) {
            return "камера ещё не готова";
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
            parent.removeView(view);
        } else {
            ui.post(new Detach());
        }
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
        if (!busy && engine != null) {
            try {
                Bitmap frame;
                if (Build.VERSION.SDK_INT >= 24) {
                    frame = texture.getBitmap(SIZE, SIZE);
                } else {
                    Bitmap full = texture.getBitmap();
                    if (full == null) {
                        frame = null;
                    } else {
                        frame = Bitmap.createScaledBitmap(full, SIZE, SIZE, true);
                        if (frame != full) {
                            full.recycle();
                        }
                    }
                }
                if (frame != null) {
                    boolean empty = frame.getPixel(0, 0) == 0;
                    if (empty || !queue.offer(frame)) {
                        frame.recycle();
                    } else {
                        busy = true;
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "frame", t);
            }
        }
        ui.postDelayed(this, INTERVAL_MS);
    }

    private final class Worker implements Runnable {
        @Override
        public void run() {
            Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
            MaskEngine local = null;
            try {
                Entry.ensureLoader();
                Config cfg = Config.parse(config);
                cfg.detector = "mediapipe_cpu_live";
                cfg.cascadeEvery = 2;
                cfg.aa = 1;
                local = new MaskEngine(cfg);
                if (local.lastError != null && !local.lastError.isEmpty()) {
                    throw new IllegalStateException(local.lastError);
                }
                engine = local;
                int[] pixels = new int[SIZE * SIZE];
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
                        local.process(pixels, SIZE, SIZE, 1.0f);
                        frame.setPixels(pixels, 0, SIZE, 0, 0, SIZE, SIZE);
                        ui.post(new Show(frame));
                    } catch (Throwable t) {
                        Log.e(TAG, "process", t);
                        ui.post(new Show(null));
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "init", t);
                ui.post(new Show(null));
            } finally {
                engine = null;
                if (local != null) {
                    try {
                        local.close();
                    } catch (Throwable t) {
                        Log.e(TAG, "close", t);
                    }
                }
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
            if (!running || frame == null) {
                return;
            }
            view.setImageBitmap(frame);
        }
    }

    private final class Detach implements Runnable {
        @Override
        public void run() {
            parent.removeView(view);
        }
    }
}
