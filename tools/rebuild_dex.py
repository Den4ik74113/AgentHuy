"""Rebuild the embedded core dex with the speed/preview changes.

This is a maintainer tool. Run it with --tools pointing to a directory that
contains smali-2.5.2.jar, baksmali-2.5.2.jar and their dependencies. CI remains
the source of truth for tests and for the final raw-Python plugin.

What it does:
  1. extracts DEX_B64 from facemask.py;
  2. disassembles it with baksmali;
  3. merges the helper classes from tools/dex-extra (LivePreview,
     PauseGestureProbe, MaskPose, AudioSync, SettingsPreview, LandmarkTrace)
     that are compiled from tools/java;
  4. wires the single MediaPipe CPU FaceLandmarker backend and exposes the
     normalized landmarks for the debug trace;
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

# 1.14.12 / dex 2.30: trim the actual recorded camera-switch PTS gap (plus
# the configured fixed interval) and shift video/audio timestamps accordingly.
OLD_VERSION = "1.14.11"
NEW_VERSION = "1.14.12"
OLD_DEX_VERSION = "2.29"
NEW_DEX_VERSION = "2.30"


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
    if new in text:
        pass                     # maintenance rebuild: version already bumped
    else:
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

    # MediaPipe backend selection.  Replace the whole generated method: the
    # patch stays idempotent across rebuilds.  There is exactly one neural
    # path now (the MediaPipe FaceLandmarker on CPU); legacy "hybrid"/"fast"
    # configs still start with "mediapipe" and therefore select it too.
    new_backend = (
        ".method static synthetic lambda$ensureBackends$0"
        "(Ljava/lang/String;Lwq/facemask/Config;)Lwq/facemask/FaceBackend;\n"
        "    .registers 9\n\n"
        "    .annotation system Ldalvik/annotation/Throws;\n"
        "        value = {\n"
        "            Ljava/lang/Exception;\n"
        "        }\n"
        "    .end annotation\n\n"
        '    const-string v0, "mediapipe"\n\n'
        "    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_not_mp\n\n"
        "    new-instance v0, Ljava/io/File;\n\n"
        "    sget-object v1, Lwq/facemask/Entry;->packDir:Ljava/lang/String;\n\n"
        '    const-string v2, "face_landmarker.task"\n\n'
        "    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V\n\n"
        "    sget-object v1, Lwq/facemask/Entry;->packDir:Ljava/lang/String;\n\n"
        "    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :cond_missing\n\n"
        "    invoke-virtual {v0}, Ljava/io/File;->exists()Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_missing\n\n"
        "    invoke-static {}, Lwq/facemask/Entry;->context()Ljava/lang/Object;\n\n"
        "    move-result-object v2\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v2, v0, v1}, Lwq/facemask/MpDetector;->open"
        "(Ljava/lang/Object;Ljava/io/File;Z)Lwq/facemask/MpDetector;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n\n"
        "    :cond_missing\n"
        "    new-instance v0, Ljava/lang/IllegalStateException;\n\n"
        '    const-string v1, "\\u043f\\u0430\\u043a\\u0435\\u0442 MediaPipe '
        '\\u043d\\u0435 \\u0443\\u0441\\u0442\\u0430\\u043d\\u043e\\u0432\\u043b\\u0435\\u043d"\n\n'
        "    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V\n\n"
        "    throw v0\n\n"
        "    :cond_not_mp\n"
        '    const-string v0, "system"\n\n'
        "    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_none\n\n"
        "    new-instance v0, Lwq/facemask/SysDetector;\n\n"
        "    invoke-direct {v0}, Lwq/facemask/SysDetector;-><init>()V\n\n"
        "    return-object v0\n\n"
        "    :cond_none\n"
        "    const/4 v0, 0x0\n\n"
        "    return-object v0\n"
        ".end method"
    )
    text, count = re.subn(
        r"\.method static synthetic lambda\$ensureBackends\$0"
        r".*?\.end method",
        lambda m: new_backend,
        text,
        count=1,
        flags=re.S,
    )
    if count != 1:
        fail("Entry backend method: expected 1 occurrence, found %d" % count)

    path.write_text(text, encoding="utf-8")


def patch_mp_detector(path):
    text = path.read_text(encoding="utf-8")

    # Emotion tracking needs the blendshape scores that FaceLandmarker already
    # computes.  Forward the whole result object to the Java bridge right after
    # detectForVideo() returns; TrackSignals keeps only the compact scores.
    if "TrackSignals;->publishFaceResult" not in text:
        pattern = re.compile(
            r"(    move-result-object v1\n\n)"
            r"(    \.line \d+\n"
            r"    iget-object v2, v0, Lwq/facemask/MpDetector;->faceLandmarks"
            r":Ljava/lang/reflect/Method;)"
        )
        replacement = (
            r"\1"
            "    invoke-static {v1}, Lwq/facemask/TrackSignals;->publishFaceResult"
            "(Ljava/lang/Object;)V\n\n"
            r"\2"
        )
        text, count = pattern.subn(replacement, text, count=1)
        if count != 1:
            fail("MpDetector TrackSignals injection point not found")

    # The debug trace needs the raw 478 landmark points, not the derived pose.
    # Insert one static call after the inner list cast in runOnBitmap.  The
    # call is a no-op unless the user enabled the trace switch.
    if "LandmarkTrace;->capture" not in text:
        pattern = re.compile(
            r"(    check-cast v1, Ljava/util/List;\n\n)"
            r"(    \.line \d+\n"
            r"    invoke-interface \{v1\}, Ljava/util/List;->size\(\)I)"
        )
        replacement = (
            r"\1"
            "    invoke-static {v1}, Lwq/facemask/LandmarkTrace;->capture"
            "(Ljava/util/List;)V\n\n"
            r"\2"
        )
        text, count = pattern.subn(replacement, text, count=1)
        if count != 1:
            fail("MpDetector landmark trace injection point not found")

    # FaceLandmarker emits blendshape scores only when these options are
    # true.  The decompiled method reused p1 -- the zero array index -- as the
    # Boolean argument, so both setters silently received false and every
    # emotion score stayed empty.  Pass true from a fresh register while
    # keeping p1 as the index.
    for prop in ("setOutputFaceBlendshapes",
                 "setOutputFacialTransformationMatrixes"):
        fixed = (
            "    const/4 v5, 0x1\n\n"
            "    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
            "    move-result-object v5\n\n"
            "    aput-object v5, v1, p1\n\n"
            '    const-string v5, "%s"' % prop
        )
        if fixed in text:
            continue
        broken = (
            "    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
            "    move-result-object v5\n\n"
            "    aput-object v5, v1, p1\n\n"
            '    const-string v5, "%s"' % prop
        )
        if broken not in text:
            fail("MpDetector %s flag not found" % prop)
        text = text.replace(broken, fixed, 1)

    # Dex 2.4 already has the corrected name(); keep the patch idempotent.
    start = text.find(".method public name()")
    end = text.find(".end method", start)
    block = text[start:end] if start >= 0 and end > start else ""
    if (
        "if-eqz v0, :cond_" in block
        and block.find('"MediaPipe GPU"') >= 0
        and block.find('"MediaPipe GPU"') < block.find('"MediaPipe CPU"')
    ):
        path.write_text(text, encoding="utf-8")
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

    # The single MediaPipe FaceLandmarker path runs on every processed frame.
    # Turn the old cascadeEvery gate into an unconditional jump to its
    # fall-through label in both entry points: array frames (track) and
    # buffers (trackSession).
    # Labels are regenerated by baksmali on every rebuild, so capture the
    # label that follows the branch instead of hard-coding its name.
    for marker, reg, label in (
            ("    rem-int v4, v2, v3\n\n", "v4", "track"),
            ("    rem-int v10, v2, v9\n\n", "v10", "trackSession")):
        if marker + "    goto " in text:
            continue
        pattern = re.compile(
            re.escape(marker)
            + r"    if-(?:eqz|nez) " + reg + r", :[^\n]+\n\n"
            + r"    (:[0-9a-zA-Z_]+)\n"
        )
        replacement = marker + "    goto %s\n\n    %s\n"
        text, count = pattern.subn(
            lambda m: replacement % (m.group(1), m.group(1)), text, count=1)
        if count != 1:
            fail("FaceTracker.%s cascade gate not found" % label)

    path.write_text(text, encoding="utf-8")


def patch_config(path):
    text = path.read_text(encoding="utf-8")

    # LBP fusion and the skin pre-filter are no longer used: the single
    # FaceLandmarker path supplies every frame.  Keep the fields (the dex is
    # binary compatible) but make the defaults inert.
    old = (
        "    .line 21\n"
        "    iput-boolean v0, p0, Lwq/facemask/Config;->useSkin:Z\n\n"
        "    .line 22\n"
        "    iput-boolean v0, p0, Lwq/facemask/Config;->cascade:Z\n\n"
        "    const/4 v0, 0x2\n\n"
        "    .line 23\n"
        "    iput v0, p0, Lwq/facemask/Config;->cascadeEvery:I\n"
    )
    new = (
        "    .line 21\n"
        "    const/4 v1, 0x0\n\n"
        "    iput-boolean v1, p0, Lwq/facemask/Config;->useSkin:Z\n\n"
        "    .line 22\n"
        "    iput-boolean v1, p0, Lwq/facemask/Config;->cascade:Z\n\n"
        "    const/4 v0, 0x1\n\n"
        "    .line 23\n"
        "    iput v0, p0, Lwq/facemask/Config;->cascadeEvery:I\n"
    )
    if old in text:
        text = text.replace(old, new, 1)
    elif new not in text:
        fail("Config defaults block not found")

    path.write_text(text, encoding="utf-8")


def patch_mask_engine(path):
    text = path.read_text(encoding="utf-8")

    # The mask settings are hot-swapped while the MediaPipe tracker keeps
    # running.  The field must be writable outside the constructor.
    text = text.replace(
        ".field public final cfg:Lwq/facemask/Config;",
        ".field public cfg:Lwq/facemask/Config;",
        1,
    )

    # MaskEngine is part of the prebuilt core dex, so the setter cannot come
    # from tools/dex-extra: add it to the smali that is assembled below.
    if ".method public applyConfig" not in text:
        method = (
            ".method public applyConfig(Lwq/facemask/Config;)Z\n"
            "    .registers 5\n\n"
            "    if-eqz p1, :cond_fail\n\n"
            "    iget-object v0, p0, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    iget-object v1, p0, Lwq/facemask/MaskEngine;->parts:[Lwq/facemask/Mesh;\n\n"
            "    iput-object p1, p0, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    invoke-direct {p0}, Lwq/facemask/MaskEngine;->loadMask()V\n\n"
            "    iget-object v2, p0, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;\n\n"
            "    if-eqz v2, :cond_ok\n\n"
            "    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z\n\n"
            "    move-result v2\n\n"
            "    if-nez v2, :cond_ok\n\n"
            "    iput-object v0, p0, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    iput-object v1, p0, Lwq/facemask/MaskEngine;->parts:[Lwq/facemask/Mesh;\n\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n\n"
            "    :cond_ok\n"
            "    invoke-direct {p0}, Lwq/facemask/MaskEngine;->uploadMeshes()V\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :cond_fail\n"
            "    const/4 v0, 0x0\n\n"
            "    return v0\n"
            ".end method\n\n"
            ".method public close()V\n"
        )
        text = replace_once(text, ".method public close()V\n", method,
                            "MaskEngine applyConfig")

    # "auto" used to map to GPU-first MediaPipe.  On real devices the LiteRT
    # GPU delegate starts ~8 s and is slower per frame than CPU, so auto now
    # picks the CPU delegate; GPU is no longer selectable at all.
    if 'const-string v0, "mediapipe_cpu"' in text:
        path.write_text(text, encoding="utf-8")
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
    if 'const/4 v5, 0x5' not in text:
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

    # The plugin can record one circle on two cameras.  If one of them is
    # disabled in the mask settings, the native pipeline gets the forbidden
    # windows through MaskGate and temporarily zeroes the mask opacity for
    # exactly those frames instead of skipping the whole file.
    if "Lwq/facemask/MaskGate;->apply" not in text:
        old = (
            "    div-float/2addr v5, v6\n\n"
            "    .line 116\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n"
        )
        new = (
            "    div-float/2addr v5, v6\n\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n\n"
            "    iget-object v6, v6, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    invoke-static {v6, v5}, Lwq/facemask/MaskGate;->apply(Lwq/facemask/Config;F)V\n\n"
            "    .line 116\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n"
        )
        text = replace_once(text, old, new, "VideoPipeline mask gate")

    # A circle can switch masks several times; post-processing swaps the
    # engine's mask config when the decoded frame reaches each timestamp.
    if "Lwq/facemask/MaskTimeline;->apply" not in text:
        old = (
            "    div-float/2addr v5, v6\n\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n\n"
            "    iget-object v6, v6, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    invoke-static {v6, v5}, Lwq/facemask/MaskGate;->apply(Lwq/facemask/Config;F)V\n\n"
        )
        new = (
            "    div-float/2addr v5, v6\n\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n\n"
            "    invoke-static {v6, v5}, Lwq/facemask/MaskTimeline;->apply"
            "(Lwq/facemask/MaskEngine;F)V\n\n"
            "    iget-object v6, v1, Lwq/facemask/VideoPipeline;->engine:Lwq/facemask/MaskEngine;\n\n"
            "    iget-object v6, v6, Lwq/facemask/MaskEngine;->cfg:Lwq/facemask/Config;\n\n"
            "    invoke-static {v6, v5}, Lwq/facemask/MaskGate;->apply(Lwq/facemask/Config;F)V\n\n"
        )
        text = replace_once(text, old, new, "VideoPipeline mask timeline")

    # Fruit Ninja is not in the encoded file either.  When the recorded
    # timeline has drawable states, force the ARGB frame path even on devices
    # with the native YUV engine and draw the replayed game after the mask.
    if "Lwq/facemask/FruitNinjaOverlay;->active" not in text:
        old = (
            "    move-result v6\n\n"
            "    const/16 v39, 0x2\n\n"
            "    if-eqz v6, :cond_3bc\n"
        )
        new = (
            "    move-result v6\n\n"
            "    const/16 v39, 0x2\n\n"
            "    if-eqz v6, :cond_3bc\n\n"
            "    invoke-static {}, Lwq/facemask/FruitNinjaOverlay;->active()Z\n\n"
            "    move-result v6\n\n"
            "    if-nez v6, :cond_3bc\n"
        )
        text = replace_once(text, old, new, "VideoPipeline fruit ninja ARGB")

    if "Lwq/facemask/FruitNinjaOverlay;->apply" not in text:
        old = (
            "    invoke-virtual {v10, v7, v4, v9, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;\n\n"
            "    .line 153\n"
        )
        new = (
            "    invoke-virtual {v10, v7, v4, v9, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;\n\n"
            "    invoke-static {v7, v4, v9, v5}, Lwq/facemask/FruitNinjaOverlay;->apply([IIIF)V\n\n"
            "    .line 153\n"
        )
        text = replace_once(text, old, new, "VideoPipeline fruit ninja overlay")

    # A camera switch can leave a frozen picture in the recorded file.
    # SwitchTrim cuts a fixed interval after each switch plus the actual PTS
    # gap of a slow reopen, requests a sync frame at the first kept frame and
    # shifts the remaining timestamps.
    observe_legacy = (
        "    invoke-static {v8, v0}, Lwq/facemask/SwitchTrim;->observe"
        "(Landroid/media/Image;Landroid/media/MediaCodec$BufferInfo;)V\n"
    )
    observe_prev = (
        "    invoke-static {v8, v0, v2}, Lwq/facemask/SwitchTrim;->observe"
        "(Landroid/media/Image;Landroid/media/MediaCodec$BufferInfo;"
        "Landroid/media/MediaCodec;)V\n"
    )
    observe_new = (
        "    invoke-static {v0, v2}, Lwq/facemask/SwitchTrim;->observe"
        "(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec;)V\n"
    )
    if observe_legacy in text:
        text = text.replace(observe_legacy, observe_new, 1)
    elif observe_prev in text:
        text = text.replace(observe_prev, observe_new, 1)
    elif observe_new not in text:
        old = (
            "    if-eqz v8, :cond_492\n\n"
            "    move/from16 p3, v5\n"
        )
        new = (
            "    if-eqz v8, :cond_492\n\n"
            + observe_new + "\n"
            "    move/from16 p3, v5\n"
        )
        text = replace_once(text, old, new, "VideoPipeline switch trim observe")

    if "Lwq/facemask/SwitchTrim;->keepVideo" not in text:
        old = (
            "    :cond_3d\n"
            "    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->size:I\n\n"
            "    if-lez v4, :cond_59\n\n"
            "    iget-boolean v4, p0, Lwq/facemask/VideoPipeline;->muxStarted:Z\n\n"
            "    if-eqz v4, :cond_59\n\n"
            "    .line 246\n"
        )
        new = (
            "    :cond_3d\n"
            "    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->size:I\n\n"
            "    if-lez v4, :cond_59\n\n"
            "    iget-boolean v4, p0, Lwq/facemask/VideoPipeline;->muxStarted:Z\n\n"
            "    if-eqz v4, :cond_59\n\n"
            "    invoke-static {p2}, Lwq/facemask/SwitchTrim;->keepVideo"
            "(Landroid/media/MediaCodec$BufferInfo;)Z\n\n"
            "    move-result v4\n\n"
            "    if-eqz v4, :cond_59\n\n"
            "    .line 246\n"
        )
        text = replace_once(text, old, new, "VideoPipeline switch trim video")

    if "Lwq/facemask/SwitchTrim;->keepAudio" not in text:
        old = (
            "    move-object v1, v7\n\n"
            "    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V\n\n"
            "    .line 264\n"
            "    iget-object v1, p0, Lwq/facemask/VideoPipeline;->mux:Landroid/media/MediaMuxer;\n\n"
            "    iget v2, p0, Lwq/facemask/VideoPipeline;->audioTrack:I\n\n"
            "    invoke-virtual {v1, v2, v0, v7}, Landroid/media/MediaMuxer;->writeSampleData"
            "(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V\n\n"
            "    .line 265\n"
        )
        new = (
            "    move-object v1, v7\n\n"
            "    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V\n\n"
            "    invoke-static {v7}, Lwq/facemask/SwitchTrim;->keepAudio"
            "(Landroid/media/MediaCodec$BufferInfo;)Z\n\n"
            "    move-result v1\n\n"
            "    if-eqz v1, :cond_skip_audio\n\n"
            "    .line 264\n"
            "    iget-object v1, p0, Lwq/facemask/VideoPipeline;->mux:Landroid/media/MediaMuxer;\n\n"
            "    iget v2, p0, Lwq/facemask/VideoPipeline;->audioTrack:I\n\n"
            "    invoke-virtual {v1, v2, v0, v7}, Landroid/media/MediaMuxer;->writeSampleData"
            "(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V\n\n"
            "    :cond_skip_audio\n"
            "    .line 265\n"
        )
        text = replace_once(text, old, new, "VideoPipeline switch trim audio")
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
        '    assert fm.DEX_VERSION == "%s"  # dex: single MediaPipe Landmarker + post-processing mask'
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
    # baksmali and smali bundle different dexlib2 copies and shadow each
    # other on one classpath, so put the requested tool's jar first.
    want = main.split(".")[2].lower()
    jars.sort(key=lambda p: not Path(p).name.lower().startswith(want))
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

    # Remove helper classes that the current dex still contains but the
    # sources no longer provide.  Leaving them in the assembled dex would keep
    # dead versions of the old hybrid backend and capture overlay alive.
    for pattern in ("AsyncBackend*.smali", "LivePreview$Detach.smali",
                    "LivePreview$Worker$2.smali", "LivePreview$Show.smali",
                    "LivePreview$5.smali", "MpFastBackend*.smali",
                    "EncoderMaskOverlay$Capture.smali"):
        for stale in (smali_dir / "wq" / "facemask").glob(pattern):
            stale.unlink()

    # Hand-written/decompiled helper classes (LivePreview, overlay, trace).
    if EXTRA_SMALI.is_dir():
        for src in EXTRA_SMALI.rglob("*.smali"):
            dst = smali_dir / src.relative_to(EXTRA_SMALI)
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dst)

    patch_entry(smali_dir / "wq" / "facemask" / "Entry.smali")
    patch_mp_detector(smali_dir / "wq" / "facemask" / "MpDetector.smali")
    patch_face_tracker(smali_dir / "wq" / "facemask" / "FaceTracker.smali")
    patch_config(smali_dir / "wq" / "facemask" / "Config.smali")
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

    version_changed = (OLD_VERSION != NEW_VERSION
                       or OLD_DEX_VERSION != NEW_DEX_VERSION)
    if raw_new == raw and version_changed:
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
