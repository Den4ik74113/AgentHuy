"""Настройки расположения сохраняются отдельно для каждой маски."""
import os

import facemask as fm


def test_custom_masks_isolated(plugin, tmp_path):
    masks = tmp_path / "masks"
    (masks / "alpha").mkdir()
    (masks / "beta").mkdir()
    # entries: 5 встроенных + alpha(idx 5) + beta(idx 6)
    plugin.set_setting("mask_idx", 5)
    plugin.set_setting(plugin._pk("scale"), "2.5")
    plugin.set_setting(plugin._pk("offX"), "0.3")
    cfg_a = plugin._cfg()
    assert "mask=custom" in cfg_a and "scale=2.5" in cfg_a and "offX=0.3" in cfg_a

    plugin.set_setting("mask_idx", 6)
    cfg_b = plugin._cfg()
    assert "scale=1.0" in cfg_b and "offX=0.0" in cfg_b   # у beta свои defaults

    plugin.set_setting(plugin._pk("scale"), "0.7")
    plugin.set_setting("mask_idx", 5)
    assert "scale=2.5" in plugin._cfg()                   # alpha помнит своё
    plugin.set_setting("mask_idx", 6)
    assert "scale=0.7" in plugin._cfg()                   # beta помнит своё


def test_builtin_masks_isolated(plugin):
    plugin.set_setting("mask_idx", 0)                     # glasses
    assert "mask=glasses" in plugin._cfg()
    plugin.set_setting(plugin._pk("scale"), "1.9")
    plugin.set_setting(plugin._pk("rotZ"), "15")
    assert "scale=1.9" in plugin._cfg() and "rotZ=15.0" in plugin._cfg()
    plugin.set_setting("mask_idx", 1)                     # cat
    assert "mask=cat" in plugin._cfg()
    assert "scale=1.0" in plugin._cfg() and "rotZ=0.0" in plugin._cfg()


def test_custom_mask_content_revision_changes_cfg(plugin, tmp_path):
    masks = tmp_path / "masks"
    mdir = masks / "alpha"
    mdir.mkdir()
    obj = mdir / "model.obj"
    obj.write_text("v 0 0 0\nv 1 0 0\nv 0 1 0\n", encoding="utf-8")
    plugin.set_setting("mask_idx", 5)
    cfg1 = plugin._cfg()
    assert "maskRev=" in cfg1
    # Перезапись маски с тем же именем обязана менять cfg, иначе живой
    # предпросмотр и кэш превью остаются на старой версии.
    obj.write_text("v 0 0 2\nv 2 0 0\nv 0 2 0\nv 0 0 0\n", encoding="utf-8")
    cfg2 = plugin._cfg()
    assert cfg2 != cfg1
    assert "maskRev=" in cfg2
    assert plugin._cfg() == cfg2
    # Вложенная текстура тоже участвует в отпечатке.
    (mdir / "texture.png").write_bytes(b"png-v1")
    cfg3 = plugin._cfg()
    assert cfg3 not in (cfg1, cfg2)
    (mdir / "texture.png").write_bytes(b"png-v2-long")
    assert plugin._cfg() != cfg3


def test_cull_per_mask(plugin):
    plugin.set_setting("mask_idx", 0)
    plugin.set_setting(plugin._pk("cull"), False)
    assert "cull=0" in plugin._cfg()
    plugin.set_setting("mask_idx", 1)
    assert "cull=1" in plugin._cfg()


def test_legacy_globals_migrated_once(plugin):
    plugin.set_setting("mask_idx", 0)
    plugin.set_setting("scale", "1.8")                    # легаси-глобальные из v1.6
    plugin.set_setting("offY", "0.2")
    cfg = plugin._cfg()
    assert "scale=1.8" in cfg and "offY=0.2" in cfg
    assert plugin.get_setting("per_mask_v1") is True
    plugin.set_setting("mask_idx", 1)                     # другая маска не наследует
    assert "scale=1.0" in plugin._cfg()


