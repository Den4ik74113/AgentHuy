"""Guards the per-frame overlay warp wiring in the Java helper.

CI does not compile the Java helpers, so these source checks make sure the
texture is sampled in the same orientation as the pose and that the warp
matrix is uploaded in the column-major layout GLES2 expects.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OVERLAY = ROOT / "tools" / "java" / "wq" / "facemask" / "EncoderMaskOverlay.java"
MP_FAST = ROOT / "tools" / "java" / "wq" / "facemask" / "MpFastBackend.java"
LIVE_PREVIEW = ROOT / "tools" / "java" / "wq" / "facemask" / "LivePreview.java"
REBUILD = ROOT / "tools" / "rebuild_dex.py"


def source():
    return OVERLAY.read_text(encoding="utf-8")


def mp_fast_source():
    return MP_FAST.read_text(encoding="utf-8")


def test_live_preview_uses_the_hybrid_live_cadence():
    src = LIVE_PREVIEW.read_text(encoding="utf-8")
    assert 'cfg.detector = "mediapipe_hybrid_live";' in src
    assert "mediapipe_cpu_live" not in src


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
                src.index("public static void release()")]
    assert "enabled = false;" in reset
    assert "generation++;" in reset
    assert "MaskPose.releaseEncoder();" in reset
    assert "glDelete" not in reset
    # Reset must become visible to the encoder thread immediately.
    assert "private static volatile boolean enabled;" in src
    # Mirror support was removed together with the setting.
    assert "uMirror" not in src
    assert "mirrorX" not in src


def test_overlay_snapshot_reflection_is_resilient():
    src = source()
    assert "findField(" in src
    assert "getDeclaredField" in src
    assert "IDENTITY4" in src
    assert "DEFAULT_UV" in src
    assert "captureFailures" in src


def test_capture_uses_the_encoder_transform_without_a_shader_flip():
    src = source()
    # The capture must render exactly the same frame as the encoder.  A
    # texture-space flip does not commute with mvpMatrix's 90/270-degree
    # rotation, which rotated the tracked face and the mask.
    assert "vUv = t.xy;" in src
    assert "vUv = vec2(t.x, 1.0 - t.y);" not in src
    # glReadPixels returns bottom-up rows; they are flipped once, in software.
    assert "(capSize - 1 - y) * w" in src


def test_overlay_has_a_camera_gate_that_keeps_the_worker():
    src = source()
    assert "private static volatile boolean cameraAllowed = true;" in src
    assert "public static void setCameraAllowed(boolean allowed)" in src
    on_frame = src[src.index("public static void onFrame"):
                   src.index("public static void reset()")]
    assert "!cameraAllowed" in on_frame
    capture = src[src.index("private static void capture(Object frame)"):
                  src.index("private static Capture reserveCapture()")]
    assert "!cameraAllowed" in capture
    worker = src[src.index("public void run()", src.index("private static final class Worker")):
                 src.index("private void readPixels(Capture shot)")]
    assert worker.count("if (!cameraAllowed)") >= 2
    # Closing the gate on the UI thread must not delete GL resources.
    gate = src[src.index("public static void setCameraAllowed(boolean allowed)"):
               src.index("public static void release()")]
    assert "glDelete" not in gate
    assert "MaskPose.clearEncoder();" in gate


def test_mp_fast_has_hybrid_and_precise_modes():
    src = mp_fast_source()
    assert "boolean fastStage" in src
    assert "if (!fastStage)" in src
    assert "private Result heavyCall" in src
    assert "MpDetector detector = landmarks;" in src
    assert "detector == null" in src
    # The UI and diagnostics no longer expose the removed BlazeFace name.
    assert "BlazeFace" not in src
    assert "FaceDetector + " in src


def test_entry_selects_hybrid_or_precise_mediapipe_backend():
    src = REBUILD.read_text(encoding="utf-8")
    assert '"mediapipe_hybrid"' in src
    assert '"mediapipe_fast"' in src          # legacy alias from old configs
    assert '"_live"' in src                   # live cadence for both modes
    assert "Lwq/facemask/MpFastBackend;-><init>" in src
    assert "(Lwq/facemask/MpDetector;Ljava/lang/Object;Ljava/io/File;ZZ)V" in src
    # Both modes need the landmark detector; the precise mode simply does not
    # initialise the fast FaceDetector stage.
    assert "MpDetector;->open" in src
    # The 6-register range is the 5-argument constructor + this.
    assert "{v0 .. v6}, Lwq/facemask/MpFastBackend;-><init>" not in src
    assert src.count("{v0 .. v5}, Lwq/facemask/MpFastBackend;-><init>") == 1


def test_prepare_video_prefers_the_ready_encoder_overlay():
    src = (ROOT / "facemask.py").read_text(encoding="utf-8")
    body = src[src.index("def _on_prepare_video"):]
    ready = body.index("if ready and self._overlay_used:")
    blocked = body.index('getattr(self, "_camera_blocked", False)')
    assert ready < blocked
    switch = src[src.index("def _on_camera_switch"):src.index("def _start_live_preview")]
    assert "_set_overlay_camera(allowed)" in switch
    assert "_reset_overlay()" not in switch
