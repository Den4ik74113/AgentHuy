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
    assert "public static float[] handLandmarks()" in src or "public static float[] handLandmarks()" in _read(JAVA / "TrackSignals.java")
    assert "handLandmarks" in src
    assert "handStampMs" in _read(JAVA / "TrackSignals.java")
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
    # MPImage.close() recycles the bitmap wrapped by BitmapImageBuilder.
    # LivePreview reuses one gestureBitmap for every frame, so closing it
    # destroyed the next frame's setPixels() source.
    assert "imageClose" not in src
    assert "imageClose.invoke" not in src
    detect = src[src.index("public String detect("):
                 src.index("private float[] readHand(")]
    assert "MPImage;->close" not in detect
    assert "recognize.invoke(recognizer, image)" in src
    assert "garbage-collected" in src or "garbage collected" in src
    # The same result also provides the preview dots and a point-based
    # fallback when the neural classifier answers "None".
    assert 'getMethod("landmarks")' in src
    assert "NormalizedLandmark" in src
    assert "private float[] readHand(Object result)" in src
    assert "private static String classifyHand(float[] p)" in src
    assert '"Thumb_Up"' in src and '"Victory"' in src
    # Geometric gestures that MediaPipe does not recognise by itself.  The
    # Python scenario engine maps these categories to Russian labels.
    for name in ("Middle_Finger", "Rock_On", "Shaka", "OK", "Pistol",
                 "Three_Fingers"):
        assert '"%s"' % name in src
    assert "GESTURE_INTERVAL_MS = 150" in src
    assert "distance(p, 4, 8) < palm * 0.45f" in src
    assert "distance(p, 4, 8) > palm * 0.55f" in src
    # MediaPipe mislabels these poses with trained categories, so the
    # geometric result must take precedence for the custom set.
    assert "private static boolean isCustomGesture(String name)" in src
    assert "isCustomGesture(fallback)" in src
    # Hand points can still feed the live game while gestures are disabled,
    # but a disabled gesture toggle must not publish scenario gestures.
    assert "if (!TrackSignals.gesturesEnabled()) {" in src
    assert "return \"\";" in src


