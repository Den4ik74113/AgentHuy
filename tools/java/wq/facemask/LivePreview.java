package wq.facemask;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.TextureView;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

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
    /**
     * The preview resolution feeds the mask pose and the landmarker sample.
     * The video mask itself is rendered by post-processing, so the preview is
     * only a viewfinder: 256 px at 25 fps is a good default and users can pick
     * 384 in the settings for a sharper live mask.
     */
    private static final int DEFAULT_SIZE = 256;
    private static final int DEFAULT_INTERVAL_MS = 40;
    private static final int MIN_SIZE = 160;
    private static final int MAX_SIZE = 384;
    private static final int MIN_INTERVAL_MS = 28;
    private static final int MAX_INTERVAL_MS = 100;
    /**
     * A camera switch briefly detaches/destroys the TextureView surface while
     * Telegram reopens the camera.  Stopping the preview on the first such
     * frame permanently killed the pose source, so the live mask stayed
     * hidden after switching back to an allowed camera.  Keep retrying for
     * this long; only a really closed window stops the preview.
     */
    private static final long SURFACE_GRACE_MS = 6000;
    /**
     * Smooth camera switching.  The live layer stays hidden from the switch
     * hook until the old/static frame is gone and the new camera has delivered
     * fresh settled frames; Camera2's recorder also plays a ~0.9 s synthetic
     * blur/crossfade transition that must not be covered by a stale mask frame.
     */
    private static final long SWITCH_SETTLE_MS = 260;
    private static final long SWITCH_CAMERA2_HIDE_MS = 900;
    private static final long SWITCH_FAST_HIDE_MS = 280;
    private static final long SWITCH_NO_TIMESTAMP_MS = 500;
    private static final long SWITCH_MAX_HIDE_MS = 2500;
    /** Re-sample a repeated SurfaceTexture timestamp only after this long. */
    private static final long STALE_FRAME_MAX_MS = 400;

    private static volatile LivePreview current;
    /**
     * The camera currently shown by Telegram may be disabled in the plugin
     * settings.  The helper keeps sampling the camera but must not paint a
     * mask in that case; the gate is updated from switchCamera/setFrontface.
     */
    private static volatile boolean cameraAllowed = true;

    private final TextureView texture;
    private final ViewGroup parent;
    private final ImageView view;
    private final TextView hud;
    private final android.view.View flash;
    private final FruitNinjaView fruitNinja;
    private volatile boolean fruitNinjaEnabled;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ArrayBlockingQueue<Frame> queue = new ArrayBlockingQueue<Frame>(1);
    /** Live mask config; can be replaced while the camera keeps running. */
    private volatile String config;
    private volatile int configVersion;
    /** Serializes config/configVersion updates and the worker's snapshots. */
    private final Object configLock = new Object();
    /** True while the newest config was rejected by the engine (guarded by configLock). */
    private boolean configFailed;
    private final int size;
    private final int intervalMs;
    private final Thread worker;
    private final Thread gestureWorker;
    /** Raw camera frames handed from the render worker to the gesture worker. */
    private final Object gestureLock = new Object();
    private int[] gestureScratch;
    private int[] gesturePending;
    private long gesturePendingStampMs;
    private final Bitmap[] buffers = new Bitmap[2];
    /** Full TextureView frame, reused only for a non-square center crop. */
    private Bitmap fullBuffer;
    /**
     * Coalesced display update: the worker can produce frames faster than the
     * UI thread drains posts.  Keeping one pending bitmap means the UI always
     * paints the newest frame instead of a queue of stale ones.
     */
    private final Object showLock = new Object();
    private Bitmap pendingFrame;
    /** Bitmap currently set on the ImageView; UI thread only. */
    private Bitmap displayedFrame;
    private boolean showPosted;

    private final android.view.View.OnLayoutChangeListener layoutListener =
            new ViewGroup.OnLayoutChangeListener() {
                @Override
                public void onLayoutChange(android.view.View v, int left, int top, int right,
                                           int bottom, int oldLeft, int oldTop, int oldRight,
                                           int oldBottom) {
                    layoutSquare();
                }
            };

    /** Posted teardown; safe to call from any thread and more than once. */
    private final Runnable detachRunnable = new Runnable() {
        @Override
        public void run() {
            detach();
        }
    };
    /**
     * One shared UI runnable for all frames.  The bitmap is read from
     * {@link #pendingFrame} at execution time, so a burst of processed frames
     * costs at most one queued UI post.
     */
    private final Runnable showRunnable = new Runnable() {
        @Override
        public void run() {
            Bitmap frame;
            synchronized (showLock) {
                frame = pendingFrame;
                pendingFrame = null;
                showPosted = false;
            }
            if (!running || suspended) {
                return;
            }
            if (switching) {
                return;
            }
            updateOverlays();
            if (!showLayer || !cameraAllowed || frame == null || frame.isRecycled()) {
                view.setImageBitmap(null);
                displayedFrame = null;
                return;
            }
            view.setImageBitmap(frame);
            displayedFrame = frame;
        }
    };
    private final Runnable gateRunnable = new Runnable() {
        @Override
        public void run() {
            applyGate();
        }
    };
    private final Runnable switchHideRunnable = new Runnable() {
        @Override
        public void run() {
            hideForSwitch();
        }
    };
    private boolean detached;

    private volatile MaskEngine engine;
    /** Paint the processed frame (with the live mask) over the camera. */
    private volatile boolean showLayer = true;
    private volatile boolean running = true;
    /**
     * True while the host plays the recorded preview file in the same
     * TextureView (pause or unsent circle).  The worker stops sampling and
     * the mask/HUD/flash layers are cleared, so only the plain recorded file
     * is visible; post-processing adds the mask when the circle is sent.
     * The camera and this preview stay alive: the Camera2 implementation
     * resumes recording without calling showCamera(), so the layer must come
     * back without a full restart.
     */
    private volatile boolean suspended;
    private volatile boolean busy;
    /** True while a camera switch is hidden; sampling waits for fresh frames. */
    private volatile boolean switching;
    /** Bumped on every switch so frames from the old camera are dropped. */
    private volatile int switchGeneration;
    private long switchStartedAt;
    private long switchReadyAt;
    private long switchMinHiddenMs;
    private long switchBaselineTimestamp;
    /** Last SurfaceTexture timestamp sampled; repeated timestamps are static frames. */
    private long lastSampledTimestamp = -1;
    private long lastSampleAt;
    private int bufferIndex;
    private boolean logged;
    private long processed;
    private long lastStatsMs;
    /** Last timestamp handed to the pose history (UI thread only). */
    private long lastFrameStamp;
    /** Smoothed camera-preview latency; -1 until a usable timestamp arrives. */
    private long latencyMs = -1;
    /** When the camera texture first became unavailable, 0 when it is fine. */
    private long surfaceLostAt;

    private LivePreview(TextureView textureView, ViewGroup fallback, String cfg,
                        int sampleSize, int sampleIntervalMs, boolean showLayer) {
        texture = textureView;
        config = cfg;
        configVersion = 1;
        this.showLayer = showLayer;
        size = sampleSize;
        intervalMs = sampleIntervalMs;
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
        view.setVisibility(showLayer && cameraAllowed
                ? android.view.View.VISIBLE : android.view.View.INVISIBLE);
        parent.addView(view, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        view.bringToFront();
        // The tracking test mode paints a compact HUD and scenario flashes
        // directly over the camera preview.  They are plain views, so they do
        // not disturb the mask bitmap that is recycled every frame.
        flash = new android.view.View(parent.getContext());
        flash.setBackgroundColor(0xFFFFFFFF);
        flash.setAlpha(0f);
        flash.setClickable(false);
        flash.setFocusable(false);
        parent.addView(flash, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        hud = new TextView(parent.getContext());
        hud.setTextSize(12f);
        hud.setTextColor(0xFFFFFFFF);
        hud.setShadowLayer(3f, 0f, 1f, 0xFF000000);
        hud.setBackgroundColor(0x73000000);
        int pad = (int) (parent.getResources().getDisplayMetrics().density * 5f + 0.5f);
        hud.setPadding(pad, pad, pad, pad);
        hud.setClickable(false);
        hud.setFocusable(false);
        hud.setVisibility(android.view.View.GONE);
        parent.addView(hud, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.START));
        fruitNinja = new FruitNinjaView(parent.getContext());
        fruitNinja.setVisibility(android.view.View.GONE);
        parent.addView(fruitNinja, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        hud.bringToFront();
        // The final round video is a square center crop.  The camera parent is
        // usually square too, but some exteraGram layouts give it a smaller
        // height (or the settings dialog is constrained by the screen).  A
        // MATCH_PARENT ImageView would then squash the square frame vertically;
        // keep the output square and centered instead.
        parent.addOnLayoutChangeListener(layoutListener);
        layoutSquare();

        gestureWorker = new Thread(new GestureWorker());
        gestureWorker.setName("facemask-gesture");
        gestureWorker.setDaemon(true);
        worker = new Thread(new Worker());
        worker.setName("facemask-preview");
        worker.setDaemon(true);
        gestureWorker.start();
        worker.start();
    }

    /** Keeps the mask layer square even when the camera parent is not. */
    private void layoutSquare() {
        int w = parent.getWidth();
        int h = parent.getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        int side = Math.min(w, h);
        ViewGroup.LayoutParams current = view.getLayoutParams();
        if (current instanceof FrameLayout.LayoutParams) {
            FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) current;
            if (lp.width == side && lp.height == side && lp.gravity == Gravity.CENTER) {
                return;
            }
            lp.width = side;
            lp.height = side;
            lp.gravity = Gravity.CENTER;
            view.setLayoutParams(lp);
        }
    }

    /**
     * Returns an empty string on success, otherwise a short error description.
     *
     * <p>The quality string is "size,interval,showLayer": the sample
     * resolution, the sampling interval in milliseconds and whether the
     * painted layer is shown (1) or only tracked invisibly (0).  All are plain
     * Strings so Chaquopy never has to pass a primitive through a reflected
     * call.</p>
     */
    public static synchronized String start(TextureView textureView, ViewGroup container,
                                            String cfg, String quality) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            return "preview must be started on the UI thread";
        }
        int size = DEFAULT_SIZE;
        int interval = DEFAULT_INTERVAL_MS;
        boolean showLayer = true;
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
                    showLayer = Integer.parseInt(parts[2].trim()) != 0;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "bad preview quality '" + quality + "', using defaults", t);
            size = DEFAULT_SIZE;
            interval = DEFAULT_INTERVAL_MS;
            showLayer = true;
        }
        size = Math.max(MIN_SIZE, Math.min(MAX_SIZE, size));
        interval = Math.max(MIN_INTERVAL_MS, Math.min(MAX_INTERVAL_MS, interval));
        if (current != null && current.running && current.texture == textureView) {
            // Same camera view: update the running preview in place so a
            // tracking-only session can become visible (or the mask can change)
            // without restarting the camera or dropping the tracker.
            final LivePreview preview = current;
            preview.showLayer = showLayer;
            if (cfg != null && cfg.length() > 0) {
                preview.updateConfig(cfg);
            }
            preview.ui.post(preview.gateRunnable);
            return "";
        }
        stopLocked();
        if (textureView == null || container == null) {
            return "camera texture is not ready";
        }
        try {
            LivePreview preview = new LivePreview(textureView, container, cfg, size, interval,
                    showLayer);
            current = preview;
            preview.ui.post(preview);
            return "";
        } catch (Throwable t) {
            Log.e(TAG, "start", t);
            return t.toString();
        }
    }

    /**
     * Smooth camera switch: hides the processed frame immediately, drops
     * queued/stale frames and pauses sampling until the new camera delivers
     * fresh settled frames.  The host's own transition (snapshot/flip or GL
     * blur/crossfade) is then visible instead of a static old frame, and the
     * UI thread is not blocked by getBitmap() while the camera reopens.
     *
     * <p>Called from the switchCamera/switchCameraX/setFrontface hooks for
     * every camera mode; with no mask preview running it is a no-op, so
     * ordinary camera modes stay untouched.  {@code camera2} selects the
     * longer transition window of the Camera2 recorder.</p>
     */
    public static void beginCameraSwitch(boolean camera2) {
        final LivePreview preview = current;
        if (preview == null || !preview.running || preview.suspended) {
            return;
        }
        preview.switchGeneration++;
        preview.switchStartedAt = SystemClock.uptimeMillis();
        preview.switchReadyAt = 0;
        preview.switchMinHiddenMs = camera2
                ? SWITCH_CAMERA2_HIDE_MS : SWITCH_FAST_HIDE_MS;
        preview.switchBaselineTimestamp = preview.textureTimestamp();
        preview.lastSampledTimestamp = -1;
        preview.queue.clear();
        preview.busy = false;
        MaskPose.clear();
        TrackSignals.clearGesture();
        TrackSignals.clearHand();
        preview.switching = true;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            preview.hideForSwitch();
        } else {
            preview.ui.post(preview.switchHideRunnable);
        }
        Diag.log("preview: camera switch begin");
    }

    /** UI thread: clear the old processed frame so the host transition shows. */
    private void hideForSwitch() {
        if (!running || !switching) {
            return;
        }
        latencyMs = -1;
        view.setImageBitmap(null);
        displayedFrame = null;
        view.setVisibility(android.view.View.INVISIBLE);
        hud.setVisibility(android.view.View.GONE);
        flash.setAlpha(0f);
    }

    private long textureTimestamp() {
        try {
            SurfaceTexture surface = texture.getSurfaceTexture();
            if (surface != null) {
                return Math.max(0L, surface.getTimestamp());
            }
        } catch (Throwable t) {
            Log.w(TAG, "timestamp", t);
        }
        return 0L;
    }

    /**
     * UI thread: waits for a fresh new-camera frame and a short settle window
     * before showing the mask layer again.  Frames are not sampled meanwhile.
     */
    private void handleSwitchFrame() {
        long now = SystemClock.uptimeMillis();
        long elapsed = now - switchStartedAt;
        long ts = textureTimestamp();
        if (switchReadyAt == 0) {
            boolean fresh = ts > 0 && ts != switchBaselineTimestamp;
            if (fresh || elapsed >= SWITCH_NO_TIMESTAMP_MS) {
                switchReadyAt = now;
                if (fresh) {
                    // The settle check below must see a newer frame too, so a
                    // single stale frame from the old camera cannot end it.
                    switchBaselineTimestamp = ts;
                }
                Diag.log(fresh
                        ? "preview: camera switch fresh frame"
                        : "preview: camera switch fallback settle");
            }
        }
        boolean ready = switchReadyAt != 0
                && now - switchReadyAt >= SWITCH_SETTLE_MS
                && elapsed >= switchMinHiddenMs;
        if (elapsed < SWITCH_MAX_HIDE_MS) {
            if (!ready) {
                return;
            }
            if (ts > 0 && ts == switchBaselineTimestamp) {
                // Timestamp never changed (camera still on the old surface):
                // keep hiding instead of painting a static frame.
                return;
            }
        }
        switching = false;
        applyGate();
        Diag.log("preview: camera switch done");
    }

    /**
     * Opens or closes the overlay without touching the camera or the tracker.
     * Called from the settings/UI thread when the active camera changes.
     */
    public static void setCameraAllowed(boolean allowed) {
        cameraAllowed = allowed;
        final LivePreview preview = current;
        if (preview == null) {
            return;
        }
        if (!allowed) {
            MaskPose.clear();
        }
        preview.ui.post(preview.gateRunnable);
    }

    /**
     * Hides or restores the live layer while the host plays a recorded file.
     *
     * <p>Pause and the unsent-circle preview attach an ExoPlayer to the same
     * TextureView.  The recorded file has no mask yet (it is added on send),
     * and running the engine on ExoPlayer frames would paint a bogus live
     * mask there.  Suspending keeps the worker/camera session intact for
     * resume without sampling video frames or painting anything.  Calling it
     * without a running preview is a no-op; a freshly started preview is
     * never suspended.</p>
     */
    public static void setSuspended(boolean suspended) {
        final LivePreview preview = current;
        if (preview == null) {
            return;
        }
        preview.suspended = suspended;
        if (!suspended) {
            // Do not let the first resumed camera frames reuse a pose from
            // before the pause; the next camera frame publishes a fresh one.
            MaskPose.clear();
        }
        preview.ui.post(preview.gateRunnable);
    }

    /** Debug tracing of MediaPipe face landmarks. */
    public static void setTrace(boolean enabled) {
        LandmarkTrace.setEnabled(enabled);
    }

    /**
     * Toggles the Fruit Ninja test game over the running preview.  Hand
     * points come from the same gesture recognizer when it is available;
     * the game never starts a second camera or touches the recording.
     */
    public static synchronized void setFruitNinja(boolean enabled) {
        final LivePreview preview = current;
        if (preview == null || !preview.running) {
            return;
        }
        preview.fruitNinjaEnabled = enabled;
        preview.ui.post(preview.gateRunnable);
    }

    /**
     * Replaces the live mask configuration without restarting the camera.
     *
     * <p>Scenario actions (next mask, colour effect, ...) call this from the
     * Python thread while the preview keeps sampling.  The worker swaps only
     * the mask inside the existing {@link MaskEngine}; the TextureView, the
     * overlay view, the face tracker and the MediaPipe session stay alive, so
     * the mask changes on the next frame without starving gesture sampling.</p>
     */
    public static synchronized boolean setConfig(String cfg) {
        if (cfg == null || cfg.length() == 0) {
            return false;
        }
        LivePreview preview = current;
        if (preview == null || !preview.running) {
            return false;
        }
        if (preview.updateConfig(cfg)) {
            Diag.log("preview: config updated");
        }
        return true;
    }

    /**
     * Stores a new config and bumps its version as one atomic update.  An
     * equal config is only re-queued when the previous swap failed, so an
     * explicit setConfig can retry it without restarting the camera.
     */
    private boolean updateConfig(String cfg) {
        if (cfg == null || cfg.length() == 0) {
            return false;
        }
        synchronized (configLock) {
            if (cfg.equals(config) && !configFailed) {
                return false;
            }
            config = cfg;
            configVersion++;
            configFailed = false;
        }
        wakeWorker();
        return true;
    }

    /** Interrupts the worker's 200 ms queue wait so a config applies promptly. */
    private void wakeWorker() {
        if (worker != null) {
            worker.interrupt();
        }
    }

    /** True when the game needs hand landmarks even with gestures disabled. */
    private boolean fruitNinjaWanted() {
        return fruitNinjaEnabled && running && !suspended;
    }

    private void applyGate() {
        if (showLayer && cameraAllowed && !suspended && !switching) {
            view.setVisibility(android.view.View.VISIBLE);
        } else {
            view.setImageBitmap(null);
            view.setVisibility(android.view.View.INVISIBLE);
        }
        boolean game = fruitNinjaEnabled && !suspended;
        if (fruitNinja != null) {
            fruitNinja.setActive(game);
        }
        if (suspended) {
            hud.setVisibility(android.view.View.GONE);
            flash.setAlpha(0f);
        } else {
            // HUD/flash are independent overlays: keep them updated while
            // the mask itself is hidden (tracking-only preview or camera
            // disabled in settings).
            updateOverlays();
        }
    }

    public static synchronized void stop() {
        stopLocked();
    }

    /** True while the preview thread is alive and still sampling. */
    public static synchronized boolean isRunning() {
        LivePreview preview = current;
        return preview != null && preview.running;
    }

    private static void stopLocked() {
        LivePreview preview = current;
        current = null;
        // Do not leak a closed gate into the next camera session; the caller
        // sets it again from the active camera when the preview starts.
        cameraAllowed = true;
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
        synchronized (gestureLock) {
            gestureLock.notifyAll();
        }
        gestureWorker.interrupt();
        // Never detach synchronously: stop() also runs from
        // InstantCameraView.destroy()/cancel() and from the settings dialog's
        // onDismiss, where removing the mask view used to stall the window.
        ui.post(detachRunnable);
    }

    private void detach() {
        if (detached) {
            return;
        }
        detached = true;
        parent.removeOnLayoutChangeListener(layoutListener);
        view.setImageBitmap(null);
        displayedFrame = null;
        parent.removeView(view);
        parent.removeView(hud);
        parent.removeView(flash);
        if (fruitNinja != null) {
            fruitNinja.setActive(false);
            parent.removeView(fruitNinja);
        }
        if (fullBuffer != null) {
            fullBuffer.recycle();
            fullBuffer = null;
        }
        synchronized (showLock) {
            pendingFrame = null;
            showPosted = false;
        }
    }

    /**
     * Offers a raw camera frame to the gesture worker without blocking the
     * render worker.  Only one frame may wait: if the slot is still busy the
     * frame is skipped, so gesture recognition can never throttle the live
     * mask or the face landmarker.
     */
    private boolean offerGestureFrame(int[] pixels, long stampMs) {
        if (pixels == null || pixels.length < size * size) {
            return false;
        }
        int[] target;
        synchronized (gestureLock) {
            if (!running || suspended || switching
                    || !(TrackSignals.gesturesEnabled() || fruitNinjaWanted())
                    || gestureScratch == null || gesturePending != null) {
                return false;
            }
            target = gestureScratch;
            gestureScratch = null;
        }
        System.arraycopy(pixels, 0, target, 0, size * size);
        synchronized (gestureLock) {
            if (!running || switching) {
                return false;
            }
            gesturePending = target;
            gesturePendingStampMs = stampMs;
            gestureLock.notifyAll();
        }
        return true;
    }

    /** Hands the newest frame to the UI thread, coalescing pending posts. */
    private void postShow(Bitmap frame) {
        synchronized (showLock) {
            pendingFrame = frame;
            if (showPosted) {
                return;
            }
            showPosted = true;
        }
        ui.post(showRunnable);
    }

    /**
     * Picks a sample buffer that is neither on screen nor waiting in a show
     * post.  Writing into a bitmap still owned by the UI tore the visible
     * frame; skipping one tick is cheaper than a third buffer.  UI thread only.
     */
    private Bitmap acquireBuffer() {
        for (int i = 0; i < buffers.length; i++) {
            int idx = (bufferIndex + i) % buffers.length;
            Bitmap candidate = buffers[idx];
            if (candidate == null || candidate.isRecycled() || candidate == displayedFrame) {
                continue;
            }
            synchronized (showLock) {
                if (candidate == pendingFrame) {
                    continue;
                }
            }
            bufferIndex = (idx + 1) % buffers.length;
            return candidate;
        }
        return null;
    }

    /**
     * The HUD text is produced by the Python scenario engine, the flash alpha
     * by {@link TrackSignals}.  Reading them here keeps both in sync with the
     * preview without another timer.
     */
    private void updateOverlays() {
        String text = TrackSignals.hudEnabled() ? TrackSignals.hudText() : "";
        if (text == null) {
            text = "";
        }
        if (text.length() == 0) {
            if (hud.getVisibility() != android.view.View.GONE) {
                hud.setVisibility(android.view.View.GONE);
            }
        } else {
            if (!text.equals(hud.getText().toString())) {
                hud.setText(text);
            }
            if (hud.getVisibility() != android.view.View.VISIBLE) {
                hud.setVisibility(android.view.View.VISIBLE);
            }
        }
        float alpha = TrackSignals.flashAlpha();
        if (Math.abs(flash.getAlpha() - alpha) > 0.01f) {
            flash.setAlpha(alpha);
        }
    }

    @Override
    public void run() {
        if (!running) {
            return;
        }
        if (suspended) {
            // The TextureView now shows the recorded file.  Sampling it would
            // feed ExoPlayer frames to the face/hand engine and repaint the
            // second mask; wait for the camera to come back instead.
            if (!texture.isAttachedToWindow()) {
                stopLocked();
                return;
            }
            ui.postDelayed(this, intervalMs);
            return;
        }
        if (!texture.isAttachedToWindow() || !texture.isAvailable()) {
            // switchCamera()/setFrontface() may detach or recreate the surface
            // for a few hundred milliseconds.  Never stop on the first miss:
            // the live mask must return after switching back.  Wait for the
            // engine/camera to reconnect, with a bounded grace period so a
            // closed chat still releases the thread.
            long now = SystemClock.uptimeMillis();
            if (surfaceLostAt == 0) {
                surfaceLostAt = now;
                Diag.log("preview: camera texture unavailable, waiting");
            } else if (now - surfaceLostAt > SURFACE_GRACE_MS) {
                Diag.log("preview: camera texture gone for " + (now - surfaceLostAt)
                        + "ms, stopping");
                stopLocked();
                return;
            }
            ui.postDelayed(this, intervalMs);
            return;
        }
        if (surfaceLostAt != 0) {
            surfaceLostAt = 0;
            Diag.log("preview: camera texture ready again");
        }
        if (switching) {
            handleSwitchFrame();
            ui.postDelayed(this, intervalMs);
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
            Bitmap target = acquireBuffer();
            // Both sample buffers may still be on screen / waiting for the
            // UI; sampling over them would tear the visible mask.
            if (target != null) {
            // A camera switch/teardown can leave the same SurfaceTexture
            // frame on screen for hundreds of ms.  Sampling it again painted
            // static frames over the host transition; only a new frame counts
            // (with a timeout for devices whose timestamp stays constant).
            long sampleTs = textureTimestamp();
            long sampleNow = SystemClock.uptimeMillis();
            boolean repeated = sampleTs > 0 && sampleTs == lastSampledTimestamp
                    && sampleNow - lastSampleAt < STALE_FRAME_MAX_MS;
            if (!repeated) {
            boolean ok = false;
            // The camera preview surface runs one or two frames behind the
            // encoder.  The pose must be stamped with the time the captured
            // image was produced, otherwise the mask trails the face in the
            // live layer.  getTimestamp() is in System.nanoTime() timebase on
            // conforming cameras; implausible values fall back to wall time.
            long nowMs = SystemClock.uptimeMillis();
            long frameMs = frameStamp(nowMs);
            try {
                int vw = texture.getWidth();
                int vh = texture.getHeight();
                if (vw > 0 && vh > 0) {
                    if (vw == vh) {
                        // The usual round-video layout is square.  getBitmap()
                        // can scale the view directly into the sample, so the
                        // full-size copy + Canvas draw is skipped entirely.
                        if (texture.getBitmap(target) != null) {
                            ok = true;
                        }
                    } else {
                        // A non-square camera parent: copy once, then crop the
                        // central square.  Never feed a stretched frame to the
                        // landmarker.
                        if (fullBuffer == null || fullBuffer.getWidth() != vw
                                || fullBuffer.getHeight() != vh) {
                            if (fullBuffer != null) {
                                fullBuffer.recycle();
                            }
                            fullBuffer = Bitmap.createBitmap(vw, vh, Bitmap.Config.ARGB_8888);
                        }
                        if (texture.getBitmap(fullBuffer) != null) {
                            int side = Math.min(vw, vh);
                            int left = (vw - side) / 2;
                            int top = (vh - side) / 2;
                            Canvas canvas = new Canvas(target);
                            canvas.drawBitmap(fullBuffer,
                                    new Rect(left, top, left + side, top + side),
                                    new Rect(0, 0, size, size), FILTER_PAINT);
                            ok = true;
                        }
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "sample", t);
            }
            if (ok) {
                lastSampledTimestamp = sampleTs;
                lastSampleAt = sampleNow;
                if (queue.offer(new Frame(target, frameMs, nowMs, switchGeneration))) {
                    busy = true;
                }
            }
            }
            }
        }
        ui.postDelayed(this, intervalMs);
    }

    /** Reused by every non-square crop; creating a Paint per frame was hot. */
    private static final Paint FILTER_PAINT = new Paint();
    private static final Paint TRACE_PAINT = new Paint();
    private static final Paint TRACE_IRIS_PAINT = new Paint();
    private static final Paint HAND_DOT_PAINT = new Paint();
    private static final Paint HAND_LINE_PAINT = new Paint();
    /** MediaPipe hand skeleton: wrist, five fingers and the palm arch. */
    private static final int[][] HAND_EDGES = {
            {0, 1}, {1, 2}, {2, 3}, {3, 4},
            {0, 5}, {5, 6}, {6, 7}, {7, 8},
            {5, 9}, {9, 10}, {10, 11}, {11, 12},
            {9, 13}, {13, 14}, {14, 15}, {15, 16},
            {13, 17}, {17, 18}, {18, 19}, {19, 20},
            {0, 17},
    };
    static {
        FILTER_PAINT.setFilterBitmap(true);
        FILTER_PAINT.setDither(true);
        TRACE_PAINT.setAntiAlias(false);
        TRACE_PAINT.setStyle(Paint.Style.FILL);
        TRACE_PAINT.setColor(0xFF00E5FF);
        TRACE_IRIS_PAINT.setAntiAlias(false);
        TRACE_IRIS_PAINT.setStyle(Paint.Style.FILL);
        TRACE_IRIS_PAINT.setColor(0xFFFF1744);
        HAND_DOT_PAINT.setAntiAlias(true);
        HAND_DOT_PAINT.setStyle(Paint.Style.FILL);
        HAND_DOT_PAINT.setColor(0xFF00FF88);
        HAND_LINE_PAINT.setAntiAlias(true);
        HAND_LINE_PAINT.setStyle(Paint.Style.STROKE);
        HAND_LINE_PAINT.setStrokeWidth(2f);
        HAND_LINE_PAINT.setColor(0xCC00FF88);
    }

    /**
     * Debug trace: paints every MediaPipe landmark returned by the last
     * detector call.  Iris points (468+) are highlighted so a rotated or
     * mirrored sample is visible immediately.
     */
    private void drawTrace(Bitmap bitmap) {
        float[] points = LandmarkTrace.snapshot();
        if (points == null || points.length == 0) {
            return;
        }
        Canvas canvas = new Canvas(bitmap);
        float radius = Math.max(1.25f, size / 128f);
        for (int i = 0; i + 1 < points.length; i += 2) {
            int index = i / 2;
            float x = points[i] * size;
            float y = points[i + 1] * size;
            if (x < 0f || y < 0f || x >= size || y >= size) {
                continue;
            }
            canvas.drawCircle(x, y, index >= 468 ? radius * 1.8f : radius,
                    index >= 468 ? TRACE_IRIS_PAINT : TRACE_PAINT);
        }
    }

    /**
     * Debug dots for the 21 hand points.  They are drawn on the preview frame
     * after {@link GestureTracker} recognised it, so the user can see whether
     * gestures fail because the hand is missing or because the pose does not
     * match a MediaPipe category.  Only shown while the tracking HUD is on
     * (test mode / HUD toggle), so ordinary recordings stay clean.  The points
     * use the same square center crop as the sampled bitmap.
     */
    private void drawHandDots(Bitmap bitmap) {
        if (!TrackSignals.hudEnabled()) {
            return;
        }
        float[] points = TrackSignals.handLandmarks();
        if (points == null || points.length < 42) {
            return;
        }
        Canvas canvas = new Canvas(bitmap);
        float radius = Math.max(2.5f, size / 90f);
        for (int[] edge : HAND_EDGES) {
            float x1 = points[edge[0] * 2] * size;
            float y1 = points[edge[0] * 2 + 1] * size;
            float x2 = points[edge[1] * 2] * size;
            float y2 = points[edge[1] * 2 + 1] * size;
            canvas.drawLine(x1, y1, x2, y2, HAND_LINE_PAINT);
        }
        for (int i = 0; i < 21; i++) {
            float x = points[i * 2] * size;
            float y = points[i * 2 + 1] * size;
            if (x < 0f || y < 0f || x >= size || y >= size) {
                continue;
            }
            canvas.drawCircle(x, y, i == 0 ? radius * 1.5f : radius, HAND_DOT_PAINT);
        }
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
        /** Estimated camera frame time, used for live pose prediction. */
        final long stampMs;
        /** Actual sample time, used for the engine's smoothing clock. */
        final long sampleMs;
        /** Camera session generation; frames from before a switch are stale. */
        final int generation;

        Frame(Bitmap bitmap, long stampMs, long sampleMs, int generation) {
            this.bitmap = bitmap;
            this.stampMs = stampMs;
            this.sampleMs = sampleMs;
            this.generation = generation;
        }
    }

    private final class Worker implements Runnable {
        @Override
        public void run() {
            Process.setThreadPriority(Process.THREAD_PRIORITY_DEFAULT);
            // Normal priority: the preview is a CPU MediaPipe client and must
            // never outrank the camera, encoder or UI threads of a recording.
            MaskEngine local = null;
            int[] pixels = new int[size * size];
            long startMs = SystemClock.uptimeMillis();
            int engineVersion;
            long nextGestureAt = 0;
            long configRetryAt = 0;
            int failedConfigVersion = -1;
            try {
                Entry.ensureLoader();
                // Snapshot config + version atomically: otherwise the engine
                // could be stamped with the new version while parsing old text
                // and the newer config would never be applied.
                int initialVersion;
                String initialConfig;
                synchronized (configLock) {
                    initialVersion = configVersion;
                    initialConfig = config;
                }
                Config cfg = Config.parse(initialConfig);
                // One detector path: the MediaPipe FaceLandmarker on CPU.
                // The live preview is only a viewfinder; recording stays
                // unmasked and post-processing uses the same settings.
                cfg.detector = "mediapipe";
                local = new MaskEngine(cfg);
                if (local.lastError != null && !local.lastError.isEmpty()) {
                    throw new IllegalStateException(local.lastError);
                }
                engine = local;
                engineVersion = initialVersion;
                while (running) {
                    // A scenario (or the settings) may replace the mask while
                    // the camera keeps running.  Swap only the mask inside the
                    // current engine, so the camera surface, the pose history
                    // and the MediaPipe tracker stay intact.
                    int wantedVersion;
                    String wantedConfig;
                    synchronized (configLock) {
                        wantedVersion = configVersion;
                        wantedConfig = config;
                    }
                    if (wantedVersion != engineVersion) {
                        long nowConfig = SystemClock.uptimeMillis();
                        if (wantedVersion != failedConfigVersion
                                || nowConfig >= configRetryAt) {
                            boolean applied = false;
                            String failure = "";
                            try {
                                Config nextCfg = Config.parse(wantedConfig);
                                nextCfg.detector = "mediapipe";
                                // Swap only the mask.  Creating a second
                                // MaskEngine per gesture re-created the
                                // FaceLandmarker and starved the gesture sampler
                                // after a few switches; the tracker and the
                                // MediaPipe session now stay alive.
                                applied = local.applyConfig(nextCfg);
                                if (!applied) {
                                    failure = local.lastError == null ? "" : local.lastError;
                                }
                            } catch (Throwable t) {
                                Log.e(TAG, "config", t);
                                failure = String.valueOf(t);
                            }
                            if (applied) {
                                engineVersion = wantedVersion;
                                failedConfigVersion = -1;
                                synchronized (configLock) {
                                    if (configVersion == wantedVersion) {
                                        configFailed = false;
                                    }
                                }
                                Diag.log("preview: mask config applied");
                            } else {
                                // Keep the old version on failure so the next
                                // iteration retries instead of treating the
                                // rejected config as active.
                                failedConfigVersion = wantedVersion;
                                configRetryAt = nowConfig + 1000L;
                                synchronized (configLock) {
                                    if (configVersion == wantedVersion) {
                                        configFailed = true;
                                    }
                                }
                                Diag.log("preview: config rejected " + failure);
                            }
                        }
                    }
                    Frame item;
                    try {
                        item = queue.poll(200, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException e) {
                        // setConfig() interrupts the wait to apply promptly.
                        if (!running) {
                            break;
                        }
                        continue;
                    }
                    if (item == null) {
                        continue;
                    }
                    if (!running) {
                        break;
                    }
                    if (suspended) {
                        // Pause preview: the queued frame belongs to the
                        // camera, drop it instead of running MediaPipe while
                        // the host plays the recorded file on the UI thread.
                        busy = false;
                        continue;
                    }
                    if (item.generation != switchGeneration || switching) {
                        // Camera switch in flight: never run or paint a frame
                        // from the previous camera during the transition.
                        busy = false;
                        continue;
                    }
                    // A disabled camera no longer stops sampling: the raw
                    // camera TextureView is what the user sees, while the
                    // worker keeps publishing face/gesture tracking.  The
                    // display gate in applyGate()/showRunnable() keeps the
                    // processed layer hidden.
                    long nowGesture = SystemClock.uptimeMillis();
                    Bitmap frame = item.bitmap;
                    long began = SystemClock.uptimeMillis();
                    try {
                        frame.getPixels(pixels, 0, size, 0, 0, size, size);
                        // The recognizer needs the raw camera frame; the
                        // engine overwrites `pixels` with the masked frame.
                        // Gesture recognition runs on its own thread so the
                        // face landmarker and the gesture model no longer
                        // serialize on one worker (~3 FPS before).
                        if (nowGesture >= nextGestureAt
                                && offerGestureFrame(pixels, item.stampMs)) {
                            nextGestureAt = nowGesture + GestureTracker.GESTURE_INTERVAL_MS;
                        }
                        // The engine needs monotonically increasing real
                        // elapsed time; the predicted camera time is only
                        // for gesture stamps.
                        float timestamp = (item.sampleMs - startMs) / 1000f;
                        // The processed pixels already contain the live mask;
                        // no pose needs to be published for the recording.
                        local.process(pixels, size, size, timestamp);
                        if (item.generation != switchGeneration || switching) {
                            // A switch started while this frame was in the
                            // engine: discard the stale masked result.
                            busy = false;
                            continue;
                        }
                        if (showLayer) {
                            frame.setPixels(pixels, 0, size, 0, 0, size, size);
                            if (LandmarkTrace.enabled()) {
                                drawTrace(frame);
                            }
                            // Hand points stay visible even on frames where the
                            // gesture model runs and returns "None".
                            drawHandDots(frame);
                            // The display post can wait behind other UI work.
                            // Do not let that stall camera sampling: the worker
                            // is free as soon as the processed bitmap is handed
                            // off.  Publish the frame before clearing busy so
                            // the next sample cannot pick a buffer still waiting
                            // for UI.
                            postShow(frame);
                        } else {
                            // Tracking-only preview (hidden mask layer): the
                            // image is invisible, so skip writing the masked
                            // pixels back and only refresh the HUD/flash.
                            postShow(null);
                        }
                        busy = false;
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
                        Log.e(TAG, "process", t);
                        Diag.log("preview: process " + t);
                        postShow(null);
                        busy = false;
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "init", t);
                running = false;
                postShow(null);
                ui.post(detachRunnable);
            } finally {
                engine = null;
                TrackSignals.clearHand();
                synchronized (gestureLock) {
                    gestureLock.notifyAll();
                }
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

    /**
     * Dedicated gesture thread: owns the MediaPipe GestureRecognizer and the
     * bitmap it reads, so the expensive recogniser never blocks the render
     * worker that runs the face landmarker.  Everything that touches the
     * recognizer (init, detect, failure/retry, close) happens here.
     */
    private final class GestureWorker implements Runnable {
        private GestureTracker gestures;
        private Bitmap gestureBitmap;

        /** Closes the recognizer and frees the frame bitmap it was reading. */
        private void releaseGestures() {
            if (gestures != null) {
                try {
                    gestures.close();
                } catch (Throwable ignored) {
                }
                gestures = null;
            }
            if (gestureBitmap != null) {
                try {
                    if (!gestureBitmap.isRecycled()) {
                        gestureBitmap.recycle();
                    }
                } catch (Throwable ignored) {
                }
                gestureBitmap = null;
            }
        }

        /** Gives the frame buffer back so the render worker can refill it. */
        private void returnFrame(int[] frame) {
            synchronized (gestureLock) {
                if (running && gestureScratch == null) {
                    gestureScratch = frame;
                }
            }
        }

        @Override
        public void run() {
            // Below the render worker: gesture recognition is sampled at
            // ~6 Hz and must not starve the live mask or the recording.
            Process.setThreadPriority(Process.THREAD_PRIORITY_DEFAULT);
            long gestureRetryAt = 0;
            synchronized (gestureLock) {
                gestureScratch = new int[size * size];
            }
            try {
                while (running) {
                    // Wake periodically even without new frames so disabling
                    // gestures or the retry timer is handled promptly.
                    synchronized (gestureLock) {
                        if (running && gesturePending == null) {
                            try {
                                gestureLock.wait(100);
                            } catch (InterruptedException e) {
                                if (!running) {
                                    break;
                                }
                            }
                        }
                    }
                    if (!running) {
                        break;
                    }
                    long now = SystemClock.uptimeMillis();
                    if (!TrackSignals.gesturesEnabled() && !fruitNinjaWanted()) {
                        releaseGestures();
                        TrackSignals.clearGesture();
                        TrackSignals.clearHand();
                        gestureRetryAt = 0;
                    } else if (gestures != null && gestures.isFailed()) {
                        releaseGestures();
                        TrackSignals.clearGesture();
                        TrackSignals.clearHand();
                        gestureRetryAt = now + 2000L;
                        Diag.log("preview: gesture failed, retry in 2s");
                    } else if (gestures == null && now >= gestureRetryAt) {
                        String modelPath = TrackSignals.gestureModelPath();
                        if (modelPath.length() == 0) {
                            TrackSignals.setGestureError("модель жестов не установлена");
                            gestureRetryAt = now + 5000L;
                        } else {
                            try {
                                gestures = new GestureTracker(parent.getContext(), modelPath);
                                gestureBitmap = Bitmap.createBitmap(size, size,
                                        Bitmap.Config.ARGB_8888);
                                Diag.log("preview: gesture recognizer ready");
                            } catch (Throwable t) {
                                releaseGestures();
                                TrackSignals.setGestureError(String.valueOf(t));
                                Diag.log("preview: gesture " + t);
                                gestureRetryAt = now + 5000L;
                            }
                        }
                    }
                    int[] frame;
                    long stampMs;
                    synchronized (gestureLock) {
                        frame = gesturePending;
                        stampMs = gesturePendingStampMs;
                        gesturePending = null;
                    }
                    if (frame == null) {
                        continue;
                    }
                    if (suspended) {
                        returnFrame(frame);
                        continue;
                    }
                    if (switching) {
                        returnFrame(frame);
                        continue;
                    }
                    if (gestures == null || gestureBitmap == null) {
                        returnFrame(frame);
                        continue;
                    }
                    try {
                        gestureBitmap.setPixels(frame, 0, size, 0, 0, size, size);
                    } catch (Throwable t) {
                        returnFrame(frame);
                        Log.w(TAG, "gesture bitmap", t);
                        continue;
                    }
                    // detect() reads the bitmap, not the int[] array, so the
                    // buffer is recycled before the expensive call and the
                    // render worker can prepare the next frame meanwhile.
                    returnFrame(frame);
                    try {
                        gestures.detect(gestureBitmap, stampMs);
                    } catch (Throwable t) {
                        Log.w(TAG, "gesture", t);
                        TrackSignals.setGestureError("gesture " + t);
                        TrackSignals.clearHand();
                    }
                    if (switching) {
                        // A switch started during detect(): do not keep hand
                        // points/gestures from the old camera.
                        TrackSignals.clearGesture();
                        TrackSignals.clearHand();
                    }
                    if (gestures.isFailed()) {
                        releaseGestures();
                        TrackSignals.clearGesture();
                        TrackSignals.clearHand();
                        gestureRetryAt = SystemClock.uptimeMillis() + 2000L;
                        Diag.log("preview: gesture failed, retry in 2s");
                    }
                }
            } catch (Throwable t) {
                Log.e(TAG, "gesture init", t);
            } finally {
                releaseGestures();
                TrackSignals.clearHand();
                synchronized (gestureLock) {
                    gestureScratch = null;
                    gesturePending = null;
                }
            }
        }
    }

}