def test_rename_migrates_settings(plugin, tmp_path):
    masks = tmp_path / "masks"
    (masks / "alpha").mkdir()
    plugin.set_setting("mask_idx", 5)
    plugin.set_setting(plugin._pk("scale"), "3.0")
    plugin._migrate_mask_keys("custom:alpha", "custom:gamma")
    os.rename(masks / "alpha", masks / "gamma")
    plugin.set_setting("mask_idx", 5)                     # gamma теперь единственная custom
    cfg = plugin._cfg()
    assert "maskDir=" in cfg and "scale=3.0" in cfg


def test_page_look_uses_namespaced_keys(plugin):
    plugin.set_setting("mask_idx", 0)
    items = plugin._page_look()
    inputs = [it for it in items if hasattr(it, "key")]
    assert inputs, "страница должна содержать поля"
    for it in inputs:
        assert it.key.startswith("m.builtin:glasses.")


def test_reset_mask(plugin):
    plugin.set_setting("mask_idx", 0)
    plugin.set_setting(plugin._pk("scale"), "5.0")
    plugin._act_reset_mask()
    assert "scale=1.0" in plugin._cfg()


def test_detector_presets_and_guide_removed(plugin):
    page = plugin._page_detector()
    texts = [getattr(it, "text", "") for it in page]
    assert texts
    assert not any("Пресет" in str(t) for t in texts)
    assert not any("478" in str(t) for t in texts)
    assert not hasattr(plugin, "_preset")


def test_video_config_respects_user(plugin):
    plugin.set_setting("detector_idx", 0)
    plugin.set_setting("aa", "2")
    plugin.set_setting("ovRefresh", "40")
    cfg = plugin._cfg(video=True)
    assert "detector=mediapipe_cpu" in cfg
    assert "aa=2" in cfg and "ovRefresh=40" in cfg
    # Удалённые legacy-поля больше не попадают в конфиг dex.
    for legacy in ("detectSize=", "cascadeEvery=", "sensitivity=", "cascade=",
                   "ovCap=", "ovEvery=", "ovHeavy="):
        assert legacy not in cfg
    # Любое persisted-значение списка сводится к единственному детектору.
    plugin.set_setting("detector_idx", 9)
    assert "detector=mediapipe_cpu" in plugin._cfg(video=True)
    # значения ограничиваются безопасными диапазонами
    plugin.set_setting("aa", "0")
    plugin.set_setting("ovRefresh", "999")
    cfg = plugin._cfg(video=True)
    assert "aa=1" in cfg and "ovRefresh=100" in cfg
    # per-mask числовые параметры тоже не ломают конфиг
    plugin.set_setting(plugin._pk("scale"), "99")
    assert "scale=5" in plugin._cfg()


def test_import_strips_cfg_separator_from_name(plugin, tmp_path, monkeypatch):
    src = tmp_path / "my;mask.png"
    src.write_bytes(b"png")
    monkeypatch.setattr(plugin, "_optimize_mask_dir", lambda d: "")
    monkeypatch.setattr(plugin, "_dialog", lambda *a: None)
    plugin._import_from_path(str(src))
    # A semicolon in maskDir would truncate the dex cfg string.
    assert (tmp_path / "masks" / "mymask").is_dir()


def test_optimize_mask_dir(plugin, tmp_path):
    d = tmp_path / "mask"
    d.mkdir()
    (d / "model.obj").write_text("v 0 0 0\nv 1 0 0\nv 0 1 0\nvn 0 0 1\nf 1//1 2//1 3//1\n")
    rep = plugin._optimize_mask_dir(str(d))
    assert "OBJ:" in rep
    assert (d / "model.obj.bak").exists()                 # оригинал сохранён
    assert "vn " not in (d / "model.obj").read_text()
    # повторный прогон не затирает .bak
    bak = (d / "model.obj.bak").read_text()
    plugin._optimize_mask_dir(str(d))
    assert (d / "model.obj.bak").read_text() == bak


