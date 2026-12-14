"""Целостность встроенных dex/so: блобы не должны меняться при правках Python-кода."""
import base64
import hashlib
import struct
import zlib

import facemask as fm


def test_dex_blob_intact():
    raw = zlib.decompress(base64.b64decode(fm.DEX_B64.strip()))
    assert raw[:4] == b"dex\n"
    assert len(raw) == 174852
    assert hashlib.sha256(raw).hexdigest() == "382827f444630c45f0e0f6c20c0859912f89a6b3e45b8a52c767abf331c4420c"
    # Заголовок DEX: размер, SHA-1 подпись и adler32-контрольная сумма.
    assert struct.unpack_from("<I", raw, 32)[0] == len(raw)
    assert hashlib.sha1(raw[32:]).digest() == raw[12:32]
    assert (zlib.adler32(raw[12:]) & 0xffffffff) == struct.unpack_from("<I", raw, 8)[0]


def test_core_so_blob_intact():
    raw = zlib.decompress(base64.b64decode(fm.CORE_SO_B64.strip()))
    assert raw[:4] == b"\x7fELF"
    assert len(raw) == 362120
    assert hashlib.sha256(raw).hexdigest() == "d2e67a75d6f0fde44280eaa60e7e592ebd8da9705e5c203d00658c364c393b57"


def test_blob_cache_reuses():
    a = fm._blob("dex", fm.DEX_B64)
    b = fm._blob("dex", fm.DEX_B64)
    assert a is b


def test_version_bumped():
    assert fm.__version__ == "1.13.0"
    assert fm.DEX_VERSION == "2.20"  # dex: single MediaPipe Landmarker + post-processing mask
