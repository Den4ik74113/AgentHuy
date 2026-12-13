package wq.facemask;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.hardware.Camera;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;
import android.view.TextureView;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Toast;

import java.util.List;

/**
 * Camera preview used by the plugin settings screen.
 *
 * <p>The settings page can show the selected mask on the real camera without
 * opening a chat.  This helper owns a small Camera1 session and passes the
 * TextureView to {@link LivePreview}, which runs the same engine and mask
 * settings as a round video.  It is intentionally separate from the encoder
 * overlay: nothing is recorded and no round-video state is touched.</p>
 */
public final class SettingsPreview {

    private static final String TAG = "facemask-settings-preview";

    private static Camera camera;
    private static TextureView texture;
    private static String config;
    private static String quality;
    private static boolean liveStarted;
    /**
     * Every start/stop bumps the token.  Surface callbacks from a closed
     * session are ignored instead of touching the current preview.
     */
    private static int session;
    /**
     * Camera1 release is deferred: it can wait for the camera service and used
     * to keep AlertDialog.dismiss() (and therefore the whole window) blocked.
     */
    private static Thread releaseThread;

    private SettingsPreview() {
    }

    /** Starts the front camera into {@code view}.  Must run on the UI thread. */
    public static synchronized String start(TextureView view, String cfg, String qualityString) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            return "preview must be started on the UI thread";
        }
        stopLocked();
        if (view == null) {
            return "camera view is not ready";
        }
        texture = view;
        config = cfg;
        quality = qualityString;
        final int token = ++session;
        if (view.isAvailable()) {
            String err = openLocked();
            if (err != null && err.length() > 0) {
                stopLocked();
            }
            return err;
        }
        view.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
            @Override
            public void onSurfaceTextureAvailable(SurfaceTexture surface, int width, int height) {
                String err;
                synchronized (SettingsPreview.class) {
                    // The dialog may have been closed and reopened while this
                    // surface was being created: only the live session may
                    // open a camera.
                    if (texture != view || session != token) {
                        return;
                    }
                    err = openLocked();
                }
                if (err != null && err.length() > 0) {
                    Diag.log("settings preview: " + err);
                    Toast.makeText(view.getContext(), err, Toast.LENGTH_LONG).show();
                }
            }

            @Override
            public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
            }

            @Override
            public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
                // AlertDialog.dismiss() runs its OnDismissListener before the
                // window is actually removed.  Keep this callback cheap: stop()
                // only flips state and hands the camera to a background thread.
                // A destroyed surface of an already closed dialog must not
                // tear down the preview that was opened afterwards.
                synchronized (SettingsPreview.class) {
                    if (texture == view && session == token) {
                        stopLocked();
                    }
                }
                return true;
            }

            @Override
            public void onSurfaceTextureUpdated(SurfaceTexture surface) {
            }
        });
        return "";
    }

    /**
     * Releases the preview without blocking the caller.  Safe to call from
     * AlertDialog.onDismiss() and from surface callbacks: the camera is
     * released on a daemon thread and LivePreview detaches asynchronously.
     */
    public static synchronized void stop() {
        stopLocked();
    }

    private static void stopLocked() {
        // Do not touch the TextureView listener here.  Removing it from
        // onDismiss (which AlertDialog runs before closing the window) and from
        // onSurfaceTextureDestroyed used to block the UI thread; the token
        // check above already makes callbacks from this session inert.
        session++;
        texture = null;
        config = null;
        quality = null;
        if (liveStarted) {
            liveStarted = false;
            try {
                LivePreview.stop();
            } catch (Throwable t) {
                Log.w(TAG, "live preview stop", t);
            }
        }
        releaseCameraAsync();
    }

    private static String openLocked() {
        TextureView view = texture;
        if (view == null || view.getSurfaceTexture() == null) {
            return "camera surface is not ready";
        }
        if (camera != null || liveStarted) {
            // The TextureView may announce availability while the initial
            // start already opened it.  A second Camera.open would leak or
            // fail, so keep the active session.
            return "";
        }
        waitForRelease();
        Camera opened = null;
        try {
            int id = findFrontCamera();
            if (id < 0) {
                return "front camera not found";
            }
            Camera.CameraInfo info = new Camera.CameraInfo();
            Camera.getCameraInfo(id, info);
            opened = Camera.open(id);
            Camera.Parameters params = opened.getParameters();
            Camera.Size best = chooseSize(params.getSupportedPreviewSizes());
            if (best != null) {
                params.setPreviewSize(best.width, best.height);
            }
            try {
                List<String> modes = params.getSupportedFocusModes();
                if (modes != null && modes.contains(Camera.Parameters.FOCUS_MODE_CONTINUOUS_VIDEO)) {
                    params.setFocusMode(Camera.Parameters.FOCUS_MODE_CONTINUOUS_VIDEO);
                }
            } catch (Throwable ignored) {
            }
            opened.setParameters(params);
            opened.setDisplayOrientation(displayOrientation(view.getContext(), info));
            opened.setPreviewTexture(view.getSurfaceTexture());
            opened.startPreview();
            camera = opened;

            ViewGroup parent = view.getParent() instanceof ViewGroup
                    ? (ViewGroup) view.getParent() : null;
            if (parent == null) {
                releaseCameraAsync();
                return "camera container is missing";
            }
            String err = LivePreview.start(view, parent, config, quality);
            if (err != null && err.length() > 0) {
                releaseCameraAsync();
                return err;
            }
            liveStarted = true;
            Diag.log("settings preview: camera " + id + " "
                    + (best != null ? best.width + "x" + best.height : "default"));
            return "";
        } catch (Throwable t) {
            if (opened != null) {
                releaseDetached(opened);
            }
            camera = null;
            Log.e(TAG, "open", t);
            return "camera: " + t;
        }
    }

    private static int findFrontCamera() {
        int count = Camera.getNumberOfCameras();
        Camera.CameraInfo info = new Camera.CameraInfo();
        for (int i = 0; i < count; i++) {
            Camera.getCameraInfo(i, info);
            if (info.facing == Camera.CameraInfo.CAMERA_FACING_FRONT) {
                return i;
            }
        }
        return count > 0 ? 0 : -1;
    }

    private static Camera.Size chooseSize(List<Camera.Size> sizes) {
        if (sizes == null || sizes.isEmpty()) {
            return null;
        }
        int target = 640 * 480;
        Camera.Size best = sizes.get(0);
        int bestDiff = Integer.MAX_VALUE;
        for (Camera.Size size : sizes) {
            if (size.width > 1280 || size.height > 1024) {
                continue;
            }
            int diff = Math.abs(size.width * size.height - target);
            if (diff < bestDiff) {
                bestDiff = diff;
                best = size;
            }
        }
        return best;
    }

    private static int displayOrientation(Context context, Camera.CameraInfo info) {
        int degrees = 0;
        try {
            WindowManager wm = (WindowManager) context.getSystemService(Context.WINDOW_SERVICE);
            int rotation = wm.getDefaultDisplay().getRotation();
            if (rotation == Surface.ROTATION_90) {
                degrees = 90;
            } else if (rotation == Surface.ROTATION_180) {
                degrees = 180;
            } else if (rotation == Surface.ROTATION_270) {
                degrees = 270;
            }
        } catch (Throwable ignored) {
        }
        if (info.facing == Camera.CameraInfo.CAMERA_FACING_FRONT) {
            int result = (info.orientation + degrees) % 360;
            return (360 - result) % 360;
        }
        return (info.orientation - degrees + 360) % 360;
    }

    /** Releases the active Camera1 session without blocking the UI thread. */
    private static void releaseCameraAsync() {
        Camera active = camera;
        camera = null;
        if (active == null) {
            return;
        }
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                releaseDetached(active);
            }
        }, "facemask-camera-release");
        thread.setDaemon(true);
        releaseThread = thread;
        thread.start();
    }

    /**
     * Camera1 release may wait for the camera service.  This must never run in
     * AlertDialog.onDismiss(): the dialog closes only after the listener
     * returns, so a blocked release looked like a frozen window.
     */
    private static void releaseDetached(final Camera active) {
        try {
            active.stopPreview();
        } catch (Throwable ignored) {
        }
        try {
            active.release();
        } catch (Throwable ignored) {
        }
    }

    /** Waits briefly for the previous camera before opening a new one. */
    private static void waitForRelease() {
        Thread thread = releaseThread;
        releaseThread = null;
        if (thread == null || thread == Thread.currentThread()) {
            return;
        }
        try {
            thread.join(1200);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}