def test_settings_labels_short():
    """Подписи параметров должны помещаться в строку настроек."""
    for _key, label, _default, _sub in fm.NUM_DEFAULTS + fm.TRACK_DEFAULTS + fm.PERF_DEFAULTS:
        assert len(label) <= 20, label
    for name in fm.DET_NAMES:
        assert len(name) <= 28, name


def test_preview_presets_are_sane():
    assert fm.PREVIEW_DEFAULT == 1
    assert 0 <= fm.PREVIEW_DEFAULT < len(fm.PREVIEW_PRESETS)
    sizes = [p[1] for p in fm.PREVIEW_PRESETS]
    intervals = [p[2] for p in fm.PREVIEW_PRESETS]
    assert sizes == sorted(sizes)
    assert intervals == sorted(intervals, reverse=True)
    for _label, size, interval in fm.PREVIEW_PRESETS:
        assert 160 <= size <= 384
        assert 28 <= interval <= 100
    # The video mask is post-processed, so the default preview can be lighter
    # than before (256 px / 25 fps).
    assert fm.PREVIEW_PRESETS[fm.PREVIEW_DEFAULT][1] <= 256
    assert fm.PREVIEW_PRESETS[fm.PREVIEW_DEFAULT][2] >= 40
    assert fm.TEST_PREVIEW_MAX_SIZE <= 192
    assert fm.TEST_PREVIEW_MIN_INTERVAL >= 50


def test_encoder_surface_only_marks_a_new_recording(plugin):
    class _Param:
        args = (720, 720)

    plugin._mask_mode = True
    plugin._preview_active = True
    plugin._preview_cfg = "mask=cat"
    plugin._front = True
    plugin._recording = True
    plugin._camera_blocked = True
    plugin._camera_windows = [(1.0, 2.0)]
    plugin._recording_t0 = 10.0

    plugin._on_encoder_surface(_Param())

    # A recreated encoder surface must not erase the fact that a forbidden
    # camera was active earlier in the same circle.
    assert plugin._recording is True
    assert plugin._camera_blocked is True
    assert plugin._camera_windows == [(1.0, 2.0)]
    assert plugin._recording_t0 == 10.0


def test_live_preview_off_still_resets_the_recording_timeline(plugin):
    plugin._mask_mode = True
    plugin._busy = False
    plugin._recording = False
    plugin._recording_t0 = 10.0
    plugin._camera_windows = [(1.0, 2.0)]
    plugin._blocked_since = 3.0
    plugin._allowed_recorded = True
    plugin.set_setting("live_preview", False)
    plugin._start_live_preview(object())
    assert plugin._recording_t0 is None
    assert plugin._camera_windows == []
    assert plugin._blocked_since is None
    assert plugin._allowed_recorded is False


def test_box_uses_primitive_wrappers(plugin):
    cases = {
        "int": ("I", 7),
        "java.lang.Integer": ("I", 7),
        "long": ("J", 8),
        "boolean": ("Z", True),
        "float": ("F", 1.5),
        "double": ("D", 2.5),
    }
    for tname, (sig, value) in cases.items():
        boxed = plugin._box(tname, value)
        assert (boxed.sig, boxed.value) == (sig, value)
    assert plugin._box("java.lang.String", "x") == "x"


def test_resend_prefers_cached_method(plugin, monkeypatch):
    calls = []

    class _Type:
        def __init__(self, name):
            self.name = name

        def getName(self):
            return self.name

    class _Method:
        def getParameterTypes(self):
            return [_Type("java.lang.String"), _Type("int"), _Type("boolean")]

        def setAccessible(self, flag):
            assert flag is True

        def invoke(self, obj, *args):
            calls.append(args)

    method = _Method()
    monkeypatch.setattr(plugin, "_box", lambda t, v: (t, v))
    monkeypatch.setattr(fm, "jclass", lambda name: (_ for _ in ()).throw(
        AssertionError("прямой вызов не должен использоваться: " + name)))

    plugin._passthrough = False
    plugin._resend(method, ["path", 7, True])

    assert calls == [(("java.lang.String", "path"), ("int", 7), ("boolean", True))]
    assert plugin._passthrough is False


