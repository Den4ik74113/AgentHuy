"""Guards the preview-pose overlay wiring in the Java helpers.

CI does not compile the Java helpers, so these source checks make sure the
encoder overlay draws exactly the poses measured by the live preview, that the
warp matrix is uploaded in the column-major layout GLES2 expects and that the
square preview is center-cropped instead of squashed.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JAVA = ROOT / "tools" / "java" / "wq" / "facemask"
OVERLAY = JAVA / "EncoderMaskOverlay.java"
LIVE_PREVIEW = JAVA / "LivePreview.java"
MASK_POSE = JAVA / "MaskPose.java"
SETTINGS_PREVIEW = JAVA / "SettingsPreview.java"
REBUILD = ROOT / "tools" / "rebuild_dex.py"


def source():
    return OVERLAY.read_text(encoding="utf-8")


def preview_source():
    return LIVE_PREVIEW.read_text(encoding="utf-8")


def settings_preview_source():
    return SETTINGS_PREVIEW.read_text(encoding="utf-8")


def test_live_preview_uses_the_single_mediapipe_path():
    src = preview_source()
    assert 'cfg.detector = "mediapipe";' in src
    assert "mediapipe_hybrid" not in src
    assert "MpFastBackend" not in src


def test_overlay_reuses_preview_poses_without_capturing_frames():
    src = source()
    worker = src[src.index("private static final class Worker"):
                 src.index("private static void fillEmpty")]
    on_frame = src[src.index("public static void onFrame"):
                   src.index("public static void reset()")]
    # The overlay must not run its own detector or sample the encoder frame.
    assert "MaskPose.sample(" in on_frame
    assert "MaskPose.sourceSize()" in on_frame
    assert 'detector=skin' in src
    for gone in ("glReadPixels", "FrameSnapshot", "CAP_VERTEX",
                 "readPixels(", "MpFastBackend"):
        assert gone not in src
    assert "engine.process(" not in worker


def test_texture_keeps_image_orientation():
    src = source()
    assert "vUv = vec2(p.x, p.y);" in src
    assert "vUv = vec2(p.x, 1.0 - p.y);" not in src


def test_warp_is_column_major_and_inverse():
    src = source()
    # The texture holds the face at hw0 while the frame has hw1, so sampling
    # needs hw0/hw1, not the other way around.
    assert "float s = hw0 / hw1;" in src
    # GLES2 has no transpose flag: translation belongs in column 2 (6 and 7).
    assert "warp[2] = 0f;" in src
    assert "warp[5] = 0f;" in src
    assert "warp[6] = c0x - (m00 * c1x + m01 * c1y);" in src
    assert "warp[7] = c0y - (m10 * c1x + m11 * c1y);" in src


def test_overlay_uses_the_fresh_pose_every_frame():
    src = source()
    assert "warp[0] = m00;" in src
    assert "warp[1] = m10;" in src
    assert "warp[3] = m01;" in src
    assert "warp[4] = m11;" in src


def test_overlay_reset_stops_ui_side_drawing():
    src = source()
    # A camera switch calls reset() from the settings/UI thread: it must not
    # delete GL resources (no current EGL context), only stop drawing.
    reset = src[src.index("public static void reset()"):
                src.index("public static void setCameraAllowed")]
    assert "enabled = false;" in reset
    assert "generation++;" in reset
    assert "MaskPose.clear();" in reset
    assert "glDelete" not in reset
    # Reset must become visible to the encoder thread immediately.
    assert "private static volatile boolean enabled;" in src
    # Mirror support was removed together with the setting.
    assert "uMirror" not in src
    assert "mirrorX" not in src


def test_overlay_has_a_camera_gate_that_keeps_the_worker():
    src = source()
    assert "private static volatile boolean cameraAllowed = true;" in src
    assert "public static void setCameraAllowed(boolean allowed)" in src
    on_frame = src[src.index("public static void onFrame"):
                   src.index("public static void reset()")]
    assert "!cameraAllowed" in on_frame
    worker = src[src.index("private static final class Worker"):
                 src.index("private static void fillEmpty")]
    assert "if (!cameraAllowed)" in worker
    # Closing the gate on the UI thread must not delete GL resources.
    gate = src[src.index("public static void setCameraAllowed(boolean allowed)"):
               src.index("public static void release()")]
    assert "glDelete" not in gate
    closed = gate[:gate.index("} else {")]
    opened = gate[gate.index("} else {"):]
    # The forbidden camera must not inherit the last allowed pose...
    assert "MaskPose.clear();" in closed
    # ...but opening the gate must keep the fresh poses the preview already
    # published for the allowed camera.
    assert "MaskPose.clear();" not in opened


def test_overlay_auto_texture_matches_the_square_output():
    src = source()
    configure = src[src.index("public static void configure("):
                    src.index("public static void onFrame(")]
    # The default 512x512 circle gets a 512x512 mask texture (1:1) instead of
    # the previous soft 320x320 half-size fallback.
    assert "texSize = Math.min(512, (Math.min(width, height) / 8) * 8);" in configure
    assert "Math.max(320" not in configure


def test_overlay_configure_preserves_the_camera_gate():
    src = source()
    configure = src[src.index("public static void configure("):
                    src.index("public static void onFrame(")]
    # release() (inside configure) opens the gate.  A surface recreated during
    # a switch must not forget that the active camera is disabled, otherwise
    # the mask reappears on the back camera for the rest of the circle.
    assert "boolean gate = cameraAllowed;" in configure
    assert "cameraAllowed = gate;" in configure
    assert "cameraAllowed = true;" not in configure


def test_preview_stop_detaches_asynchronously():
    src = preview_source()
    shutdown = src[src.index("private void shutdown()"):
                   src.index("private void detach()")]
    # stop() runs from InstantCameraView.destroy()/cancel() and from the
    # settings dialog; removing the mask view must never block that caller.
    assert "ui.post(detachRunnable);" in shutdown
    assert "Looper.myLooper() == Looper.getMainLooper()" not in shutdown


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


def test_preview_publishes_poses_for_the_encoder():
    src = MASK_POSE.read_text(encoding="utf-8")
    assert "public static synchronized void publish(" in src
    assert "public static synchronized int sample(long" in src
    assert "public static synchronized int sourceSize()" in src
    # Encoder-only history was replaced by the shared preview history.
    assert "releaseEncoder" not in src


def test_preview_is_square_and_center_cropped():
    src = preview_source()
    # The mask layer must stay square even if the camera parent is not.
    assert "int side = Math.min(w, h);" in src
    assert "lp.gravity = Gravity.CENTER;" in src
    # getBitmap() stretches, so the sample is cropped explicitly before it is
    # scaled into the square workout buffer.
    assert "int side = Math.min(vw, vh);" in src
    assert "new Rect(left, top, left + side, top + side)" in src
    assert "new Rect(0, 0, size, size)" in src


def test_preview_survives_a_temporary_surface_loss():
    src = preview_source()
    assert "private static final long SURFACE_GRACE_MS = 6000;" in src
    assert "!texture.isAttachedToWindow() || !texture.isAvailable()" in src
    run = src[src.index("if (!texture.isAttachedToWindow()"):
              src.index("if (surfaceLostAt != 0)")]
    # Never stop on the first miss: switchCamera() detaches the texture for a
    # moment, and the preview is the only pose source for the encoder overlay.
    branch = run[run.index("surfaceLostAt == 0"):]
    assert "surfaceLostAt = now;" in branch
    assert "now - surfaceLostAt > SURFACE_GRACE_MS" in branch
    assert "ui.postDelayed(this, intervalMs);" in branch
    # The switch-back path revives a dead preview only when this reports it.
    assert "public static synchronized boolean isRunning()" in src


def test_mask_gate_is_installed_in_the_rebuild():
    gate = (JAVA / "MaskGate.java").read_text(encoding="utf-8")
    assert "public static synchronized void configure(String spec)" in gate
    assert "public static void apply(Config cfg, float seconds)" in gate
    rebuild = REBUILD.read_text(encoding="utf-8")
    assert "Lwq/facemask/MaskGate;->apply(Lwq/facemask/Config;F)V" in rebuild
    assert (ROOT / "tools" / "dex-extra" / "wq" / "facemask" / "MaskGate.smali").exists()


def test_overlay_is_ready_only_when_healthy():
    src = source()
    ready = src[src.index("public static boolean isReady()"):
                src.index("public static String stats()")]
    assert "error.length() == 0" in ready
    assert "drawnFrames > 0 || previewSeen" in ready
    # A cleared pose history is not proof that the preview ever worked.
    assert "if (MaskPose.published() > 0)" in src
    assert "previewSeen = true;" in src


def test_preview_gate_and_trace_are_wired():
    src = preview_source()
    assert "public static void setCameraAllowed(boolean allowed)" in src
    assert "public static void setTrace(boolean enabled)" in src
    assert "LandmarkTrace.setEnabled(enabled);" in src
    show = src[src.index("private final class Show"):]
    assert "!cameraAllowed" in show
    worker = src[src.index("private final class Worker"):
                 src.index("private final class Show")]
    assert "if (!cameraAllowed)" in worker
    assert "MaskPose.clear();" in worker


def test_trace_class_exposes_snapshot():
    src = (JAVA / "LandmarkTrace.java").read_text(encoding="utf-8")
    assert "public static void setEnabled(boolean on)" in src
    assert "public static float[] snapshot()" in src
    assert "public static synchronized void capture(List landmarks)" in src


def test_entry_selects_the_single_mediapipe_backend():
    src = REBUILD.read_text(encoding="utf-8")
    assert "Lwq/facemask/MpDetector;->open" in src
    assert "return-object v0" in src
    # The hybrid wrapper, its fast stage and the live-cadence suffix are gone.
    for gone in ("MpFastBackend;-><init>", '"mediapipe_hybrid"',
                 '"mediapipe_fast"', '"_live"', "fastStage"):
        assert gone not in src
    # The debug trace is injected before the landmark list is consumed.
    assert "Lwq/facemask/LandmarkTrace;->capture" in src
    assert "check-cast v1, Ljava/util/List;" in src


def test_prepare_video_prefers_the_live_encoder_overlay():
    src = (ROOT / "facemask.py").read_text(encoding="utf-8")
    body = src[src.index("def _on_prepare_video"):]
    # A live-overlay circle must never be re-encoded at send time, even when
    # a surface rebuild left isReady() false: that second mask was the
    # visibly different "bad" overlay.
    live = body.index(
        'if getattr(self, "_overlay_recorded", False) or self._overlay_used:')
    blocked = body.index('getattr(self, "_camera_blocked", False)')
    assert live < blocked
    switch = src[src.index("def _on_camera_switch"):src.index("def _start_live_preview")]
    assert "_set_preview_camera(allowed)" in switch
    assert "_set_overlay_camera(allowed)" in switch
    assert "_reset_overlay()" not in switch
    surface = src[src.index("def _on_encoder_surface"):
                  src.index("def _on_encoder_frame")]
    assert 'self._log("overlay: живой предпросмотр выключен' in surface
    assert "ovHeavy" not in surface
