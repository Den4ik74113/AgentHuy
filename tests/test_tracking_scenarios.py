"""Эмоции, жесты и сценарии: чистый Python, без камеры и Android."""
import json

import facemask as fm


def test_parse_track_snapshot_roundtrip():
    data = fm.parse_track_snapshot(
        "face=smileL:750,smileR:500,blinkR:0|g=Victory|gs=0.93|gr=1|ge="
        "|gt=None|gts=0.41|gh=1")
    assert data["face"]["smileL"] == 0.75
    assert data["face"]["smileR"] == 0.5
    assert data["face"]["blinkR"] == 0.0
    assert data["gesture"] == "Victory"
    assert data["gesture_id"] == "victory"
    assert data["gesture_score"] == 0.93
    assert data["gesture_ready"] is True
    assert data["gesture_error"] == ""
    # Raw MediaPipe diagnostics: the HUD can explain a missing gesture and a
    # visible hand still produces tracking dots.
    assert data["gesture_raw"] == "None"
    assert data["gesture_raw_id"] == "none"
    assert data["gesture_raw_score"] == 0.41
    assert data["hand"] is True


def test_tracking_hud_explains_missing_gesture():
    plugin = fm.FaceMaskPlugin()
    plugin._track_test = True
    plugin._settings = {"track_gestures": True}
    calls = []
    plugin._track_call = lambda name, *args: calls.append((name, args))
    plugin._update_track_hud({
        "face": {},
        "gesture_ready": True,
        "gesture_id": "",
        "gesture_raw": "None",
        "gesture_raw_id": "none",
        "gesture_raw_score": 0.4,
        "hand": True,
    })
    assert calls, "HUD text was not pushed"
    text = calls[-1][1][0]
    assert "рука" in text and "—" in text


def test_parse_track_snapshot_tolerates_garbage():
    data = fm.parse_track_snapshot("garbage|face=|g=|gs=oops|gr=0|ge=model missing")
    assert data["face"] == {}
    assert data["gesture"] == ""
    assert data["gesture_id"] == ""
    assert data["gesture_score"] == 0.0
    assert data["gesture_ready"] is False
    assert data["gesture_error"] == "model missing"
    # Values outside 0..1 are clamped instead of breaking the rule engine.
    data = fm.parse_track_snapshot("face=smileL:5000,smileR:-20|gs=2.5")
    assert data["face"]["smileL"] == 1.0
    assert data["face"]["smileR"] == 0.0
    assert data["gesture_score"] == 1.0
    assert fm.parse_track_snapshot(None)["face"] == {}


def test_normalize_gesture_aliases():
    assert fm.normalize_gesture(None) == ""
    assert fm.normalize_gesture("Open_Palm") == "palm"
    assert fm.normalize_gesture("Thumb_Down") == "thumb_down"
    assert fm.normalize_gesture("ILoveYou") == "iloveyou"
    assert fm.normalize_gesture("peace") == "victory"
    assert fm.normalize_gesture("Pointing_Up") == "point"
    assert fm.normalize_gesture("Something_New") == "something_new"
    # Geometric gestures published by GestureTracker.classifyHand().
    assert fm.normalize_gesture("Middle_Finger") == "middle_finger"
    assert fm.normalize_gesture("fuck") == "middle_finger"
    assert fm.normalize_gesture("rock_on") == "rock"
    assert fm.normalize_gesture("hang_loose") == "shaka"
    assert fm.normalize_gesture("ok_sign") == "ok"
    assert fm.normalize_gesture("finger_gun") == "pistol"
    assert fm.normalize_gesture("three_fingers") == "three"
    for name in ("middle_finger", "rock", "shaka", "ok", "pistol", "three"):
        assert name in fm.GESTURE_LABELS


