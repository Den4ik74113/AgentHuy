# Java helpers for the embedded dex

`MpFastBackend.java`, `LivePreview.java`, `EncoderMaskOverlay.java`,
`MaskPose.java`, `AudioSync.java`, `Diag.java` and `SettingsPreview.java` are
the helper classes that are not present in the original decompiled dex (or
replace patched core classes). Their compiled smali lives in
`tools/dex-extra/wq/facemask/` and is merged by `tools/rebuild_dex.py`.

`MpFastBackend` has two neural modes. The hybrid mode runs the MediaPipe
`FaceDetector` from `face_detector.tflite` (bundled inside
`face_landmarker.task`) on every backend call and refreshes the expensive
`FaceLandmarker` on its own worker thread; the precise mode runs
`FaceLandmarker` directly on every frame. The live preview uses the same
backend, config and anti-aliasing as the final video; it
only samples Telegram's existing camera `TextureView` instead of opening a
second camera session. `SettingsPreview` opens a small Camera1 preview for the
settings dialog and feeds it to the same `LivePreview`; `EncoderMaskOverlay`
warps the texture on every encoded frame so the mask follows the head between
worker updates.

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
