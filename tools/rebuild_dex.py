"""Rebuild the embedded core dex with the MediaPipe GPU/CPU fixes.

This is a maintainer tool. Run it with --tools pointing to a directory that
contains smali-2.5.2.jar, baksmali-2.5.2.jar and their dependencies. CI remains
the source of truth for tests and for the final raw-Python plugin.

What it does:
  1. extracts DEX_B64 from facemask.py;
  2. disassembles it with baksmali;
  3. fixes Entry.lambda$ensureBackends$0 (GPU flag was inverted);
  4. records a GPU->CPU fallback reason in MpDetector.name();
  5. assembles a new dex with smali;
  6. updates DEX_B64, DEX_VERSION and tests/test_blobs.py.
"""
import argparse
import base64
import hashlib
import os
import re
import shutil
import struct
import subprocess
import sys
import textwrap
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FACE = ROOT / "facemask.py"
TEST_BLOBS = ROOT / "tests" / "test_blobs.py"
BUILD = ROOT / "build" / "dex-rebuild"

OLD_VERSION = "1.8.6"
NEW_VERSION = "1.8.7"
OLD_DEX_VERSION = "2.2"
NEW_DEX_VERSION = "2.3"


def fail(msg):
    raise SystemExit(msg)


def replace_once(text, old, new, label):
    count = text.count(old)
    if count != 1:
        fail("%s: expected 1 occurrence, found %d" % (label, count))
    return text.replace(old, new, 1)


def extract_dex(source):
    m = re.search(r'DEX_B64 = """(.*?)"""', source, re.S)
    if not m:
        fail("DEX_B64 not found in facemask.py")
    raw = zlib.decompress(base64.b64decode("".join(m.group(1).split())))
    if raw[:4] != b"dex\n":
        fail("DEX_B64 does not contain a dex file")
    return raw


def validate_dex(raw):
    if len(raw) < 112 or raw[:4] != b"dex\n":
        fail("not a dex file")
    if struct.unpack_from("<I", raw, 32)[0] != len(raw):
        fail("dex file_size does not match actual size")
    if hashlib.sha1(raw[32:]).digest() != raw[12:32]:
        fail("dex SHA-1 signature is invalid")
    if (zlib.adler32(raw[12:]) & 0xFFFFFFFF) != struct.unpack_from("<I", raw, 8)[0]:
        fail("dex adler32 checksum is invalid")


def update_dex_blob(source, raw):
    blob = base64.b64encode(zlib.compress(raw, 9)).decode("ascii")
    wrapped = "\n".join(textwrap.wrap(blob, 100))
    new, count = re.subn(
        r'(DEX_B64 = """\n).*?(\n""")',
        lambda m: m.group(1) + wrapped + m.group(2),
        source,
        count=1,
        flags=re.S,
    )
    if count != 1:
        fail("could not replace DEX_B64")
    return new


def patch_entry(path):
    text = path.read_text(encoding="utf-8")

    # mediapipe_cpu used to pass true (= GPU), while every other MediaPipe
    # mode passed false (= CPU).  That is the reported "GPU selected, CPU used".
    old = (
        '    const-string v1, "mediapipe_cpu"\n\n'
        "    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_29\n\n"
        "    const/4 v1, 0x1\n\n"
        "    goto :goto_2a\n\n"
        "    :cond_29\n"
        "    const/4 v1, 0x0\n"
    )
    new = (
        '    const-string v1, "mediapipe_cpu"\n\n'
        "    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_29\n\n"
        "    const/4 v1, 0x0\n\n"
        "    goto :goto_2a\n\n"
        "    :cond_29\n"
        "    const/4 v1, 0x1\n"
    )
    text = replace_once(text, old, new, "Entry GPU flag")

    old = (
        ".method public static version()Ljava/lang/String;\n"
        "    .registers 1\n\n"
        '    const-string v0, "2.2"'
    )
    new = (
        ".method public static version()Ljava/lang/String;\n"
        "    .registers 1\n\n"
        '    const-string v0, "2.3"'
    )
    text = replace_once(text, old, new, "Entry.version")
    path.write_text(text, encoding="utf-8")