def test_emotion_scores_are_monotonic_and_bounded():
    smile = fm.emotion_scores({"smileL": 1.0, "smileR": 1.0})
    assert smile["smile"] == 1.0
    assert smile["frown"] == 0.0
    wink = fm.emotion_scores({"blinkL": 1.0, "blinkR": 0.0})
    assert wink["wink"] == 1.0
    assert wink["blink"] == 0.0
    surprise = fm.emotion_scores({"jawOpen": 1.0, "eyeWideL": 1.0, "eyeWideR": 1.0})
    assert surprise["surprise"] == 1.0
    # The extended blendshape set feeds the new emotions.
    assert fm.emotion_scores({"tongueOut": 1.0})["tongue"] == 1.0
    assert fm.emotion_scores({"cheekPuff": 1.0})["cheek"] == 1.0
    assert fm.emotion_scores({"pucker": 1.0, "mouthFunnel": 1.0})["pout"] == 1.0
    assert fm.emotion_scores({"jawLeft": 1.0})["jaw_side"] == 1.0
    squint = fm.emotion_scores({"eyeSquintL": 1.0, "eyeSquintR": 1.0,
                                "cheekL": 1.0, "cheekR": 1.0})
    assert squint["squint"] == 1.0
    for name in ("pout", "disgust", "sad", "tongue", "cheek", "squint",
                 "smirk", "jaw_side", "grimace"):
        assert name in fm.EMOTION_LABELS
        assert name in fm.emotion_scores({})
    for value in fm.emotion_scores({"smileL": 7.0, "jawOpen": -3.0}).values():
        assert 0.0 <= value <= 1.0


def test_scenario_requires_hold_and_fires_once():
    engine = fm.ScenarioEngine([{
        "name": "улыбка",
        "on": "emotion:smile", "min": 0.5, "hold": 0.2, "cooldown": 1.0,
        "actions": [{"type": "effect", "value": "flash"}],
    }])
    face = {"smileL": 1.0, "smileR": 1.0}
    assert engine.update(0.0, face) == []
    assert engine.update(0.19, face) == []
    fired = engine.update(0.20, face)
    assert len(fired) == 1
    # Still smiling: no second activation without dropping below the threshold.
    assert engine.update(1.0, face) == []
    engine.update(1.1, {})
    assert engine.update(1.30, face) == []
    assert len(engine.update(1.50, face)) == 1


def test_scenario_gesture_matches_only_that_gesture():
    engine = fm.ScenarioEngine([{
        "name": "victory", "on": "gesture:Victory", "min": 0.6, "hold": 0.0,
        "cooldown": 1.0, "actions": [{"type": "mask", "value": "next"}],
    }])
    assert engine.update(0.0, {}, "Open_Palm", 0.9) == []
    fired = engine.update(0.1, {}, "Victory", 0.9)
    assert len(fired) == 1
    assert fired[0][1] == [{"type": "mask", "value": "next"}]
    # Low confidence is below "min".
    engine.reset()
    assert engine.update(0.2, {}, "Victory", 0.3) == []


def test_scenario_repeat_and_cooldown():
    engine = fm.ScenarioEngine([{
        "on": "emotion:smile", "min": 0.5, "hold": 0.0, "cooldown": 0.5,
        "repeat": True, "actions": [{"type": "sound", "value": "toggle"}],
    }])
    face = {"smileL": 1.0, "smileR": 1.0}
    assert len(engine.update(0.0, face)) == 1
    assert engine.update(0.2, face) == []
    assert len(engine.update(0.5, face)) == 1


def test_invalid_json_does_not_break_the_plugin():
    engine = fm.ScenarioEngine.from_json("{not json")
    assert engine.rules == []
    assert "JSON" in engine.error
    engine = fm.ScenarioEngine.from_json('{"rules": "nope"}')
    assert engine.rules == []
    assert engine.error


def test_rule_normalization_drops_bad_actions_and_clamps_values():
    engine = fm.ScenarioEngine([{
        "on": "gesture:Thumb_Up", "min": 5, "hold": -3, "cooldown": 1000,
        "actions": [{"type": "bogus", "value": "x"},
                    {"action": "effect", "action_value": "flash"}],
    }, {"on": "", "actions": [{"type": "mask"}]},
       "not a rule"])
    assert len(engine.rules) == 1
    rule = engine.rules[0]
    assert rule["target"] == "thumb_up"
    assert rule["min"] == 1.0
    assert rule["hold"] == 0.0
    assert rule["cooldown"] == 60.0
    assert rule["actions"] == [{"type": "effect", "value": "flash"}]


def test_default_scenarios_are_valid_and_fire_on_synthetic_signals():
    text = fm.default_scenarios_json()
    rules = json.loads(text)
    assert len(rules) >= 5
    engine = fm.ScenarioEngine.from_json(text)
    assert engine.error == ""
    assert len(engine.rules) == len(rules)
    report = fm.scenario_self_test(text)
    assert "Ошибка" not in report
    assert "НЕ сработал" not in report
    assert "неизвестная эмоция" not in report


