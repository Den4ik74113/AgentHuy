"""Standalone switch_cut plugin: ownership, timing, trim specs and resend."""
import os
import threading
import types
from pathlib import Path

import facemask as fm
import switch_cut as sc


class _Method:
    def __init__(self, name):
        self._name = name

    def getName(self):
        return self._name


class _Param:
    def __init__(self, args=(), this=None, method=None, result=True):
        self.args = list(args)
        self.thisObject = this
        self.method = method or _Method("prepareSendingVideo")
        self._result = result
        self._result_set = False
        self.result = "not-called"

    def getResult(self):
        return self._result

    def setResult(self, value):
        self._result = value
        self._result_set = True
        self.result = value


class _VideoEditedInfo:
    roundVideo = True

    def __init__(self):
        self.estimatedSize = 0
        self.notReadyYet = True
        self.originalPath = None


def _record(p, clock, elapsed, switches=(), paths=()):
    p._start_session()
    for path in paths:
        p._remember_own_path(path)
    p._camera_switches = list(switches)
    clock[0] += float(elapsed)
    p._finish_session()
    assert p._last_snapshot == (float(elapsed), list(switches))


def test_settings_and_switch_cut_ms(sc_plugin):
    p = sc_plugin
    items = {getattr(it, "key", None): it for it in p.create_settings()}
    assert items["enabled"].default is True
    item = items["switch_cut"]
    assert item.default == "0.26"
    assert "смены камеры" in item.text
    assert "зависание" in item.subtext and "0" in item.subtext

    assert p._switch_cut_ms() == 260
    p.set_setting("switch_cut", "1,25")
    assert p._switch_cut_ms() == 1250
    p.set_setting("switch_cut", "100")
    assert p._switch_cut_ms() == 10000
    p.set_setting("switch_cut", "oops")
    assert p._switch_cut_ms() == 260
    p.set_setting("switch_cut", "nan")
    assert p._switch_cut_ms() == 260
    p.set_setting("switch_cut", "-2")
    assert p._switch_cut_ms() == 0
    p.set_setting("switch_cut", "0")
    assert p._switch_cut_ms() == 0


def test_trim_spec_scales_and_slices_parts(sc_plugin):
    p = sc_plugin
    p.set_setting("switch_cut", "1.5")
    snap = (10.0, [2.0, 8.0])
    assert p._recording_trim_spec(20.0, snap) == "1500;4.000;16.000"
    assert p._recording_trim_spec(5.0, snap) == "1500;1.000;4.000"
    assert p._part_trim_spec(0.0, 10.0, 20.0, snap) == "1500;4.000"
    assert p._part_trim_spec(10.0, 10.0, 20.0, snap) == "1500;6.000"
    assert p._part_trim_spec(5.0, 2.0, 10.0, snap) == ""

    assert p._recording_trim_spec(20.0, None) == ""
    assert p._recording_trim_spec(0.0, snap) == ""
    assert p._recording_trim_spec(20.0, (10.0, [])) == ""
    assert p._camera_switch_spec([]) == ""

    p.set_setting("switch_cut", "0")
    assert p._recording_trim_spec(20.0, snap) == ""
    p.set_setting("switch_cut", "1,25")
    assert p._switch_cut_ms() == 1250
    p.set_setting("switch_cut", "100")
    assert p._switch_cut_ms() == 10000
    p.set_setting("switch_cut", "oops")
    assert p._switch_cut_ms() == 260

    p.set_setting("switch_cut", "1.5")
    # Switch at the very end of the file is ignored.
    assert p._recording_trim_spec(10.0, (10.0, [9.99])) == ""


def test_ownership_rules_and_masked_paths(sc_plugin, tmp_path):
    p = sc_plugin
    foo = str(tmp_path / "foo.mp4")
    p._remember_own_path(foo)
    assert p._is_own_round_path(foo)
    assert p._is_own_round_path(foo[:-4] + ".facemask.mp4")
    assert p._is_own_round_path(Path(foo))
    assert not p._is_own_round_path(foo[:-4] + ".switchcut.mp4")
    assert not p._is_own_round_path(foo[:-4] + ".facemask.switchcut.mp4")
    assert not p._is_own_round_path(foo[:-4] + ".switchcut_orig.mp4")
    assert not p._is_own_round_path(str(tmp_path / "other.mp4"))

    part = str(tmp_path / "ur_123_part_001.mp4")
    masked_part = str(tmp_path / "ur_123_part_001.facemask.mp4")
    assert p._is_own_round_path(part)
    assert p._is_own_round_path(masked_part)
    assert not p._is_own_round_path(
        str(tmp_path / "ur_123_part_001.switchcut.mp4"))
    assert not p._is_own_round_path(
        str(tmp_path / "ur_123_part_001.switchcut_orig.mp4"))
    assert p._part_info(part) == ("123", 1)
    assert p._part_info(masked_part) == ("123", 1)
    assert p._part_info(foo) is None


