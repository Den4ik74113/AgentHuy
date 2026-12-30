"""Camera windows, post-processing and the pause gesture probe.

The recorded file never contains a live mask any more: every circle is
post-processed on send, and the native MaskGate keeps the intervals recorded on
a disabled camera unmarked.  While a circle is paused the recording camera is
released, so a separate lightweight Camera1 probe recognises the resume
gesture; these tests cover its start/stop wiring.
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


def test_mask_timeline_records_each_switch_inside_the_circle(plugin, monkeypatch):
    plugin._recording = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._mask_timeline = []
    plugin._mask_timeline_total = 0.0

    stamps = iter([100.0, 102.5, 104.25])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))
    configs = iter(["mask=a", "mask=b", "mask=c"])
    monkeypatch.setattr(plugin, "_cfg", lambda video=False: next(configs))

    plugin._remember_mask_timeline()
    plugin._remember_mask_timeline()
    plugin._remember_mask_timeline()

    assert plugin._mask_timeline == [
        (0.0, "mask=a"), (2.5, "mask=b"), (4.25, "mask=c")]
    plugin._mask_timeline_total = 4.25
    assert plugin._recording_mask_timeline(4.25) == (
        "0.000=mask=a\n2.500=mask=b\n4.250=mask=c")


def test_mask_timeline_uses_video_time_without_pauses(plugin, monkeypatch):
    plugin._recording = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0

    stamps = iter([101.0, 106.0, 108.0])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))
    plugin._mark_recording_pause(True)
    plugin._mark_recording_pause(False)

    # Five seconds on pause do not shift the mask change inside the file.
    assert plugin._recording_elapsed() == 3.0


def test_fruit_ninja_timeline_scales_and_slices_parts(plugin):
    plugin._fruit_ninja_timeline = "0.000=A\n1.500=-\n3.000=B"
    plugin._fruit_ninja_total = 4.0
    assert plugin._has_fruit_ninja_timeline() is True
    # The mp4 can be slightly longer/shorter than the monotonic clock.
    assert plugin._recording_fruit_ninja_timeline(8.0) == (
        "0.000=A\n3.000=-\n6.000=B")
    # A split part starts with the state active at its offset.
    assert plugin._part_fruit_ninja_timeline(2.0, 2.0, 4.0) == (
        "0.000=-\n1.000=B")
    assert plugin._part_fruit_ninja_timeline(0.0, 2.0, 4.0) == (
        "0.000=A\n1.500=-")
    assert plugin._part_fruit_ninja_timeline(0.0, 0.0, 4.0) == ""
    plugin._fruit_ninja_timeline = "0.000=-"
    assert plugin._has_fruit_ninja_timeline() is False


def test_fruit_ninja_timeline_start_pause_and_idempotent_finish(plugin,
                                                                 monkeypatch):
    calls = []
    paused = []

    def fake_ninja(name, *args):
        calls.append(name)
        if name == "setPaused":
            paused.append(args[0].value)
        if name == "finishRecording":
            return "0.000=A\n2.000=-\n"
        return None

    monkeypatch.setattr(plugin, "_ninja_call", fake_ninja)
    plugin._recording = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._fruit_ninja_finished = False
    plugin._fruit_ninja_recording = False
    stamps = iter([101.0, 104.0, 105.0, 106.0])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))

    plugin._start_fruit_ninja_timeline()
    assert plugin._fruit_ninja_recording is True
    plugin._mark_recording_pause(True)
    plugin._mark_recording_pause(False)
    plugin._finish_fruit_ninja_timeline()
    plugin._finish_fruit_ninja_timeline()

    # Pause at 1.0 s, resume at 4.0 s: the timeline excludes the 3 s pause.
    assert paused == [True, False]
    assert calls == ["startRecording", "setPaused", "setPaused",
                     "finishRecording"]
    assert plugin._fruit_ninja_timeline == "0.000=A\n2.000=-\n"
    assert abs(plugin._fruit_ninja_total - 2.0) < 1e-6
    assert plugin._recording_elapsed() == 3.0


def test_legacy_resume_clears_fruit_ninja_pause(plugin, monkeypatch):
    calls = []
    plugin._mask_mode = True

    def fake_ninja(name, *args):
        calls.append((name, args[0].value if args else None))
        return None

    monkeypatch.setattr(plugin, "_ninja_call", fake_ninja)
    plugin.set_setting("live_preview", False)
    plugin._busy = False
    plugin._recording = False
    plugin._rec_paused = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = 101.0
    plugin._recording_paused_total = 0.0
    plugin._fruit_ninja_recording = True
    plugin._fruit_ninja_finished = False
    stamps = iter([103.0, 104.0])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))

    plugin._start_live_preview(object())

    assert plugin._rec_paused is False
    assert plugin._recording_t0 is None
    assert plugin._recording_paused_at is None
    assert plugin._recording_paused_total == 2.0
    assert calls == [("setPaused", False)]


def test_finish_hooks_capture_fruit_ninja_and_clear_scenario_game(
        plugin, monkeypatch):
    finished = []
    wanted = []
    monkeypatch.setattr(plugin, "_finish_mask_timeline", lambda: None)
    monkeypatch.setattr(plugin, "_finish_fruit_ninja_timeline",
                        lambda: finished.append(True))
    monkeypatch.setattr(plugin, "_fruit_ninja_wanted", lambda: False)
    monkeypatch.setattr(plugin, "_set_preview_fruit_ninja",
                        lambda value: wanted.append(value))
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: None)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: None)

    plugin._mask_mode = True
    plugin._scenario_game_on = True
    plugin._recording = True
    fm._SessionLifecycleHook(plugin).after_hooked_method(
        _HookParam(result=True))
    assert finished == [True]
    assert plugin._scenario_game_on is None
    assert wanted == [False]

    plugin._scenario_game_on = True
    plugin._recording = True
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[4], this=object()))
    assert finished == [True, True]
    assert plugin._scenario_game_on is None
    assert wanted == [False, False]


def test_prepare_video_applies_the_recorded_mask_timeline(plugin, tmp_path,
                                                         monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])
    plugin._remember_own_path(str(path))
    plugin._mask_mode = True
    plugin._recording_mask_mode = True

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._recording_t0 = 100.0
    plugin._camera_windows = []
    plugin._blocked_since = None
    plugin._camera_blocked = False
    plugin._allowed_recorded = True
    plugin._entry = None
    plugin._mask_timeline = [(0.0, "mask=a"), (2.0, "mask=b")]
    plugin._mask_timeline_total = 5.0

    calls = {}

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_resend", lambda method, saved: None)
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    def process(src, dst, progress_cb=None, gate="", mask_timeline=""):
        calls["timeline"] = mask_timeline
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_process_video", process)
    plugin._on_prepare_video(param)

    assert calls["timeline"] == "0.000=mask=a\n2.000=mask=b"
    assert param.result is None


def test_switch_restarts_dead_preview_on_the_same_view(plugin, monkeypatch):
    view = object()
    plugin._mask_mode = True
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
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    started = []
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)

    plugin._on_camera_switch(view)

    assert started == [view]


def test_switch_does_not_restart_live_preview(plugin, monkeypatch):
    view = object()
    plugin._mask_mode = True
    plugin._recording = True
    plugin._front = True
    plugin._recording_t0 = 10.0
    plugin._blocked_since = None
    plugin._camera_windows = []
    plugin._preview_view = view

    monkeypatch.setattr(plugin, "_remember_camera", lambda target: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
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
    plugin._remember_own_path(str(path))
    plugin._mask_mode = True
    plugin._recording_mask_mode = True

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._recording_t0 = 100.0
    plugin._camera_windows = [(1.0, 2.0)]
    plugin._blocked_since = None
    plugin._camera_blocked = True
    plugin._allowed_recorded = True
    plugin._entry = None

    calls = {}

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_resend", lambda method, saved: None)
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    def process(src, dst, progress_cb=None, gate="", mask_timeline=""):
        calls["gate"] = gate
        calls["mask_timeline"] = mask_timeline
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_process_video", process)

    plugin._on_prepare_video(param)

    # The old code skipped the whole file as soon as _camera_blocked was set.
    # Now only the forbidden interval is protected and the allowed part is
    # still masked.
    assert calls["gate"] == "0.820-2.180"
    assert calls["mask_timeline"] == ""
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
    plugin._mask_mode = True
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: calls.append(True))
    hook = fm._VideoPlayerHook(plugin)
    hook.before_hooked_method(object())
    assert calls == [True]


def test_legacy_toggle_pause_stops_live_preview(plugin, monkeypatch):
    calls = []
    plugin._mask_mode = True
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: calls.append(True))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert calls == [True]


def test_legacy_pause_and_resume_keep_recording_timeline(plugin, monkeypatch):
    plugin._mask_mode = True
    preview_stops = []
    probe_stops = []
    ninja = []
    monkeypatch.setattr(plugin, "_stop_live_preview",
                        lambda: preview_stops.append(True))
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: probe_stops.append(wait))
    monkeypatch.setattr(plugin, "_ninja_call",
                        lambda name, *args: ninja.append(name))
    plugin._recording = True
    plugin._rec_paused = False
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._mask_timeline = [(0.0, "mask=a")]
    plugin._mask_timeline_total = 0.0
    plugin._fruit_ninja_recording = True
    plugin._fruit_ninja_finished = False
    plugin._cam_view = object()
    plugin._legacy_resuming = False

    # Pause: preserve recording/timeline and stop only the live layer.
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert plugin._recording is True
    assert plugin._rec_paused is True
    assert plugin._recording_paused_at is not None
    assert preview_stops == [True]
    assert "setPaused" in ninja
    assert plugin._mask_timeline_total == 0.0
    assert plugin._fruit_ninja_finished is False

    # Encoder EGL release during pause must keep the timeline alive.
    def fail(label):
        def _fn(*args, **kwargs):
            raise AssertionError(label)
        return _fn

    monkeypatch.setattr(plugin, "_finish_mask_timeline", fail("mask"))
    monkeypatch.setattr(plugin, "_finish_fruit_ninja_timeline", fail("ninja"))
    monkeypatch.setattr(plugin, "_configure_tracking", fail("cfg"))
    plugin._on_encoder_destroy()
    assert plugin._recording is True
    assert plugin._rec_paused is True
    assert plugin._cam_view is not None

    # Resume: hideCamera()->destroy(false) is ignored for the timeline.
    preview_stops.clear()
    probe_stops.clear()
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert plugin._legacy_resuming is True
    assert probe_stops == [True]
    assert plugin._recording is True
    assert plugin._rec_paused is True
    fm._CamStopHook(plugin).before_hooked_method(object())
    assert plugin._legacy_resuming is True
    assert plugin._recording is True
    assert plugin._rec_paused is True
    assert plugin._cam_view is not None
    assert preview_stops == []
    assert plugin._mask_timeline == [(0.0, "mask=a")]
    fm._LegacyToggleHook(plugin).after_hooked_method(object())
    assert plugin._legacy_resuming is False


def test_legacy_show_camera_keeps_recording_timeline(plugin, monkeypatch):
    calls = []
    plugin._mask_mode = True

    def fake_ninja(name, *args):
        calls.append((name, args[0].value if args else None))
        return None

    monkeypatch.setattr(plugin, "_ninja_call", fake_ninja)
    plugin.set_setting("live_preview", False)
    plugin._entry = None
    plugin._busy = False
    plugin._recording = True
    plugin._rec_paused = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = 101.0
    plugin._recording_paused_total = 0.0
    plugin._mask_timeline = [(0.0, "mask=a")]
    plugin._mask_timeline_total = 0.0
    plugin._fruit_ninja_recording = True
    plugin._fruit_ninja_finished = False
    stamps = iter([103.0])
    monkeypatch.setattr(fm.time, "monotonic", lambda: next(stamps))

    plugin._start_live_preview(object())

    assert plugin._rec_paused is False
    assert plugin._recording is True
    assert plugin._recording_t0 == 100.0
    assert plugin._recording_paused_at is None
    assert plugin._recording_paused_total == 2.0
    assert plugin._mask_timeline == [(0.0, "mask=a")]
    assert plugin._mask_timeline_total == 0.0
    assert plugin._fruit_ninja_recording is True
    assert plugin._fruit_ninja_finished is False
    assert calls == [("setPaused", False)]


def test_camera_show_after_clears_legacy_resuming(plugin, monkeypatch):
    plugin._mask_mode = True
    started = []
    stopped = []
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))
    monkeypatch.setattr(plugin, "_start_live_preview",
                        lambda view: started.append(view))
    view = object()
    plugin._legacy_resuming = True
    fm._CamShowHook(plugin).after_hooked_method(_HookParam(this=view))
    assert plugin._legacy_resuming is False
    assert stopped == [True]
    assert started == [view]


def test_real_destroy_finishes_timelines_and_lifecycle_stops_probe(
        plugin, monkeypatch):
    plugin._mask_mode = True
    finished = []
    stopped = []
    monkeypatch.setattr(plugin, "_finish_mask_timeline",
                        lambda: finished.append("mask"))
    monkeypatch.setattr(plugin, "_finish_fruit_ninja_timeline",
                        lambda: finished.append("ninja"))
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_configure_tracking", lambda **kw: None)
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))
    monkeypatch.setattr(plugin, "_fruit_ninja_wanted", lambda: False)
    monkeypatch.setattr(plugin, "_set_preview_fruit_ninja", lambda v: None)
    monkeypatch.setattr(plugin, "_drain_diag", lambda: None)
    plugin._legacy_resuming = False
    plugin._recording = True
    plugin._rec_paused = True

    fm._CamStopHook(plugin).before_hooked_method(object())
    assert finished == ["mask", "ninja"]
    assert plugin._recording is False
    assert plugin._rec_paused is False
    assert stopped == [False]

    # Encoder EGL release while paused keeps the timeline; a real finish
    # clears it afterwards.
    plugin._recording = True
    plugin._rec_paused = True
    plugin._on_encoder_destroy()
    assert finished == ["mask", "ninja"]
    assert plugin._recording is True
    assert plugin._rec_paused is True
    plugin._rec_paused = False
    plugin._on_encoder_destroy()
    assert finished == ["mask", "ninja", "mask", "ninja"]
    assert plugin._recording is False

    plugin._scenario_game_on = None
    finished.clear()
    plugin._recording = True
    fm._SessionLifecycleHook(plugin).after_hooked_method(
        _HookParam(result=True))
    assert finished == ["mask", "ninja"]
    assert stopped == [False, False, False]


def test_camera2_session_pause_suspends_and_resume_restores_preview(
        plugin, monkeypatch):
    plugin._mask_mode = True
    calls = []
    probes = []
    restarted = []
    monkeypatch.setattr(plugin, "_set_preview_suspended",
                        lambda value: calls.append(bool(value)))
    monkeypatch.setattr(plugin, "_start_pause_probe",
                        lambda: probes.append("start"))
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: probes.append(("stop", wait)))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    monkeypatch.setattr(plugin, "_start_live_preview",
                        lambda view: restarted.append(view))
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    plugin._recording = True
    plugin._rec_paused = False
    plugin._recording_t0 = None
    plugin._c2_new_start = False
    plugin._c2_pause_seq = 0

    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=True))
    assert calls == [True]
    assert plugin._rec_paused is True
    assert probes == ["start"]

    fm._SessionPauseHook(plugin, True).before_hooked_method(
        _HookParam(result=True))
    assert probes == ["start", ("stop", True)]
    # resumeRecording() only reopens the camera; the live layer must stay
    # hidden until handleRecordingStarted reports the resumed segment.
    fm._SessionPauseHook(plugin, True).after_hooked_method(
        _HookParam(result=True))
    assert plugin._rec_paused is True
    assert calls == [True]
    view = object()
    plugin._preview_view = None
    plugin._cam_view = view
    hook = fm._SessionRecordingStartedHook(plugin)
    hook.before_hooked_method(_HookParam(this=object()))
    hook.after_hooked_method(_HookParam(this=object()))
    assert calls == [True, False]
    assert plugin._rec_paused is False
    # If the pause transition also stopped the preview, Camera2 has no
    # showCamera to bring it back; the resumed segment restarts it on the
    # remembered camera view.
    assert restarted == [view]
    plugin._cam_view = None

    # A refused transition (for example resume at the duration limit) must
    # not show/hide the live layer or flip the paused flag.
    calls.clear()
    probes.clear()
    restarted.clear()
    plugin._rec_paused = False
    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=False))
    fm._SessionPauseHook(plugin, True).after_hooked_method(
        _HookParam(result=False))
    assert calls == []
    assert probes == []
    assert plugin._rec_paused is False


def test_camera2_first_start_initializes_recording_and_nested_pause(
        plugin, monkeypatch):
    session = object()
    plugin._mask_mode = True
    monkeypatch.setattr(plugin, "_start_tracking_poller", lambda: None)
    monkeypatch.setattr(plugin, "_effective_front", lambda: True)
    monkeypatch.setattr(plugin, "_camera_allowed", lambda front: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_remember_mask_timeline", lambda: None)
    suspended = []
    probes = []
    monkeypatch.setattr(plugin, "_set_preview_suspended",
                        lambda value: suspended.append(bool(value)))
    monkeypatch.setattr(plugin, "_start_pause_probe",
                        lambda: probes.append("start"))
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    plugin._recording = False
    plugin._rec_paused = False
    plugin._c2_new_start = False
    plugin._c2_pause_seq = 0
    plugin._recording_t0 = None
    plugin._camera_blocked = False
    plugin._camera_windows = [(0.0, 1.0)]
    plugin._allowed_recorded = False
    plugin._mask_timeline = [(0.0, "old")]
    plugin._mask_timeline_total = 3.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0

    fm._SessionStartHook(plugin).after_hooked_method(
        _HookParam(result=True, this=session))
    assert plugin._c2_new_start is True
    assert plugin._c2_session is session

    hook = fm._SessionRecordingStartedHook(plugin)
    hook.before_hooked_method(_HookParam(this=session))
    assert plugin._c2_new_start is False      # consumed before the body
    hook.after_hooked_method(_HookParam(this=session))
    assert plugin._recording is True
    assert plugin._recording_t0 is not None
    assert plugin._mask_timeline == []
    assert plugin._mask_timeline_total == 0.0
    assert plugin._camera_windows == []
    assert plugin._camera_blocked is False
    assert plugin._allowed_recorded is True
    assert suspended == []

    # A segment that runs out of time right after start pauses recursively
    # inside handleRecordingStarted; the timeline must still be marked paused.
    plugin._recording = False
    plugin._c2_new_start = True
    plugin._c2_pause_seq = 0
    hook = fm._SessionRecordingStartedHook(plugin)
    hook.before_hooked_method(_HookParam(this=session))
    plugin._c2_pause_seq = 1                 # pauseRecording() inside the body
    hook.after_hooked_method(_HookParam(this=session))
    assert plugin._recording is True
    assert plugin._rec_paused is True
    assert suspended[-1] is True
    assert probes == ["start"]
    assert plugin._recording_paused_at is not None


def test_camera2_full_preview_is_not_resumable(plugin, monkeypatch):
    class _State:
        def getState(self):
            return "PREVIEWING"

        def canResumeRecording(self):
            return False

    class _StateResumable(_State):
        def canResumeRecording(self):
            return True

    class _ViewNoFields:
        pass

    gone = _ViewNoFields()
    gone.stateInfo = _State()
    assert plugin._can_resume_recording(gone) is False
    okay = _ViewNoFields()
    okay.stateInfo = _StateResumable()
    assert plugin._can_resume_recording(okay) is True

    probes = []
    suspended = []
    monkeypatch.setattr(plugin, "_set_preview_suspended",
                        lambda value: suspended.append(bool(value)))
    monkeypatch.setattr(plugin, "_start_pause_probe",
                        lambda: probes.append("start"))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    plugin._mask_mode = True
    plugin._recording = True
    plugin._rec_paused = False
    plugin._cam_view = gone

    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=True))
    assert plugin._rec_paused is True
    assert suspended == [True]
    assert probes == []          # full preview: no resume gesture can work
    plugin._cam_view = None


def test_camera2_lifecycle_finishes_timeline(plugin, monkeypatch):
    finished = []
    plugin._mask_mode = True
    monkeypatch.setattr(plugin, "_finish_mask_timeline",
                        lambda: finished.append(True))
    plugin._recording = True
    plugin._rec_paused = True
    plugin._mask_force_cam = True
    plugin._c2_new_start = True
    plugin._c2_session = object()
    hook = fm._SessionLifecycleHook(plugin)

    # A refused finish/cancel leaves the recording alive.
    hook.after_hooked_method(_HookParam(result=False))
    assert finished == []
    assert plugin._recording is True
    assert plugin._c2_session is not None

    hook.after_hooked_method(_HookParam(result=True))
    assert finished == [True]
    assert plugin._recording is False
    assert plugin._rec_paused is False
    assert plugin._mask_force_cam is None
    assert plugin._c2_new_start is False
    assert plugin._c2_session is None

    # release() is void: getResult() returns None, which still finishes.
    plugin._recording = True
    hook.after_hooked_method(_HookParam(result=None))
    assert plugin._recording is False


def test_camera2_stale_recording_started_is_ignored(plugin):
    class _State:
        def __init__(self, state):
            self.state = state

        def getState(self):
            return self.state

    class _View:
        stateInfo = _State("RELEASED")

    class _Session:
        pass

    plugin._mask_mode = True
    plugin._recording = False
    plugin._rec_paused = False
    plugin._c2_new_start = True
    plugin._cam_view = _View()
    session = _Session()
    hook = fm._SessionRecordingStartedHook(plugin)
    hook.before_hooked_method(_HookParam(this=session))
    hook.after_hooked_method(_HookParam(this=session))
    assert plugin._recording is False
    assert plugin._rec_paused is False
    plugin._cam_view = None


def test_camera_destroy_releases_the_pause_probe(plugin, monkeypatch):
    plugin._mask_mode = True
    stopped = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_configure_tracking", lambda **kw: None)
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))

    fm._CamStopHook(plugin).before_hooked_method(object())

    assert stopped == [False]
    assert plugin._rec_paused is False
    assert plugin._cam_view is None


def test_final_send_releases_the_pause_probe(plugin, monkeypatch):
    plugin._mask_mode = True
    stopped = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: None)
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))

    class _Cls:
        def getName(self):
            return "org.telegram.ui.Components.InstantCameraView2"

    class _View:
        def getClass(self):
            return _Cls()

    plugin._recording = True
    plugin._rec_paused = True
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[4], this=_View()))

    assert plugin._recording is False
    assert plugin._rec_paused is False
    assert stopped == [False]


def test_pause_probe_is_started_on_pause_preview_and_legacy_pause(
        plugin, monkeypatch):
    plugin._mask_mode = True
    started = []
    stopped = []
    suspended = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_set_preview_suspended",
                        lambda value: suspended.append(bool(value)))
    monkeypatch.setattr(plugin, "_start_pause_probe",
                        lambda: started.append(True))
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))

    # Camera2 pause keeps the session: hide the live layer, do not destroy it.
    plugin._recording = True
    plugin._rec_paused = True
    plugin._on_video_player()
    assert started == [True]
    assert suspended == [True]

    # Legacy pause already stopped the preview; the video player branch just
    # leaves it stopped and still arms the probe.
    suspended.clear()
    plugin._recording = False
    plugin._rec_paused = True
    plugin._on_video_player()
    assert started == [True, True]
    assert suspended == []

    plugin._rec_paused = True
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert stopped == [True]          # resume must release the probe first

    class _Cls:
        def getName(self):
            return "org.telegram.ui.Components.InstantCameraView"

    class _View:
        def getClass(self):
            return _Cls()

    started.clear()
    stopped.clear()
    plugin._recording = True
    plugin._rec_paused = False
    fm._CamHook(plugin).before_hooked_method(_HookParam(args=[3], this=_View()))
    assert plugin._rec_paused is True
    assert plugin._recording is True
    assert started == []
    assert stopped == [False]


def test_send_pause_keeps_preview_alive_for_camera2_resume(
        plugin, monkeypatch):
    plugin._mask_mode = True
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
    # live layer is stopped right away (same as before Camera2 support), but
    # the recording and its timelines stay alive until send/cancel.
    stopped.clear()
    plugin._recording = True
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[3], this=legacy))
    assert stopped == [True]
    assert plugin._recording is True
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
    assert "_SessionStartHook(self)" in misc
    assert "_SessionRecordingStartedHook(self)" in misc
    assert "_SessionLifecycleHook(self)" in misc
    assert 'n == "handleRecordingStarted"' in misc
    # Only files of the current recording may be post-processed.
    assert "_OwnPathHook(self" in misc
    assert '"onOutputStarted"' in misc
    assert '"completeSend"' in misc
    hook = src[src.index("class _VideoPlayerHook"):src.index("class _CamHook")]
    assert "_stop_live_preview" in src[src.index("def _on_video_player"):]
    assert "self.p._on_video_player()" in hook
    start = src[src.index("def _start_live_preview"):src.index("def _stop_live_preview")]
    assert "_set_preview_suspended(False)" in start


def test_background_preview_tracks_with_hidden_mask(plugin, monkeypatch):
    plugin._mask_mode = True
    plugin.set_setting("live_preview", False)
    plugin.set_setting("track_gestures", True)
    plugin._entry = object()
    plugin._recording = False
    plugin._busy = False
    plugin._String = None
    calls = []

    class _Invoker:
        def invoke(self, obj, tv, container, cfg, quality):
            calls.append((cfg, quality))
            return ""

    class _PreviewCls:
        def getMethod(self, *types):
            return _Invoker()

    class _View:
        def getTextureView(self):
            return object()

        def getCameraContainer(self):
            return object()

    monkeypatch.setattr(fm, "jclass", lambda name: object)
    monkeypatch.setattr(plugin, "_preview_class", lambda: _PreviewCls())
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: True)
    monkeypatch.setattr(plugin, "_configure_tracking", lambda **kw: None)
    monkeypatch.setattr(plugin, "_preview_call", lambda *a: None)
    monkeypatch.setattr(plugin, "_preview_quality_parts",
                        lambda: ("test", 192, 50))
    monkeypatch.setattr(plugin, "_cfg",
                        lambda extra="", video=False: "cfg;" + extra)
    monkeypatch.setattr(plugin, "_start_tracking_poller", lambda: None)
    monkeypatch.setattr(plugin, "_drain_diag", lambda: None)

    plugin._start_live_preview(_View())
    assert calls == [("cfg;opacity=0", "192,50,0")]

    plugin.set_setting("live_preview", True)
    calls.clear()
    plugin._start_live_preview(_View())
    assert calls == [("cfg;", "192,50,1")]


def test_stop_live_preview_keeps_poller_while_recording(plugin, monkeypatch):
    stopped = []
    preview_stops = []

    class _Method:
        def invoke(self, obj):
            preview_stops.append(True)

    class _PreviewCls:
        def getMethod(self, name):
            assert name == "stop"
            return _Method()

    plugin._preview_cls = _PreviewCls()
    plugin._recording = True
    plugin.set_setting("track_gestures", True)
    monkeypatch.setattr(plugin, "_stop_pause_probe", lambda wait=False: None)
    monkeypatch.setattr(plugin, "_stop_tracking_poller",
                        lambda: stopped.append(True))
    monkeypatch.setattr(plugin, "_drain_diag", lambda: None)

    plugin._stop_live_preview()
    assert stopped == [] and preview_stops == [True]

    plugin._recording = False
    plugin._stop_live_preview()
    assert stopped == [True] and preview_stops == [True, True]


def test_camera_menu_hook_and_mask_entries_are_wired(plugin):
    from pathlib import Path
    src = (Path(__file__).resolve().parents[1] / "facemask.py").read_text(
        encoding="utf-8")
    misc = src[src.index("def _hook_misc(self):"):src.index("def _remember_camera(")]
    assert 'Class.forName("org.telegram.ui.Components.ChatActivityEnterView")' in misc
    assert 'str(m.getName()) == "onAudioLongClick"' in misc
    assert "_AudioLongClickHook(self)" in misc
    menu = src[src.index("def _on_audio_long_click(self, param):"):
               src.index("def _mark_recording_camera(self, allowed):")]
    assert "ItemOptions.makeOptions(fragment, button)" in menu
    assert '"Фронталка с маской"' in menu
    assert '"Основная с маской"' in menu
    # The stock method is skipped only after our menu is shown, otherwise a
    # missing extera API leaves the user with the stock camera choice.
    assert menu.index("options.show()") < menu.index("param.setResult(None)")
    assert 'self._resource_id(view, "drawable", "msg_openprofile")' in menu
    assert 'self._resource_id(view, "drawable", "msg_rear_camera")' in menu
    # exteraless asks for the circle camera via showCameraSelectionPopup().
    assert 'str(m.getName()) == "showCameraSelectionPopup"' in misc
    assert "_CameraSelectionPopupHook(self)" in misc
    popup = src[src.index("def _on_camera_selection_popup(self, param):"):
                src.index("def _mark_recording_camera(self, allowed):")]
    assert 'options.setMinWidth(196)' in popup
    assert "setDismissOnMoveOutside" not in popup
    assert popup.index("options.show()") < popup.index("param.setResult(None)")
    assert '"Фронталка с маской"' in popup and '"Основная с маской"' in popup
    assert 'msg_openprofile_solar' in popup and 'msg_rear_camera_solar' in popup


def _popup_fixture(plugin, monkeypatch, states, events, clicked, callbacks):
    class _Field:
        def __init__(self, name):
            self.name = name

        def getType(self):
            return type("_T", (), {
                "getName": lambda self: "boolean"
                if self.name in ("calledRecordRunnable",) else "java.lang.Object"})()

        def set(self, obj, value):
            states[self.name] = value
            events.append(("set", self.name, value))

        def setBoolean(self, obj, value):
            states[self.name] = value
            events.append(("setBool", self.name, value))

    class _Options:
        def __init__(self, kind):
            self.kind = kind
            self.dismiss = None
            self.ctx = object()

        def getContext(self):
            return self.ctx

        def add(self, icon, text, runnable):
            events.append(("add", self.kind, icon, text))
            clicked.append(runnable)
            return self

        def setMinWidth(self, value):
            events.append(("minWidth", value))
            return self

        def setDimAlpha(self, value):
            events.append(("dimAlpha", value))
            return self

        def forceTop(self, value):
            events.append(("forceTop", value))
            return self

        def setDismissOnMoveOutside(self, value):
            events.append(("dismissOutside", value))
            return self

        def setOnDismiss(self, runnable):
            self.dismiss = runnable
            events.append(("onDismiss", self.kind))
            return self

        def show(self):
            events.append(("show", self.kind))
            return self

    class _ItemOptions:
        @staticmethod
        def makeOptions(first, scrim):
            events.append(("makeOptions", first, scrim))
            kind = getattr(first, "tag", "?")
            if kind == "empty":
                opts = _Options(kind)
                opts.ctx = None
                return opts
            if kind == "fail":
                raise TypeError("no such overload")
            return _Options(kind)

    anchor = type("_Anchor", (), {"tag": "anchor"})()
    fragment = type("_Fragment", (), {"tag": "fragment"})()
    root = type("_Root", (), {"tag": "root"})()
    view = type("_View", (), {
        "getRootView": lambda self: root,
        "getResources": lambda self: type("_R", (), {
            "getDisplayMetrics": lambda self: type("_M", (), {"density": 3.0})()})(),
    })()
    states.update({
        "parentActivity": object(),
        "parentFragment": fragment,
        "audioVideoButtonContainer": anchor,
        "calledRecordRunnable": True,
        "pendingCameraFront": True,
        "cameraSelectionPopup": "popup",
    })
    monkeypatch.setattr(plugin, "_get_field_value",
                        lambda obj, name: states.get(name))
    monkeypatch.setattr(plugin, "_find_field",
                        lambda obj, name: _Field(name))
    monkeypatch.setattr(plugin, "_resource_id", lambda view, kind, name: 7)
    monkeypatch.setattr(plugin, "_resource_string",
                        lambda view, name, default: default)
    monkeypatch.setattr(plugin, "_log", lambda msg: events.append(("log", msg)))
    monkeypatch.setattr(fm, "jclass", lambda name: _ItemOptions)

    class _Callback:
        def __init__(self, label):
            self.label = label

        def run(self):
            callbacks.append(self.label)

    param = type("_Param", (), {})()
    param.thisObject = view
    param.args = [anchor, _Callback("front"), _Callback("rear")]
    param.result = "not-called"

    def _set_result(value):
        events.append(("setResult", value))
        param.result = value

    param.setResult = _set_result
    return param, states, events


def test_camera_selection_popup_shows_four_entries_and_keeps_callbacks(
        plugin, monkeypatch):
    states, events, clicked, callbacks = {}, [], [], []
    param, states, events = _popup_fixture(
        plugin, monkeypatch, states, events, clicked, callbacks)

    plugin._on_camera_selection_popup(param)

    assert ("makeOptions", states["parentFragment"], states["audioVideoButtonContainer"]) in events
    added = [e for e in events if e[0] == "add"]
    assert len(added) == 4
    assert [e[3] for e in added[2:]] == ["Фронталка с маской", "Основная с маской"]
    assert ("minWidth", 196) in events
    assert not any(e[0] == "dismissOutside" for e in events)
    assert param.result is None
    assert events.index(("show", "fragment")) < events.index(("setResult", None))

    # Ordinary entries clear the override, "with mask" entries force it and
    # every entry runs the callback passed by ChatActivityEnterView.
    expected = [(None, "front"), (None, "rear"),
                (True, "front"), (False, "rear")]
    for runnable, (forced, label) in zip(clicked, expected):
        plugin._mask_force_cam = "stale"
        runnable.run()
        assert plugin._mask_force_cam is forced
        assert callbacks[-1] == label
        assert states["cameraSelectionPopup"] is None
    assert callbacks == ["front", "rear", "front", "rear"]


def test_camera_selection_popup_force_mask_and_dismiss_without_choice(
        plugin, monkeypatch):
    states, events, clicked, callbacks = {}, [], [], []
    param, states, events = _popup_fixture(
        plugin, monkeypatch, states, events, clicked, callbacks)

    plugin._mask_force_cam = None
    plugin._on_camera_selection_popup(param)
    assert plugin._mask_force_cam is None
    # Dismissing without a choice resets the caller state like the stock popup.
    fake_options = []

    def _capture_dismiss(first, scrim):
        opts = type("_Opts", (), {
            "getContext": lambda self: object(),
            "add": lambda self, *a: self,
            "setMinWidth": lambda self, *a: self,
            "setDimAlpha": lambda self, *a: self,
            "forceTop": lambda self, *a: self,
            "setOnDismiss": lambda self, r: fake_options.append(r) or self,
            "show": lambda self: None,
        })()
        return opts

    class _ItemOptions:
        @staticmethod
        def makeOptions(first, scrim):
            return _capture_dismiss(first, scrim)

    monkeypatch.setattr(fm, "jclass", lambda name: _ItemOptions)
    states.update({
        "calledRecordRunnable": True,
        "pendingCameraFront": True,
        "cameraSelectionPopup": "popup",
    })
    param2 = type("_Param2", (), {})()
    param2.thisObject = param.thisObject
    param2.args = param.args
    param2.result = "not-called"
    param2.setResult = lambda v: setattr(param2, "result", v)
    plugin._mask_force_cam = True
    plugin._on_camera_selection_popup(param2)
    assert len(fake_options) == 1
    fake_options[0].run()
    assert states["calledRecordRunnable"] is False
    assert states["pendingCameraFront"] is None
    assert states["cameraSelectionPopup"] is None
    # Dismiss alone never changes the forced camera and never fires callbacks.
    assert plugin._mask_force_cam is True
    assert callbacks == []


def test_camera_selection_popup_falls_back_to_root_then_stock(
        plugin, monkeypatch):
    states, events, clicked, callbacks = {}, [], [], []
    param, states, events = _popup_fixture(
        plugin, monkeypatch, states, events, clicked, callbacks)
    states["parentFragment"] = type("_F", (), {"tag": "fail"})()

    plugin._on_camera_selection_popup(param)
    assert any(e[0] == "makeOptions" and e[1] is states["parentFragment"]
               for e in events)
    assert ("show", "root") in events
    assert param.result is None

    # If no ItemOptions overload works the stock popup must still be shown.
    states["parentFragment"] = type("_F", (), {"tag": "fail"})()
    root = type("_R", (), {"tag": "fail"})()
    param.thisObject.getRootView = lambda: root
    param2 = type("_Param2", (), {})()
    param2.thisObject = param.thisObject
    param2.args = param.args
    param2.result = "not-called"
    param2.setResult = lambda v: setattr(param2, "result", v)
    plugin._on_camera_selection_popup(param2)
    assert param2.result == "not-called"


def test_mask_force_cam_allows_only_the_chosen_camera(plugin, monkeypatch):
    plugin.set_setting("use_front", False)
    plugin.set_setting("use_back", False)
    plugin._mask_mode = True
    plugin._mask_force_cam = True
    assert plugin._camera_allowed(True) is True
    assert plugin._camera_allowed(False) is False

    # The forced mask mode belongs to the camera chosen in the menu.  A
    # camera switch away from it drops the override and restores the normal
    # use_front/use_back gate.
    gates = []
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._front = True
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: True)
    monkeypatch.setattr(plugin, "_set_preview_camera",
                        lambda allowed: gates.append(allowed))
    plugin._on_camera_switch(object(), front=True)
    assert plugin._mask_force_cam is True
    assert gates == [True]

    plugin._front = False
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: False)
    plugin._on_camera_switch(object(), front=False)
    assert plugin._mask_force_cam is None
    assert gates == [True, False]
    assert plugin._camera_blocked is True


def test_mask_force_cam_clears_when_recording_ends(plugin, monkeypatch):
    stopped = []
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)
    monkeypatch.setattr(plugin, "_configure_tracking", lambda **kw: None)
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: stopped.append(wait))
    monkeypatch.setattr(plugin, "_finish_mask_timeline", lambda: None)
    monkeypatch.setattr(plugin, "_drain_diag", lambda: None)

    plugin._mask_mode = True
    plugin._mask_force_cam = True
    fm._CamStopHook(plugin).before_hooked_method(object())
    assert plugin._mask_force_cam is None

    plugin._mask_force_cam = False
    plugin._on_encoder_destroy()
    assert plugin._mask_force_cam is None


def test_open_camera_from_menu_sets_and_clears_the_override(plugin, monkeypatch):
    calls = []
    ok = True

    def fake_open(view, front):
        calls.append((view, front))
        if not ok:
            raise RuntimeError("boom")
        return True

    monkeypatch.setattr(plugin, "_invoke_open_camera", fake_open)
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    assert plugin._open_camera_from_menu("view", True, True) is True
    assert plugin._mask_force_cam is True
    assert calls == [("view", True)]

    # A normal menu entry must drop a previous forced camera choice.
    assert plugin._open_camera_from_menu("view", False, False) is True
    assert plugin._mask_force_cam is None
    assert calls[-1] == ("view", False)

    plugin._mask_force_cam = True
    ok = False
    assert plugin._open_camera_from_menu("view", False, True) is False
    assert plugin._mask_force_cam is None


def test_audio_long_click_shows_four_entries_and_falls_back(plugin, monkeypatch):
    events = []
    clicked = []

    class _FakeField:
        def __init__(self):
            self.value = None

        def set(self, obj, value):
            self.value = value

    field = _FakeField()
    state = {
        "parentActivity": object(),
        "parentFragment": object(),
        "audioVideoSendButton": object(),
    }

    class _Options:
        def add(self, icon, text, runnable):
            events.append(("add", icon, text))
            clicked.append(runnable)
            return self

        def setMinWidth(self, value):
            events.append(("minWidth", value))
            return self

        def setDimAlpha(self, value):
            events.append(("dimAlpha", value))
            return self

        def forceTop(self, value):
            events.append(("forceTop", value))
            return self

        def setDismissOnMoveOutside(self, value):
            events.append(("dismissOutside", value))
            return self

        def setOnDismiss(self, runnable):
            events.append(("onDismiss", runnable))
            return self

        def show(self):
            events.append(("show", None))
            return self

    class _ItemOptions:
        @staticmethod
        def makeOptions(fragment, button):
            events.append(("makeOptions", fragment, button))
            return _Options()

    class _View:
        def getResources(self):
            class _Metrics:
                density = 3.0

            class _Res:
                def getDisplayMetrics(self):
                    return _Metrics()

            return _Res()

    fake_param = type("_Param", (), {})()
    fake_param.thisObject = _View()
    fake_param.result = "not-called"

    def _set_result(value):
        events.append(("setResult", value))
        fake_param.result = value

    fake_param.setResult = _set_result

    monkeypatch.setattr(plugin, "_get_field_value",
                        lambda obj, name: state.get(name))
    monkeypatch.setattr(plugin, "_find_field", lambda obj, name: field)
    monkeypatch.setattr(plugin, "_resource_id", lambda view, kind, name: 7)
    monkeypatch.setattr(plugin, "_resource_string",
                        lambda view, name, default: default)
    monkeypatch.setattr(plugin, "_open_camera_from_menu",
                        lambda view, front, with_mask: clicked_calls.append(
                            (front, with_mask)) or True)
    clicked_calls = []
    monkeypatch.setattr(fm, "jclass", lambda name: _ItemOptions)
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    plugin._on_audio_long_click(fake_param)

    texts = [e[2] for e in events if e[0] == "add"]
    assert len(texts) == 4
    assert texts[2:] == ["Фронталка с маской", "Основная с маской"]
    assert ("minWidth", 588) in events
    assert fake_param.result is None
    assert field.value is not None
    assert events.index(("show", None)) < events.index(("setResult", None))
    # Clicking a "with mask" entry opens the matching camera with the mask
    # forced; the ordinary entries open it without an override.
    for runnable in clicked:
        runnable.run()
    assert clicked_calls == [(True, False), (False, False), (True, True), (False, True)]


def test_mask_only_scenario_actions_skip_the_ui_thread(plugin, monkeypatch):
    dispatched = []
    ui_calls = []

    class _Stop:
        def __init__(self):
            self.waited = False

        def is_set(self):
            return self.waited

        def wait(self, timeout):
            self.waited = True
            return True

    class _Engine:
        def __init__(self, actions):
            self.actions = actions

        def update(self, now, face, gesture, score, **kwargs):
            return [({"name": "test"}, self.actions)]

    monkeypatch.setattr(plugin, "_track_call", lambda *a, **kw: None)
    monkeypatch.setattr(plugin, "_update_track_hud", lambda data: None)
    monkeypatch.setattr(plugin, "_dispatch_actions",
                        lambda actions: dispatched.append(actions))
    monkeypatch.setattr(fm, "run_on_ui_thread",
                        lambda fn: ui_calls.append(fn))

    plugin._entry = object()
    plugin._mask_mode = True
    plugin._track_test = False
    plugin._recording = True
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    monkeypatch.setattr(plugin, "_scenario_engine",
                        lambda: _Engine([{"type": "mask", "value": "next"}]))
    plugin._track_poll_loop()
    assert dispatched == [[{"type": "mask", "value": "next"}]]
    assert ui_calls == []

    # Mixed actions still need the UI thread (record/sound hooks).
    dispatched.clear()
    ui_calls.clear()
    plugin._track_poll_stop = _Stop()
    mixed = [{"type": "mask", "value": "next"},
             {"type": "effect", "value": "flash"}]
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: _Engine(mixed))
    monkeypatch.setattr(fm, "run_on_ui_thread",
                        lambda fn: (ui_calls.append(fn), fn()))
    plugin._track_poll_loop()
    assert len(ui_calls) == 1
    assert dispatched == [mixed]


def test_prepare_video_has_no_live_overlay_skip_branch():
    from pathlib import Path
    src = (Path(__file__).resolve().parents[1] / "facemask.py").read_text(
        encoding="utf-8")
    body = src[src.index("def _on_prepare_video"):]
    # The mask is always added by post-processing; a live overlay never wrote
    # into the recorded file, so there is nothing to skip or protect.
    assert "_overlay_recorded" not in body
    assert "_overlay_used" not in body
    assert "overlay_state" not in body
    assert 'self._info("Маска уже в видео")' not in body


def test_prepare_video_skips_circle_recorded_only_on_forbidden_cameras(plugin,
                                                                       tmp_path,
                                                                       monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])
    plugin._remember_own_path(str(path))
    plugin._mask_mode = True
    plugin._recording_mask_mode = True

    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._camera_blocked = True
    plugin._allowed_recorded = False
    plugin._entry = None

    calls = []
    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_process_video", lambda *a, **kw: calls.append(kw))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    plugin._on_prepare_video(param)

    assert calls == []
    assert param.result == "not-called"


def test_prepare_video_queues_split_parts_and_slices_them(plugin, tmp_path,
                                                         monkeypatch):
    parts = tmp_path / "ur_parts"
    parts.mkdir()
    p1 = parts / "ur_123_part_001.mp4"
    p2 = parts / "ur_123_part_002.mp4"
    p1.write_bytes(b"0" * 2000)
    p2.write_bytes(b"0" * 2000)
    durs = {p1.name: 10.0, p2.name: 5.0}

    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._allowed_recorded = True
    plugin._camera_blocked = True
    plugin._camera_windows = [(4.0, 6.0), (11.0, 12.0)]
    plugin._blocked_since = None
    plugin._recording_t0 = 100.0
    plugin._mask_timeline = [
        (0.0, "mask=a"), (3.0, "mask=b"), (12.0, "mask=c")]
    plugin._mask_timeline_total = 15.0
    plugin._entry = None

    first = _Param([_Info(), str(p1)])
    second = _Param([_Info(), str(p2)])

    processed = []
    resent = []
    bg = []

    def process(src, dst, progress_cb=None, gate="", mask_timeline=""):
        processed.append((fm.os.path.basename(str(src)), gate, mask_timeline))
        open(dst, "wb").write(b"1" * 2000)
        return ""

    def resend(method, saved):
        resent.append(saved[1])

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration",
                        lambda target: durs.get(fm.os.path.basename(str(target)), 0.0))
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(plugin, "_process_video", process)
    monkeypatch.setattr(plugin, "_resend", resend)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)
    monkeypatch.setattr(plugin, "_bg", bg.append)

    plugin._on_prepare_video(first)
    plugin._on_prepare_video(second)
    # Both chunks are accepted for sending and held back while a single
    # background worker processes them one after another.
    assert len(bg) == 1
    assert first.result is None
    assert second.result is None
    bg[0]()

    assert processed == [
        (p1.name, "3.820-6.180", "0.000=mask=a\n3.000=mask=b"),
        (p2.name, "0.820-2.180", "0.000=mask=b\n2.000=mask=c"),
    ]
    tmp1 = str(p1)[:-4] + ".facemask.mp4"
    tmp2 = str(p2)[:-4] + ".facemask.mp4"
    assert resent == [tmp1, tmp2]
    # The originals are never overwritten: Telegram gets the processed copies.
    assert p1.read_bytes() == b"0" * 2000
    assert p2.read_bytes() == b"0" * 2000
    assert open(tmp1, "rb").read() == b"1" * 2000
    assert open(tmp2, "rb").read() == b"1" * 2000
    assert first.args[0].estimatedSize == 2000
    assert first.args[0].notReadyYet is False
    assert first.args[0].originalPath == tmp1
    assert second.args[0].estimatedSize == 2000
    assert second.args[0].notReadyYet is False
    assert second.args[0].originalPath == tmp2
    assert plugin._busy is False
    assert plugin._send_jobs == []


def test_prepare_video_skips_foreign_and_cached_round_videos(plugin, tmp_path,
                                                             monkeypatch):
    path = tmp_path / "forwarded.mp4"
    path.write_bytes(b"0" * 2000)
    info = _Info()
    param = _Param([info, str(path)])
    finished = []
    processed = []
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._allowed_recorded = True
    plugin._entry = None
    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_finish_fruit_ninja_timeline",
                        lambda: finished.append(True))
    monkeypatch.setattr(plugin, "_process_video",
                        lambda *a, **kw: processed.append(True))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    plugin._on_prepare_video(param)

    assert param.result == "not-called"
    assert finished == []
    assert processed == []
    assert info.notReadyYet is True
    # Paths from an older recording are forgotten when the next one starts.
    plugin._remember_own_path(str(path))
    plugin._clear_own_paths()
    assert plugin._is_own_round_path(str(path)) is False


def test_prepare_video_processes_own_path_once(plugin, tmp_path, monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    tmp = str(path)[:-4] + ".facemask.mp4"
    plugin._remember_own_path(str(path))
    assert plugin._is_own_round_path(str(path)) is True
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    processed = []
    resent = []
    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._allowed_recorded = True
    plugin._camera_blocked = False
    plugin._camera_windows = []
    plugin._blocked_since = None
    plugin._recording_t0 = 100.0
    plugin._mask_timeline = []
    plugin._mask_timeline_total = 0.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._entry = None

    def process(src, dst, *a, **kw):
        processed.append(src)
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(plugin, "_process_video", process)
    monkeypatch.setattr(plugin, "_resend",
                        lambda method, saved: resent.append(saved))
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    first = _Param([_Info(), str(path)])
    plugin._on_prepare_video(first)
    assert first.result is None
    assert processed == [str(path)]
    assert len(resent) == 1 and resent[0][1] == tmp
    assert path.read_bytes() == b"0" * 2000
    assert plugin._is_own_round_path(str(path)) is False

    second = _Param([_Info(), str(path)])
    plugin._on_prepare_video(second)
    assert second.result == "not-called"
    assert processed == [str(path)]


def test_prepare_video_failure_sends_original_without_not_ready(
        plugin, tmp_path, monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    plugin._remember_own_path(str(path))
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    info = _Info()
    param = _Param([info, str(path)])
    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._allowed_recorded = True
    plugin._camera_blocked = False
    plugin._camera_windows = []
    plugin._blocked_since = None
    plugin._recording_t0 = 100.0
    plugin._mask_timeline = []
    plugin._mask_timeline_total = 0.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._entry = None
    resent = []

    def process(src, dst, *a, **kw):
        open(dst, "wb").write(b"1" * 2000)
        return "boom"

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(plugin, "_process_video", process)
    monkeypatch.setattr(plugin, "_resend",
                        lambda method, saved: resent.append(saved))
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    plugin._on_prepare_video(param)

    assert param.result is None
    assert len(resent) == 1
    assert resent[0][0] is info
    assert resent[0][1] == str(path)
    assert path.read_bytes() == b"0" * 2000
    assert info.notReadyYet is False
    assert info.estimatedSize == 2000


def test_camera_round_files_are_registered_for_ownership(plugin, tmp_path,
                                                         monkeypatch):
    plugin._mask_mode = True
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)

    class _File:
        def getAbsolutePath(self):
            return str(path)

    class _Result:
        def getFile(self):
            return _File()

    monkeypatch.setattr(plugin, "_get_field_value",
                        lambda obj, name: _File()
                        if name == "cameraFile" else None)
    monkeypatch.setattr(plugin, "_stop_pause_probe", lambda wait=False: None)
    monkeypatch.setattr(plugin, "_start_live_preview", lambda view: None)
    fm._CamShowHook(plugin).after_hooked_method(_HookParam(this=object()))
    assert plugin._is_own_round_path(str(path)) is True

    plugin._clear_own_paths()
    fm._OwnPathHook(plugin, "output").before_hooked_method(
        _HookParam(args=[1, _File()]))
    assert plugin._is_own_round_path(str(path)) is True

    plugin._clear_own_paths()
    fm._OwnPathHook(plugin, "complete").before_hooked_method(
        _HookParam(args=[_Result()]))
    assert plugin._is_own_round_path(str(path)) is True


def test_ownership_registry_is_reset_for_a_new_recording(plugin, tmp_path,
                                                         monkeypatch):
    old = tmp_path / "old.mp4"
    new_file = tmp_path / "new.mp4"
    old.write_bytes(b"0" * 10)
    plugin._remember_own_path(str(old))

    fm._SessionStartHook(plugin).before_hooked_method(_HookParam())
    assert plugin._is_own_round_path(str(old)) is False

    plugin._remember_own_path(str(old))
    plugin._mask_mode = True
    plugin._own_view = object()
    plugin._recording = False
    monkeypatch.setattr(plugin, "_start_tracking_poller", lambda: None)
    monkeypatch.setattr(plugin, "_effective_front", lambda: True)
    monkeypatch.setattr(plugin, "_camera_allowed", lambda front: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_mark_recording_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_remember_mask_timeline", lambda: None)
    monkeypatch.setattr(plugin, "_start_fruit_ninja_timeline", lambda: None)
    monkeypatch.setattr(plugin, "_configure_tracking", lambda: None)
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_remember_view_files",
                        lambda view: plugin._remember_own_path(str(new_file)))

    plugin._on_encoder_surface(object())
    assert plugin._is_own_round_path(str(old)) is False
    assert plugin._is_own_round_path(str(new_file)) is True

    # Camera2 calls _on_encoder_surface(None); files reported by
    # onOutputStarted must survive that call.
    plugin._recording = False
    plugin._remember_own_path(str(old))
    plugin._on_encoder_surface(None)
    assert plugin._is_own_round_path(str(old)) is True


def test_parts_gate_is_clipped_to_chunk_boundaries(plugin):
    plugin._recording_t0 = 100.0
    plugin._blocked_since = None
    plugin._camera_windows = [(9.0, 11.0)]

    assert plugin._part_gate_spec(0.0, 10.0, 15.0) == "8.820-10.000"
    assert plugin._part_gate_spec(10.0, 5.0, 15.0) == "0.000-1.180"


def test_part_layout_falls_back_to_59s_segments(plugin, tmp_path, monkeypatch):
    folder = tmp_path / "ur_parts"
    folder.mkdir()
    part = folder / "ur_7_part_003.mp4"
    part.write_bytes(b"0" * 2000)
    monkeypatch.setattr(plugin, "_mp4_duration",
                        lambda target: 5.0 if str(target).endswith(part.name) else 0.0)
    offset, total = plugin._part_layout(str(part))
    assert offset == 118.0                       # (3 - 1) * 59
    assert total == 177.0                        # offset + fallback segment


def test_resend_passthrough_is_bound_to_its_thread(plugin, monkeypatch):
    calls = []

    class _Method:
        def getParameterTypes(self):
            return []

        def setAccessible(self, flag):
            pass

        def invoke(self, obj, *args):
            # Emulate the hook being called synchronously by Java on the same
            # thread while the resend is running.
            calls.append(plugin._is_own_resend())

    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    plugin._passthrough = False
    plugin._passthrough_tid = None
    plugin._resend(_Method(), [])
    assert calls == [True]
    assert plugin._passthrough is False
    assert plugin._passthrough_tid is None

    # Another thread (fix.plugin's ur-splitter calling the next chunk) must
    # not be mistaken for our own resend.
    plugin._passthrough = True
    plugin._passthrough_tid = -1
    assert plugin._is_own_resend() is False
    plugin._passthrough = False


def test_ordinary_menu_entry_resets_mask_state_and_starts_no_preview(
        plugin, monkeypatch):
    started = []
    stopped = []

    def fake_open(view, front):
        # openCamera() synchronously calls InstantCameraView.showCamera().
        fm._CamShowHook(plugin).before_hooked_method(
            _HookParam(args=[False], this=view))
        return True

    monkeypatch.setattr(plugin, "_invoke_open_camera", fake_open)
    monkeypatch.setattr(plugin, "_stop_live_preview",
                        lambda: stopped.append(True))
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)

    # A stale mask state from the previous circle must not leak into the
    # ordinary entry.
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._mask_force_cam = True
    assert plugin._open_camera_from_menu("view", False, False) is True
    assert plugin._mask_pending is None
    assert plugin._mask_force_cam is None
    assert plugin._mask_mode is False
    assert plugin._recording_mask_mode is False

    fm._CamShowHook(plugin).after_hooked_method(_HookParam(this="view"))
    assert started == []
    assert stopped == [True]


def test_ordinary_menu_entry_drops_unconsumed_pending_choice(plugin,
                                                              monkeypatch):
    monkeypatch.setattr(plugin, "_invoke_open_camera",
                        lambda view, front: True)
    plugin._mask_mode = True
    assert plugin._open_camera_from_menu("view", False, False) is True
    assert plugin._mask_pending is None
    assert plugin._mask_force_cam is None
    fm._SessionStartHook(plugin).before_hooked_method(_HookParam())
    assert plugin._mask_mode is False


def test_mask_menu_entry_keeps_mask_mode_through_show_and_session_start(
        plugin, monkeypatch):
    started = []
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)
    monkeypatch.setattr(plugin, "_stop_pause_probe", lambda wait=False: None)
    monkeypatch.setattr(plugin, "_stop_live_preview", lambda: None)

    plugin._mask_pending = True
    plugin._mask_force_cam = True
    view = object()
    fm._CamShowHook(plugin).before_hooked_method(
        _HookParam(args=[False], this=view))
    assert plugin._mask_mode is True
    assert plugin._recording_mask_mode is True
    assert plugin._mask_force_cam is True
    # Camera2 showCamera() calls session.start() right after our before hook;
    # that start must keep the choice already resolved by showCamera.
    fm._SessionStartHook(plugin).before_hooked_method(_HookParam())
    assert plugin._mask_mode is True
    assert plugin._recording_mask_mode is True
    assert plugin._mask_force_cam is True
    assert plugin._mask_open_resolved is False
    fm._CamShowHook(plugin).after_hooked_method(_HookParam(this=view))
    assert started == [view]


def test_direct_session_start_without_menu_is_ordinary_even_after_mask(
        plugin):
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._mask_force_cam = True
    plugin._mask_pending = None
    fm._SessionStartHook(plugin).before_hooked_method(_HookParam())
    assert plugin._mask_mode is False
    assert plugin._recording_mask_mode is False
    assert plugin._mask_force_cam is None
    fm._SessionStartHook(plugin).after_hooked_method(
        _HookParam(result=True, this=object()))
    assert getattr(plugin, "_c2_new_start", False) is False


def test_ordinary_mode_hooks_and_timelines_do_nothing(plugin, monkeypatch):
    def fail(label):
        def _fn(*args, **kwargs):
            raise AssertionError(label)
        return _fn

    plugin._mask_mode = False
    plugin._recording_mask_mode = False
    plugin._track_test = False
    for name in ("_remember_mask_timeline", "_start_fruit_ninja_timeline",
                 "_configure_tracking", "_start_tracking_poller",
                 "_start_fruit_ninja_timeline", "_finish_mask_timeline",
                 "_finish_fruit_ninja_timeline", "_fix_snapshot",
                 "_on_video_player", "_set_preview_camera",
                 "_mark_recording_pause", "_begin_camera2_recording"):
        monkeypatch.setattr(plugin, name, fail(name))

    class _Param:
        args = (720, 720)

    plugin._on_encoder_surface(_Param())
    assert plugin._recording is False
    assert plugin._recording_mask_mode is False
    plugin._on_encoder_destroy()
    fm._VideoPlayerHook(plugin).before_hooked_method(object())
    fm._LegacyToggleHook(plugin).before_hooked_method(object())
    assert plugin._rec_paused is False
    assert getattr(plugin, "_legacy_resuming", False) is False
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[4], this=object()))
    fm._CamHook(plugin).before_hooked_method(
        _HookParam(args=[3], this=object()))
    fm._CamStopHook(plugin).before_hooked_method(object())
    fm._SessionPauseHook(plugin, False).after_hooked_method(
        _HookParam(result=True))
    fm._SessionPauseHook(plugin, True).before_hooked_method(_HookParam())
    fm._SessionPauseHook(plugin, True).after_hooked_method(_HookParam())
    fm._SessionRecordingStartedHook(plugin).after_hooked_method(
        _HookParam(this=object()))
    fm._SessionLifecycleHook(plugin).after_hooked_method(
        _HookParam(result=True))
    plugin._start_live_preview(object())
    plugin._start_pause_probe()
    assert plugin._recording is False


def test_ordinary_mode_does_not_register_or_process_round_files(
        plugin, tmp_path, monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    part = tmp_path / "ur_1_part_001.mp4"
    part.write_bytes(b"0" * 2000)
    plugin._mask_mode = False
    plugin._recording_mask_mode = False

    class _File:
        def getAbsolutePath(self):
            return str(path)

    monkeypatch.setattr(plugin, "_get_field_value", lambda obj, name: _File())
    fm._OwnPathHook(plugin, "output").before_hooked_method(
        _HookParam(args=[1, _File()]))
    assert plugin._is_own_round_path(str(path)) is False

    processed = []
    resent = []
    plugin._busy = False
    plugin._passthrough = False

    def fail_find_args(args):
        raise AssertionError("ordinary mode must not inspect send args")

    monkeypatch.setattr(plugin, "_find_args", fail_find_args)
    monkeypatch.setattr(plugin, "_process_video",
                        lambda *a, **kw: processed.append(True))
    monkeypatch.setattr(plugin, "_resend",
                        lambda method, saved: resent.append(saved))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    # Even a path remembered by hand and a split-part filename are skipped:
    # ordinary recording snapshot disables post-processing entirely.
    plugin._remember_own_path(str(path))
    info = _Info()
    param = _Param([info, str(path)])
    plugin._on_prepare_video(param)
    assert param.result == "not-called"
    assert processed == [] and resent == []
    assert info.notReadyYet is True
    assert path.read_bytes() == b"0" * 2000

    part_info = _Info()
    part_param = _Param([part_info, str(part)])
    plugin._on_prepare_video(part_param)
    assert part_param.result == "not-called"
    assert processed == [] and resent == []


def test_track_poller_skips_ordinary_mode(plugin, monkeypatch):
    class _Stop:
        def __init__(self):
            self.waited = False

        def is_set(self):
            return self.waited

        def wait(self, timeout):
            self.waited = True
            return True

    def fail(label):
        def _fn(*args, **kwargs):
            raise AssertionError(label)
        return _fn

    plugin._entry = object()
    plugin._mask_mode = False
    plugin._recording_mask_mode = False
    plugin._track_test = False
    plugin._recording = True
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    monkeypatch.setattr(plugin, "_track_call", fail("track_call"))
    monkeypatch.setattr(plugin, "_update_track_hud", fail("hud"))
    monkeypatch.setattr(plugin, "_scenario_engine", fail("engine"))

    plugin._track_poll_loop()
    assert plugin._track_poll_stop.waited is True


def test_smooth_switch_starts_generation_reset_for_mask_preview_only(plugin, monkeypatch):
    calls = []
    monkeypatch.setattr(
        plugin, "_preview_call",
        lambda attr, name, value: calls.append((attr, name, value)))

    # Ordinary camera mode has no live mask preview: leave it untouched.
    plugin._preview_active = False
    plugin._on_camera_switch_begin(object())
    assert calls == []

    plugin._preview_active = True

    class _Cls:
        def getName(self):
            return "org.telegram.ui.Components.InstantCameraView2"

    class _View:
        def getClass(self):
            return _Cls()

    plugin._on_camera_switch_begin(_View())
    assert calls == [("_preview_switch", "beginCameraSwitch", True)]
    assert plugin.get_setting("smooth_switch", True) is True


def test_smooth_switch_setting_can_be_disabled(plugin, monkeypatch):
    calls = []
    plugin._preview_active = True
    plugin.set_setting("smooth_switch", False)
    monkeypatch.setattr(plugin, "_preview_call",
                        lambda *args: calls.append(args))
    plugin._on_camera_switch_begin(object())
    assert calls == []


def test_camera_switch_hook_begins_switch_before_host_flip(plugin, monkeypatch):
    calls = []
    plugin._preview_active = True
    plugin._front = True
    monkeypatch.setattr(
        plugin, "_preview_call",
        lambda attr, name, value: calls.append((attr, name, value)))

    class _Method:
        def getName(self):
            return "switchCameraX"

    class _Param:
        method = _Method()
        thisObject = object()

    hook = fm._CamSwitchHook(plugin)
    hook.before_hooked_method(_Param())
    assert calls == [("_preview_switch", "beginCameraSwitch", False)]
    assert hook.switched_from is True


def test_setfrontface_state_only_does_not_hide_or_switch(plugin, monkeypatch):
    plugin._preview_active = True
    plugin._mask_mode = True
    plugin._recording = True
    plugin._front = True
    calls = []
    switched = []
    monkeypatch.setattr(plugin, "_preview_call",
                        lambda attr, name, value: calls.append((attr, name, value)))
    monkeypatch.setattr(plugin, "_on_camera_switch",
                        lambda *args: switched.append(args))

    class _Method:
        def getName(self):
            return "setFrontface"

    class _Param:
        method = _Method()
        thisObject = object()
        args = [False]

    hook = fm._CamSwitchHook(plugin)
    hook.before_hooked_method(_Param())
    hook.after_hooked_method(_Param())

    assert calls == []
    assert switched == []
    assert plugin._front is True


def test_camera_switch_hook_skips_rejected_camera2_switch(plugin, monkeypatch):
    plugin._preview_active = True
    plugin._front = True
    calls = []
    switched = []
    monkeypatch.setattr(plugin, "_preview_call",
                        lambda attr, name, value: calls.append((attr, name, value)))
    monkeypatch.setattr(plugin, "_on_camera_switch",
                        lambda *args: switched.append(args))

    class _Cls:
        def getName(self):
            return "org.telegram.ui.Components.InstantCameraView2"

    class _State:
        def __init__(self, can_control):
            self.can_control = can_control

        def canControlCamera(self):
            return self.can_control

    class _View:
        def getClass(self):
            return _Cls()

    class _Method:
        def getName(self):
            return "switchCamera"

    class _Param:
        method = _Method()

        def __init__(self, view):
            self.thisObject = view

    rejected = []
    for session, can_control, flipping in (
            (None, True, False),
            (object(), False, False),
            (object(), True, True)):
        view = _View()
        view.session = session
        view.stateInfo = _State(can_control)
        view.capabilities = object()
        view.cameraFlipInProgress = flipping
        rejected.append(view)
    for view in rejected:
        hook = fm._CamSwitchHook(plugin)
        param = _Param(view)
        hook.before_hooked_method(param)
        hook.after_hooked_method(param)
    assert calls == []
    assert switched == []

    good = _View()
    good.session = object()
    good.stateInfo = _State(True)
    good.capabilities = object()
    good.cameraFlipInProgress = False
    hook = fm._CamSwitchHook(plugin)
    param = _Param(good)
    hook.before_hooked_method(param)
    assert calls == [("_preview_switch", "beginCameraSwitch", True)]
    hook.after_hooked_method(param)
    assert switched == [(good, None, True)]


def test_camera_switch_hook_skips_legacy_noop_and_nested_delegate(
        plugin, monkeypatch):
    plugin._preview_active = True
    plugin._front = True
    calls = []
    switched = []
    monkeypatch.setattr(plugin, "_preview_call",
                        lambda attr, name, value: calls.append((attr, name, value)))
    monkeypatch.setattr(plugin, "_on_camera_switch",
                        lambda *args: switched.append(args))

    class _Cls:
        def getName(self):
            return "org.telegram.ui.Components.InstantCameraView"

    class _View:
        def getClass(self):
            return _Cls()

    class _Method:
        def __init__(self, name):
            self.name = name

        def getName(self):
            return self.name

    class _Param:
        def __init__(self, view, name):
            self.thisObject = view
            self.method = _Method(name)

    # extera legacy switchCamera() returns when cameraThread is null.
    no_thread = _View()
    no_thread.cameraThread = None
    hook = fm._CamSwitchHook(plugin)
    param = _Param(no_thread, "switchCamera")
    hook.before_hooked_method(param)
    hook.after_hooked_method(param)
    assert calls == []
    assert switched == []

    # exteraless switchCameraX() returns when useCameraX is false.
    not_x = _View()
    not_x.useCameraX = False
    not_x.cameraThread = object()
    hook = fm._CamSwitchHook(plugin)
    param = _Param(not_x, "switchCameraX")
    hook.before_hooked_method(param)
    hook.after_hooked_method(param)
    assert calls == []
    assert switched == []

    # exteraless switchCamera() delegates to switchCameraX(): only the inner
    # hook bumps the generation and updates once.
    delegated = _View()
    delegated.useCameraX = True
    delegated.cameraThread = object()
    outer = fm._CamSwitchHook(plugin)
    inner = fm._CamSwitchHook(plugin)
    outer_param = _Param(delegated, "switchCamera")
    inner_param = _Param(delegated, "switchCameraX")
    outer.before_hooked_method(outer_param)
    inner.before_hooked_method(inner_param)
    inner.after_hooked_method(inner_param)
    outer.after_hooked_method(outer_param)
    assert calls == [("_preview_switch", "beginCameraSwitch", False)]
    assert switched == [(delegated, None, True)]


def test_switch_restarts_dead_preview_before_recording_on_active_view(
        plugin, monkeypatch):
    view = object()
    plugin._mask_mode = True
    plugin._recording = False
    plugin._front = True
    plugin._preview_active = True
    plugin._preview_view = view
    started = []

    def fail_timeline(allowed):
        raise AssertionError("pre-recording switch must not touch the timeline")

    monkeypatch.setattr(plugin, "_remember_camera", lambda target: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    monkeypatch.setattr(plugin, "_mark_recording_camera", fail_timeline)
    monkeypatch.setattr(plugin, "_start_live_preview", started.append)

    plugin._on_camera_switch(view)
    assert started == [view]
    assert plugin._recording is False

    # Paused playback and a switched-to different view must not revive here.
    started.clear()
    plugin._preview_view = object()
    plugin._on_camera_switch(view)
    assert started == []
    plugin._preview_view = view
    plugin._rec_paused = True
    plugin._on_camera_switch(view)
    assert started == []


def test_camera_switch_away_keeps_mask_mode_but_drops_force_override(
        plugin, monkeypatch):
    plugin._mask_mode = True
    plugin._mask_force_cam = True
    plugin._recording = True
    plugin._front = True
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: False)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_mark_recording_camera", lambda allowed: None)
    plugin._on_camera_switch(object(), front=False)
    assert plugin._mask_mode is True
    assert plugin._mask_force_cam is None


def test_camera_switch_hook_records_trim_time_before_host_flip(plugin, monkeypatch):
    plugin._mask_mode = True
    plugin._recording = True
    plugin._recording_t0 = 100.0
    plugin._recording_paused_at = None
    plugin._recording_paused_total = 0.0
    plugin._camera_switches = []
    plugin._front = True
    plugin._preview_active = False
    plugin._preview_view = None
    plugin.set_setting("use_front", True)
    plugin.set_setting("use_back", True)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: None)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: None)
    monkeypatch.setattr(plugin, "_mark_recording_camera", lambda allowed: None)
    elapsed = [2.25]
    monkeypatch.setattr(plugin, "_recording_elapsed", lambda: elapsed[0])

    class _Method:
        def getName(self):
            return "switchCamera"

    class _Param:
        method = _Method()
        thisObject = object()

    hook = fm._CamSwitchHook(plugin)
    hook.before_hooked_method(_Param())
    assert plugin._camera_switches == [2.25]

    # A nested/duplicate before hook at the same instant is ignored.
    fm._CamSwitchHook(plugin).before_hooked_method(_Param())
    assert plugin._camera_switches == [2.25]

    # The host method may return after a long reopen; after_hooked_method must
    # not add a delayed second cut.
    elapsed[0] = 4.5
    hook.after_hooked_method(_Param())
    assert plugin._camera_switches == [2.25]

    # A later real switch still records its own time.
    fm._CamSwitchHook(plugin).before_hooked_method(_Param())
    assert plugin._camera_switches == [2.25, 4.5]

    plugin._recording = False
    plugin._remember_camera_switch()
    assert plugin._camera_switches == [2.25, 4.5]


def test_switch_trim_spec_scales_and_slices_parts(plugin):
    plugin._camera_switches = [2.0, 8.0]
    plugin._mask_timeline_total = 10.0
    plugin.set_setting("switch_cut", "1.5")
    assert plugin._switch_cut_ms() == 1500
    assert plugin._recording_trim_spec(20.0) == "1500;4.000;16.000"
    assert plugin._part_trim_spec(0.0, 10.0, 20.0) == "1500;4.000"
    assert plugin._part_trim_spec(10.0, 10.0, 20.0) == "1500;6.000"

    plugin.set_setting("switch_cut", "0")
    assert plugin._recording_trim_spec(20.0) == ""
    plugin.set_setting("switch_cut", "1,25")
    assert plugin._switch_cut_ms() == 1250
    plugin.set_setting("switch_cut", "100")
    assert plugin._switch_cut_ms() == 10000
    plugin.set_setting("switch_cut", "oops")
    assert plugin._switch_cut_ms() == 1500

    plugin._camera_switches = []
    plugin.set_setting("switch_cut", "1.5")
    assert plugin._recording_trim_spec(20.0) == ""


def test_set_switch_trim_reuses_the_cached_method(plugin):
    calls = []

    class _Method:
        def invoke(self, obj, spec):
            calls.append((obj, spec))

    plugin._switch_trim_configure = _Method()
    plugin._set_switch_trim("1500;4.000")
    plugin._set_switch_trim(None)
    assert calls == [(None, "1500;4.000"), (None, "")]


def test_process_video_sets_and_clears_switch_trim(plugin, monkeypatch):
    calls = []

    def call(name, *args):
        calls.append((name,) + args)
        return ""

    monkeypatch.setattr(plugin, "_cfg", lambda video=False: "mask=dog")
    monkeypatch.setattr(plugin, "_mp4_duration", lambda path: 5.0)
    monkeypatch.setattr(plugin, "_ensure_entry", lambda: None)
    monkeypatch.setattr(plugin, "_tracker_counters", lambda: None)
    monkeypatch.setattr(plugin, "_call", call)
    monkeypatch.setattr(plugin, "_call0",
                        lambda name: "" if name == "lastInfo" else "0")
    monkeypatch.setattr(plugin, "_set_switch_trim",
                        lambda spec: calls.append(("trim", spec)))
    monkeypatch.setattr(plugin, "_set_video_gate", lambda spec: None)
    monkeypatch.setattr(plugin, "_set_mask_timeline", lambda spec: None)
    monkeypatch.setattr(plugin, "_set_fruit_ninja_overlay", lambda spec: None)
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    err = plugin._process_video("in.mp4", "out.mp4",
                                switch_trim="1500;2.000")
    assert err == ""
    assert ("trim", "1500;2.000") in calls
    assert ("trim", "") in calls
    assert ("processVideo", "in.mp4", "out.mp4", "mask=dog") in calls


def test_prepare_video_passes_switch_trim_to_postprocessing(plugin, tmp_path,
                                                            monkeypatch):
    path = tmp_path / "round.mp4"
    path.write_bytes(b"0" * 2000)
    param = _Param([_Info(), str(path)])
    plugin._remember_own_path(str(path))
    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False
    plugin._recording_t0 = 100.0
    plugin._camera_windows = []
    plugin._camera_switches = [2.0]
    plugin._blocked_since = None
    plugin._camera_blocked = False
    plugin._allowed_recorded = True
    plugin._entry = None
    plugin._mask_timeline = []
    plugin._mask_timeline_total = 5.0

    calls = {}

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_resend", lambda method, saved: None)
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)

    def process(src, dst, progress_cb=None, gate="", mask_timeline="", **kw):
        calls.update(kw)
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_process_video", process)
    plugin._on_prepare_video(param)

    assert calls["switch_trim"] == "1500;2.000"
    assert param.result is None


def test_part_switch_trim_uses_part_offset_in_send_job(plugin, tmp_path,
                                                       monkeypatch):
    folder = tmp_path / "ur_parts"
    folder.mkdir()
    p1 = folder / "ur_7_part_001.mp4"
    p2 = folder / "ur_7_part_002.mp4"
    p1.write_bytes(b"0" * 2000)
    p2.write_bytes(b"0" * 2000)
    durs = {p1.name: 10.0, p2.name: 5.0}

    plugin._mask_mode = True
    plugin._recording_mask_mode = True
    plugin._allowed_recorded = True
    plugin._camera_blocked = False
    plugin._camera_windows = []
    plugin._blocked_since = None
    plugin._recording_t0 = 100.0
    plugin._camera_switches = [12.0]
    plugin._mask_timeline = []
    plugin._mask_timeline_total = 15.0
    plugin._entry = None
    plugin._busy = False
    plugin._passthrough = False
    plugin._recording = False

    calls = {}

    def process(src, dst, progress_cb=None, gate="", mask_timeline="", **kw):
        calls["src"] = fm.os.path.basename(str(src))
        calls["trim"] = kw.get("switch_trim", "")
        open(dst, "wb").write(b"1" * 2000)
        return ""

    monkeypatch.setattr(plugin, "_find_args", lambda args: (0, 1))
    monkeypatch.setattr(plugin, "_mp4_duration",
                        lambda target: durs.get(fm.os.path.basename(str(target)), 0.0))
    monkeypatch.setattr(plugin, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(plugin, "_process_video", process)
    monkeypatch.setattr(plugin, "_resend", lambda method, saved: None)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: None)
    monkeypatch.setattr(plugin, "_info", lambda msg: None)
    monkeypatch.setattr(plugin, "_error", lambda msg: None)
    monkeypatch.setattr(plugin, "_bg", lambda fn: fn())

    plugin._on_prepare_video(_Param([_Info(), str(p2)]))
    assert calls == {"src": p2.name, "trim": "1500;2.000"}