def test_live_preview_samples_gestures_on_a_dedicated_worker():
    src = _read(JAVA / "LivePreview.java")
    assert "public static synchronized boolean setConfig(String cfg)" in src
    assert "configVersion" in src
    assert "private final Object configLock = new Object();" in src
    assert "private void wakeWorker()" in src
    assert "worker.interrupt();" in src
    assert "private Bitmap acquireBuffer()" in src
    assert "private Bitmap displayedFrame;" in src
    assert "private volatile boolean busy;" in src
    assert "postShow(frame, item.generation);" in src
    assert "postShow(null, item.generation);" in src
    assert "new GestureTracker(parent.getContext(), modelPath)" in src
    assert "TrackSignals.setGestureError" in src
    # The raw frame must be offered to the gesture worker before the mask
    # engine overwrites `pixels` with the masked image.
    copy_at = src.index("offerGestureFrame(pixels, item.stampMs,")
    process_at = src.index("local.process(pixels", copy_at)
    assert copy_at < process_at
    # Gesture recognition lives on its own thread so the face landmarker and
    # the gesture model no longer serialize on one worker (~3 FPS before).
    assert "gestureWorker = new Thread(new GestureWorker());" in src
    assert 'gestureWorker.setName("facemask-gesture");' in src
    start_gesture = src.index("gestureWorker.start();")
    start_worker = src.index("worker.start();")
    assert start_gesture < start_worker
    assert "private boolean offerGestureFrame(int[] pixels, long stampMs, int generation)" in src
    assert "gestureLock.wait(100)" in src
    worker = src[src.index("public void run() {\n            Process.setThreadPriority"):
                src.index("} catch (Throwable t) {\n                Log.e(TAG, \"init\"")]
    assert "if (!cameraAllowed)" not in worker
    assert "gestures.detect(" not in worker
    assert "new GestureTracker(" not in worker
    assert "offerGestureFrame(" in worker
    assert "Process.THREAD_PRIORITY_DEFAULT" in worker
    assert "suspended" in worker
    gesture = src[src.index("private final class GestureWorker implements Runnable"):
                  src.index("} catch (Throwable t) {\n                Log.e(TAG, \"gesture init\"")]
    assert "gestureBitmap.setPixels(frame" in gesture
    # The int[] buffer is returned before the expensive detect() call.
    return_at = gesture.index("returnFrame(frame);")
    detect_at = gesture.index("gestures.detect(gestureBitmap", return_at)
    assert return_at < detect_at
    assert "if (!TrackSignals.gesturesEnabled() && !fruitNinjaWanted())" in gesture
    assert "Process.THREAD_PRIORITY_DEFAULT" in gesture
    assert "if (suspended) {" in gesture
    assert "releaseGestures();" in gesture
    assert "gestures.isFailed()" in gesture
    assert "TrackSignals.clearGesture();" in gesture
    assert "TrackSignals.clearHand();" in gesture
    # Fruit Ninja reuses the sampled frames and hand landmarks without a
    # second camera or recording hook.
    assert "public static synchronized void setFruitNinja(boolean enabled)" in src
    assert "fruitNinja = new FruitNinjaView(parent.getContext());" in src
    assert "fruitNinja.setActive(game);" in src
    assert "parent.removeView(fruitNinja);" in src
    assert "private boolean fruitNinjaWanted()" in src
    assert "TrackSignals.gesturesEnabled() || fruitNinjaWanted()" in src
    ninja = _read(JAVA / "FruitNinjaView.java")
    assert "public final class FruitNinjaView extends View" in ninja
    assert "TrackSignals.handLandmarks()" in ninja
    assert "TrackSignals.handStampMs()" in ninja
    assert "TrackSignals.gestureError()" in ninja
    assert "public static String gestureError()" in _read(JAVA / "TrackSignals.java")
    # One point per hand: the index fingertip only, one trail, one segment.
    assert "FINGERTIPS" not in ninja
    assert "FINGERTIP = 8" in ninja
    assert "int idx = FINGERTIP * 2;" in ninja
    assert "segmentHitsCircle(" in ninja
    assert "public void setActive(boolean on)" in ninja
    assert "removeCallbacks(tickRunnable);" in ninja
    assert 'score++;' in ninja
    assert "FruitNinjaOverlay.recordOff();" in ninja
    assert "FruitNinjaOverlay.recordState(buildRecordState(now));" in ninja
    assert "FruitNinjaOverlay.isRecording()" in ninja
    # Hands are painted from the same normalized points that produced the
    # gesture, so a missing dot means a missing hand, not a missing gesture.
    assert "drawHandDots(frame);" in src
    assert "private void drawHandDots(Bitmap bitmap)" in src
    assert "TrackSignals.handLandmarks()" in src
    assert "TrackSignals.hudEnabled()" in src
    assert "HAND_EDGES" in src
    show = src[src.index("private final Runnable showRunnable"):src.index("private final Runnable gateRunnable")]
    assert "!showLayer || !cameraAllowed" in show
    assert "updateOverlays();" in show


def test_track_signals_gesture_ttl_survives_missed_frames():
    src = _read(JAVA / "TrackSignals.java")
    assert "GESTURE_TTL_MS" in src
    assert "gestureStampMs" in src
    assert "gestureStampMs = SystemClock.uptimeMillis();" in src
    # A missed recognition frame must not clear the gesture immediately; it
    # expires only after the TTL in snapshot().
    tracker = _read(JAVA / "GestureTracker.java")
    detect = tracker[tracker.index("public String detect("):
                     tracker.index("private float[] readHand(")]
    # Only the recycled-bitmap guard clears immediately; a frame without a
    # recognised gesture lets the TTL expire the previous one instead.
    assert detect.count("TrackSignals.clearGesture();") == 1
    assert "if (bitmap == null || bitmap.isRecycled())" in detect
    assert "GESTURE_TTL_MS" in detect
    snap = src[src.index("public static String snapshot()"):
               src.index("/**", src.index("public static String snapshot()"))]
    assert "now - gestureStampMs > GESTURE_TTL_MS" in snap
    assert 'append("|g=").append(name)' in snap
    assert 'append("|gs=").append(score)' in snap


