"""Guards the Java half of emotion/gesture tracking (CI has no Android SDK)."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JAVA = ROOT / "tools" / "java" / "wq" / "facemask"
DEX_EXTRA = ROOT / "tools" / "dex-extra" / "wq" / "facemask"
PLUGIN = ROOT / "facemask.py"
REBUILD = ROOT / "tools" / "rebuild_dex.py"


def _read(path):
    return path.read_text(encoding="utf-8")


def test_track_signals_publishes_face_and_gesture_contract():
    src = _read(JAVA / "TrackSignals.java")
    for name in ("publishFaceResult", "publishGesture", "clearGesture",
                 "publishGestureRaw", "publishHand", "handLandmarks",
                 "setGestureModelPath", "triggerFlash", "flashAlpha",
                 "setHudText", "hudText", "setStatus", "snapshot", "reset"):
        assert "public static" in src and name in src
    assert "faceBlendshapes" in src
    assert "categoryName" in src and "categoryScore" in src
    # Hand points use a plain float array: no MediaPipe class dependency.
    assert "float[] handLandmarks" in src
    assert 'append("|gt=")' in src or "|gt=" in src
    assert "|gh=" in src
    # The bridge is deliberately independent of MediaPipe classes so it can
    # compile without mp.jar.
    assert "import android.os.SystemClock;" in src
    assert "import com.google.mediapipe" not in src


def test_gesture_tracker_uses_the_image_mode_api():
    src = _read(JAVA / "GestureTracker.java")
    assert "GestureRecognizer$GestureRecognizerOptions$Builder" in src
    assert "GestureRecognizer$GestureRecognizerOptions" in src
    assert "RunningMode" in src and "IMAGE" in src
    assert "GestureRecognizer" in src and "createFromOptions" in src
    assert "BitmapImageBuilder" in src and "MPImage" in src
    assert "setNumHands" in src
    assert "Delegate" in src and "CPU" in src
    assert "GESTURE_INTERVAL_MS" in src
    assert "imageClose.invoke(image)" in src
    assert "recognize.invoke(recognizer, image)" in src
    # The same result also provides the preview dots and a point-based
    # fallback when the neural classifier answers "None".
    assert 'getMethod("landmarks")' in src
    assert "NormalizedLandmark" in src
    assert "private float[] readHand(Object result)" in src
    assert "private static String classifyHand(float[] p)" in src
    assert '"Thumb_Up"' in src and '"Victory"' in src


def test_live_preview_samples_gestures_after_the_raw_frame_copy():
    src = _read(JAVA / "LivePreview.java")
    assert "public static void setConfig(String cfg)" in src
    assert "configVersion" in src
    assert "new GestureTracker(parent.getContext(), modelPath)" in src
    assert "TrackSignals.setGestureError" in src
    copy_at = src.index("gestureBitmap.setPixels(pixels")
    process_at = src.index("local.process(pixels", copy_at)
    detect_at = src.index("gestures.detect(gestureBitmap", process_at)
    assert copy_at < process_at < detect_at
    # Hands are painted from the same normalized points that produced the
    # gesture, so a missing dot means a missing hand, not a missing gesture.
    assert "drawHandDots(frame);" in src
    assert "private void drawHandDots(Bitmap bitmap)" in src
    assert "TrackSignals.handLandmarks()" in src
    assert "TrackSignals.hudEnabled()" in src
    assert "HAND_EDGES" in src
    # A disabled camera must not leave stale gestures, hands or HUD text.
    gate = src[src.index("if (!cameraAllowed)"):src.index("long nowGesture")]
    assert "TrackSignals.clearGesture();" in gate
    assert "TrackSignals.clearHand();" in gate
    assert 'TrackSignals.setHudText("");' in gate


def test_live_preview_hud_and_flash_are_plain_views():
    src = _read(JAVA / "LivePreview.java")
    assert "TrackSignals.hudEnabled() ? TrackSignals.hudText()" in src
    assert "TrackSignals.flashAlpha()" in src
    assert "flash.setAlpha(alpha)" in src
    assert "parent.addView(hud" in src
    assert "parent.addView(flash" in src
    # The overlay views must be removed with the mask view.
    assert "parent.removeView(hud);" in src
    assert "parent.removeView(flash);" in src


def test_encoder_overlay_compiles_and_restores_flash_gl_state():
    src = _read(JAVA / "EncoderMaskOverlay.java")
    assert "FLASH_FRAGMENT" in src
    assert "glCreateProgram" in src and "glDeleteProgram(flashProgram)" in src
    assert "drawFlash(flash)" in src
    assert "private static void drawFlash(float alpha)" in src
    # Fullscreen quad + alpha uniform, with the stock renderer's state saved.
    assert "glUniform1f(flashAlpha, alpha)" in src
    assert "glGetIntegerv(GLES20.GL_BLEND_SRC_RGB, blend, 0)" in src
    assert "glBlendFuncSeparate(blend[0], blend[1], blend[2], blend[3])" in src
    assert "setEnabled(GLES20.GL_BLEND, wasBlend)" in src
    # Flash is drawn even when there is no face/mask frame yet.
    on_frame = src[src.index("public static void onFrame("):src.index("public static void reset()")]
    flash_at = on_frame.index("drawFlash(flash)")
    mask_gate = on_frame.index("if (!enabled || texture == 0)")
    assert flash_at < mask_gate


def test_mp_detector_forwards_the_result_to_track_signals():
    rebuild = _read(REBUILD)
    assert "publishFaceResult" in rebuild
    assert "(Ljava/lang/Object;)V" in rebuild
    # The decompiled open() passed the zero array index (p1) as the Boolean
    # argument, disabling both outputs.  The rebuild must force true.
    assert "setOutputFaceBlendshapes" in rebuild
    assert "setOutputFacialTransformationMatrixes" in rebuild
    assert "const/4 v5, 0x1" in rebuild
    smali = (ROOT / "build" / "dex-rebuild" / "smali" / "wq" / "facemask"
             / "MpDetector.smali")
    if smali.exists():
        text = _read(smali)
        assert "invoke-static {v1}, Lwq/facemask/TrackSignals;->publishFaceResult" in text
        assert text.count("invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)") == 0
        assert text.count("const/4 v5, 0x1") >= 2


def test_java_helpers_are_present_as_smali():
    for name in ("TrackSignals.smali", "GestureTracker.smali"):
        path = DEX_EXTRA / name
        assert path.exists()
        text = _read(path)
        assert ".class public final Lwq/facemask/" in text
    assert ".method public static publishFaceResult" in _read(
        DEX_EXTRA / "TrackSignals.smali")
    assert "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer" in _read(
        DEX_EXTRA / "GestureTracker.smali")


def test_python_settings_and_poller_are_wired():
    src = _read(PLUGIN)
    for key in ('key="track_emotions"', 'key="track_gestures"',
                'key="track_hud"', "scenarios_json", "GESTURE_MODEL_URL"):
        assert key in src
    assert "def _track_poll_loop" in src
    assert "def _configure_tracking" in src
    assert "_start_tracking_poller()" in src
    assert "ScenarioEngine.from_json" in src
    assert "self._track_test = bool(track_test)" in src
