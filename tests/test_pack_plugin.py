"""Сборка .plugin: это обычный Python-исходник, а не zip-архив."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def test_pack_is_raw_python():
    subprocess.run(
        [sys.executable, str(ROOT / "tools" / "pack_plugin.py")],
        cwd=str(ROOT),
        check=True,
        capture_output=True,
    )
    for stem in ("facemask", "switch_cut"):
        data = (ROOT / "dist" / (stem + ".plugin")).read_bytes()
        assert not data.startswith(b"PK")
        assert data.startswith(b"# -*- coding: utf-8 -*-")
        assert data == (ROOT / (stem + ".py")).read_bytes()