def test_describe_action_is_human_readable():
    assert fm.describe_action({"type": "mask", "value": "next"}) == "следующая маска"
    assert fm.describe_action({"type": "effect", "value": "flash"}) == "вспышка"
    assert "звук" in fm.describe_action({"type": "sound", "value": "off"})
    assert "пауза" in fm.describe_action({"type": "record", "value": "togglePause"})
    assert "Fruit Ninja" in fm.describe_action(
        {"type": "game", "value": "fruit_ninja:on"})
    assert "выкл" in fm.describe_action({"type": "game", "value": "off"})


def test_game_action_is_normalized_and_default_rule_toggles_ninja():
    assert fm._parse_game_action("fruit_ninja:toggle") == ("fruit_ninja", "toggle")
    assert fm._parse_game_action("on") == ("fruit_ninja", "on")
    assert fm._parse_game_action("fruit_ninja:off") == ("fruit_ninja", "off")
    assert fm._parse_game_action("") == ("fruit_ninja", "toggle")
    rules = json.loads(fm.default_scenarios_json())
    game_rules = [r for r in rules
                  if any(a.get("type") == "game" for a in r.get("actions", []))]
    assert any(r["on"] == "gesture:rock"
               and r["actions"][0]["value"] == "fruit_ninja:toggle"
               for r in game_rules)
    engine = fm.ScenarioEngine([
        {"name": "game", "on": "gesture:rock", "min": 0.5, "hold": 0.0,
         "actions": [{"type": "game", "game": "fruit_ninja", "value": "on"}]},
        {"name": "sound", "on": "gesture:palm", "min": 0.5, "hold": 0.0,
         "actions": [{"type": "sound", "value": "off"}]},
    ])
    assert engine.rules[0]["actions"] == [
        {"type": "game", "value": "fruit_ninja:on"}]
    # Only game actions are evaluated in the live preview, so recording
    # actions cannot fire from the settings preview.
    fired = engine.update(0.0, {}, "rock", 0.9, only_types=("game",))
    assert fired and fired[0][0]["name"] == "game"
    assert fired[0][1] == [{"type": "game", "value": "fruit_ninja:on"}]
    assert engine.update(0.1, {}, "palm", 0.9, only_types=("game",)) == []
    # The full engine still sees the sound rule while recording.
    fired = engine.update(0.2, {}, "palm", 0.9)
    assert fired and fired[0][0]["name"] == "sound"


def test_scenario_game_toggles_override_and_poller(plugin, monkeypatch):
    previews = []
    poller = []
    monkeypatch.setattr(plugin, "_set_preview_fruit_ninja",
                        lambda enabled: previews.append(bool(enabled)))
    monkeypatch.setattr(plugin, "_start_tracking_poller",
                        lambda: poller.append("start"))
    monkeypatch.setattr(plugin, "_stop_tracking_poller",
                        lambda: poller.append("stop"))
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: False)
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    plugin._scenario_game_on = None
    monkeypatch.setitem(plugin._settings, "fruit_ninja", False)

    assert plugin._fruit_ninja_wanted() is False
    plugin._scenario_game("fruit_ninja:toggle")
    assert plugin._scenario_game_on is True
    assert plugin._fruit_ninja_wanted() is True
    assert previews[-1] is True
    assert poller == ["start"]

    # While gestures are tracked the sampler must stay alive after disabling.
    monkeypatch.setitem(plugin._settings, "track_gestures", True)
    plugin._scenario_game("fruit_ninja:off")
    assert plugin._scenario_game_on is False
    assert plugin._fruit_ninja_wanted() is False
    assert previews[-1] is False
    assert poller == ["start"]

    plugin._scenario_game("on")
    assert plugin._fruit_ninja_wanted() is True
    plugin._scenario_game("toggle")
    assert plugin._fruit_ninja_wanted() is False


