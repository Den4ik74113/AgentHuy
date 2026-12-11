"""Сборка плагина: facemask.py → dist/facemask.plugin (zip).

dex и so уже встроены в facemask.py (DEX_B64 / CORE_SO_B64); сборка проверяет
их целостность и упаковывает плагин. Запускается в GitHub Actions (CI).
"""
import base64
import hashlib
import os
import re
import sys
import zipfile
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "facemask.py")


def main():
    src = open(SRC, encoding="utf-8").read()
    for name, magic in (("DEX_B64", b"dex\n"), ("CORE_SO_B64", b"\x7fELF")):
        m = re.search(name + r' = """(.*?)"""', src, re.S)
        if not m:
            sys.exit("блоб не найден: " + name)
        raw = zlib.decompress(base64.b64decode("".join(m.group(1).split())))
        if not raw.startswith(magic):
            sys.exit("блоб повреждён: " + name)
        print("%s: %d байт, sha256=%s" % (name, len(raw), hashlib.sha256(raw).hexdigest()[:16]))
    dist = os.path.join(ROOT, "dist")
    os.makedirs(dist, exist_ok=True)
    out = os.path.join(dist, "facemask.plugin")
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        z.write(SRC, "facemask.py")
    print("собран:", out, os.path.getsize(out), "байт")


if __name__ == "__main__":
    main()
