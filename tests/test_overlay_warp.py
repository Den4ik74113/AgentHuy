"""Guards the per-frame overlay warp wiring in the Java helper.

CI does not compile the Java helpers, so these source checks make sure the
texture is sampled in the same orientation as the pose and that the warp
matrix is uploaded in the column-major layout GLES2 expects.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OVERLAY = ROOT / "tools" / "java" / "wq" / "facemask" / "EncoderMaskOverlay.java"


def source():
    return OVERLAY.read_text(encoding="utf-8")


def test_texture_keeps_image_orientation():
    src = source()
    assert "vUv = vec2(u, p.y);" in src
    assert "vUv = vec2(u, 1.0 - p.y);" not in src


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