def test_live_preview_can_hide_while_recorded_file_plays():
    src = _read(JAVA / "LivePreview.java")
    assert "private volatile boolean suspended;" in src
    assert "public static void setSuspended(boolean suspended)" in src
    assert "preview.suspended = suspended;" in src
    set_suspended = src[src.index("public static void setSuspended"):
                        src.index("public static void setTrace")]
    # Resuming must not leak a pose from before the pause into the encoder,
    # while suspending keeps the live pose for the last frames still in flight.
    assert "if (!suspended) {" in set_suspended
    assert "MaskPose.clear();" in set_suspended
    assert "preview.ui.post(preview.gateRunnable);" in set_suspended
    gate = src[src.index("private void applyGate()"):
               src.index("public static synchronized void stop()")]
    assert "showLayer && cameraAllowed && !suspended" in gate
    assert "view.setVisibility(android.view.View.INVISIBLE);" in gate
    # HUD/flash stay alive while only the mask layer is hidden.
    assert "updateOverlays();" in gate
    # The sampler skips ExoPlayer frames and the display runnable cannot repaint.
    run = src[src.index("public void run() {\n        if (!running)"):
              src.index("private static final Paint FILTER_PAINT")]
    assert "if (suspended)" in run
    assert "ui.postDelayed(this, intervalMs);" in run
    assert "if (!running || suspended)" in src


def test_track_signals_exposes_the_extended_blendshape_set():
    src = _read(JAVA / "TrackSignals.java")
    for key in ("mouthFunnel", "cheekPuff", "tongueOut", "jawLeft", "jawRight",
                "eyeSquintL", "eyeSquintR", "shrugUpper", "shrugLower",
                "rollLower", "rollUpper", "upperUpL", "upperUpR",
                "dimpleL", "dimpleR"):
        assert '"%s"' % key in src
    for source in ("mouthFunnel", "cheekPuff", "tongueOut", "jawLeft",
                   "jawRight", "eyeSquintLeft", "eyeSquintRight",
                   "mouthShrugUpper", "mouthShrugLower", "mouthRollLower",
                   "mouthRollUpper", "mouthUpperUpLeft", "mouthUpperUpRight",
                   "mouthDimpleLeft", "mouthDimpleRight"):
        assert '"%s"' % source in src


def test_pause_probe_keeps_gesture_recognition_alive():
    src = _read(JAVA / "PauseGestureProbe.java")
    assert "public final class PauseGestureProbe" in src
    assert "public static String start(Context context, String modelPath" in src
    assert "public static void stop(long waitMs)" in src
    assert "public static boolean isRunning()" in src
    assert "new GestureTracker(context, modelPath)" in src
    assert "Camera.open(id)" in src
    assert "setPreviewCallbackWithBuffer(this)" in src
    assert "nv21ToBitmap" in src
    assert "GestureTracker.GESTURE_INTERVAL_MS" in src
    assert "TrackSignals.setGestureError" in src
    assert "latch.await(waitMs, TimeUnit.MILLISECONDS)" in src
    # Cached buffers are returned before the expensive conversion.
    assert "source.addCallbackBuffer(data);" in src
    assert "local.release();" in src
    # Camera1 NV21 is sensor-oriented; the recognizer needs an upright frame.
    assert "private int sensorRotation(int id)" in src
    assert "orientation.setRotate((float) angle, side / 2f, side / 2f)" in src
    assert "orientedCanvas.drawBitmap(bitmap, orientation, null)" in src
    # U/V pairs must follow the actual source column after the center crop.
    assert "((left + x) & ~1)" in src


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


