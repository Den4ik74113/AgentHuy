"""Сборка плагина: facemask.py → dist/facemask.plugin (обычный Python-текст, не архив).

dex и so уже встроены в facemask.py (DEX_B64 / CORE_SO_B64); сборка проверяет
их целостность и кладёт исходник в dist как .plugin. Запускается в GitHub Actions (CI).
"""
import base64
import hashlib
import os
import re
import sys
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "facemask.py")


def main():
    raw_src = open(SRC, "rb").read()
    src = raw_src.decode("utf-8")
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
    with open(out, "wb") as f:
        f.write(raw_src)
    if open(out, "rb").read() != raw_src:
        sys.exit("собранный файл отличается от исходника")
    if raw_src[:2] == b"PK":
        sys.exit("плагин не должен быть архивом")
    print("собран (raw Python):", out, os.path.getsize(out), "байт")


if __name__ == "__main__":
    main()