def test_game_gesture_runs_during_recording_without_gesture_toggle(
        plugin, monkeypatch):
    assert plugin._gestures_enabled() is False
    assert plugin._tracking_active() is False

    plugin._recording = True
    assert plugin._gestures_enabled() is True
    assert plugin._tracking_active() is True

    calls = {}

    def fake_call(name, *args):
        calls[name] = args
        return None

    monkeypatch.setattr(plugin, "_tracking_class", lambda: object())
    monkeypatch.setattr(plugin, "_gesture_model_info",
                        lambda: ("/m/gesture.task", 200000))
    monkeypatch.setattr(plugin, "_stop_pause_probe",
                        lambda wait=False: None)
    monkeypatch.setattr(plugin, "_track_call", fake_call)

    plugin._configure_tracking()
    assert calls["configure"][1].value is True

    plugin._recording = False
    plugin._configure_tracking()
    assert calls["configure"][1].value is False

    # The setting alone keeps gestures for the game in the live preview.
    plugin.set_setting("fruit_ninja", True)
    assert plugin._gestures_enabled() is True
    plugin.set_setting("fruit_ninja", False)

    # Without an enabled game rule there is no reason to run gestures.
    plugin.set_setting("scenarios_json", json.dumps([{
        "on": "emotion:smile", "hold": 0,
        "actions": [{"type": "mask", "value": "next"}],
    }]))
    plugin._scenario = None
    plugin._scenario_key = None
    plugin._recording = True
    assert plugin._gestures_enabled() is False


def test_recording_gestures_dispatch_all_actions_without_toggle(
        plugin, monkeypatch):
    dispatched = []

    class _Stop:
        def __init__(self):
            self.waited = False

        def is_set(self):
            return self.waited

        def wait(self, timeout):
            self.waited = True
            return True

    class _Engine:
        def __init__(self):
            self.calls = []

        def update(self, now, face, gesture, score, **kwargs):
            self.calls.append(kwargs)
            return [({"name": "mix", "kind": "gesture"}, [
                {"type": "game", "value": "fruit_ninja:on"},
                {"type": "record", "value": "togglePause"},
            ])]

    monkeypatch.setattr(plugin, "_track_call",
                        lambda name, *a: "g=Palm|gs=0.95|gr=1"
                        if name == "snapshot" else None)
    monkeypatch.setattr(plugin, "_update_track_hud", lambda data: None)
    monkeypatch.setattr(plugin, "_dispatch_actions",
                        lambda actions: dispatched.append(actions))
    monkeypatch.setattr(fm, "run_on_ui_thread",
                        lambda fn: (dispatched.append("ui"), fn()))
    plugin._entry = object()
    plugin._mask_mode = True
    plugin._track_test = False
    plugin.set_setting("track_gestures", False)

    engine = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine)
    plugin._recording = True
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert engine.calls[0] == {}
    assert [a for a in dispatched if isinstance(a, list)] == [[
        {"type": "game", "value": "fruit_ninja:on"},
        {"type": "record", "value": "togglePause"},
    ]]

    # The pause probe also dispatches every action of a gesture rule.
    dispatched.clear()
    engine2 = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine2)
    plugin._recording = False
    plugin._rec_paused = True
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert engine2.calls[0] == {}
    assert [a for a in dispatched if isinstance(a, list)] == [[
        {"type": "game", "value": "fruit_ninja:on"},
        {"type": "record", "value": "togglePause"},
    ]]

    # Outside recording the live preview still evaluates only game rules.
    dispatched.clear()
    engine3 = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine3)
    monkeypatch.setattr(plugin, "_live_preview_running", lambda: True)
    monkeypatch.setattr(plugin, "_fruit_ninja_wanted", lambda: True)
    plugin._recording = False
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert engine3.calls[0] == {"only_types": ("game",)}
    assert [a for a in dispatched if isinstance(a, list)] == [[
        {"type": "game", "value": "fruit_ninja:on"},
    ]]


