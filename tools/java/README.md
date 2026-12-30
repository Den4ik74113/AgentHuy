# Java helpers for the embedded dex

`LivePreview.java`, `EncoderMaskOverlay.java`, `MaskPose.java`,
`MaskGate.java`, `MaskTimeline.java`, `SwitchTrim.java`, `LandmarkTrace.java`,
`TrackSignals.java`, `GestureTracker.java`, `AudioSync.java`, `Diag.java` and
`SettingsPreview.java` are the helper classes
that are not present in the original decompiled dex (or replace patched core
classes). Their compiled smali lives in `tools/dex-extra/wq/facemask/` and is
merged by `tools/rebuild_dex.py`.

There is one neural path: `MpDetector` runs the MediaPipe `FaceLandmarker` on
CPU and returns all 478 landmarks; the old hybrid `FaceDetector` stage and
`MpFastBackend` no longer exist. `LivePreview` samples Telegram's existing
camera `TextureView` (no second camera session), publishes poses through
`MaskPose`, and draws the optional landmark trace. It also forwards the
FaceLandmarker blendshape scores to `TrackSignals`, and (when enabled) runs the
MediaPipe `GestureRecognizer` on the raw square sample every ~90 ms.
`LivePreview.setSuspended(true/false)` hides or restores the whole live layer
(mask, HUD, flash) while Telegram plays an already encoded file in the same
`TextureView` during pause or in the unsent circle. Suspended previews skip
sampling playback frames and clear the stale pose on resume; the worker and
Camera2 session stay alive because `RoundVideoSession.resumeRecording()` does
not call `showCamera()`.

`SwitchTrim` cuts the configured fixed interval after each recorded camera
switch and also removes the actual PTS gap of a slow reopen (merged with the
fixed interval, up to 10 s). It is now used by the separate `switch_cut` plugin:
sources `wq/switchcut/SwitchTrim.java`, `TrimPipeline.java` and `YuvUtil.java`
are compiled into a standalone dex embedded in `switch_cut.py` (DEX_B64).
`TrimPipeline.trim(src, dst, spec)` is the only Java entry point Python calls;
`SwitchTrim` keeps video and audio cuts in sync, shifting the kept timestamps
and requesting a sync frame at the first kept frame after any cut. The old
`wq/facemask/SwitchTrim` classes remain in the facemask dex (DEX 2.30) but are
unused; `VideoPipeline` no longer calls them.

Standalone build (`wq/switchcut` only, no masks and no `.so`):

```text
java -jar ecj.jar -1.8 -nowarn -cp android.jar -d classes \
     tools/java/wq/switchcut/*.java
java -cp <d8.jar> com.android.tools.r8.D8 --min-api 21 --lib android.jar \
     --output dexout classes/wq/switchcut/*.class
```

The resulting `dexout/classes.dex` (14428 bytes, sha256
`0c1c8663499e88320801b881339c8bfdc53f8a99c45dfa957724d79cba70c4c2`) is zlib+base64
compressed into `switch_cut.py`'s `DEX_B64`; `tests/test_blobs.py` guards it.

`EncoderMaskOverlay` is not attached to the encoder: the mask is drawn only by
the live preview, so the recorded file stays clean and the mask is rendered
again by post-processing on send. Python owns the emotion thresholds, gesture
rules and scenario actions and polls `TrackSignals.snapshot()`.
`SettingsPreview` opens a small Camera1 preview for the settings dialog and
feeds it to the same `LivePreview`.

`GestureTracker` also returns the 21 normalized hand points. `LivePreview`
paints them as dots and a skeleton while the tracking HUD is enabled, and
`TrackSignals` publishes the raw MediaPipe category (including `None`) for the
HUD. `GestureTracker` deliberately does not close the `MPImage` it builds from
the reused `gestureBitmap`: `MPImage.close()` would recycle that bitmap through
`BitmapImageContainer`, and the next preview frame would fail in
`setPixels()`. The wrapper has no native resources to release. When the neural classifier
returns `None`, `GestureTracker` derives the same category names from finger
geometry, so scenarios can still fire from the points.
`MaskGate` receives the camera windows ("1.25-2.75;4.0-5.1", seconds from the
first frame) from the Python timeline and zeroes `Config.opacity` for the
forbidden frames inside `VideoPipeline.process`; the allowed segments are
still masked by post-processing.

`MaskTimeline` receives the mask changes of one circle ("0.000=...", seconds
from the first frame, one config per line) and swaps the mask inside the
existing `MaskEngine` when decoding reaches each timestamp. `MaskEngine` is a
prebuilt core class, so `tools/rebuild_dex.py` adds its `applyConfig(Config)`
method and makes `cfg` writable; `applyConfig` replaces only the mask meshes
and keeps the `FaceTracker`/MediaPipe session. The same setter is called by
`LivePreview` on a scenario switch, so a gesture cannot lose its recognizer
when the mask changes several times in a row.

The stubs under `stubs/` match the public signatures of the real dex classes;
they exist only to let `ecj` compile the helpers outside Android. In
particular, `FaceBackend.detect` and `detectBuffer` must keep the exact packaged
descriptors (`[IIIF` and `ByteBuffer;IIIIF`), otherwise the helpers will not
link on device.

Maintainer build (JRE 11+, Android SDK `android.jar`, d8 from build-tools):

```text
java -jar ecj.jar -1.8 -nowarn -cp android.jar -d classes \
     stubs/wq/facemask/*.java wq/facemask/*.java
java -cp <d8.jar> com.android.tools.r8.D8 --min-api 21 --lib android.jar \
     --classpath classes --output dexout classes/wq/facemask/*.class
java -cp "<smali jars>" org.jf.baksmali.Main d dexout/classes.dex -o out
cp out/wq/facemask/*.smali ../../dex-extra/wq/facemask/
```

CI does not compile these helpers; it only verifies the already embedded dex
and builds the raw-Python plugin.