def test_resend_falls_back_to_direct_call(plugin, monkeypatch):
    calls = []

    class _Type:
        def getName(self):
            return "java.lang.String"

    class _Method:
        def getParameterTypes(self):
            return [_Type()]

        def setAccessible(self, flag):
            pass

        def invoke(self, obj, *args):
            raise RuntimeError("reflection failed")

    class _Helper:
        def prepareSendingVideo(self, *args):
            calls.append(args)

    method = _Method()
    monkeypatch.setattr(plugin, "_box", lambda t, v: v)
    monkeypatch.setattr(fm, "jclass", lambda name: _Helper())

    plugin._passthrough = False
    plugin._resend(method, ["path"])

    assert calls == [("path",)]
    assert plugin._passthrough is False


def test_overlay_settings_defaults(plugin):
    items = {getattr(it, "key", None): it for it in plugin.create_settings()}
    # The circle is always post-processed now; there is nothing to send from
    # the live preview, so the old overlay toggle is gone.
    assert "overlay_send" not in items
    assert "overlay_mirror" not in items
    assert "audio_sync" not in items
    assert "swap_cameras" not in items


def test_smooth_switch_setting_is_shown_for_all_modes(plugin):
    items = {getattr(it, "key", None): it for it in plugin.create_settings()}
    item = items["smooth_switch"]
    assert item.default is True
    assert "всех режимах" in item.subtext


def test_switch_cut_setting_is_a_numeric_input(plugin):
    items = {getattr(it, "key", None): it for it in plugin.create_settings()}
    item = items["switch_cut"]
    assert item.default == "1.5"
    assert "смены камеры" in item.text
    assert "зависание" in item.subtext and "0" in item.subtext


def test_camera_allowed_respects_settings(plugin):
    plugin._front = True
    assert plugin._camera_allowed(plugin._effective_front())
    plugin.set_setting("use_front", False)
    assert not plugin._camera_allowed(plugin._effective_front())
    plugin.set_setting("use_front", True)
    plugin.set_setting("use_back", False)
    plugin._front = False
    assert not plugin._camera_allowed(plugin._effective_front())
    # Даже старое сохранённое значение не должно инвертировать автоопределение.
    plugin.set_setting("swap_cameras", True)
    assert plugin._effective_front() is False


def test_camera_switch_gates_overlay_without_killing_worker(plugin, monkeypatch):
    gates = []
    plugin._mask_mode = True
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._front = True
    plugin.set_setting("use_front", False)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: None)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: gates.append(allowed))

    plugin._on_camera_switch(object())

    assert plugin._camera_blocked is True
    assert gates == [False]
    # The preview worker is never torn down on a camera switch, so the mask
    # comes back without a full MediaPipe re-initialization.
    # Returning to an allowed camera reopens the same worker.  The circle is
    # still marked as blocked: post-processing the whole file would mask the
    # forbidden segment too.
    plugin.set_setting("use_front", True)
    plugin._on_camera_switch(object())
    assert gates == [False, True]
    assert plugin._camera_blocked is True


def test_camera_switch_uses_setfrontface_hint(plugin, monkeypatch):
    # Если поля view не удалось прочитать, setFrontface(boolean) — источник истины.
    gates = []
    plugin._mask_mode = True
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._front = None
    plugin._dual_camera = False
    plugin.set_setting("use_back", False)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: None)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: gates.append(allowed))

    plugin._on_camera_switch(object(), front=False)

    assert plugin._front is False
    assert plugin._camera_blocked is True
    assert gates == [False]


def test_camera_switch_overrides_stale_field_scan(plugin, monkeypatch):
    # Некоторые сборки обновляют isFrontface только в колбэке камеры: после
    # switchCamera() скан ещё видит старую камеру. Инверсия важнее скана.
    gates = []
    plugin._mask_mode = True
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._front = True
    plugin.set_setting("use_front", True)
    plugin.set_setting("use_back", False)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: gates.append(allowed))

    plugin._on_camera_switch(object(), switched_from=True)

    assert plugin._front is False
    assert gates == [False]
    assert plugin._camera_blocked is True


