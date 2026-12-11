"""Целостность встроенных dex/so: блобы не должны меняться при правках Python-кода."""
import base64
import hashlib
import zlib

import facemask as fm


def test_dex_blob_intact():
    raw = zlib.decompress(base64.b64decode(fm.DEX_B64.strip()))
    assert raw[:4] == b"dex\n"
    assert len(raw) == 108108
    assert hashlib.sha256(raw).hexdigest() == "8a11a9937a97570c6892bfeb0e7643b2238860442dc02bf5bdc388740f905fd7"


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
    assert fm.__version__ == "1.7.0"
    assert fm.DEX_VERSION == "1.6"  # dex не менялся — версия ядра прежняя