def test_fruit_ninja_overlay_records_and_replays_states():
    src = _read(JAVA / "FruitNinjaOverlay.java")
    assert "public final class FruitNinjaOverlay" in src
    for name in ("public static void startRecording()",
                 "public static void setPaused(boolean value)",
                 "public static String finishRecording()",
                 "public static boolean isRecording()",
                 "public static void recordState(String state)",
                 "public static void recordOff()",
                 "public static synchronized void configure(String spec)",
                 "public static synchronized void clear()",
                 "public static boolean active()",
                 "public static synchronized void apply(int[] pixels, int w, int h,"):
        assert name in src
    assert "Locale.US" in src
    assert '"%d.%03d=%s"' in src
    assert '"-".equals(state)' in src
    assert "Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)" in src
    assert "scratch.setPixels(pixels, 0, w, 0, 0, w, h);" in src
    assert "scratch.getPixels(pixels, 0, w, 0, 0, w, h);" in src
    assert "FruitNinjaView.FRUIT_COLORS" in src
    # The "-" marker stops drawing once the game is closed or paused.
    assert '"-".equals(raw)' in src
    assert "pauseStartMs" in src and "pausedTotalMs" in src
    # The replay format mirrors FruitNinjaView.buildRecordState().
    for field in ("score", "hint", "fruitCount", "particleCount",
                  "trailCount"):
        assert field in src


def test_java_helpers_are_present_as_smali():
    for name in ("TrackSignals.smali", "GestureTracker.smali",
                 "FruitNinjaView.smali", "FruitNinjaOverlay.smali",
                 "FruitNinjaOverlay$GameState.smali"):
        path = DEX_EXTRA / name
        assert path.exists()
        text = _read(path)
        assert ".class " in text and "Lwq/facemask/" in text
    overlay_smali = _read(DEX_EXTRA / "FruitNinjaOverlay.smali")
    for method in ("startRecording()V", "setPaused(Z)V",
                   "finishRecording()Ljava/lang/String;", "isRecording()Z",
                   "recordState(Ljava/lang/String;)V", "recordOff()V",
                   "configure(Ljava/lang/String;)V", "clear()V",
                   "active()Z", "apply([IIIF)V"):
        assert method.split("(")[0] in overlay_smali or method in overlay_smali
    assert ".method public static declared-synchronized apply([IIIF)V" in overlay_smali
    assert ".method public static declared-synchronized configure(Ljava/lang/String;)V" in overlay_smali
    assert ".method public static publishFaceResult" in _read(
        DEX_EXTRA / "TrackSignals.smali")
    gesture_smali = _read(DEX_EXTRA / "GestureTracker.smali")
    assert "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer" in gesture_smali
    # The embedded helper must not close the MPImage: its container recycles
    # the shared gestureBitmap that LivePreview fills on every sampled frame.
    assert "MPImage;->close()V" not in gesture_smali
    assert "imageClose" not in gesture_smali
    preview_smali = _read(DEX_EXTRA / "LivePreview.smali")
    assert ".method public static setSuspended(Z)V" in preview_smali
    assert ".method public static declared-synchronized setFruitNinja(Z)V" in preview_smali
    assert "Lwq/facemask/FruitNinjaView;->setActive(Z)V" in preview_smali
    assert ".method public static handStampMs()J" in _read(
        DEX_EXTRA / "TrackSignals.smali")
    assert ".method private postShow(Landroid/graphics/Bitmap;I)V" in preview_smali
    # The coalesced display runnable replaced the per-frame Show class.
    assert not (DEX_EXTRA / "LivePreview$Show.smali").exists()
    show_smali = _read(DEX_EXTRA / "LivePreview$3.smali")
    assert "suspended" in show_smali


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
    # Fruit Ninja is opt-in in the live preview and works even when only the
    # mask layer is hidden (the background preview still samples frames).
    assert 'key="fruit_ninja"' in src
    assert "def _set_preview_fruit_ninja(self, enabled):" in src
    assert 'self._preview_call("_preview_ninja", "setFruitNinja", enabled)' in src
    settings_preview = src[src.index("def _act_preview_live"):
                          src.index("def create_settings")]
    assert "self._set_preview_fruit_ninja(self._fruit_ninja_wanted())" in settings_preview
    live = src[src.index("def _start_live_preview"):
               src.index("def _stop_live_preview")]
    assert "self._set_preview_fruit_ninja(self._fruit_ninja_wanted())" in live
    assert "if not show_mask and not self._tracking_active():" in live
    assert 'key="fruit_ninja"' in src
    # The game and scenario override keep the background sampler alive even
    # when neither the mask nor gesture toggles are on.
    assert "def _fruit_ninja_wanted(self):" in src
    assert "def _start_fruit_ninja_timeline(self):" in src
    assert "def _finish_fruit_ninja_timeline(self):" in src
    assert "def _set_fruit_ninja_overlay(self, spec):" in src
    track_active = src[src.index("def _tracking_active(self):"):
                       src.index("def _start_tracking_poller(self):")]
    assert "or self._fruit_ninja_wanted()" in track_active
    assert "self._set_fruit_ninja_overlay(fruit_ninja_timeline)" in src
    # Pause freezes the timeline clock in Java as well.
    assert 'self._ninja_call("setPaused", jboolean(bool(paused)))' in src
    assert 'self._ninja_call("startRecording")' in src
    assert 'self._ninja_call("finishRecording")' in src