def test_setfrontface_overrides_stale_field_scan(plugin, monkeypatch):
    # setFrontface(boolean) — прямой аргумент метода: даже если поле ещё
    # старое, оверлей обязан закрыться для отключённой камеры.
    gates = []
    plugin._mask_mode = True
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._front = True
    plugin.set_setting("use_back", False)
    monkeypatch.setattr(plugin, "_remember_camera", lambda view: True)
    monkeypatch.setattr(plugin, "_set_preview_camera", lambda allowed: gates.append(allowed))

    plugin._on_camera_switch(object(), front=False)

    assert plugin._front is False
    assert gates == [False]
    assert plugin._camera_blocked is True


def test_encoder_surface_rechecks_camera_gate(plugin, monkeypatch):
    # A surface recreated after a camera switch must reapply the gate from the
    # active camera; the mask itself is no longer drawn into the recording.
    gates = []

    class _Param:
        args = (720, 720)

    plugin._mask_mode = True
    plugin._preview_active = True
    plugin._preview_cfg = "mask=cat"
    plugin._front = False
    plugin._recording = True
    plugin._camera_blocked = False
    plugin._recording_t0 = 2.0
    plugin.set_setting("use_back", False)
    monkeypatch.setattr(plugin, "_set_preview_camera",
                        lambda allowed: gates.append(allowed))

    plugin._on_encoder_surface(_Param())

    assert gates == [False]
    assert plugin._camera_blocked is True


def test_logs_are_separate_page(plugin):
    tests = plugin._page_tests()
    texts = [getattr(it, "text", "") for it in tests]
    assert "Показать лог" not in texts
    assert "Скопировать лог в буфер обмена" not in texts
    assert "Очистить лог" not in texts
    logs = plugin._page_logs()
    names = [getattr(it, "text", "") for it in logs]
    assert "Показать лог" in names
    assert "Скопировать лог в буфер обмена" in names
    assert "Очистить лог" in names


def test_live_preview_entry_and_page_order(plugin):
    items = plugin.create_settings()
    texts = [getattr(it, "text", "") for it in items]
    assert any("Живой просмотр" in str(t) for t in texts)
    subs = [getattr(it, "text", "") for it in items
            if getattr(it, "create_sub_fragment", None) is not None]
    assert subs[-2:] == ["Тесты и диагностика", "Логи"]


def test_preview_uses_video_cadence(plugin):
    plugin.set_setting("detector_idx", 0)
    plugin.set_setting("aa", "2")
    cfg = plugin._cfg(video=True)
    assert "detector=mediapipe_cpu" in cfg
    assert "aa=2" in cfg
    assert "cascadeEvery=" not in cfg
    assert "ovCap=" not in cfg and "ovEvery=" not in cfg
    # Extra-параметры заменяют одноимённые значения, а не дублируют их:
    # парсеры dex расходятся в том, какое вхождение считать главным.
    cfg = plugin._cfg(extra="detector=mediapipe_cpu;ovRefresh=33")
    assert cfg.count("ovRefresh=") == 1 and "ovRefresh=33" in cfg
    assert cfg.count("detector=") == 1 and "detector=mediapipe_cpu" in cfg


def test_live_preview_dialog_uses_telegram_listener():
    with open(fm.__file__, encoding="utf-8") as f:
        src = f.read()
    body = src[src.index("def _act_preview_live"):src.index("def create_settings")]
    # AlertDialog.Builder expects its own OnButtonClickListener; the framework
    # DialogInterface listener makes Builder.show() throw before the dialog
    # appears and leaves the camera running.
    assert "org.telegram.ui.ActionBar.AlertDialog$OnButtonClickListener" in body
    assert "DialogInterface$OnClickListener" not in body
    # Both the close button and the dismiss listener must release the camera.
    # The button must not call dialog.dismiss(): AlertDialog dismisses after
    # the listener returns, and the re-entrant call ran onDismiss (and the
    # camera teardown) inside the click handler.
    assert body.count("_live_stop()") >= 3
    assert "dialog.dismiss()" not in body
