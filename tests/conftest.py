# Подсовывает фейковые Android-модули, чтобы импортировать facemask.py без устройства.
import importlib.util
import sys
import types
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]


def _mod(name, **attrs):
    m = types.ModuleType(name)
    for k, v in attrs.items():
        setattr(m, k, v)
    sys.modules[name] = m
    return m


class _FakeBasePlugin:
    def __init__(self, *a, **kw):
        self._settings = {}

    def get_setting(self, key, default=None):
        return self._settings.get(key, default)

    def set_setting(self, key, value):
        self._settings[key] = value

    def hook_method(self, *a, **kw):
        pass


class _FakeMethodHook:
    pass


class _UI:
    def __init__(self, **kw):
        self.__dict__.update(kw)


def _jclass(name):
    raise RuntimeError("Android недоступен в тестах: " + name)


class _Prim:
    def __init__(self, value, sig):
        self.value = value
        self.sig = sig


_mod("base_plugin", BasePlugin=_FakeBasePlugin, MethodHook=_FakeMethodHook)
_ui = _mod("ui")
_ui.settings = _mod("ui.settings", Header=_UI, Switch=_UI, Input=_UI, Selector=_UI, Divider=_UI, Text=_UI)
_ui.bulletin = _mod("ui.bulletin", BulletinHelper=types.SimpleNamespace(show_info=lambda *a: None, show_error=lambda *a: None))
_mod("android_utils", run_on_ui_thread=lambda fn: fn(), log=lambda *a: None)
_mod("java", jclass=_jclass, jarray=lambda *a: None, jbyte=None,
     jint=lambda v: _Prim(v, "I"), jboolean=lambda v: _Prim(v, "Z"),
     jlong=lambda v: _Prim(v, "J"), jfloat=lambda v: _Prim(v, "F"),
     jdouble=lambda v: _Prim(v, "D"), dynamic_proxy=lambda *a: object)
_mod("client_utils", get_last_fragment=lambda: None)

_spec = importlib.util.spec_from_file_location("facemask", ROOT / "facemask.py")
facemask = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(facemask)
sys.modules["facemask"] = facemask

_spec_sc = importlib.util.spec_from_file_location("switch_cut", ROOT / "switch_cut.py")
switch_cut = importlib.util.module_from_spec(_spec_sc)
_spec_sc.loader.exec_module(switch_cut)
sys.modules["switch_cut"] = switch_cut


@pytest.fixture
def plugin(tmp_path, monkeypatch):
    p = facemask.FaceMaskPlugin()
    p._mcache = {}
    p._mcache_entry = None
    masks = tmp_path / "masks"
    masks.mkdir()
    monkeypatch.setattr(p, "_masks_dir", lambda: str(masks))
    monkeypatch.setattr(p, "_log", lambda msg: None)
    return p


@pytest.fixture
def sc_plugin(monkeypatch):
    p = switch_cut.SwitchCutPlugin()
    p._init_state()
    monkeypatch.setattr(p, "_log", lambda msg: None)
    return p