def test_switch_trim_java_helper_and_pipeline_are_wired():
    src = _read(JAVA / "SwitchTrim.java")
    for name in ("public static synchronized void configure(String spec)",
                 "public static void observe(MediaCodec.BufferInfo info, MediaCodec encoder)",
                 "private static void addCut(long start, long end)",
                 "private static void requestSync(MediaCodec encoder)",
                 "public static boolean keepVideo(MediaCodec.BufferInfo info)",
                 "public static boolean keepAudio(MediaCodec.BufferInfo info)",
                 "GAP_MIN_US", "MAX_GAP_TRIM_US",
                 "PARAMETER_KEY_REQUEST_SYNC_FRAME"):
        assert name in src
    smali = _read(DEX_EXTRA / "SwitchTrim.smali")
    assert ".method public static observe(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec;)V" in smali
    assert ".method private static addCut(JJ)V" in smali
    assert ".method private static requestSync(Landroid/media/MediaCodec;)V" in smali
    assert ".method public static keepVideo(Landroid/media/MediaCodec$BufferInfo;)Z" in smali
    assert ".method public static keepAudio(Landroid/media/MediaCodec$BufferInfo;)Z" in smali
    assert ".method public static declared-synchronized configure(Ljava/lang/String;)V" in smali
    rebuild = _read(REBUILD)
    for marker in ("SwitchTrim;->observe", "SwitchTrim;->keepVideo",
                   "SwitchTrim;->keepAudio"):
        assert marker in rebuild
    plugin = _read(PLUGIN)
    # Trimming is now a separate plugin; facemask only orders itself first.
    assert 'key="switch_cut"' not in plugin
    assert "def _set_switch_trim" not in plugin
    assert "self.hook_method(m, hook, priority=100)" in plugin


def test_standalone_switch_cut_java_and_plugin_are_wired():
    root = ROOT / "tools" / "java" / "wq" / "switchcut"
    for name in ("SwitchTrim.java", "TrimPipeline.java", "YuvUtil.java"):
        assert (root / name).is_file()
    pipeline = _read(root / "TrimPipeline.java")
    assert "public static String trim(String src, String dst, String spec)" in pipeline
    assert "SwitchTrim.configure(spec)" in pipeline or "SwitchTrim.configure(" in pipeline
    assert "SwitchTrim.keepVideo" in pipeline and "SwitchTrim.keepAudio" in pipeline
    trim = _read(root / "SwitchTrim.java")
    assert "GAP_MIN_US" in trim and "MAX_GAP_TRIM_US" in trim
    plugin = _read(ROOT / "switch_cut.py")
    for marker in ('__id__ = "switch_cut"', 'SWITCH_CUT_DEFAULT = "0.26"',
                   'key="switch_cut"',
                   "def _switch_cut_ms(self):",
                   "def _recording_trim_spec(self, duration, snapshot):",
                   "def _part_trim_spec(self, offset, part_dur, total_dur, snapshot):",
                   "def _on_prepare_video(self, param):",
                   'DEX_B64 = """'):
        assert marker in plugin