def test_finished_snapshots_are_path_bound_and_not_polluted(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    a = str(tmp_path / "a.mp4")
    b = str(tmp_path / "b.mp4")
    c = str(tmp_path / "c.mp4")
    p._remember_own_path(a)
    _record(p, clock, 5.0, [2.0], [a])
    assert p._snapshot_for_path(a) == (5.0, [2.0])
    masked_a = a[:-4] + ".facemask.mp4"
    assert p._snapshot_for_path(masked_a) == (5.0, [2.0])

    # A path remembered after finish belongs to the finished session and must
    # not be rebound to the next recording when it ends later.
    p._remember_own_path(b)
    _record(p, clock, 10.0, [7.0], [c])
    assert p._last_snapshot == (10.0, [7.0])
    assert p._snapshot_for_path(c) == (10.0, [7.0])
    assert p._snapshot_for_path(a) == (5.0, [2.0])
    assert p._snapshot_for_path(masked_a) == (5.0, [2.0])
    assert p._snapshot_for_path(b) == (5.0, [2.0])
    assert p._session_candidate_paths == set()


def test_camera_switch_hook_records_time_before_host_returns(
        sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    p._start_session()
    clock[0] = 102.25
    param = _Param(method=_Method("switchCamera"))
    hook = sc._CamSwitchHook(p)
    hook.before_hooked_method(param)
    assert p._camera_switches == [2.25]

    sc._CamSwitchHook(p).before_hooked_method(param)
    assert p._camera_switches == [2.25]

    clock[0] = 104.5
    hook.after_hooked_method(param)
    assert p._camera_switches == [2.25]

    sc._CamSwitchHook(p).before_hooked_method(param)
    assert p._camera_switches == [2.25, 4.5]

    p._recording = False
    clock[0] = 110.0
    p._record_switch()
    assert p._camera_switches == [2.25, 4.5]


def test_camera_switch_will_act_checks_host_conditions(sc_plugin):
    p = sc_plugin
    view = types.SimpleNamespace(useCameraX=True)
    assert p._camera_switch_will_act(view, "switchCamera") is False
    assert p._camera_switch_will_act(view, "switchCameraX") is True
    view = types.SimpleNamespace(useCameraX=False)
    assert p._camera_switch_will_act(view, "switchCamera") is True
    assert p._camera_switch_will_act(view, "switchCameraX") is False
    view = types.SimpleNamespace(useCameraX=False, cameraThread=None)
    assert p._camera_switch_will_act(view, "switchCamera") is False


def test_own_path_hooks_remember_output_and_player_files(sc_plugin, tmp_path):
    p = sc_plugin
    out = tmp_path / "out.mp4"
    player = tmp_path / "player.mp4"
    complete = tmp_path / "complete.mp4"
    file_cls = types.SimpleNamespace

    out_f = types.SimpleNamespace(getAbsolutePath=lambda: str(out))
    sc._OwnPathHook(p, "output").before_hooked_method(
        _Param(args=["arg0", out_f]))
    assert p._is_own_round_path(str(out))

    complete_f = types.SimpleNamespace(getAbsolutePath=lambda: str(complete))
    result = types.SimpleNamespace(getFile=lambda: complete_f)
    sc._OwnPathHook(p, "complete").before_hooked_method(_Param(args=[result]))
    assert p._is_own_round_path(str(complete))

    player_f = types.SimpleNamespace(getAbsolutePath=lambda: str(player))
    sc._VideoPlayerHook(p).before_hooked_method(_Param(args=[player_f]))
    assert p._is_own_round_path(str(player))


def test_legacy_view_files_remembered_after_show_camera_and_on_send(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    monkeypatch.setattr(p, "_get_field_value",
                        lambda obj, name: getattr(obj, name, None))
    early = tmp_path / "early.mp4"
    late = tmp_path / "late.mp4"
    file_of = lambda path: types.SimpleNamespace(
        getAbsolutePath=lambda: str(path))

    # showCamera создаёт cameraFile внутри метода: before его не видит,
    # after должен запомнить.
    hook = sc._CamShowHook(p)
    hook.before_hooked_method(_Param(this=types.SimpleNamespace()))
    hook.after_hooked_method(
        _Param(this=types.SimpleNamespace(cameraFile=file_of(early))))
    assert p._is_own_round_path(str(early))

    # send(1) завершает legacy-запись: файл должен запомниться до finish.
    p._start_session()
    clock[0] = 105.0
    p._camera_switches = [1.5]
    sc._CamHook(p).before_hooked_method(
        _Param(args=[1], this=types.SimpleNamespace(cameraFile=file_of(late))))
    assert p._is_own_round_path(str(late))
    assert p._snapshot_for_path(str(late)) == (5.0, [1.5])
    assert p._recording is False


def test_legacy_pause_resume_and_cancel(sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    p._start_session()
    clock[0] = 102.0
    p._record_switch()

    view = object()
    toggle = sc._LegacyToggleHook(p)
    toggle.before_hooked_method(_Param(this=view))
    assert p._recording is True
    assert p._rec_paused is True
    assert p._recording_paused_at == 102.0

    sc._EncoderDestroyHook(p).after_hooked_method(_Param())
    assert p._recording is True

    clock[0] = 110.0
    toggle.before_hooked_method(_Param(this=view))
    assert p._legacy_resuming is True
    sc._CamStopHook(p).before_hooked_method(_Param(this=view))
    assert p._recording is True
    assert p._rec_paused is True
    # before showCamera must not clear the pause; after does.
    sc._CamShowHook(p).before_hooked_method(_Param(this=view))
    assert p._rec_paused is True
    sc._CamShowHook(p).after_hooked_method(_Param(this=view))
    assert p._rec_paused is False
    assert p._legacy_resuming is False
    assert p._recording_paused_total == 8.0
    assert p._recording_paused_at is None
    toggle.after_hooked_method(_Param())
    assert p._legacy_resuming is False

    clock[0] = 111.0
    assert p._recording_elapsed() == 3.0
    p._record_switch()
    assert p._camera_switches == [2.0, 3.0]

    clock[0] = 115.0
    toggle.before_hooked_method(_Param(this=view))
    assert p._rec_paused is True
    sc._CamStopHook(p).before_hooked_method(_Param(this=view))
    assert p._recording is False
    assert p._snapshot_for_path("whatever") == (7.0, [2.0, 3.0])


def test_camera2_start_pause_resume_finish_and_stale_callback(
        sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    sc._SessionStartHook(p).after_hooked_method(_Param(result=True))
    assert p._c2_new_start is True
    started = sc._SessionStartedHook(p)
    started.before_hooked_method(_Param())
    started.after_hooked_method(_Param())
    assert p._recording is True
    assert p._recording_t0 == 100.0

    clock[0] = 102.5
    p._record_switch()
    sc._SessionPauseHook(p).after_hooked_method(_Param(result=True))
    assert p._rec_paused is True
    assert p._recording_paused_at == 102.5

    clock[0] = 107.5
    resumed = sc._SessionStartedHook(p)
    resumed.before_hooked_method(_Param())
    resumed.after_hooked_method(_Param())
    assert p._rec_paused is False
    assert p._recording_paused_total == 5.0
    assert p._recording_elapsed() == 2.5

    clock[0] = 109.0
    p._record_switch()
    assert p._camera_switches == [2.5, 4.0]

    # Refused finish (transition rejected) must keep the session alive.
    sc._SessionLifecycleHook(p).after_hooked_method(_Param(result=False))
    assert p._recording is True

    sc._SessionLifecycleHook(p).after_hooked_method(_Param(result=True))
    assert p._recording is False
    assert p._last_snapshot == (4.0, [2.5, 4.0])
    assert p._c2_finished is True

    # A stale handleRecordingStarted after finish must not restart the session.
    stale = sc._SessionStartedHook(p)
    stale.before_hooked_method(_Param())
    stale.after_hooked_method(_Param())
    assert p._recording is False


def test_camera2_pause_before_started_and_nested_pause(sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    sc._SessionStartHook(p).after_hooked_method(_Param(result=True))
    sc._SessionPauseHook(p).after_hooked_method(_Param(result=True))
    assert p._c2_pause_pending is True
    assert p._recording is False
    started = sc._SessionStartedHook(p)
    started.before_hooked_method(_Param())
    started.after_hooked_method(_Param())
    assert p._recording is True
    assert p._rec_paused is True
    assert p._recording_paused_at == 100.0


def test_camera2_nested_pause_inside_recording_started(
        sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    sc._SessionStartHook(p).after_hooked_method(_Param(result=True))
    started = sc._SessionStartedHook(p)
    started.before_hooked_method(_Param())
    p._c2_pause_seq = 1  # pauseRecording() ran synchronously in the body
    started.after_hooked_method(_Param())
    assert p._recording is True
    assert p._rec_paused is True
    assert p._recording_paused_at is not None


def test_camera2_refused_start_and_release_do_not_arm_or_finish(sc_plugin):
    p = sc_plugin
    sc._SessionStartHook(p).after_hooked_method(_Param(result=False))
    assert p._c2_new_start is False
    sc._SessionLifecycleHook(p).after_hooked_method(_Param(result=False))
    assert p._c2_finished is False
    sc._SessionLifecycleHook(p).after_hooked_method(_Param(result=True))
    assert p._c2_finished is True
    assert p._recording is False
    assert p._last_snapshot is None


def test_encoder_surface_starts_once_and_encoder_destroy_pause(
        sc_plugin, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    sc._EncoderSurfaceHook(p).after_hooked_method(_Param())
    assert p._recording is True
    assert p._recording_t0 == 100.0
    clock[0] = 102.0
    p._record_switch()

    sc._EncoderSurfaceHook(p).after_hooked_method(_Param())
    assert p._camera_switches == [2.0]
    assert p._recording_t0 == 100.0

    p._rec_paused = True
    p._recording_paused_at = 102.0
    sc._EncoderDestroyHook(p).after_hooked_method(_Param())
    assert p._recording is True

    p._rec_paused = False
    p._recording_paused_at = None
    clock[0] = 105.0
    sc._EncoderDestroyHook(p).after_hooked_method(_Param())
    assert p._recording is False
    assert p._last_snapshot == (5.0, [2.0])


def test_prepare_video_trims_own_round_and_resends_output(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    p.set_setting("switch_cut", "0.26")
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    src = tmp_path / "round.mp4"
    src.write_bytes(b"0" * 2000)
    _record(p, clock, 5.0, [2.0], [str(src)])

    info = _VideoEditedInfo()
    param = _Param(args=[info, str(src)])
    resends = []
    trims = []

    def trim(a, b, spec):
        trims.append((a, b, spec))
        Path(b).write_bytes(b"1" * 2000)
        return ""

    monkeypatch.setattr(p, "_trim_video", trim)
    monkeypatch.setattr(p, "_resend",
                        lambda method, saved: resends.append((method, list(saved))))
    monkeypatch.setattr(p, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(p, "_mp4_duration", lambda target: 10.0)
    monkeypatch.setattr(p, "_bg", lambda fn: fn())

    p._on_prepare_video(param)
    dst = str(src)[:-4] + ".switchcut.mp4"
    assert param.result is None
    assert trims == [(str(src), dst, "260;4.000")]
    assert len(resends) == 1
    assert resends[0][1][1] == dst
    assert src.read_bytes() == b"0" * 2000
    assert Path(dst).read_bytes() == b"1" * 2000
    assert info.notReadyYet is False
    assert info.originalPath == dst
    assert info.estimatedSize == 2000
    assert not p._is_own_round_path(dst)


def test_prepare_video_trims_facemask_output_and_skips_own_resend(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    src = tmp_path / "round.mp4"
    src.write_bytes(b"0" * 2000)
    _record(p, clock, 5.0, [2.0], [str(src)])
    masked = str(src)[:-4] + ".facemask.mp4"
    Path(masked).write_bytes(b"0" * 2000)

    info = _VideoEditedInfo()
    param = _Param(args=[info, masked])
    trims = []
    resends = []

    def trim(a, b, spec):
        trims.append((a, b, spec))
        Path(b).write_bytes(b"1" * 2000)
        return ""

    monkeypatch.setattr(p, "_trim_video", trim)
    monkeypatch.setattr(p, "_resend",
                        lambda method, saved: resends.append(list(saved)))
    monkeypatch.setattr(p, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(p, "_mp4_duration", lambda target: 10.0)
    monkeypatch.setattr(p, "_bg", lambda fn: fn())

    p._on_prepare_video(param)
    dst = masked[:-4] + ".switchcut.mp4"
    assert trims == [(masked, dst, "260;4.000")]
    assert resends and resends[0][1] == dst
    assert not p._is_own_round_path(dst)

    # switch_cut's own passthrough suppresses reprocessing on the same thread.
    calls = []
    param2 = _Param(args=[_VideoEditedInfo(), dst])
    p._passthrough = True
    p._passthrough_tid = threading.get_ident()
    p._on_prepare_video(param2)
    assert param2.result == "not-called"
    assert calls == []
    p._passthrough = False
    p._passthrough_tid = None


def test_prepare_video_skips_foreign_disabled_and_without_switches(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    own = tmp_path / "own.mp4"
    own.write_bytes(b"0" * 2000)
    other = tmp_path / "other.mp4"
    other.write_bytes(b"0" * 2000)
    _record(p, clock, 5.0, [], [str(own)])
    ran = []
    monkeypatch.setattr(p, "_bg", lambda fn: ran.append(fn))

    param = _Param(args=[_VideoEditedInfo(), str(own)])
    p._on_prepare_video(param)
    assert param.result == "not-called"
    assert ran == []

    _record(p, clock, 5.0, [2.0], [str(own)])
    param_foreign = _Param(args=[_VideoEditedInfo(), str(other)])
    p._on_prepare_video(param_foreign)
    assert param_foreign.result == "not-called"
    assert ran == []

    p.set_setting("enabled", False)
    param_disabled = _Param(args=[_VideoEditedInfo(), str(own)])
    p._on_prepare_video(param_disabled)
    assert param_disabled.result == "not-called"
    assert ran == []

    p.set_setting("enabled", True)
    p.set_setting("switch_cut", "0")
    param_zero = _Param(args=[_VideoEditedInfo(), str(own)])
    p._on_prepare_video(param_zero)
    assert param_zero.result == "not-called"
    assert ran == []


def test_prepare_video_part_uses_offset_and_writes_switchcut_name(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    folder = tmp_path / "ur_parts"
    folder.mkdir()
    p1 = folder / "ur_7_part_001.mp4"
    p2 = folder / "ur_7_part_002.mp4"
    p1.write_bytes(b"0" * 2000)
    p2.write_bytes(b"0" * 2000)
    durs = {p1.name: 10.0, p2.name: 5.0}
    _record(p, clock, 15.0, [12.0])

    info = _VideoEditedInfo()
    param = _Param(args=[info, str(p2)])
    trims = []
    resends = []

    def trim(a, b, spec):
        trims.append((a, b, spec))
        Path(b).write_bytes(b"1" * 2000)
        return ""

    monkeypatch.setattr(p, "_trim_video", trim)
    monkeypatch.setattr(p, "_resend",
                        lambda method, saved: resends.append(list(saved)))
    monkeypatch.setattr(p, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(p, "_mp4_duration",
                        lambda target: durs.get(os.path.basename(str(target)), 0.0))
    monkeypatch.setattr(p, "_bg", lambda fn: fn())

    p._on_prepare_video(param)
    dst = str(p2)[:-4] + ".switchcut.mp4"
    assert trims == [(str(p2), dst, "260;2.000")]
    assert resends and resends[0][1] == dst


def test_fallback_error_copies_bare_part_and_resends_it(sc_plugin, tmp_path,
                                                         monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    folder = tmp_path / "parts"
    folder.mkdir()
    part = folder / "ur_7_part_001.mp4"
    part.write_bytes(b"0" * 2000)
    _record(p, clock, 5.0, [2.0])
    info = _VideoEditedInfo()
    saved = [info, str(part)]
    job = {"path": str(part), "path_i": 1, "info": info,
           "method": _Method("prepareSendingVideo"), "saved": saved}
    resends = []
    errors = []
    monkeypatch.setattr(p, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(p, "_mp4_duration", lambda target: 5.0)
    monkeypatch.setattr(p, "_part_layout", lambda target: (0.0, 5.0))
    monkeypatch.setattr(p, "_trim_video", lambda a, b, spec: "boom")
    monkeypatch.setattr(p, "_resend",
                        lambda method, saved: resends.append(list(saved)))
    monkeypatch.setattr(p, "_error", lambda msg: errors.append(msg))

    p._process_send_job(job)
    fb = folder / "ur_7_part_001.switchcut_orig.mp4"
    assert fb.exists()
    assert fb.read_bytes() == part.read_bytes()
    assert resends and resends[0][1] == str(fb)
    assert info.originalPath == str(fb)
    assert info.notReadyYet is False
    assert info.estimatedSize == 2000
    assert errors and "boom" in errors[0]
    assert not p._is_own_round_path(str(fb))


def test_fallback_saved_masked_part_is_resent_as_is(sc_plugin, tmp_path):
    p = sc_plugin
    part = tmp_path / "ur_7_part_001.facemask.mp4"
    part.write_bytes(b"x")
    info = _VideoEditedInfo()
    saved = [info, str(part)]
    job = {"path": str(part), "path_i": 1}
    out = p._fallback_saved(job, saved, info)
    assert out is saved
    assert info.originalPath is None
    assert not (tmp_path / "ur_7_part_001.facemask.switchcut_orig.mp4").exists()


def test_noop_send_job_resends_original_without_trim(sc_plugin, tmp_path,
                                                     monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    src = tmp_path / "round.mp4"
    src.write_bytes(b"0" * 2000)
    _record(p, clock, 5.0, [], [str(src)])
    info = _VideoEditedInfo()
    job = {"path": str(src), "path_i": 1, "info": info,
           "method": _Method("prepareSendingVideo"),
           "saved": [info, str(src)]}
    trims = []
    resends = []
    monkeypatch.setattr(p, "_wait_ready", lambda target, timeout=30.0: True)
    monkeypatch.setattr(p, "_mp4_duration", lambda target: 10.0)
    monkeypatch.setattr(p, "_trim_video",
                        lambda a, b, spec: trims.append((a, b, spec)))
    monkeypatch.setattr(p, "_resend",
                        lambda method, saved: resends.append(list(saved)))
    p._process_send_job(job)
    assert trims == []
    assert resends and resends[0][1] == str(src)
    assert info.notReadyYet is False
    assert info.estimatedSize == 2000


def test_queue_deduplicates_paths_and_passthrough_is_thread_bound(sc_plugin):
    p = sc_plugin
    assert p._enqueue_send_job({"path": "a.mp4"}) is True
    assert p._enqueue_send_job({"path": "a.mp4"}) is None
    assert p._enqueue_send_job({"path": "b.mp4"}) is False
    p._send_jobs.clear()
    p._send_worker = False
    p._send_active_path = "c.mp4"
    assert p._enqueue_send_job({"path": "c.mp4"}) is None
    p._send_active_path = None

    p._passthrough = False
    assert p._is_own_resend() is False
    other = []

    def worker():
        other.append(threading.get_ident())

    t = threading.Thread(target=worker)
    t.start()
    t.join()
    p._passthrough = True
    p._passthrough_tid = threading.get_ident()
    assert p._is_own_resend() is True
    p._passthrough_tid = other[0]
    assert p._is_own_resend() is False
    p._passthrough_tid = None
    assert p._is_own_resend() is True


def test_trim_video_wraps_java_method(sc_plugin, monkeypatch):
    p = sc_plugin
    calls = []

    class _ResultMethod:
        def __init__(self, value):
            self.value = value

        def invoke(self, obj, *args):
            calls.append((obj, args))
            if isinstance(self.value, Exception):
                raise self.value
            return self.value

    monkeypatch.setattr(p, "_ensure_trim_method",
                        lambda: _ResultMethod(""))
    assert p._trim_video("a.mp4", "b.mp4", "260;2.000") == ""
    assert calls[-1] == (None, ("a.mp4", "b.mp4", "260;2.000"))
    assert p._trim_video("a", "b", "c") == ""

    p._ensure_trim_method = lambda: _ResultMethod(None)
    assert p._trim_video("a", "b", "c") == ""
    p._ensure_trim_method = lambda: _ResultMethod("None")
    assert p._trim_video("a", "b", "c") == ""
    p._ensure_trim_method = lambda: _ResultMethod("failed")
    assert p._trim_video("a", "b", "c") == "failed"
    p._ensure_trim_method = lambda: _ResultMethod(RuntimeError("boom"))
    err = p._trim_video("a", "b", "c")
    assert "boom" in err


def test_ensure_trim_method_scans_and_caches(sc_plugin):
    p = sc_plugin

    class _Noise:
        def getName(self):
            return "other"

        def getParameterTypes(self):
            return []

    class _Trim:
        def getName(self):
            return "trim"

        def getParameterTypes(self):
            return [None, None, None]

    trim = _Trim()

    class _Entry:
        def getDeclaredMethods(self):
            return [_Noise(), trim]

    p._entry = _Entry()
    assert p._ensure_trim_method() is trim
    assert p._ensure_trim_method() is trim

    p._entry = types.SimpleNamespace(getDeclaredMethods=lambda: [])
    p._trim_method = None
    try:
        p._ensure_trim_method()
    except RuntimeError as exc:
        assert "TrimPipeline.trim not found" in str(exc)
    else:
        raise AssertionError("expected RuntimeError")


def test_load_entry_writes_dex_and_reuses_loader(sc_plugin, tmp_path,
                                                  monkeypatch):
    p = sc_plugin
    cache_dir = tmp_path / "cache"
    cache_dir.mkdir()
    store = {}

    class _Props:
        def get(self, key):
            return store.get(key)

        def put(self, key, value):
            store[key] = value

    props = _Props()
    created = []
    entry = object()
    chmods = []
    app_loader = object()

    class _File:
        def __init__(self, path):
            self._path = str(path)

        def getAbsolutePath(self):
            return self._path

    class _Ctx:
        def getCodeCacheDir(self):
            return _File(str(cache_dir))

        def getClassLoader(self):
            return app_loader

    class _System:
        def getProperties(self):
            return props

    class _Boot:
        pass

    class _SysLoader:
        def getParent(self):
            return _Boot()

    class _ClassLoader:
        @staticmethod
        def getSystemClassLoader():
            return _SysLoader()

    class _DelegateLoader:
        def __init__(self, dex_path, lib, parent):
            created.append((str(dex_path), lib, parent))
            self._dex_path = str(dex_path)

        def loadClass(self, name):
            assert name == "wq.switchcut.TrimPipeline"
            return entry

    class _DexLoader:
        def __init__(self, dex_path, optimized, lib, parent):
            created.append((str(dex_path), lib, parent))

        def loadClass(self, name):
            assert name == "wq.switchcut.TrimPipeline"
            return entry

    def fake_jclass(name):
        if name == "org.telegram.messenger.ApplicationLoader":
            return types.SimpleNamespace(applicationContext=_Ctx())
        if name == "java.lang.System":
            return _System()
        if name == "android.os.Build":
            return types.SimpleNamespace(
                VERSION=types.SimpleNamespace(SDK_INT=27))
        if name == "java.lang.ClassLoader":
            return _ClassLoader()
        if name == "dalvik.system.DelegateLastClassLoader":
            return _DelegateLoader
        if name == "dalvik.system.DexClassLoader":
            return _DexLoader
        raise AssertionError(name)

    monkeypatch.setattr(sc, "jclass", fake_jclass)
    monkeypatch.setattr(sc.os, "chmod",
                        lambda path, mode: chmods.append(mode))
    assert p._load_entry() is entry
    assert len(created) == 1
    dex_path = created[0][0]
    assert created[0][1] is None
    assert created[0][2] is app_loader
    assert os.path.exists(dex_path)
    assert os.path.basename(dex_path).startswith("switch_cut_")
    assert dex_path.endswith(".dex")
    assert Path(dex_path).read_bytes() == sc._blob("dex", sc.DEX_B64)[0]
    assert 0o400 in chmods
    assert store
    assert p._load_entry() is entry
    assert len(created) == 1


def test_load_entry_falls_back_to_dex_loader_below_api_27(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    cache_dir = tmp_path / "cache"
    cache_dir.mkdir()
    store = {}
    created = []
    entry = object()
    boot = object()

    class _Props:
        def get(self, key):
            return store.get(key)

        def put(self, key, value):
            store[key] = value

    class _File:
        def __init__(self, path):
            self._path = str(path)

        def getAbsolutePath(self):
            return self._path

    class _Ctx:
        def getCodeCacheDir(self):
            return _File(str(cache_dir))

        def getClassLoader(self):
            raise AssertionError("legacy loader must not use app classloader")

    class _System:
        def getProperties(self):
            return _Props()

    class _ClassLoader:
        @staticmethod
        def getSystemClassLoader():
            return types.SimpleNamespace(getParent=lambda: boot)

    class _DexLoader:
        def __init__(self, dex_path, optimized, lib, parent):
            created.append((str(dex_path), str(optimized), lib, parent))

        def loadClass(self, name):
            assert name == "wq.switchcut.TrimPipeline"
            return entry

    def fake_jclass(name):
        if name == "org.telegram.messenger.ApplicationLoader":
            return types.SimpleNamespace(applicationContext=_Ctx())
        if name == "java.lang.System":
            return _System()
        if name == "android.os.Build":
            return types.SimpleNamespace(
                VERSION=types.SimpleNamespace(SDK_INT=26))
        if name == "java.lang.ClassLoader":
            return _ClassLoader()
        if name == "dalvik.system.DexClassLoader":
            return _DexLoader
        raise AssertionError(name)

    monkeypatch.setattr(sc, "jclass", fake_jclass)
    monkeypatch.setattr(sc.os, "chmod", lambda path, mode: None)
    assert p._load_entry() is entry
    assert len(created) == 1
    assert created[0][1] == str(cache_dir)
    assert created[0][2] is None
    assert created[0][3] is boot


def test_new_session_start_clears_stale_state_and_prevents_snapshot_race(
        sc_plugin, tmp_path, monkeypatch):
    p = sc_plugin
    clock = [100.0]
    monkeypatch.setattr(sc.time, "monotonic", lambda: clock[0])
    a = str(tmp_path / "a.mp4")
    b = str(tmp_path / "b.mp4")
    stale = str(tmp_path / "stale.mp4")
    p._remember_own_path(a)
    _record(p, clock, 5.0, [2.0], [a])
    assert p._snapshot_for_path(a) == (5.0, [2.0])

    # New camera open: ownership/candidates are dropped, while the finished
    # snapshot stays available for split parts prepared from that recording.
    p._session_candidate_paths.add(p._abs_key(stale))
    sc._SessionStartHook(p).before_hooked_method(_Param())
    assert not p._is_own_round_path(a)
    assert p._session_candidate_paths == set()
    assert p._just_finished is False
    assert p._snapshot_for_path(stale) == (5.0, [2.0])

    # onOutputStarted for the next circle can arrive before
    # handleRecordingStarted: it must not inherit the previous snapshot.
    p._remember_own_path(b)
    assert p._abs_key(b) in p._session_candidate_paths
    assert p._abs_key(b) not in p._path_snapshots
    assert p._is_own_round_path(b)

    _record(p, clock, 10.0, [7.0], [b])
    assert p._last_snapshot == (10.0, [7.0])
    assert p._snapshot_for_path(b) == (10.0, [7.0])
    assert p._snapshot_for_path(a) == (5.0, [2.0])
    assert p._abs_key(b) in p._path_snapshots


def test_prepare_hooks_use_expected_priorities(sc_plugin, monkeypatch):
    sc_calls = []

    class _M:
        def getName(self):
            return "prepareSendingVideo"

    class _Cls:
        def getDeclaredMethods(self):
            return [_M()]

    class _Class:
        @staticmethod
        def forName(name):
            return _Cls()

    p = sc_plugin
    monkeypatch.setattr(sc, "jclass", lambda name: _Class)
    monkeypatch.setattr(p, "hook_method",
                        lambda m, hook, **kw: sc_calls.append((hook, kw)))
    p._hook_prepare()
    assert len(sc_calls) == 1
    assert sc_calls[0][1] == {}

    fm_calls = []
    fm_plugin = fm.FaceMaskPlugin()
    monkeypatch.setattr(fm, "jclass", lambda name: _Class)
    monkeypatch.setattr(fm_plugin, "_log", lambda msg: None)
    fm_plugin._hooked = []
    monkeypatch.setattr(fm_plugin, "hook_method",
                        lambda m, hook, **kw: fm_calls.append((hook, kw)))
    fm_plugin._hook_video_send()
    assert len(fm_calls) == 1
    assert fm_calls[0][1] == {"priority": 100}


class _FakeFilesDir:
    def __init__(self, path):
        self._path = str(path)

    def getAbsolutePath(self):
        return self._path


class _FakeCtx:
    def __init__(self, files_dir):
        self._files_dir = str(files_dir)

    def getFilesDir(self):
        return _FakeFilesDir(self._files_dir)


def test_file_log_and_settings_tail(monkeypatch, tmp_path):
    p = sc.SwitchCutPlugin()
    p._init_state()
    ctx = _FakeCtx(tmp_path)
    monkeypatch.setattr(p, "_ctx", lambda: ctx)
    with sc._LOG_LOCK:
        sc._LOG.clear()
    p._log("first line")
    p._log("second line")
    log_file = tmp_path / "switch_cut" / "log.txt"
    assert log_file.exists()
    text = log_file.read_text(encoding="utf-8")
    assert "first line" in text and "second line" in text
    assert "second line" in p._log_tail(1)

    rows = p.create_settings()
    assert any(getattr(r, "text", None) == "Файл лога"
               and str(log_file) in str(getattr(r, "subtext", "")) for r in rows)
    assert any(getattr(r, "text", None) == "Последние строки"
               and "second line" in str(getattr(r, "subtext", "")) for r in rows)

    p._clear_log()
    assert log_file.read_text(encoding="utf-8") == ""
    assert "лог пуст" in p._log_tail()
    with sc._LOG_LOCK:
        sc._LOG.clear()


def test_hook_session_registers_resume_and_logs_failures(sc_plugin, monkeypatch):
    p = sc_plugin
    logs = []
    monkeypatch.setattr(p, "_log", logs.append)

    class _M:
        def __init__(self, name, argc=0):
            self._name = name
            self._argc = argc

        def getName(self):
            return self._name

        def getParameterTypes(self):
            return [None] * self._argc

    class _Cls:
        def getDeclaredMethods(self):
            return [_M("start"), _M("pauseRecording"), _M("resumeRecording"),
                    _M("handleRecordingStarted"), _M("finish", 1),
                    _M("cancel"), _M("release"), _M("other")]

    class _Class:
        @staticmethod
        def forName(name):
            return _Cls()

    registered = []

    def fake_hook(method, hook, **kw):
        registered.append((method.getName(), type(hook).__name__))
        return object()

    monkeypatch.setattr(sc, "jclass", lambda name: _Class)
    monkeypatch.setattr(p, "hook_method", fake_hook)
    p._hook_session()
    assert [n for n, _ in registered] == [
        "start", "pauseRecording", "resumeRecording",
        "handleRecordingStarted", "finish", "cancel", "release"]
    assert "хуков Camera2: 7" in logs[-1]

    monkeypatch.setattr(p, "hook_method", lambda method, hook, **kw: None)
    p._hook_session()
    assert any("hook_method=None" in line for line in logs)
    assert logs[-1] == "хуков Camera2: 0"


def test_hook_all_isolates_failures(sc_plugin, monkeypatch):
    p = sc_plugin
    logs = []
    calls = []
    monkeypatch.setattr(p, "_log", logs.append)
    monkeypatch.setattr(p, "_hook_prepare",
                        lambda: (_ for _ in ()).throw(RuntimeError("boom")))
    monkeypatch.setattr(p, "_hook_camera", lambda: calls.append("camera"))
    monkeypatch.setattr(p, "_hook_encoder", lambda: calls.append("encoder"))
    monkeypatch.setattr(p, "_hook_session", lambda: calls.append("session"))
    monkeypatch.setattr(p, "_hook_own_paths", lambda: calls.append("own"))
    p._hook_all()
    assert calls == ["camera", "encoder", "session", "own"]
    assert any("хуки (prepareSendingVideo)" in line and "boom" in line
               for line in logs)
