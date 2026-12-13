"""Guards the per-frame overlay warp wiring in the Java helper.

CI does not compile the Java helpers, so these source checks make sure the
texture is sampled in the same orientation as the pose and that the warp
matrix is uploaded in the column-major layout GLES2 expects.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OVERLAY = ROOT / "tools" / "java" / "wq" / "facemask" / "EncoderMaskOverlay.java"
MP_FAST = ROOT / "tools" / "java" / "wq" / "facemask" / "MpFastBackend.java"
REBUILD = ROOT / "tools" / "rebuild_dex.py"


def source():
    return OVERLAY.read_text(encoding="utf-8")


def mp_fast_source():
    return MP_FAST.read_text(encoding="utf-8")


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


def test_mp_fast_can_run_without_landmark_model():
    src = mp_fast_source()
    assert "boolean fastOnly" in src
    assert "private Result heavyCall" in src
    assert "MpDetector detector = landmarks;" in src
    assert "detector == null" in src
    assert "if (landmarks != null)" in src


def test_entry_selects_fast_backend_without_opening_landmarks():
    src = REBUILD.read_text(encoding="utf-8")
    assert '"mediapipe_fast"' in src
    assert "Lwq/facemask/MpFastBackend;-><init>" in src
    assert "(Lwq/facemask/MpDetector;Ljava/lang/Object;Ljava/io/File;ZZ)V" in src
    # BlazeFace-only mode must not call MpDetector.open on the fast path.
    fast = src[src.index('const-string v1, "mediapipe_fast"'):
               src.index(":cond_heavy")]
    assert "MpDetector;->open" not in fast
    # The 5-argument constructor occupies six registers (this + 5 args).
    # A 7-register range would make the dex fail verification on device.
    assert "{v0 .. v6}, Lwq/facemask/MpFastBackend;-><init>" not in src
    assert src.count("{v0 .. v5}, Lwq/facemask/MpFastBackend;-><init>") == 2
