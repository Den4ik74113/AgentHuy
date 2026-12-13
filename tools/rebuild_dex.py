"""Rebuild the embedded core dex with the speed/preview changes.

This is a maintainer tool. Run it with --tools pointing to a directory that
contains smali-2.5.2.jar, baksmali-2.5.2.jar and their dependencies. CI remains
the source of truth for tests and for the final raw-Python plugin.

What it does:
  1. extracts DEX_B64 from facemask.py;
  2. disassembles it with baksmali;
  3. merges the helper classes from tools/dex-extra (MpFastBackend,
     LivePreview, EncoderMaskOverlay, MaskPose, AudioSync, SettingsPreview)
     that are compiled from tools/java;
  4. forces MediaPipe CPU, builds the fast two-stage backend and keeps the
     live-preview engine in sync with the final render;
  5. fixes the cascade reuse gate and raises the I-frame interval;
  6. assembles a new dex with smali;
  7. updates DEX_B64, DEX_VERSION and tests/test_blobs.py.

The patches are idempotent, so the tool can also be used for a maintenance
rebuild without a version bump (set OLD/NEW versions equal first).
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
EXTRA_SMALI = ROOT / "tools" / "dex-extra"

OLD_VERSION = "1.10.9"
NEW_VERSION = "1.10.9"
OLD_DEX_VERSION = "2.11"
NEW_DEX_VERSION = "2.11"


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

    old = (
        ".method public static version()Ljava/lang/String;\n"
        "    .registers 1\n\n"
        '    const-string v0, "%s"' % OLD_DEX_VERSION
    )
    new = (
        ".method public static version()Ljava/lang/String;\n"
        "    .registers 1\n\n"
        '    const-string v0, "%s"' % NEW_DEX_VERSION
    )
    text = replace_once(text, old, new, "Entry.version")

    # LivePreview runs in the plugin dex and needs the loaders installed.
    if ".method private static ensureLoader()V" in text:
        text = text.replace(
            ".method private static ensureLoader()V",
            ".method public static ensureLoader()V",
            1,
        )

    # GPU is gone from the UI: every MediaPipe mode uses the CPU delegate.
    # The old equality test selected the GPU delegate for mediapipe_gpu and
    # for the legacy "mediapipe" value; drop it entirely.
    old_gpu = (
        '    const-string v1, "mediapipe_cpu"\n\n'
        "    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_29\n\n"
        "    const/4 v1, 0x0\n\n"
        "    goto :goto_2a\n\n"
        "    :cond_29\n\n"
        "    const/4 v1, 0x1\n\n"
        "    :goto_2a\n\n"
    )
    if old_gpu in text:
        text = text.replace(old_gpu, "    const/4 v1, 0x0\n\n", 1)
    elif "const/4 v1, 0x1\n\n    .line 37" in text:
        # Older shape: keep it from ever selecting the GPU delegate.
        text = text.replace(
            "const/4 v1, 0x1\n\n    .line 37",
            "const/4 v1, 0x0\n\n    .line 37",
            1,
        )

    # MediaPipe: every variant (recorded circles and the live preview) goes
    # through the two-stage backend.  It keeps one BlazeFace pass per call and
    # refreshes the heavy landmark model on its own worker thread.
    if "Lwq/facemask/MpFastBackend;-><init>" not in text:
        old_wrap = (
            '    const-string v1, "mediapipe_cpu_live"\n\n'
            "    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v1\n\n"
            "    if-nez v1, :cond_3b\n\n"
            "    return-object v0\n\n"
            "    :cond_3b\n"
            "    new-instance v1, Lwq/facemask/AsyncBackend;\n\n"
            "    invoke-direct {v1, v0}, Lwq/facemask/AsyncBackend;-><init>(Lwq/facemask/FaceBackend;)V\n\n"
            "    return-object v1\n"
        )
        new_wrap = (
            "    move-object v4, v0\n\n"
            "    invoke-static {}, Lwq/facemask/Entry;->context()Ljava/lang/Object;\n\n"
            "    move-result-object v2\n\n"
            "    new-instance v0, Ljava/io/File;\n\n"
            "    sget-object v1, Lwq/facemask/Entry;->packDir:Ljava/lang/String;\n\n"
            '    const-string v3, "face_landmarker.task"\n\n'
            "    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V\n\n"
            '    const-string v3, "mediapipe_cpu_live"\n\n'
            "    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
            "    move-result v3\n\n"
            "    new-instance v1, Lwq/facemask/MpFastBackend;\n\n"
            "    invoke-direct {v1, v4, v2, v0, v3}, Lwq/facemask/MpFastBackend;-><init>"
            "(Lwq/facemask/MpDetector;Ljava/lang/Object;Ljava/io/File;Z)V\n\n"
            "    return-object v1\n"
        )
        text = replace_once(text, old_wrap, new_wrap, "Entry fast backend")
        text = replace_once(
            text,
            ".method static synthetic lambda$ensureBackends$0"
            "(Ljava/lang/String;Lwq/facemask/Config;)Lwq/facemask/FaceBackend;\n"
            "    .registers 5\n",
            ".method static synthetic lambda$ensureBackends$0"
            "(Ljava/lang/String;Lwq/facemask/Config;)Lwq/facemask/FaceBackend;\n"
            "    .registers 7\n",
            "Entry fast backend registers",
        )

    path.write_text(text, encoding="utf-8")


def patch_mp_detector(path):
    text = path.read_text(encoding="utf-8")

    # Dex 2.4 already has the corrected name(); keep the patch idempotent.
    start = text.find(".method public name()")
    end = text.find(".end method", start)
    block = text[start:end] if start >= 0 and end > start else ""
    if (
        "if-eqz v0, :cond_" in block
        and block.find('"MediaPipe GPU"') >= 0
        and block.find('"MediaPipe GPU"') < block.find('"MediaPipe CPU"')
    ):
        return

    # Dex 2.3 had the branches swapped: gpu=false returned "MediaPipe GPU"
    # and gpu=true returned the CPU label.  Fix the gate, keep the fallback
    # reason (lastGpuError) but only for the CPU side.
    old = (
        ".method public name()Ljava/lang/String;\n"
        "    .registers 3\n\n"
        "    iget-boolean v0, p0, Lwq/facemask/MpDetector;->gpu:Z\n\n"
        "    if-eqz v0, :cond_22\n\n"
        "    sget-object v0, Lwq/facemask/MpDetector;->lastGpuError:Ljava/lang/String;\n\n"
        "    if-eqz v0, :cond_1f\n\n"
        "    new-instance v1, Ljava/lang/StringBuilder;\n\n"
        "    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V\n\n"
        '    const-string p0, "MediaPipe CPU (GPU: "\n\n'
        "    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        '    const-string p0, ")"\n\n'
        "    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n"
        "    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n\n"
        "    :cond_1f\n"
        '    const-string v0, "MediaPipe CPU"\n\n'
        "    return-object v0\n\n"
        "    :cond_22\n"
        '    const-string v0, "MediaPipe GPU"\n\n'
        "    return-object v0\n"
        ".end method"
    )
    new = (
        ".method public name()Ljava/lang/String;\n"
        "    .registers 3\n\n"
        "    iget-boolean v0, p0, Lwq/facemask/MpDetector;->gpu:Z\n\n"
        "    if-eqz v0, :cond_cpu\n\n"
        '    const-string v0, "MediaPipe GPU"\n\n'
        "    return-object v0\n\n"
        "    :cond_cpu\n"
        "    sget-object v0, Lwq/facemask/MpDetector;->lastGpuError:Ljava/lang/String;\n\n"
        "    if-eqz v0, :cond_cpu2\n\n"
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
        "    :cond_cpu2\n"
        '    const-string v0, "MediaPipe CPU"\n\n'
        "    return-object v0\n"
        ".end method"
    )
    text = replace_once(text, old, new, "MpDetector.name diagnostics")
    path.write_text(text, encoding="utf-8")


def patch_face_tracker(path):
    text = path.read_text(encoding="utf-8")

    # Dex 2.4 removed the hasEyes() guard but left the branch inverted:
    # frameNo % N == 0 jumped to the reuse path, so detection still ran on
    # N-1 of every N frames.  Jump to reuse when the remainder is non-zero,
    # and fall through to detection on multiples of N.
    pattern = re.compile(
        r"(    rem-int v10, v2, v9\n\n    )if-eqz( v10, :cond_[0-9a-f]+)"
    )
    if "    rem-int v10, v2, v9\n\n    if-nez v10, :cond_" in text:
        return
    text, count = pattern.subn(r"\1if-nez\2", text, count=1)
    if count != 1:
        fail("FaceTracker cascade branch: expected 1 occurrence, found %d" % count)
    path.write_text(text, encoding="utf-8")


def patch_mask_engine(path):
    text = path.read_text(encoding="utf-8")

    # "auto" used to map to GPU-first MediaPipe.  On real devices the LiteRT
    # GPU delegate starts ~8 s and is slower per frame than CPU, so auto now
    # picks the CPU delegate; GPU is no longer selectable at all.
    if 'const-string v0, "mediapipe_cpu"' in text:
        return
    old = (
        '    if-eqz v1, :cond_37\n\n'
        '    const-string v0, "mediapipe"\n\n'
        "    :cond_37"
    )
    new = (
        '    if-eqz v1, :cond_37\n\n'
        '    const-string v0, "mediapipe_cpu"\n\n'
        "    :cond_37"
    )
    text = replace_once(text, old, new, "MaskEngine auto detector")
    path.write_text(text, encoding="utf-8")


def patch_video_pipeline(path):
    text = path.read_text(encoding="utf-8")

    # A keyframe every second is needlessly expensive for a 9 s round video.
    # Five seconds keeps seeking acceptable and removes most of the keyframe
    # encode cost; the encoder configure flags must stay 1, so restore v5.
    if 'const/4 v5, 0x5' in text:
        return
    old = (
        '    const-string v3, "i-frame-interval"\n\n'
        "    const/4 v5, 0x1\n\n"
        "    .line 82\n"
        "    invoke-virtual {v0, v3, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V\n\n"
        "    .line 83\n"
    )
    new = (
        '    const-string v3, "i-frame-interval"\n\n'
        "    const/4 v5, 0x5\n\n"
        "    .line 82\n"
        "    invoke-virtual {v0, v3, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V\n\n"
        "    const/4 v5, 0x1\n\n"
        "    .line 83\n"
    )
    text = replace_once(text, old, new, "VideoPipeline i-frame interval")
    path.write_text(text, encoding="utf-8")



def update_test_blobs(text, raw):
    new_size = len(raw)
    new_sha = hashlib.sha256(raw).hexdigest()
    pattern = re.compile(
        r'    assert len\(raw\) == \d+\n'
        r'    assert hashlib\.sha256\(raw\)\.hexdigest\(\) == "[0-9a-f]{64}"'
    )
    replacement = (
        '    assert len(raw) == %d\n'
        '    assert hashlib.sha256(raw).hexdigest() == "%s"'
        % (new_size, new_sha)
    )
    text, count = pattern.subn(lambda m: replacement, text, count=1)
    if count != 1:
        fail("test_blobs dex size/hash: expected 1 occurrence, found %d" % count)

    pattern = re.compile(
        r'    assert fm\.__version__ == "%s"\n'
        r'    assert fm\.DEX_VERSION == "%s"[^\n]*'
        % (re.escape(OLD_VERSION), re.escape(OLD_DEX_VERSION))
    )
    new = (
        '    assert fm.__version__ == "%s"\n'
        '    assert fm.DEX_VERSION == "%s"  # dex: two-stage MediaPipe + encoder mask overlay'
        % (NEW_VERSION, NEW_DEX_VERSION)
    )
    text, count = pattern.subn(lambda m: new, text, count=1)
    if count != 1:
        fail("test_blobs versions: expected 1 occurrence, found %d" % count)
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

    # 1.10.0 embedded the old AsyncBackend wrapper; Entry no longer references
    # it and it must not stay in the dex as dead, broken code.  The preview no
    # longer has the old Detach inner class either.
    for pattern in ("AsyncBackend*.smali", "LivePreview$Detach.smali"):
        for stale in (smali_dir / "wq" / "facemask").glob(pattern):
            stale.unlink()

    # Hand-written/decompiled helper classes (MpFastBackend, LivePreview).
    if EXTRA_SMALI.is_dir():
        for src in EXTRA_SMALI.rglob("*.smali"):
            dst = smali_dir / src.relative_to(EXTRA_SMALI)
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dst)

    patch_entry(smali_dir / "wq" / "facemask" / "Entry.smali")
    patch_mp_detector(smali_dir / "wq" / "facemask" / "MpDetector.smali")
    patch_face_tracker(smali_dir / "wq" / "facemask" / "FaceTracker.smali")
    patch_mask_engine(smali_dir / "wq" / "facemask" / "MaskEngine.smali")
    patch_video_pipeline(smali_dir / "wq" / "facemask" / "VideoPipeline.smali")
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
