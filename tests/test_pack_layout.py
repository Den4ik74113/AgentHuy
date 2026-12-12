"""Пакет MediaPipe: выбор ABI и совместимость mp.jar ↔ .so."""
import os
import zipfile

import facemask as fm


def _make_jar(path, marker):
    with zipfile.ZipFile(path, "w") as z:
        z.writestr("classes.dex", b"dex\n035\x00" + marker)
    return str(path)


def test_mp_jni_name_by_jar(tmp_path):
    old = _make_jar(tmp_path / "old.jar", b"mediapipe_tasks_vision_jni")
    new = _make_jar(tmp_path / "new.jar", b"mediapipe_tasks_jni")
    assert fm.FaceMaskPlugin._mp_jni_name(old) == "libmediapipe_tasks_vision_jni.so"
    assert fm.FaceMaskPlugin._mp_jni_name(new) == "libmediapipe_tasks_jni.so"


def test_pack_so_map_flat(tmp_path):
    lib = tmp_path / "lib"
    lib.mkdir()
    so = lib / "libmediapipe_tasks_jni.so"
    so.write_bytes(b"\x7fELF")
    m = fm.FaceMaskPlugin._pack_so_map(str(lib), ["arm64-v8a"])
    assert list(m) == ["libmediapipe_tasks_jni.so"]
    assert os.path.abspath(m["libmediapipe_tasks_jni.so"][0]) == os.path.abspath(so)


def test_pack_so_map_prefers_current_abi(tmp_path):
    lib = tmp_path / "lib"
    (lib / "x86_64").mkdir(parents=True)
    (lib / "arm64-v8a").mkdir()
    bad = lib / "x86_64" / "libmediapipe_tasks_jni.so"
    good = lib / "arm64-v8a" / "libmediapipe_tasks_jni.so"
    bad.write_bytes(b"\x7fELF-bad")
    good.write_bytes(b"\x7fELF-good")
    m = fm.FaceMaskPlugin._pack_so_map(str(lib), ["arm64-v8a", "x86_64"])
    assert os.path.abspath(m["libmediapipe_tasks_jni.so"][0]) == os.path.abspath(good)


def test_pack_so_map_skips_foreign_abi(tmp_path):
    lib = tmp_path / "lib"
    (lib / "x86_64").mkdir(parents=True)
    (lib / "x86_64" / "libmediapipe_tasks_jni.so").write_bytes(b"\x7fELF-bad")
    assert fm.FaceMaskPlugin._pack_so_map(str(lib), ["arm64-v8a"]) == {}


def test_pack_so_map_keeps_both_jni_names(tmp_path):
    lib = tmp_path / "lib"
    lib.mkdir()
    (lib / "libmediapipe_tasks_jni.so").write_bytes(b"\x7fELF-new")
    (lib / "libmediapipe_tasks_vision_jni.so").write_bytes(b"\x7fELF-old")
    m = fm.FaceMaskPlugin._pack_so_map(str(lib), ["arm64-v8a"])
    assert sorted(m) == ["libmediapipe_tasks_jni.so", "libmediapipe_tasks_vision_jni.so"]


def test_loader_tag_changes_with_dex_hash():
    a = fm.FaceMaskPlugin._loader_tag("aaaaaaaaaa", "11111111", "22222222", "3333333333")
    b = fm.FaceMaskPlugin._loader_tag("bbbbbbbbbb", "11111111", "22222222", "3333333333")
    assert a != b
    assert a == "aaaaaaaaaa_11111111_22222222_3333333333"
    assert b.startswith("bbbbbbbbbb_")
