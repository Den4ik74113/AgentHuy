"""Camera windows used by the encoder overlay and post-processing.

The encoder overlay can hide the mask on a forbidden camera while recording,
but a recording that started with the overlay disabled (or failed halfway) is
post-processed as one file.  These tests keep the Python timeline that tells
the native MaskGate which intervals must stay unmarked.
"""
import facemask as fm


def test_recording_windows_close_on_switch_back(plugin, monkeypatch):
    plugin._recording = True
    plugin._recording_t0 = 100.0
    plugin._blocked_since = None
    plugin._camera_windows = []
    plugin._allowed_recorded = False
    plugin._camera_blocked = False

    stamps = iter([101.0, 103.5, 105.0])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))

    plugin._mark_recording_camera(True)    # allowed at 1.0 s
    plugin._mark_recording_camera(False)   # forbidden at 3.5 s
    plugin._mark_recording_camera(True)    # allowed again at 5.0 s

    assert plugin._allowed_recorded is True
    # The flag stays set for the whole circle: post-processing must know that
    # some segment was recorded on a disabled camera.  The window itself is
    # closed, so only that interval is protected.
    assert plugin._camera_blocked is True
    assert plugin._blocked_since is None
    assert plugin._camera_windows == [(3.5, 5.0)]


def test_gate_spec_adds_safety_margin_and_closes_open_window(plugin):
    plugin._recording_t0 = 100.0
    plugin._camera_windows = [(1.0, 2.0)]
    plugin._blocked_since = 107.0

    spec = plugin._recording_gate_spec(9.0)

    # 1.0-2.0 with a 180 ms guard, and 7.0-9.0 for the window that was still
    # open when the circle ended.
    assert spec == "0.820-2.180;6.820-9.180"


def test_gate_spec_is_empty_without_timeline(plugin):
    plugin._recording_t0 = None
    plugin._camera_windows = [(1.0, 2.0)]
    assert plugin._recording_gate_spec(9.0) == ""


def test_switch_restarts_dead_preview_on_the_same_view(plugin, monkeypatch):
    view = object()
    plugin._recording = True
    plugin._front = True
    plugin._recording_t0 = 10.0
    plugin._blocked_since = None
    plugin._camera_windows = []
    plugin._camera_blocked = True
    plugin._preview_view = view
    plugin.set_setting("use_front", True)

    monkeypatch.setattr(plugin, "_remember_camera", lambda target: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_set_overlay_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    started = []
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)

    plugin._on_camera_switch(view)

    assert started == [view]


def test_switch_does_not_restart_live_preview(plugin, monkeypatch):
    view = object()
    plugin._recording = True
    plugin._front = True
    plugin._recording_t0 = 10.0
    plugin._blocked_since = None
    plugin._camera_windows = []
    plugin._preview_view = view

    monkeypatch.setattr(plugin, "_remember_camera", lambda target: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_set_overlay_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: True)
    started = []
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)

    plugin._on_camera_switch(view)

    assert started == []


def test_set_video_gate_reuses_the_cached_method(plugin):
    calls = []

    class _Method:
        def invoke(self, obj, spec):
            calls.append((obj, spec))

    plugin._gate_configure = _Method()

    plugin._set_video_gate("1.000-2.180")
    plugin._set_video_gate(None)

    # The method is cached across processing calls; None becomes an empty
    # spec, which clears the previous windows in MaskGate.
    assert calls == [(None, "1.000-2.180"), (None, "")]


class _Info:
    roundVideo = True
    estimatedSize = 0
    notReadyYet = True


class _Param:
    def __init__(self, args):
        self.args = args
        self.method = object()
        self.result = "not-called"

    def setResult(self, value):
        self.result = value


def test_prepare_video_passes_camera_windows_to_postprocessing(plugin, tmp_path,
                                                              monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._recording_t0 = 100.0
    plugin._camera_windows = [(1.0, 2.0)]
    plugin._blocked_since = None
    plugin._camera_blocked = True
    plugin._allowed_recorded = True
    plugin._overlay_used = False
    plugin._entry = None

    calls = {}

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_overlay_state", lambda: (False, ""))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_resend", lambda method, saved: None)
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    def process(src, dst, progress_cb=None, gate=""):
        calls["gate"] = gate
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_process_video", process)

    plugin._on_prepare_video(param)

    # The old code skipped the whole file as soon as _camera_blocked was set.
    # Now only the forbidden interval is protected and the allowed part is
    # still masked.
    assert calls["gate"] == "0.820-2.180"
    assert param.result is None


class _HookParam:
    def __init__(self, args=(), result=True, this=None):
        self.args = list(args)
        self._result = result
        self.thisObject = this

    def getResult(self):
        return self._result


def test_video_player_hook_stops_live_preview(plugin, monkeypatch):
    calls = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: calls.append(True))
    hook = fm._VideoPlayerHook(plugin)
    hook.before_hooked_method(object())
    assert calls == [True]