def patch_mp_detector(path):
    text = path.read_text(encoding="utf-8")

    old = '.field private static final P:Ljava/lang/String; = "com.google.mediapipe."'
    new = old + "\n\n.field private static lastGpuError:Ljava/lang/String;"
    text = replace_once(text, old, new, "MpDetector.lastGpuError field")

    old = (
        ".method static open(Ljava/lang/Object;Ljava/io/File;Z)Lwq/facemask/MpDetector;\n"
        "    .registers 15\n"
        "    .annotation system Ldalvik/annotation/Throws;\n"
        "        value = {\n"
        "            Ljava/lang/Exception;\n"
        "        }\n"
        "    .end annotation\n\n"
        "    .line 24"
    )
    new = (
        ".method static open(Ljava/lang/Object;Ljava/io/File;Z)Lwq/facemask/MpDetector;\n"
        "    .registers 15\n"
        "    .annotation system Ldalvik/annotation/Throws;\n"
        "        value = {\n"
        "            Ljava/lang/Exception;\n"
        "        }\n"
        "    .end annotation\n\n"
        "    const/4 v0, 0x0\n\n"
        "    sput-object v0, Lwq/facemask/MpDetector;->lastGpuError:Ljava/lang/String;\n\n"
        "    .line 24"
    )
    text = replace_once(text, old, new, "MpDetector.open clear lastGpuError")

    # Preserve CPU fallback, but record why it happened.  The exception text is
    # stored after the recursive CPU open so the recursive call cannot clear it.
    old = (
        "    :catchall_140\n"
        "    move-exception v8\n\n"
        "    if-eqz p2, :cond_149\n\n"
        "    const/4 v9, 0x0\n\n"
        "    invoke-static {p0, v11, v9}, Lwq/facemask/MpDetector;->open(Ljava/lang/Object;Ljava/io/File;Z)Lwq/facemask/MpDetector;\n\n"
        "    move-result-object v8\n\n"
        "    return-object v8"
    )
    new = (
        "    :catchall_140\n"
        "    move-exception v8\n\n"
        "    if-eqz p2, :cond_149\n\n"
        "    invoke-virtual {v8}, Ljava/lang/Throwable;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v8\n\n"
        "    const/4 v9, 0x0\n\n"
        "    invoke-static {p0, v11, v9}, Lwq/facemask/MpDetector;->open(Ljava/lang/Object;Ljava/io/File;Z)Lwq/facemask/MpDetector;\n\n"
        "    move-result-object v9\n\n"
        "    sput-object v8, Lwq/facemask/MpDetector;->lastGpuError:Ljava/lang/String;\n\n"
        "    return-object v9"
    )
    text = replace_once(text, old, new, "MpDetector GPU fallback diagnostic")

    old = (
        ".method public name()Ljava/lang/String;\n"
        "    .registers 2\n\n"
        "    iget-boolean v0, p0, Lwq/facemask/MpDetector;->gpu:Z\n\n"
        "    if-eqz v0, :cond_7\n\n"
        '    const-string v0, "MediaPipe GPU"\n\n'
        "    return-object v0\n\n"
        "    :cond_7\n"
        '    const-string v0, "MediaPipe CPU"\n\n'
        "    return-object v0\n"
        ".end method"
    )
    new = (
        ".method public name()Ljava/lang/String;\n"
        "    .registers 3\n\n"
        "    iget-boolean v0, p0, Lwq/facemask/MpDetector;->gpu:Z\n\n"
        "    if-eqz v0, :cond_gpu\n\n"
        "    sget-object v0, Lwq/facemask/MpDetector;->lastGpuError:Ljava/lang/String;\n\n"
        "    if-eqz v0, :cond_cpu\n\n"
        "    new-instance v1, Ljava/lang/StringBuilder;\n\n"
        "    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V\n\n"
        '    const-string v2, "MediaPipe CPU (GPU: "\n\n'
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        '    const-string v2, ")"\n\n'
        "    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n\n"
        "    :cond_cpu\n"
        '    const-string v0, "MediaPipe CPU"\n\n'
        "    return-object v0\n\n"
        "    :cond_gpu\n"
        '    const-string v0, "MediaPipe GPU"\n\n'
        "    return-object v0\n"
        ".end method"
    )
    text = replace_once(text, old, new, "MpDetector.name diagnostics")
    path.write_text(text, encoding="utf-8")


