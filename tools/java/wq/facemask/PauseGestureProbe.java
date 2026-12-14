package wq.facemask;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ImageFormat;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.hardware.Camera;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Display;
import android.view.WindowManager;

import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Tiny Camera1 probe that keeps gesture recognition alive while a round video
 * is paused.
 *
 * <p>Camera2's {@code RoundVideoSession.pauseRecording()} releases the
 * recording camera and attaches ExoPlayer to the same TextureView, so the
 * normal {@link LivePreview} cannot sample frames any more.  This helper opens
 * its own low-resolution Camera1 session, runs the same
 * {@link GestureTracker}, and publishes the result through
 * {@link TrackSignals}.  The Python scenario engine keeps polling and can
 * therefore resume the recording with a gesture.</p>
 *
 * <p>The probe must never block the UI or fight the recording camera: opening
 * is retried on a background thread while the pause transition finishes, and
 * {@link #stop(long)} waits for the camera to be released before the host
 * reopens its own session.  Error strings are returned by {@link #start}
 * only for immediate validation; asynchronous open failures are published to
 * {@link TrackSignals#setGestureError(String)}.</p>
 */
public final class PauseGestureProbe {

    private static final String TAG = "facemask-pause-probe";

    private static final Object LOCK = new Object();
    private static Session session;

    private PauseGestureProbe() {
    }

    /**
     * Starts the probe.  Returns an empty string on success or a short reason
     * when the arguments are unusable.  Starting twice is a no-op.
     */
    public static String start(Context context, String modelPath, String facing,
                               String quality) {
        if (context == null) {
            return "context is null";
        }
        if (modelPath == null || modelPath.length() == 0) {
            return "gesture model is not configured";
        }
        synchronized (LOCK) {
            if (session != null) {
                return "";
            }
            Session next = new Session(context.getApplicationContext(), modelPath,
                    facing, quality);
            session = next;
            next.begin();
            return "";
        }
    }

    /**
     * Stops the probe.  {@code waitMs > 0} waits for the camera release so the
     * caller can safely reopen the recording camera afterwards.  Safe to call
     * from any thread and more than once.
     */
    public static void stop(long waitMs) {
        Session current;
        synchronized (LOCK) {
            current = session;
            session = null;
        }
        if (current != null) {
            current.stop(waitMs);
        }
    }

    public static boolean isRunning() {
        synchronized (LOCK) {
            return session != null;
        }
    }

    private static final class Session implements Runnable, Camera.PreviewCallback {
        private final Context context;
        private final String modelPath;
        private final String facing;
        private final int requestedWidth;

        private HandlerThread thread;
        private Handler handler;
        private CountDownLatch done;
        private volatile boolean running = true;

        private Camera camera;
        private SurfaceTexture dummySurface;
        private GestureTracker tracker;
        private int width;
        private int height;
        private int side;
        private int rotation;
        private int[] pixels;
        private Bitmap bitmap;
        /** Camera1 NV21 frames are sensor-oriented; the model needs upright. */
        private Bitmap orientedBitmap;
        private Canvas orientedCanvas;
        private Matrix orientation;
        private byte[] bufferA;
        private byte[] bufferB;
        private long nextGestureAt;
        private long openDeadline;
        private long nextOpenAt;
        private boolean deadlineSet;
        private boolean loggedError;

        Session(Context context, String modelPath, String facing, String quality) {
            this.context = context;
            this.modelPath = modelPath;
            this.facing = facing == null ? "" : facing;
            int requested = 320;
            try {
                if (quality != null) {
                    String[] parts = quality.split(",");
                    if (parts.length > 0) {
                        requested = Integer.parseInt(parts[0].trim());
                    }
                }
            } catch (Throwable ignored) {
            }
            if (requested < 160) {
                requested = 160;
            } else if (requested > 640) {
                requested = 640;
            }
            requestedWidth = requested;
        }

        void begin() {
            thread = new HandlerThread("facemask-pause-probe");
            thread.start();
            handler = new Handler(thread.getLooper());
            handler.post(this);
        }

        void stop(long waitMs) {
            running = false;
            Handler h = handler;
            if (h == null) {
                closeNow();
                return;
            }
            if (Looper.myLooper() == h.getLooper()) {
                h.removeCallbacks(this);
                closeNow();
                return;
            }
            CountDownLatch latch = new CountDownLatch(1);
            done = latch;
            h.removeCallbacks(this);
            h.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        closeNow();
                    } finally {
                        CountDownLatch local = done;
                        if (local != null) {
                            local.countDown();
                        }
                    }
                }
            });
            if (waitMs > 0) {
                try {
                    latch.await(waitMs, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            }
        }

        @Override
        public void run() {
            if (!running) {
                closeNow();
                return;
            }
            long now = SystemClock.uptimeMillis();
            if (!deadlineSet) {
                deadlineSet = true;
                openDeadline = now + 4000L;
            }
            if (camera == null && now >= nextOpenAt) {
                nextOpenAt = now + 200L;
                try {
                    openCamera();
                } catch (Throwable t) {
                    logError("open " + t);
                    closeCamera();
                }
            }
            if (!running) {
                closeNow();
                return;
            }
            if (camera == null) {
                // The pause transition can take a few hundred milliseconds:
                // RoundVideoSession closes Camera2 and only then releases the
                // device.  Retry until openDeadline, then give up quietly.
                if (SystemClock.uptimeMillis() < openDeadline) {
                    if (handler != null) {
                        handler.postDelayed(this, 150L);
                    }
                } else {
                    running = false;
                    closeNow();
                }
            }
        }

        private void openCamera() {
            if (!running) {
                return;
            }
            int id = findCameraId();
            if (id < 0) {
                logError("no camera");
                running = false;
                return;
            }
            if (tracker == null) {
                try {
                    tracker = new GestureTracker(context, modelPath);
                } catch (Throwable t) {
                    logError("model " + t);
                    running = false;
                    return;
                }
            }
            Camera opened = null;
            try {
                opened = Camera.open(id);
                if (opened == null) {
                    throw new IllegalStateException("Camera.open returned null");
                }
                Camera.Parameters params = opened.getParameters();
                Camera.Size chosen = chooseSize(params.getSupportedPreviewSizes());
                if (chosen == null) {
                    throw new IllegalStateException("no preview size");
                }
                width = chosen.width;
                height = chosen.height;
                side = Math.min(width, height);
                params.setPreviewSize(width, height);
                params.setPreviewFormat(ImageFormat.NV21);
                try {
                    List<String> modes = params.getSupportedFocusModes();
                    if (modes != null && modes.contains(Camera.Parameters.FOCUS_MODE_CONTINUOUS_VIDEO)) {
                        params.setFocusMode(Camera.Parameters.FOCUS_MODE_CONTINUOUS_VIDEO);
                    }
                } catch (Throwable ignored) {
                }
                opened.setParameters(params);
                int frameBytes = width * height * ImageFormat.getBitsPerPixel(ImageFormat.NV21) / 8;
                bufferA = new byte[frameBytes];
                bufferB = new byte[frameBytes];
                opened.addCallbackBuffer(bufferA);
                opened.addCallbackBuffer(bufferB);
                dummySurface = new SurfaceTexture(0);
                opened.setPreviewTexture(dummySurface);
                pixels = new int[side * side];
                bitmap = Bitmap.createBitmap(side, side, Bitmap.Config.ARGB_8888);
                int angle = sensorRotation(id);
                rotation = angle;
                if (angle != 0) {
                    orientedBitmap = Bitmap.createBitmap(side, side,
                            Bitmap.Config.ARGB_8888);
                    orientedCanvas = new Canvas(orientedBitmap);
                    orientation = new Matrix();
                    orientation.setRotate((float) angle, side / 2f, side / 2f);
                }
                opened.setPreviewCallbackWithBuffer(this);
                if (!running) {
                    opened.release();
                    opened = null;
                    return;
                }
                opened.startPreview();
                camera = opened;
                opened = null;
                Diag.log("pause probe: " + width + "x" + height + " " + facing);
            } catch (Throwable t) {
                logError("camera " + t);
                if (opened != null) {
                    try {
                        opened.release();
                    } catch (Throwable ignored) {
                    }
                }
                closeCamera();
                // Keep running for the retry window: Camera2 may still be
                // releasing the device after pauseRecording().
            }
        }

        private int findCameraId() {
            int count;
            try {
                count = Camera.getNumberOfCameras();
            } catch (Throwable t) {
                return -1;
            }
            if (count <= 0) {
                return -1;
            }
            int want = "front".equalsIgnoreCase(facing)
                    ? Camera.CameraInfo.CAMERA_FACING_FRONT
                    : Camera.CameraInfo.CAMERA_FACING_BACK;
            Camera.CameraInfo info = new Camera.CameraInfo();
            for (int i = 0; i < count; i++) {
                try {
                    Camera.getCameraInfo(i, info);
                } catch (Throwable ignored) {
                    continue;
                }
                if (info.facing == want) {
                    return i;
                }
            }
            return 0;
        }

        /**
         * Clockwise angle that makes the raw Camera1 frame upright on the
         * current display.  The callback is not affected by
         * {@code setDisplayOrientation()}, so the bitmap is rotated here.
         */
        private int sensorRotation(int id) {
            int degrees = 0;
            try {
                WindowManager wm = (WindowManager) context.getSystemService(
                        Context.WINDOW_SERVICE);
                Display display = wm == null ? null : wm.getDefaultDisplay();
                if (display != null) {
                    switch (display.getRotation()) {
                        case 1:
                            degrees = 90;
                            break;
                        case 2:
                            degrees = 180;
                            break;
                        case 3:
                            degrees = 270;
                            break;
                        default:
                            degrees = 0;
                            break;
                    }
                }
            } catch (Throwable ignored) {
            }
            try {
                Camera.CameraInfo info = new Camera.CameraInfo();
                Camera.getCameraInfo(id, info);
                int angle = (info.orientation - degrees + 360) % 360;
                // Portrait front cameras report 270; rotating by it keeps the
                // hand upright.  The mirror is irrelevant for gesture shape.
                return angle;
            } catch (Throwable t) {
                return 0;
            }
        }

        private Camera.Size chooseSize(List<Camera.Size> sizes) {
            if (sizes == null || sizes.isEmpty()) {
                return null;
            }
            Camera.Size best = null;
            long bestScore = Long.MAX_VALUE;
            for (Camera.Size size : sizes) {
                if (size == null || size.width <= 0 || size.height <= 0) {
                    continue;
                }
                // Prefer 4:3 near the requested width.  The probe only feeds
                // the gesture model, so a bigger frame is pure CPU cost.
                long widthPenalty = Math.abs(size.width - requestedWidth);
                long aspectPenalty = Math.abs(size.width * 3L - size.height * 4L) / 4L;
                long score = widthPenalty * 4L + aspectPenalty * 8L;
                if (score < bestScore) {
                    best = size;
                    bestScore = score;
                }
            }
            return best;
        }

        @Override
        public void onPreviewFrame(byte[] data, Camera source) {
            if (!running || data == null) {
                return;
            }
            try {
                source.addCallbackBuffer(data);
            } catch (Throwable ignored) {
            }
            long now = SystemClock.uptimeMillis();
            if (now < nextGestureAt) {
                return;
            }
            nextGestureAt = now + GestureTracker.GESTURE_INTERVAL_MS;
            try {
                if (tracker != null && bitmap != null && pixels != null) {
                    nv21ToBitmap(data);
                    Bitmap input = bitmap;
                    if (rotation != 0 && orientedBitmap != null) {
                        orientedCanvas.drawBitmap(bitmap, orientation, null);
                        input = orientedBitmap;
                    }
                    tracker.detect(input, now);
                }
            } catch (Throwable t) {
                logError("frame " + t);
            }
        }

        /** Converts the central square of an NV21 frame into the reused bitmap. */
        private void nv21ToBitmap(byte[] data) {
            int left = (width - side) / 2;
            int top = (height - side) / 2;
            int uvBase = width * height;
            for (int y = 0; y < side; y++) {
                int srcY = top + y;
                int row = srcY * width + left;
                int uvRow = uvBase + (srcY >> 1) * width;
                int out = y * side;
                for (int x = 0; x < side; x++) {
                    int yy = data[row + x] & 0xFF;
                    // Pair U/V by the actual source column; left may be odd.
                    int uv = uvRow + ((left + x) & ~1);
                    int v = data[uv] & 0xFF;
                    int u = data[uv + 1] & 0xFF;
                    int r = yy + (int) (1.402f * (v - 128));
                    int g = yy - (int) (0.344136f * (u - 128)
                            + 0.714136f * (v - 128));
                    int b = yy + (int) (1.772f * (u - 128));
                    if (r < 0) {
                        r = 0;
                    } else if (r > 255) {
                        r = 255;
                    }
                    if (g < 0) {
                        g = 0;
                    } else if (g > 255) {
                        g = 255;
                    }
                    if (b < 0) {
                        b = 0;
                    } else if (b > 255) {
                        b = 255;
                    }
                    pixels[out + x] = 0xFF000000 | (r << 16) | (g << 8) | b;
                }
            }
            bitmap.setPixels(pixels, 0, side, 0, 0, side, side);
        }

        private synchronized void closeNow() {
            closeCamera();
            if (tracker != null) {
                try {
                    tracker.close();
                } catch (Throwable ignored) {
                }
                tracker = null;
            }
            if (bitmap != null) {
                bitmap.recycle();
                bitmap = null;
            }
            if (orientedBitmap != null) {
                orientedBitmap.recycle();
                orientedBitmap = null;
            }
            orientedCanvas = null;
            orientation = null;
            rotation = 0;
            pixels = null;
            bufferA = null;
            bufferB = null;
            HandlerThread local = thread;
            thread = null;
            handler = null;
            if (local != null) {
                try {
                    local.quit();
                } catch (Throwable ignored) {
                }
            }
            TrackSignals.clearGesture();
            TrackSignals.clearHand();
        }

        private void closeCamera() {
            Camera local = camera;
            camera = null;
            if (local != null) {
                try {
                    local.stopPreview();
                } catch (Throwable ignored) {
                }
                try {
                    local.setPreviewCallbackWithBuffer(null);
                } catch (Throwable ignored) {
                }
                try {
                    local.release();
                } catch (Throwable ignored) {
                }
            }
            SurfaceTexture surface = dummySurface;
            dummySurface = null;
            if (surface != null) {
                try {
                    surface.release();
                } catch (Throwable ignored) {
                }
            }
        }

        private void logError(String message) {
            if (loggedError) {
                return;
            }
            loggedError = true;
            Log.w(TAG, message);
            Diag.log("pause probe: " + message);
            TrackSignals.setGestureError("pause probe: " + message);
        }
    }
}
