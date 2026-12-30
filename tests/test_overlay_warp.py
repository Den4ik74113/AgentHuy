"""Live-preview performance and post-processing-only mask wiring.

The encoder overlay was removed from the recording path: the live preview is a
viewfinder and the sent circle is always post-processed.  These source guards
keep the fast preview sampler, the pause probe and the MaskGate wiring from
regressing when CI cannot compile the Java helpers.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JAVA = ROOT / "tools" / "java" / "wq" / "facemask"
LIVE_PREVIEW = JAVA / "LivePreview.java"
PAUSE_PROBE = JAVA / "PauseGestureProbe.java"
SETTINGS_PREVIEW = JAVA / "SettingsPreview.java"
REBUILD = ROOT / "tools" / "rebuild_dex.py"
FACE = ROOT / "facemask.py"


def preview_source():
    return LIVE_PREVIEW.read_text(encoding="utf-8")


def settings_preview_source():
    return SETTINGS_PREVIEW.read_text(encoding="utf-8")


def test_live_preview_uses_the_single_mediapipe_path():
    src = preview_source()
    assert 'cfg.detector = "mediapipe";' in src
    assert "mediapipe_hybrid" not in src
    assert "MpFastBackend" not in src


def test_preview_does_not_publish_poses_for_the_removed_encoder_overlay():
    src = preview_source()
    assert "MaskPose.publish(" not in src
    assert "MaskPose.configure(" not in src
    # Pose returns are not needed any more; the engine paints the mask in the
    # pixels that the preview displays.
    assert "local.process(pixels, size, size, timestamp);" in src
    assert "FaceTracker.Pose pose" not in src


def test_preview_uses_a_static_filter_paint():
    src = preview_source()
    assert "private static final Paint FILTER_PAINT = new Paint();" in src
    assert "FILTER_PAINT.setFilterBitmap(true);" in src
    assert "FILTER_PAINT.setDither(true);" in src
    assert "filterPaint()" not in src
    # The object is created once, not once per frame.
    assert src.count("new Paint()") == 5


def test_preview_samples_a_square_texture_directly():
    src = preview_source()
    assert "if (vw == vh) {" in src
    direct = src[src.index("if (vw == vh) {"):
                src.index("} else {", src.index("if (vw == vh) {"))]
    assert "texture.getBitmap(target)" in direct
    # The non-square fallback still center-crops instead of squashing.
    assert "int side = Math.min(vw, vh);" in src
    assert "new Rect(left, top, left + side, top + side)" in src
    assert "new Rect(0, 0, size, size)" in src


def test_preview_display_posts_are_coalesced():
    src = preview_source()
    assert "private Bitmap pendingFrame;" in src
    assert "private boolean showPosted;" in src
    assert "private void postShow(Bitmap frame)" in src
    assert "ui.post(showRunnable);" in src
    assert "private final Runnable showRunnable" in src
    # No per-frame Runnable allocation or stale frame queue.
    assert "new Show(" not in src
    assert "class Show" not in src
    assert src.count("postShow(") >= 4


def test_preview_defaults_are_lightweight():
    src = preview_source()
    assert "private static final int DEFAULT_SIZE = 256;" in src
    assert "private static final int DEFAULT_INTERVAL_MS = 40;" in src
    # The tracking test can lower the sample further from Python.
    python = FACE.read_text(encoding="utf-8")
    assert "TEST_PREVIEW_MAX_SIZE = 192" in python
    assert "TEST_PREVIEW_MIN_INTERVAL = 50" in python


def test_preview_stop_detaches_asynchronously():
    src = preview_source()
    shutdown = src[src.index("private void shutdown()"):
                   src.index("private void detach()")]
    # stop() runs from InstantCameraView.destroy()/cancel() and from the
    # settings dialog; removing the mask view must never block that caller.
    assert "ui.post(detachRunnable);" in shutdown
    assert "Looper.myLooper() == Looper.getMainLooper()" not in shutdown


def test_preview_is_square_and_center_cropped():
    src = preview_source()
    # The mask layer must stay square even if the camera parent is not.
    assert "int side = Math.min(w, h);" in src
    assert "lp.gravity = Gravity.CENTER;" in src


def test_preview_survives_a_temporary_surface_loss():
    src = preview_source()
    assert "private static final long SURFACE_GRACE_MS = 6000;" in src
    assert "!texture.isAttachedToWindow() || !texture.isAvailable()" in src
    run = src[src.index("if (!texture.isAttachedToWindow()"):
              src.index("if (surfaceLostAt != 0)")]
    branch = run[run.index("surfaceLostAt == 0"):]
    assert "surfaceLostAt = now;" in branch
    assert "now - surfaceLostAt > SURFACE_GRACE_MS" in branch
    assert "ui.postDelayed(this, intervalMs);" in branch
    assert "public static synchronized boolean isRunning()" in src


def test_settings_preview_stop_never_blocks_the_ui():
    src = settings_preview_source()
    # AlertDialog.dismiss() runs OnDismissListener before closing the window,
    # so stop() may only flip state and hand the camera to a daemon thread.
    assert "public static synchronized void stop()" in src
    assert "setSurfaceTextureListener(null)" not in src
    stop = src[src.index("private static void stopLocked()"):
               src.index("private static String openLocked()")]
    assert "releaseCameraAsync();" in stop
    assert "join(" not in stop
    # The late surface-destroy callback of a closed dialog must not stop the
    # preview that the user opened after it.
    destroy = src[src.index("public boolean onSurfaceTextureDestroyed"):
                 src.index("public void onSurfaceTextureUpdated")]
    assert "texture == view && session == token" in destroy
    assert "stopLocked();" in destroy


def test_pause_probe_contract():
    src = PAUSE_PROBE.read_text(encoding="utf-8")
    assert "public static String start(Context context, String modelPath" in src
    assert "public static void stop(long waitMs)" in src
    assert "public static boolean isRunning()" in src
    assert "new GestureTracker(context, modelPath)" in src
    assert "GestureTracker.GESTURE_INTERVAL_MS" in src
    assert "nv21ToBitmap" in src
    # Opening is asynchronous and retried while Camera2 releases the device.
    assert "postDelayed(this, 150L)" in src
    assert "openDeadline = now + 4000L" in src
    # The probe owns a Camera1 session and must always release it.
    assert "Camera.open(id)" in src
    assert "local.release();" in src
    assert "setPreviewCallbackWithBuffer(null)" in src
    # Stop waits for the camera release before the host resumes recording.
    assert "latch.await(waitMs, TimeUnit.MILLISECONDS)" in src


def test_python_starts_and_stops_the_pause_probe():
    src = FACE.read_text(encoding="utf-8")
    assert "def _start_pause_probe(self):" in src
    assert "def _stop_pause_probe(self, wait=False):" in src
    assert "wq.facemask.PauseGestureProbe" in src
    assert "self._start_pause_probe()" in src
    assert "self._stop_pause_probe(wait=True)" in src
    # The poller must keep running while paused and release the probe before
    # dispatching a resume action.
    loop = src[src.index("def _track_poll_loop"):src.index(
        "def _update_track_hud")]
    assert 'or getattr(self, "_rec_paused", False)' in loop
    assert "self._stop_pause_probe(wait=True)" in loop
    assert "self._is_resume_action(a)" in loop
    # Face scores are frozen while the live layer is suspended; only the
    # probe's gesture signal may drive scenarios during pause.
    assert 'data["face"] = {}' in loop


def test_recordings_never_use_the_encoder_overlay():
    src = FACE.read_text(encoding="utf-8")
    for gone in ("_overlay_used", "_overlay_recorded", "_overlay_state",
                 "_set_overlay_camera", "_call_overlay_config",
                 "_on_encoder_frame", "_EncoderFrameHook", "overlay_send"):
        assert gone not in src
    body = src[src.index("def _on_encoder_surface"):src.index(
        "def _on_encoder_destroy")]
    assert "_log(\"запись: маска будет наложена при отправке" in body
    prepare = src[src.index("def _on_prepare_video"):]
    assert "self._process_video(" in prepare


def test_camera_switch_hides_stale_live_frames_until_new_camera_settles():
    src = preview_source()
    assert "public static void beginCameraSwitch(boolean camera2)" in src
    assert "public static void setCameraAllowed(boolean allowed)" in src
    begin = src[src.index("public static void beginCameraSwitch"):
                src.index("private void handleSwitchFrame")]
    assert "preview.switchGeneration++;" in begin
    assert "preview.queue.clear();" in begin
    assert "preview.busy = false;" in begin
    assert "MaskPose.clear();" in begin
    assert "TrackSignals.clearHand();" in begin
    assert "preview.switching = true;" in begin
    assert "hideForSwitch" in begin
    hide = src[src.index("private void hideForSwitch()"):
               src.index("private long textureTimestamp()")]
    assert "view.setImageBitmap(null);" in hide
    assert "displayedFrame = null;" in hide
    assert "view.setVisibility(android.view.View.INVISIBLE);" in hide
    # Sampling waits for a fresh new-camera timestamp and a settle window,
    # with a bounded hard cap so even a constant/zero timestamp cannot leave
    # the mask hidden or throttle preview sampling to a few frames per second.
    assert "SWITCH_CAMERA2_HIDE_MS = 900" in src
    assert "SWITCH_SETTLE_MS = 260" in src
    assert "SWITCH_NO_TIMESTAMP_MS = 500" in src
    assert "SWITCH_MAX_HIDE_MS = 2500" in src
    assert "private void handleSwitchFrame()" in src
    assert "ts != switchBaselineTimestamp" in src
    switch_frame = src[src.index("private void handleSwitchFrame()"):
                       src.index("public static void setCameraAllowed")]
    assert "if (!ready && elapsed < SWITCH_MAX_HIDE_MS)" in switch_frame
    assert "ts == switchBaselineTimestamp" not in switch_frame
    reuse = src[src.index("if (current != null && current.running && current.texture == textureView)"):
                src.index("stopLocked();")]
    assert "preview.switching = false;" in reuse
    assert "preview.switchGeneration++;" in reuse
    assert "preview.queue.clear();" in reuse
    assert "preview.busy = false;" in reuse
    # Frames from the old camera are tagged and dropped on both workers and UI.
    assert "final int generation;" in src
    assert "new Frame(target, frameMs, nowMs, switchGeneration)" in src
    worker = src[src.index("private final class Worker"):
                 src.index("private final class GestureWorker")]
    assert worker.count("item.generation != switchGeneration || switching") >= 2
    gesture = src[src.index("private final class GestureWorker"):]
    assert "if (switching)" in gesture
    show = src[src.index("private final Runnable showRunnable"):
               src.index("private final Runnable gateRunnable")]
    assert "if (switching)" in show
    gate = src[src.index("private void applyGate()"):
               src.index("public static synchronized void stop()")]
    assert "showLayer && cameraAllowed && !suspended && !switching" in gate
    # Repeated/constant SurfaceTexture timestamps must not throttle sampling:
    # switch visibility is bounded separately by handleSwitchFrame().
    assert "lastSampledTimestamp" not in src
    assert "lastSampleAt" not in src
    assert "STALE_FRAME_MAX_MS" not in src
    run = src[src.index("public void run()"):
              src.index("private static final Paint FILTER_PAINT")]
    assert "new Frame(target, frameMs, nowMs, switchGeneration)" in run


def test_mask_gate_is_installed_in_the_rebuild():
    gate = (JAVA / "MaskGate.java").read_text(encoding="utf-8")
    assert "public static synchronized void configure(String spec)" in gate
    assert "public static void apply(Config cfg, float seconds)" in gate
    assert "baseCfg" in gate
    rebuild = REBUILD.read_text(encoding="utf-8")
    assert "Lwq/facemask/MaskGate;->apply(Lwq/facemask/Config;F)V" in rebuild
    assert (ROOT / "tools" / "dex-extra" / "wq" / "facemask" / "MaskGate.smali").exists()
    smali = (ROOT / "tools" / "dex-extra" / "wq" / "facemask"
             / "MaskGate.smali").read_text(encoding="utf-8")
    assert "baseCfg:Lwq/facemask/Config;" in smali
    assert "sget-object v1, Lwq/facemask/MaskGate;->baseCfg" in smali


def test_mask_switch_keeps_the_mediapipe_session_alive():
    src = preview_source()
    config_block = src[src.index("if (wantedVersion != engineVersion)"):
                       src.index("Frame item;")]
    # Switching a mask must not create a second FaceLandmarker.  The old
    # replacement engine closed the backend and starved the gesture sampler
    # after a few scenario switches.
    assert "local.applyConfig(nextCfg)" in config_block
    assert "new MaskEngine(nextCfg)" not in config_block
    assert "previous.close()" not in config_block
    # A rejected config keeps the old version and retries at most once a
    # second instead of treating the rejected mask as active.
    assert "applied = local.applyConfig(nextCfg);" in config_block
    assert "failedConfigVersion = wantedVersion;" in config_block
    assert "configRetryAt = nowConfig + 1000L;" in config_block
    assert "configFailed = true;" in config_block
    stub = (ROOT / "tools" / "java" / "stubs" / "wq" / "facemask"
            / "MaskEngine.java").read_text(encoding="utf-8")
    assert "public boolean applyConfig(Config cfg)" in stub


def test_mask_timeline_swaps_only_the_mask_during_postprocessing():
    timeline = (JAVA / "MaskTimeline.java").read_text(encoding="utf-8")
    assert "public final class MaskTimeline" in timeline
    assert "public static synchronized void configure(String spec)" in timeline
    assert "public static void apply(MaskEngine engine, float seconds)" in timeline
    assert "engine.applyConfig(cfg)" in timeline
    rebuild = REBUILD.read_text(encoding="utf-8")
    assert "Lwq/facemask/MaskTimeline;->apply" in rebuild
    assert ".method public applyConfig" in rebuild
    assert ".field public final cfg:Lwq/facemask/Config;" in rebuild
    # A rejected swap keeps the previous timeline entry and retries at most
    # once a second instead of freezing the old mask.
    assert "retryPending = true;" in timeline
    assert "retryPending = false;" in timeline
    assert "now - lastFailAt < 1000000000L" in timeline
    assert "local.applyConfig" not in timeline
    assert "applyConfig(cfg)" in timeline
    # The assembler receives both the setter and the timeline class.
    smali = (ROOT / "tools" / "dex-extra" / "wq" / "facemask"
             / "MaskTimeline.smali")
    assert smali.exists()
    text = smali.read_text(encoding="utf-8")
    assert "MaskEngine;->applyConfig(Lwq/facemask/Config;)Z" in text


def test_trace_class_exposes_snapshot():
    src = (JAVA / "LandmarkTrace.java").read_text(encoding="utf-8")
    assert "public static void setEnabled(boolean on)" in src
    assert "public static float[] snapshot()" in src
    assert "public static synchronized void capture(List landmarks)" in src


def test_entry_selects_the_single_mediapipe_backend():
    src = REBUILD.read_text(encoding="utf-8")
    assert "Lwq/facemask/MpDetector;->open" in src
    assert "return-object v0" in src
    for gone in ("MpFastBackend;-><init>", '"mediapipe_hybrid"',
                 '"mediapipe_fast"', '"_live"', "fastStage"):
        assert gone not in src
    assert "Lwq/facemask/LandmarkTrace;->capture" in src
    assert "check-cast v1, Ljava/util/List;" in src