def test_active_fruit_ninja_keeps_only_game_actions_during_recording_and_pause(
        plugin, monkeypatch):
    dispatched = []
    logs = []
    statuses = []

    class _Stop:
        def __init__(self):
            self.waited = False

        def is_set(self):
            return self.waited

        def wait(self, timeout):
            self.waited = True
            return True

    class _Engine:
        def __init__(self):
            self.calls = []

        def update(self, now, face, gesture, score, **kwargs):
            self.calls.append(kwargs)
            return [
                ({"name": "pause", "kind": "gesture"},
                 [{"type": "record", "value": "togglePause"}]),
                ({"name": "mix", "kind": "gesture"}, [
                    {"type": "game", "value": "fruit_ninja:toggle"},
                    {"type": "mask", "value": "next"},
                    {"type": "sound", "value": "toggle"},
                    {"type": "effect", "value": "flash"},
                ]),
            ]

    def fake_track_call(name, *args):
        if name == "snapshot":
            return "g=Palm|gs=0.95|gr=1"
        if name == "setStatus":
            statuses.append(args[0])
        return None

    monkeypatch.setattr(plugin, "_track_call", fake_track_call)
    monkeypatch.setattr(plugin, "_update_track_hud", lambda data: None)
    monkeypatch.setattr(plugin, "_dispatch_actions",
                        lambda actions: dispatched.append(actions))
    monkeypatch.setattr(fm, "run_on_ui_thread", lambda fn: fn())
    monkeypatch.setattr(plugin, "_log", lambda msg: logs.append(str(msg)))
    monkeypatch.setattr(plugin, "_stop_pause_probe", lambda wait=False: None)
    plugin._entry = object()
    plugin._mask_mode = True
    plugin._track_test = False
    plugin.set_setting("track_gestures", False)
    plugin.set_setting("fruit_ninja", True)

    engine = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine)
    plugin._recording = True
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()

    assert engine.calls == [{}]
    assert dispatched == [[{"type": "game", "value": "fruit_ninja:toggle"}]]
    assert len(statuses) == 1
    assert "Fruit Ninja" in statuses[0]
    assert not any("pause →" in s for s in statuses)
    assert sum(1 for line in logs if "сценарий:" in line) == 1
    assert not any("pause →" in line for line in logs)
    assert any("Fruit Ninja" in line for line in logs)

    # The same game-only filter applies while the circle is paused.
    dispatched.clear()
    logs.clear()
    statuses.clear()
    engine2 = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine2)
    plugin._recording = False
    plugin._rec_paused = True
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert engine2.calls == [{}]
    assert dispatched == [[{"type": "game", "value": "fruit_ninja:toggle"}]]
    assert len(statuses) == 1
    assert not any("pause →" in s for s in statuses)

    # With Fruit Ninja off every recorded gesture action is dispatched again.
    dispatched.clear()
    engine3 = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine3)
    plugin.set_setting("fruit_ninja", False)
    plugin._recording = True
    plugin._rec_paused = False
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert engine3.calls == [{}]
    assert dispatched == [
        [{"type": "record", "value": "togglePause"}],
        [
            {"type": "game", "value": "fruit_ninja:toggle"},
            {"type": "mask", "value": "next"},
            {"type": "sound", "value": "toggle"},
            {"type": "effect", "value": "flash"},
        ],
    ]

    # A rule left with no game actions is dropped silently while Fruit Ninja
    # is active: no status, no scenario log, no dispatch.
    class _PauseOnly:
        def update(self, now, face, gesture, score, **kwargs):
            return [({"name": "pause", "kind": "gesture"},
                     [{"type": "record", "value": "togglePause"}])]

    dispatched.clear()
    logs.clear()
    statuses.clear()
    plugin.set_setting("fruit_ninja", True)
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: _PauseOnly())
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert dispatched == []
    assert statuses == []
    assert not any("сценарий:" in line for line in logs)

    # Scenario test mode still runs every action.
    dispatched.clear()
    logs.clear()
    statuses.clear()
    plugin._track_test = True
    plugin._recording = False
    engine4 = _Engine()
    monkeypatch.setattr(plugin, "_scenario_engine", lambda: engine4)
    plugin._track_poll_stop = _Stop()
    plugin._track_poll_loop()
    assert dispatched == []
    assert len(statuses) == 2
    assert sum(1 for line in logs if "[тест] сценарий:" in line) == 2