def update_test_blobs(text, raw):
    old_size = 109880
    old_sha = "55b2ae1d77e57dee54098297e609883e52b3baf7ab351f8953f1fe28be728186"
    new_size = len(raw)
    new_sha = hashlib.sha256(raw).hexdigest()
    old = "    assert len(raw) == %d\n    assert hashlib.sha256(raw).hexdigest() == \"%s\"" % (old_size, old_sha)
    new = "    assert len(raw) == %d\n    assert hashlib.sha256(raw).hexdigest() == \"%s\"" % (new_size, new_sha)
    text = replace_once(text, old, new, "test_blobs dex size/hash")

    old = (
        '    assert fm.__version__ == "%s"\n'
        '    assert fm.DEX_VERSION == "%s"  # dex: исправлен VerifyError в MpDetector.<init>'
        % (OLD_VERSION, OLD_DEX_VERSION)
    )
    new = (
        '    assert fm.__version__ == "%s"\n'
        '    assert fm.DEX_VERSION == "%s"  # dex: исправлен выбор GPU/CPU + причина fallback'
        % (NEW_VERSION, NEW_DEX_VERSION)
    )
    text = replace_once(text, old, new, "test_blobs versions")
    return text


def java(tools, main, args):
    jars = sorted(str(p) for p in Path(tools).glob("*.jar"))
    if not jars:
        fail("no smali jars in %s" % tools)
    cp = os.pathsep.join(jars)
    subprocess.run(["java", "-cp", cp, main] + args, check=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tools", required=False, default=os.environ.get("SMALI_TOOLS", ""),
                    help="directory with smali/baksmali and dependencies")
    ap.add_argument("--dry-run", action="store_true", help="only patch smali, do not assemble")
    args = ap.parse_args()

    legacy = FACE.read_text(encoding="utf-8")
    raw = extract_dex(legacy)
    validate_dex(raw)

    if BUILD.exists():
        shutil.rmtree(BUILD)
    BUILD.mkdir(parents=True)
    old_dex = BUILD / "classes-old.dex"
    old_dex.write_bytes(raw)

    if not args.tools:
        fail("--tools is required (or set SMALI_TOOLS)")
    smali_dir = BUILD / "smali"
    java(args.tools, "org.jf.baksmali.Main", ["d", str(old_dex), "-o", str(smali_dir)])

    patch_entry(smali_dir / "wq" / "facemask" / "Entry.smali")
    patch_mp_detector(smali_dir / "wq" / "facemask" / "MpDetector.smali")
    print("smali patched")

    if args.dry_run:
        print("dry run: assembly skipped")
        return

    new_dex = BUILD / "classes-new.dex"
    java(args.tools, "org.jf.smali.Main", ["assemble", str(smali_dir), "-o", str(new_dex)])
    raw_new = new_dex.read_bytes()
    validate_dex(raw_new)

    if raw_new == raw:
        fail("rebuilt dex is identical to the old one")

    text = update_dex_blob(legacy, raw_new)
    text = replace_once(text, '__version__ = "%s"' % OLD_VERSION,
                        '__version__ = "%s"' % NEW_VERSION, "facemask version")
    text = replace_once(text, 'DEX_VERSION = "%s"' % OLD_DEX_VERSION,
                        'DEX_VERSION = "%s"' % NEW_DEX_VERSION, "facemask DEX_VERSION")
    FACE.write_text(text, encoding="utf-8")

    test_text = update_test_blobs(TEST_BLOBS.read_text(encoding="utf-8"), raw_new)
    TEST_BLOBS.write_text(test_text, encoding="utf-8")

    print("new dex: %d bytes, sha256=%s" % (len(raw_new), hashlib.sha256(raw_new).hexdigest()))
    print("facemask.py updated: %s / dex %s" % (NEW_VERSION, NEW_DEX_VERSION))


if __name__ == "__main__":
    main()
