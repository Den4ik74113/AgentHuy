import struct


def _box(t, payload=b""):
    return struct.pack(">I", 8 + len(payload)) + t + payload


def test_complete_mp4(plugin, tmp_path):
    good = _box(b"ftyp", b"isom") + _box(b"mdat", b"x" * 100) + _box(b"moov", b"y" * 50)
    f = tmp_path / "a.mp4"
    f.write_bytes(good)
    assert plugin._mp4_ready(str(f)) is True


def test_truncated_mp4(plugin, tmp_path):
    good = _box(b"ftyp", b"isom") + _box(b"mdat", b"x" * 100) + _box(b"moov", b"y" * 50)
    f = tmp_path / "b.mp4"
    f.write_bytes(good[:-10])
    assert plugin._mp4_ready(str(f)) is False


def test_no_moov(plugin, tmp_path):
    f = tmp_path / "c.mp4"
    f.write_bytes(_box(b"ftyp", b"isom") + _box(b"mdat", b"x" * 10))
    assert plugin._mp4_ready(str(f)) is False


def test_missing_file(plugin, tmp_path):
    assert plugin._mp4_ready(str(tmp_path / "нет.mp4")) is False


def test_mp4_duration(plugin, tmp_path):
    # moov/mvhd: version 0, timescale 1000, duration 9000 -> 9.0 с
    mvhd = _box(b"mvhd", struct.pack(">B3xIIII", 0, 0, 0, 1000, 9000) + b"\x00" * 64)
    data = _box(b"ftyp", b"isom") + _box(b"mdat", b"x" * 32) + _box(b"moov", mvhd)
    f = tmp_path / "d.mp4"
    f.write_bytes(data)
    assert abs(plugin._mp4_duration(str(f)) - 9.0) < 0.001


def test_mp4_duration_bad_file(plugin, tmp_path):
    f = tmp_path / "bad.mp4"
    f.write_bytes(b"not an mp4")
    assert plugin._mp4_duration(str(f)) == 0.0