def test_legacy_toggle_pause_stops_live_preview(plugin, monkeypatch):
    calls = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: calls.append(True))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert calls == [True]


def test_camera2_session_pause_suspends_and_resume_restores_preview(
        plugin, monkeypatch):
    calls = []
    monkeypatch.setattr(plugin, "_set_preview_suspended",
                        lambda value: calls.append(bool(value)))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    plugin._rec_paused = False

    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=True))
    assert calls == [True]
    assert plugin._rec_paused is True

    fm._SessionPauseHook(plugin, True).after_hooked_method(
        _HookParam(result=True))
    assert calls == [True, False]
    assert plugin._rec_paused is False

    # A refused transition (for example resume at the duration limit) must
    # not show/hide the live layer or flip the paused flag.
    calls.clear()
    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=False))
    fm._SessionPauseHook(plugin, True).after_hooked_method(
        _HookParam(result=False))
    assert calls == []
    assert plugin._rec_paused is False


def test_send_pause_keeps_preview_alive_for_camera2_resume(
        plugin, monkeypatch):
    stopped = []
    remembered = []
    monkeypatch.setattr(plugin, "_stop_live_preview",
                        lambda: stopped.append(True))
    monkeypatch.setattr(plugin, "_remember_camera",
                        lambda view: remembered.append(view))
    plugin._recording = True
    plugin._rec_paused = False

    class _Cls:
        def __init__(self, name):
            self._name = name

        def getName(self):
            return self._name

    class _View:
        def __init__(self, name):
            self._cls = _Cls(name)

        def getClass(self):
            return self._cls

    camera2 = _View("org.telegram.ui.Components.InstantCameraView2")
    legacy = _View("org.telegram.ui.Components.InstantCameraView")

    # state 3 is the pause/unsent-circle stop.  Camera2 resumes in the same
    # session without showCamera(), so the preview must stay alive until
    # RoundVideoSession.pauseRecording suspends it.
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[3], this=camera2))
    assert stopped == []
    assert plugin._recording is True
    assert plugin._rec_paused is True

    # Final send (state 4) still tears the live layer down.
    fm._CamHook(plugin).before_hooked_method(_HookParam(args=[4], this=camera2))
    assert stopped == [True]
    assert plugin._recording is False

    # Legacy pause recreates the camera through showCamera on resume, so its
    # live layer is stopped right away (same as before Camera2 support).
    stopped.clear()
    plugin._recording = True
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[3], this=legacy))
    assert stopped == [True]
    assert plugin._recording is False
    assert plugin._rec_paused is True


def test_camera_hooks_include_video_playback(plugin):
    from pathlib import Path
    src = (Path(__file__).resolve().parents[1] / "facemask.py").read_text(
        encoding="utf-8")
    misc = src[src.index("def _hook_misc(self):"):src.index("def _remember_camera(")]
    # Pause preview and the unsent circle are played by setupVideoPlayer in
    # the same TextureView; the live overlay must be stopped before playback.
    assert 'n == "setupVideoPlayer"' in misc
    assert "_VideoPlayerHook(self)" in misc
    # Legacy pause bypasses send(3), so hook togglePause there as well.
    assert 'n == "togglePause" and cname.endswith(".InstantCameraView")' in misc
    assert "_LegacyToggleHook(self)" in misc
    # Camera2 pauses/resumes inside RoundVideoSession without showCamera().
    assert "RoundVideoSession" in misc
    assert "_SessionPauseHook(self" in misc
    hook = src[src.index("class _VideoPlayerHook"):src.index("class _CamHook")]
    assert "_stop_live_preview" in src[src.index("def _on_video_player"):]
    assert "self.p._on_video_player()" in hook
    start = src[src.index("def _start_live_preview"):src.index("def _stop_live_preview")]
    assert "_set_preview_suspended(False)" in start


def test_prepare_video_never_reencodes_a_live_overlay_circle(plugin, tmp_path,
                                                             monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._overlay_used = False          # surface was rebuilt after recording
    plugin._overlay_recorded = True       # but the live overlay was used
    plugin._entry = None

    calls = []
    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    # Not "ready" on purpose: the old guard fell back to processVideo here.
    monkeypatch.setattr(plugin, "_overlay_state", lambda: (False, "error"))
    monkeypatch.setattr(plugin, "_process_video",
                        lambda *a, **kw: calls.append(kw))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)

    plugin._on_prepare_video(param)

    assert calls == []
    assert param.result == "not-called"
    assert plugin._last_stage == {"instant": 1}


def test_prepare_video_skips_circle_recorded_only_on_forbidden_cameras(plugin,
                                                                       tmp_path,
                                                                       monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._camera_blocked = True
    plugin._allowed_recorded = False
    plugin._overlay_used = False
    plugin._entry = None

    calls = []
    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_overlay_state", lambda: (False, ""))
    monkeypatch.setattr(plugin, "_process_video", lambda *a, **kw: calls.append(kw))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    plugin._on_prepare_video(param)

    assert calls == []
    assert param.result == "not-called"
