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