def test_gesture_rules_enable_probe_and_tracking_without_toggle(
        plugin, monkeypatch):
    plugin.set_setting("scenarios_json", json.dumps([{
        "on": "gesture:palm", "min": 0.5, "hold": 0.0,
        "actions": [{"type": "record", "value": "togglePause"}],
    }]))
    plugin._scenario = None
    plugin._scenario_key = None
    plugin._mask_mode = True
    plugin._recording = False
    plugin._rec_paused = False

    assert plugin._gestures_enabled() is False
    plugin._recording = True
    assert plugin._gestures_enabled() is True
    plugin._recording = False
    plugin._rec_paused = True
    assert plugin._gestures_enabled() is True

    started = []
    stopped = []
    poller = []
    calls = {}

    class _Invoke:
        def __init__(self, target):
            self.target = target

        def invoke(self, obj, *args):
            self.target.append(args)
            return ""

    class _Tracking:
        pass

    plugin._pause_probe_cls = object()
    monkeypatch.setattr(plugin, "_pause_probe_start", _Invoke(started),
                        raising=False)
    monkeypatch.setattr(plugin, "_pause_probe_stop", _Invoke(stopped),
                        raising=False)
    monkeypatch.setattr(plugin, "_gesture_model_info",
                        lambda: ("/m/gesture.task", 200000))
    monkeypatch.setattr(plugin, "_effective_front", lambda: True)
    monkeypatch.setattr(plugin, "_ctx", lambda: None)
    monkeypatch.setattr(plugin, "_start_tracking_poller",
                        lambda: poller.append("start"))
    monkeypatch.setattr(plugin, "_tracking_class", lambda: _Tracking)

    plugin._start_pause_probe()
    assert len(started) == 1
    assert poller == ["start"]

    def fake_call(name, *args):
        calls[name] = args
        return None

    monkeypatch.setattr(plugin, "_track_call", fake_call)
    plugin._rec_paused = True
    plugin._recording = False
    plugin._configure_tracking()
    assert calls["configure"][1].value is True
    assert stopped == []

    plugin._rec_paused = False
    plugin._configure_tracking()
    assert calls["configure"][1].value is False
    assert len(stopped) == 1


def test_old_saved_scenarios_get_game_gesture_once(plugin):
    old = json.dumps([{
        "name": "old", "on": "emotion:smile", "hold": 0,
        "actions": [{"type": "mask", "value": "next"}],
    }])
    plugin.set_setting("scenarios_json", old)
    plugin._migrate_game_scenario()
    saved = json.loads(plugin.get_setting("scenarios_json"))
    assert len(saved) == 2
    assert [r["on"] for r in saved].count("gesture:rock") == 1
    assert any(a.get("type") == "game"
               for r in saved for a in r.get("actions", []))
    # A deliberate removal after the migration is not undone on next load.
    plugin.set_setting("scenarios_json", old)
    plugin._migrate_game_scenario()
    assert plugin.get_setting("scenarios_json") == old


def test_scenario_pages_and_save_validation(plugin, monkeypatch):
    monkeypatch.setattr(plugin, "_root", lambda: "")
    infos = []
    dialogs = []
    monkeypatch.setattr(plugin, "_info", lambda text: infos.append(text))
    monkeypatch.setattr(plugin, "_dialog", lambda title, text: dialogs.append((title, text)))

    tracking = plugin._page_tracking()
    scenarios = plugin._page_scenarios()
    assert any(getattr(item, "text", "") == "Трекинг эмоций и жестов" for item in tracking)
    assert any("Сценарии трекинга" in getattr(item, "text", "") for item in scenarios)

    plugin._save_scenarios("{broken")
    assert dialogs and "JSON" in dialogs[0][1]
    valid = '[{"on":"emotion:smile","hold":0,"actions":[{"type":"effect"}]}]'
    plugin._save_scenarios(valid)
    assert plugin.get_setting("scenarios_json") == valid
    assert infos and "1" in infos[-1]


def test_scenario_mask_action_switches_and_hot_reloads(plugin):
    calls = []
    plugin.set_setting("mask_idx", 0)
    plugin._call_preview_config = lambda cfg: calls.append(cfg)
    plugin._scenario_mask("next")
    assert plugin.get_setting("mask_idx") == 1
    assert len(calls) == 1
    plugin._scenario_mask("prev")
    assert plugin.get_setting("mask_idx") == 0
    plugin._scenario_mask("1")
    assert plugin.get_setting("mask_idx") == 0


def test_scenario_mask_reuses_one_cfg_for_preview_and_timeline(plugin, monkeypatch):
    plugin.set_setting("mask_idx", 0)
    cfg = plugin._cfg(video=True)
    cfg_calls = []
    previews = []
    timelines = []

    def fake_cfg(*args, **kwargs):
        cfg_calls.append(kwargs)
        return cfg

    monkeypatch.setattr(plugin, "_cfg", fake_cfg)
    monkeypatch.setattr(plugin, "_call_preview_config",
                        lambda value: previews.append(value))
    monkeypatch.setattr(plugin, "_remember_mask_timeline",
                        lambda value=None: timelines.append(value))
    monkeypatch.setattr(plugin, "_log", lambda msg: None)

    plugin._scenario_mask("next")

    assert len(cfg_calls) == 1
    assert previews == [cfg]
    assert timelines == [cfg]


