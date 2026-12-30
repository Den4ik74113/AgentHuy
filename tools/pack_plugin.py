"""Сборка плагинов: facemask.py → dist/facemask.plugin, switch_cut.py → dist/switch_cut.plugin.

Оба .plugin — обычный Python-текст, не архив. dex/so уже встроены в исходники
(DEX_B64 / CORE_SO_B64); сборка проверяет их целостность и кладёт исходник в dist.
Запускается в GitHub Actions (CI).
"""
import base64
import hashlib
import os
import re
import sys
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PLUGINS = (
    ("facemask", (("DEX_B64", b"dex\n"), ("CORE_SO_B64", b"\x7fELF"))),
    ("switch_cut", (("DEX_B64", b"dex\n"),)),
)


def main():
    dist = os.path.join(ROOT, "dist")
    os.makedirs(dist, exist_ok=True)
    for stem, blobs in PLUGINS:
        raw_src = open(os.path.join(ROOT, stem + ".py"), "rb").read()
        src = raw_src.decode("utf-8")
        for name, magic in blobs:
            m = re.search(name + r' = """(.*?)"""', src, re.S)
            if not m:
                sys.exit("%s: блоб не найден: %s" % (stem, name))
            raw = zlib.decompress(base64.b64decode("".join(m.group(1).split())))
            if not raw.startswith(magic):
                sys.exit("%s: блоб повреждён: %s" % (stem, name))
            print("%s %s: %d байт, sha256=%s" % (
                stem, name, len(raw), hashlib.sha256(raw).hexdigest()[:16]))
        out = os.path.join(dist, stem + ".plugin")
        with open(out, "wb") as f:
            f.write(raw_src)
        if open(out, "rb").read() != raw_src:
            sys.exit("%s: собранный файл отличается от исходника" % stem)
        if raw_src[:2] == b"PK":
            sys.exit("%s: плагин не должен быть архивом" % stem)
        print("собран (raw Python):", out, os.path.getsize(out), "байт")


if __name__ == "__main__":
    main()