def test_preview_config_logs_rejected_config(plugin, monkeypatch):
    logs = []
    monkeypatch.setattr(plugin, "_preview_class", lambda: object())
    monkeypatch.setattr(plugin, "_log", lambda msg: logs.append(str(msg)))

    class _FakeMethod:
        def __init__(self, result):
            self.result = result

        def invoke(self, *args):
            return self.result

    plugin._preview_config = _FakeMethod(False)
    plugin._call_preview_config("mask=cat")
    assert any("отклонено" in line for line in logs)

    logs.clear()
    plugin._preview_config = _FakeMethod(None)
    plugin._call_preview_config("mask=cat")
    assert logs == []


def test_scenario_rule_switch_updates_json_by_index(plugin):
    rules = json.loads(fm.default_scenarios_json())
    plugin.set_setting("scenarios_json", json.dumps(rules))
    index = 2
    plugin._set_scenario_rule_enabled(index, False)
    saved = json.loads(plugin.get_setting("scenarios_json"))
    assert saved[index]["enabled"] is False
    assert saved[index - 1]["enabled"] == rules[index - 1]["enabled"]
    # Unknown/out-of-range indexes must not corrupt the JSON.
    plugin._set_scenario_rule_enabled(999, False)
    assert json.loads(plugin.get_setting("scenarios_json")) == saved


def test_scenario_page_uses_switches_not_only_json(plugin, monkeypatch):
    monkeypatch.setattr(plugin, "_root", lambda: "")
    page = plugin._page_scenarios()
    switches = [it for it in page if getattr(it, "key", "").startswith(
        "scenario_rule_")]
    assert switches
    first = switches[0]
    assert getattr(first, "on_change", None) is not None
    before = json.loads(plugin.get_setting("scenarios_json",
                                            fm.default_scenarios_json()))
    first.on_change(not before[0]["enabled"])
    after = json.loads(plugin.get_setting("scenarios_json"))
    assert after[0]["enabled"] is (not before[0]["enabled"])


def test_scenario_editor_is_readable_on_the_dark_dialog():
    from pathlib import Path
    src = (Path(__file__).resolve().parents[1] / "facemask.py").read_text(
        encoding="utf-8")
    style = src[src.index("def _style_editor"):src.index("def _prompt_text")]
    assert "Theme.key_dialogTextBlack" in style
    assert "Theme.key_dialogBackground" in style
    assert "setTextColor" in style
    assert "setBackgroundColor" in style
    # Both the single-line and the JSON editor must use the helper.
    prompt_text = src[src.index("def _prompt_text"):src.index("def _prompt_multiline")]
    prompt_multi = src[src.index("def _prompt_multiline"):src.index("def _confirm")]
    assert "self._style_editor(et)" in prompt_text
    assert "self._style_editor(et)" in prompt_multi


def test_gesture_model_install_accepts_a_task_archive(plugin, tmp_path, monkeypatch):
    source = tmp_path / "gesture_recognizer.task"
    payload = b"PK" + b"\0" * (120 * 1024)
    source.write_bytes(payload)
    target = tmp_path / "installed.task"
    infos = []
    monkeypatch.setattr(plugin, "_gesture_model_path", lambda: str(target))
    monkeypatch.setattr(plugin, "_info", lambda text: infos.append(text))
    plugin._install_gesture_model(str(source))
    assert target.read_bytes() == payload
    assert infos == ["Модель жестов установлена"]


def test_gesture_model_install_rejects_a_tiny_file(plugin, tmp_path, monkeypatch):
    source = tmp_path / "bad.task"
    source.write_bytes(b"PK")
    dialogs = []
    monkeypatch.setattr(plugin, "_gesture_model_path", lambda: str(tmp_path / "x"))
    monkeypatch.setattr(plugin, "_dialog", lambda title, text: dialogs.append(text))
    plugin._install_gesture_model(str(source))
    assert dialogs and "слишком мал" in dialogs[0]
