# -*- coding: utf-8 -*-
import base64
import collections
import hashlib
import os
import re
import shutil
import threading
import time
import traceback
import zlib

# unlimited_rounds/fix.plugin splits a long circle into ur_<id>_part_NNN.mp4 chunks.
_PART_RE = re.compile(r"^ur_(\d+)_part_(\d+)\.mp4$")
SWITCH_CUT_DEFAULT = "0.26"
SWITCH_CUT_MAX_SEC = 10.0
OWN_PATH_TTL_SEC = 1800.0
OWN_PATH_MAX = 128
SNAP_MAX = 64
LOG_MAX_BYTES = 262144
_LOG = collections.deque(maxlen=200)
_LOG_LOCK = threading.Lock()

from base_plugin import BasePlugin, MethodHook
from ui.settings import Header, Input, Switch, Text
from ui.bulletin import BulletinHelper
from android_utils import run_on_ui_thread, log
from java import jboolean, jclass, jdouble, jfloat, jint, jlong

__id__ = "switch_cut"
__name__ = "Switch Cut"
__description__ = "Вырезает зависание после смены камеры в кружках (постобработка, оригинал не тронут)"
__author__ = "@wqiwss"
__version__ = "1.0.2"
__min_version__ = "11.9.1"

# dex только с триммером (TrimPipeline/SwitchTrim/YuvUtil), без масок и .so
DEX_B64 = """

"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"
"TyfmxYF1s7zc4vMQO3WpXh/L1bAGJRhTina86F8FmRZdBf/l1+l13clYnkGvGzhfef4UctdEVxXbpaf4jMBXYhHmNad1QdPU"
"18s0tl9nYi3zKrAuJSo5grgglbrF+pRQKNe2m/uW7YZrw7XgPfLemI57UNmyFBLeQ6rmFtxwTJ3PWei43cbxS20UXyqtvBfN"
"wx7SeAS8X2vMq6am4rCwbTFbAd7a0mz9s9csaS4pFD3sd7MVlmhbIbQvc1+ywrxQ7kpdQueZWkwhY6l35T2/1qS7YXl2metQ"
"RvkBw21yA93w/hK3/32uvYhN1LSITbZgla6Bl8H+Vn91KU6B7MEV8cnSWO2xP0OXp/9lOb1bxhgxeQe6VVB+wkZxXt6OE1QT"
"95/cEInPX3gU7RJvThioKWJSUJff71frNvC7Uf1zfJ3nXarCbyH3keUqc5XxdE6yfR+d/rqI837lZ/XPinIaU+YdLMev1z/h"
"4O+bEIPOG7pr4Zr7nA79WqfpTNZcRymneEP466X3QQptCtmfaQrf7gsu3/OWPmO1YzBd3GH4v60hO/ZuQZTvV7xKHl2kBgU3"
"N/Iqpnzv1xqyY4JX/3hEOQdw2uRCpKyXH+b3lzzlLO62dWt4vFc+XJ/md5fy4fOGcfHRqg6nziJOMsQI/sOv1H+U5yJWzmBU"
"PLL+rzytl+q6XRix6jzvcF58NH8hGjLOa6hdP69pzoVV8w7FWNja4dAdEdxXxDwtLr2r7Atd/q7SKyJPosOQ8/f5i1gLv4JZ"
"fewW3uvjfG79Wv2fo3dED6H/kv7aQgTv8Ov+a+o/3EqLFmOLzMEWHTpb1FVlXtdp0dCUhakLhnXhgpPtfHTugtORWpg7N30M"
"OYaT0wuWlbrA2E2PbrrgcPgfvfHcS8izLCenE74pfkNh91bsYW6dp/jt596X9lge/TzusKEnFw1LWWiYNwxz4Zo3nODnOgyX"
"seg0fK/ddZEW7gDnFNzx16bxnDpvWUroLzGih6R13AeLMRfqOxwubVF3+F4bugjNHE5e+rUDF+mCrm9/ZfqjqAnt1iwcPDcE"
"7Rw6Ztzh4/rwu9S9B/Y4LHt+XyuAhnweP4t5TAjbgafEPDJ1FdVvkbOoyb7/N7fUeV2zFuLXOkwH7w/tvr2ow4YN3bPo1JR5"
"l9O7cP+1htvgGsE2jmFWc+edTv/CiWt1n871hS0fa3EgjnC8cuCL2isj/frCDYtOp/nK0Db107pDf2X2PuXRk4u6br4y7Xcu"
"TC46HOa8wWjhGj4Cfut70+n05bvo4hMPcAnuZvqbuu584sTSCJ+IRxz5/K2aEnrwuEItO+kYUzCW4/x5dzhwJhJZF2lj06WR"
"SBmb3sS8LQE2Wkq/VRQRLnoSuyK0mTytNK9gM3kiZYHFtkAgsDjXN9fXFg7PlO2ORBLs1tIzd3ZEIuHwh+Jn7txGH0dHvVdQ"
"HUgi0hqO9IY3RxKbbzkTTFQnyiKRwP1nFL+37G02O9IZ3twRDgdQ80xic1m4Mrw5jH9schMe6U1ssoVntLHZnWwIio1toheE"
"GneHE2XhufBMa+DkzMZgT+Kh8sTmRIzNlkYutq5BUVZRWka/4mMIB3sTkc30C873tQYC7X19M72BQGtZWWsb/Rnjjc30Rp6L"
"PNwbLmuFkhfnzs62JuhlPj2RRKKV3mYOsWE8kUjkquIp+gcmXl7NnT17dm4uEnnuueeKXmBHN9UJ7igv8QleNxCIJNnRQ2da"
"n/sq1Yoas63ovu3k5ghtIg+bammt6Y1EbqX7YVl9mJfNm3vEszfcG36xN3JXoiaxOdy6mR0pPdJK38KF8pVE30zrxcQsmz1U"
"RA8IzcOJkydP0nbR/MwotG2t7j2SmEkkAndFrgo/HKk+A6b6uV7e0Zknwoneu+fuSiT6InOtrX2gvZiIMvYDOtS6qxfTtnD7"
"iUginJgJh0veCYQjw/ffNBc+GUlU92IJe3p7ldXeI61KnjccmasOJ6ojr1ycaQ0fZ7Nvfox5TrBUCxv79cfY+ulEJBCZwxoW"
"v1oZOsq6W1jDSPgx9pnbD7E+pczDZk7Q/zBtaUIjVxfNXb9tO+wnHG68+iH6pIqp29x6FVwY8nsp1y6JgfXuKj7eznJa2FRp"
"81WRROAIm52GucMwr9Ztj+YJR1l+C4y3mRvoR6DCzOLiDBufbj/b29vA0i3NbZiH8CK7dZrCFq3452HuEyyLemffPts6c7K3"
"Vcl3s5lN8js9RZKyZdgniSrTujhh7DOFiXfMTJ47qihTJNOK/OzOlhWJdpfaVOT3KuzPu+zyDtkXE+8TbJ+/lLL7LhP3V7uN"
"9SJfk7VtvQzRriHbd8k2TJzkTjkGS+blyv7WQL5G1mdSd2tZp5VP/hcS/YektEp8UkfLWNLNkOdTGS19nsOWxxOSLTlW8KLv"
"5iApLeRsHRhNJBPZq0hvtSm7qoWU7aR0kK+js2vbgZ7ozV37tu3qvPnAfmIdPWRes23vzbu6d/O0gvinu5vU7m7O7AR6kOjh"
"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"
"c731oK0r/z4s/zGMIn8j+P8AW72y4Q=="

"""

_BLOBS = {}


def _blob(name, b64):
    hit = _BLOBS.get(name)
    if hit is None:
        raw = zlib.decompress(base64.b64decode(b64.strip()))
        hit = (raw, hashlib.md5(raw).hexdigest())
        _BLOBS[name] = hit
    return hit


def _cls_name(o):
    if isinstance(o, str):
        return "java.lang.String"
    try:
        return str(o.getClass().getName())
    except Exception:
        return type(o).__name__


class _PrepareHook(MethodHook):
    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        try:
            self.p._on_prepare_video(param)
        except Exception:
            self.p._log("ОШИБКА в хуке: " + traceback.format_exc())

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class _CamHook(MethodHook):
    """InstantCameraView*.send: пауза/финиш записи."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        p = self.p
        try:
            args = getattr(param, "args", None) or ()
            state = int(args[0]) if args else -1
        except Exception:
            state = -1
        try:
            p._log("InstantCameraView.send(state=%d)" % state)
        except Exception:
            pass
        view = getattr(param, "thisObject", None)
        if state in (1, 3, 4):
            try:
                p._remember_view_files(view)
            except Exception:
                pass
        if state == 3:
            try:
                if not getattr(p, "_rec_paused", False):
                    p._rec_paused = True
                    p._mark_pause(True)
            except Exception:
                p._log("send pause: " + traceback.format_exc()[-300:])
            return
        try:
            p._finish_session()
        except Exception:
            p._log("send finish: " + traceback.format_exc()[-300:])

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class _CamSwitchHook(MethodHook):
    """switchCamera/switchCameraX: время смены камеры до завершения метода."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        try:
            name = str(param.method.getName())
        except Exception:
            name = ""
        if name not in ("switchCamera", "switchCameraX"):
            return
        view = getattr(param, "thisObject", None)
        try:
            will_act = self.p._camera_switch_will_act(view, name)
        except Exception:
            will_act = True
        if not will_act:
            try:
                self.p._log("%s: хост не выполнит переключение, пропускаю" % name)
            except Exception:
                pass
            return
        try:
            self.p._record_switch()
        except Exception:
            self.p._log("смена камеры: " + traceback.format_exc()[-300:])

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class _CamShowHook(MethodHook):
    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        p = self.p
        view = getattr(param, "thisObject", None)
        try:
            p._remember_view_files(view)
        except Exception:
            pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        p = self.p
        # Legacy showCamera создаёт cameraFile внутри метода — запоминаем после.
        try:
            p._remember_view_files(getattr(param, "thisObject", None))
        except Exception:
            pass
        # showCamera — возврат камеры после паузы (в т.ч. legacy через destroy).
        try:
            if getattr(p, "_rec_paused", False):
                p._mark_pause(False)
        except Exception:
            p._log("showCamera: " + traceback.format_exc()[-300:])
        p._rec_paused = False
        p._legacy_resuming = False

    afterHookedMethod = after_hooked_method


class _LegacyToggleHook(MethodHook):
    """InstantCameraView.togglePause (legacy): пауза/возврат к записи."""

    def __init__(self, plugin):
        self.p = plugin

    def _currently_paused(self, view):
        p = self.p
        try:
            method = p._find_noarg(view, "isPaused")
        except Exception:
            method = None
        if method is not None:
            try:
                return bool(method.invoke(view))
            except Exception:
                pass
        try:
            field = p._find_boolean_field(view, "recording")
            if field is not None:
                return not bool(field.getBoolean(view))
        except Exception:
            pass
        return bool(getattr(p, "_rec_paused", False))

    def _short_cancel(self, view):
        try:
            recorded = self.p._get_field_value(view, "recordedTime")
            if recorded is not None:
                return float(recorded) < 800.0
        except Exception:
            pass
        return False

    def before_hooked_method(self, param):
        p = self.p
        view = getattr(param, "thisObject", None)
        try:
            p._remember_view_files(view)
        except Exception:
            pass
        try:
            paused = self._currently_paused(view)
        except Exception:
            paused = bool(getattr(p, "_rec_paused", False))
        if paused:
            # destroy при возврате из паузы не должен завершать сессию.
            p._legacy_resuming = True
            return
        if self._short_cancel(view):
            return
        try:
            if getattr(p, "_recording", False):
                p._rec_paused = True
                p._mark_pause(True)
        except Exception:
            p._log("legacy pause: " + traceback.format_exc()[-300:])

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        self.p._legacy_resuming = False

    afterHookedMethod = after_hooked_method


class _CamStopHook(MethodHook):
    """destroy/cancel: реальное завершение записи (кроме внутреннего reopen)."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        p = self.p
        try:
            p._remember_view_files(getattr(param, "thisObject", None))
        except Exception:
            pass
        if getattr(p, "_legacy_resuming", False):
            return
        try:
            p._finish_session()
        except Exception:
            p._log("destroy: " + traceback.format_exc()[-300:])

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class _VideoPlayerHook(MethodHook):
    """setupVideoPlayer: хост проигрывает только что записанный файл."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        p = self.p
        try:
            p._remember_view_files(getattr(param, "thisObject", None))
        except Exception:
            pass
        try:
            args = getattr(param, "args", None) or ()
            if args:
                p._remember_own_path(args[0])
        except Exception:
            pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class _EncoderSurfaceHook(MethodHook):
    def __init__(self, plugin):
        self.p = plugin

    def after_hooked_method(self, param):
        try:
            if not getattr(self.p, "_recording", False):
                self.p._start_session()
        except Exception:
            self.p._log("encoder surface: " + traceback.format_exc()[-300:])

    afterHookedMethod = after_hooked_method


class _EncoderDestroyHook(MethodHook):
    def __init__(self, plugin):
        self.p = plugin

    def after_hooked_method(self, param):
        p = self.p
        try:
            if getattr(p, "_rec_paused", False) and getattr(p, "_recording", False):
                return
            p._finish_session()
        except Exception:
            p._log("encoder destroy: " + traceback.format_exc()[-300:])

    afterHookedMethod = after_hooked_method


class _SessionStartHook(MethodHook):
    """RoundVideoSession.start: замечаем новый запуск до handleRecordingStarted."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        try:
            p = self.p
            p._ensure_state()
            # New camera open: drop the previous circle's ownership and
            # unfinished candidates, but keep _path_snapshots/_last_snapshot
            # for split parts prepared after a finished recording.
            with p._own_paths_lock:
                p._own_paths.clear()
            with p._snap_lock:
                p._session_candidate_paths.clear()
                p._just_finished = False
        except Exception as exc:
            self.p._log("session start hook: " + str(exc))

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        try:
            if bool(param.getResult()):
                p = self.p
                p._ensure_state()
                p._c2_new_start = True
                p._c2_finished = False
                p._c2_pause_pending = False
                p._legacy_resuming = False
                p._log("RoundVideoSession.start")
        except Exception:
            pass

    afterHookedMethod = after_hooked_method


class _SessionPauseHook(MethodHook):
    """RoundVideoSession.pauseRecording: начало паузы Camera2."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        try:
            res = param.getResult()
        except Exception:
            res = True
        if res is not None and not bool(res):
            return
        p = self.p
        try:
            p._ensure_state()
            p._c2_pause_seq = int(getattr(p, "_c2_pause_seq", 0) or 0) + 1
            p._log("RoundVideoSession.pauseRecording")
            if not getattr(p, "_recording", False):
                p._c2_pause_pending = True
                return
            if not getattr(p, "_rec_paused", False):
                p._rec_paused = True
                p._mark_pause(True)
        except Exception:
            p._log("session pause: " + traceback.format_exc()[-300:])

    afterHookedMethod = after_hooked_method


class _SessionResumeHook(MethodHook):
    """RoundVideoSession.resumeRecording: возврат к записи Camera2 (после паузы)."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        try:
            res = param.getResult()
        except Exception:
            res = True
        if res is not None and not bool(res):
            self.p._log("resumeRecording отклонён хостом")
            return
        # Пауза закрывается в handleRecordingStarted, когда камера реально
        # открылась: иначе время переоткрытия попало бы в таймлайн смен.
        self.p._log("resumeRecording принят, ждём handleRecordingStarted")

    afterHookedMethod = after_hooked_method


class _SessionStartedHook(MethodHook):
    """RoundVideoSession.handleRecordingStarted: старт или продолжение сегмента."""

    def __init__(self, plugin):
        self.p = plugin
        self._new_start = False
        self._ignore = False
        self._seq = 0
        self._pending_pause = False

    def before_hooked_method(self, param):
        p = self.p
        p._ensure_state()
        self._new_start = bool(getattr(p, "_c2_new_start", False))
        p._c2_new_start = False
        self._ignore = bool(getattr(p, "_c2_finished", False)) and not self._new_start
        self._seq = int(getattr(p, "_c2_pause_seq", 0) or 0)
        self._pending_pause = bool(getattr(p, "_c2_pause_pending", False))
        p._c2_pause_pending = False

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        if self._ignore:
            return
        p = self.p
        try:
            new_start = self._new_start or not getattr(p, "_recording", False)
            if new_start:
                p._start_session()
                p._c2_finished = False
                if (self._pending_pause
                        or int(getattr(p, "_c2_pause_seq", 0) or 0) != self._seq):
                    p._rec_paused = True
                    p._mark_pause(True)
                else:
                    p._rec_paused = False
            else:
                # После паузы запись продолжается: закрываем паузу.
                if (getattr(p, "_rec_paused", False)
                        or int(getattr(p, "_c2_pause_seq", 0) or 0) != self._seq
                        or getattr(p, "_recording_paused_at", None) is not None):
                    p._mark_pause(False)
                p._rec_paused = False
                p._log("запись продолжена после паузы")
        except Exception:
            p._log("session started: " + traceback.format_exc()[-300:])

    afterHookedMethod = after_hooked_method


class _SessionLifecycleHook(MethodHook):
    """RoundVideoSession.finish/cancel/release: запись Camera2 закончена."""

    def __init__(self, plugin):
        self.p = plugin

    def before_hooked_method(self, param):
        pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        try:
            res = param.getResult()
        except Exception:
            res = True
        if res is not None and not bool(res):
            return
        p = self.p
        try:
            p._ensure_state()
            try:
                mname = str(param.method.getName())
            except Exception:
                mname = "?"
            p._log("RoundVideoSession.%s" % mname)
            p._finish_session()
            p._c2_new_start = False
            p._c2_finished = True
            p._c2_pause_pending = False
            p._rec_paused = False
            p._legacy_resuming = False
        except Exception:
            p._log("session finish: " + traceback.format_exc()[-300:])

    afterHookedMethod = after_hooked_method


class _OwnPathHook(MethodHook):
    """onOutputStarted / completeSend: файлы только что записанного кружка."""

    def __init__(self, plugin, kind):
        self.p = plugin
        self.kind = kind

    def before_hooked_method(self, param):
        p = self.p
        try:
            args = getattr(param, "args", None) or ()
            if self.kind == "output":
                if len(args) > 1:
                    p._remember_own_path(args[1])
            elif args:
                result = args[0]
                try:
                    file_obj = result.getFile()
                except Exception:
                    file_obj = None
                if file_obj is None:
                    file_obj = p._get_field_value(result, "file")
                p._remember_own_path(file_obj)
        except Exception:
            pass

    beforeHookedMethod = before_hooked_method

    def after_hooked_method(self, param):
        pass

    afterHookedMethod = after_hooked_method


class SwitchCutPlugin(BasePlugin):

    # ---------------- жизненный цикл ----------------
    def _init_state(self):
        self._state_ready = False
        self._entry = None
        self._trim_method = None
        self._passthrough = False
        self._passthrough_tid = None
        self._busy = False
        self._send_jobs = []
        self._send_active_path = None
        self._send_worker = False
        self._send_queue_lock = threading.Lock()
        self._own_paths = {}
        self._own_paths_lock = threading.Lock()
        self._snap_lock = threading.Lock()
        self._last_snapshot = None
        self._just_finished = False
        self._path_snapshots = {}
        self._session_candidate_paths = set()
        self._recording = False
        self._rec_paused = False
        self._legacy_resuming = False
        self._recording_t0 = None
        self._recording_paused_at = None
        self._recording_paused_total = 0.0
        self._camera_switches = []
        self._c2_new_start = False
        self._c2_finished = False
        self._c2_pause_seq = 0
        self._c2_pause_pending = False
        self._hooked = []
        self._state_ready = True

    def _ensure_state(self):
        if not getattr(self, "_state_ready", False):
            self._init_state()

    def on_plugin_load(self):
        self._init_state()
        self._log("on_plugin_load, версия " + __version__)
        try:
            self._log("настройки: enabled=%s, switch_cut=%s" % (
                bool(self.get_setting("enabled", True)),
                self.get_setting("switch_cut", SWITCH_CUT_DEFAULT)))
        except Exception as exc:
            self._log("настройки недоступны: %r" % (exc,))
        try:
            self._hook_all()
        except Exception:
            self._log("хуки не поставлены: " + traceback.format_exc())
        self._log("плагин загружен, версия " + __version__)

    def on_plugin_unload(self):
        self._log("плагин выгружен")

    def create_settings(self):
        rows = [
            Header(text="Обрезка смены камеры"),
            Switch(key="enabled", text="Обрезать кружки после смены камеры", default=True,
                   subtext="Вырезает зависание при переключении камер; оригинал не изменяется"),
            Input(key="switch_cut", text="Обрезка после смены камеры, с", default=SWITCH_CUT_DEFAULT,
                  subtext="Сколько секунд вырезать после переключения; зависание при смене камеры вырезается целиком; 0 — выключить"),
            Header(text="Диагностика"),
            Text(text="Показать лог", subtext="Последние 80 строк",
                 create_sub_fragment=self._log_rows),
            Text(text="Скопировать лог", subtext="Весь лог в буфер обмена",
                 icon="msg_copy", on_click=self._copy_log),
            Text(text="Очистить лог", subtext="Стереть файл лога",
                 icon="msg_delete", on_click=self._clear_log),
            Text(text="Файл лога", subtext=self._log_path() or "недоступен"),
            Text(text="Последние строки", subtext=self._log_tail()),
        ]
        return rows

    def _ctx(self):
        return jclass("org.telegram.messenger.ApplicationLoader").applicationContext

    def _log_path(self):
        try:
            root = os.path.join(
                str(self._ctx().getFilesDir().getAbsolutePath()), "switch_cut")
            if not os.path.isdir(root):
                os.makedirs(root, exist_ok=True)
            return os.path.join(root, "log.txt")
        except Exception:
            return ""

    def _log_text(self):
        path = self._log_path()
        if path:
            try:
                with open(path, "r", encoding="utf-8", errors="replace") as f:
                    return f.read()
            except Exception:
                pass
        with _LOG_LOCK:
            return "\n".join(_LOG)

    def _log_tail(self, limit=12):
        text = self._log_text()
        if not text.strip():
            return "лог пуст"
        tail = "\n".join(text.rstrip("\n").splitlines()[-limit:])
        if len(tail) > 1200:
            tail = tail[-1200:]
        return tail or "лог пуст"

    def _log_rows(self):
        lines = [ln for ln in self._log_text().splitlines() if ln.strip()]
        lines = lines[-80:] or ["лог пуст"]
        return [Text(text=ln[:400]) for ln in lines]

    def _copy_log(self, context=None):
        text = self._log_text().strip() or "лог пуст"
        try:
            clip = jclass("android.content.ClipData")
            cm = self._ctx().getSystemService("clipboard")
            cm.setPrimaryClip(clip.newPlainText("switch_cut", text))
            self._info("Лог switch_cut скопирован")
        except Exception as exc:
            self._error("Не удалось скопировать лог: " + str(exc)[:100])
        self._refresh_settings()

    def _clear_log(self, context=None):
        with _LOG_LOCK:
            _LOG.clear()
            try:
                path = self._log_path()
                if path:
                    with open(path, "w", encoding="utf-8") as f:
                        f.write("")
            except Exception:
                pass
        self._info("Лог switch_cut очищен")
        self._refresh_settings()

    def _refresh_settings(self):
        try:
            self.set_setting("_refresh", int(time.time()), reload_settings=True)
        except Exception:
            pass

    def _log(self, msg):
        text = str(msg)
        line = time.strftime("%H:%M:%S ") + text
        with _LOG_LOCK:
            _LOG.append(line)
            try:
                path = self._log_path()
                if path:
                    with open(path, "a", encoding="utf-8") as f:
                        f.write(line + "\n")
                    if os.path.getsize(path) > LOG_MAX_BYTES:
                        with open(path, "r", encoding="utf-8", errors="replace") as f:
                            data = f.read()
                        with open(path, "w", encoding="utf-8") as f:
                            f.write(data[-(LOG_MAX_BYTES // 2):])
            except Exception:
                pass
        try:
            log("switch_cut: " + text)
        except Exception:
            pass
        try:
            self.log(text)
        except Exception:
            pass

    def _info(self, text):
        run_on_ui_thread(lambda: BulletinHelper.show_info(text))

    def _error(self, text):
        run_on_ui_thread(lambda: BulletinHelper.show_error(text))

    def _bg(self, fn):
        t = threading.Thread(target=fn)
        t.daemon = True
        t.start()

    # ---------------- dex ----------------
    def _ensure_trim_method(self):
        if getattr(self, "_trim_method", None) is not None:
            return self._trim_method
        if getattr(self, "_entry", None) is None:
            self._entry = self._load_entry()
        method = None
        for cand in self._entry.getDeclaredMethods():
            try:
                if str(cand.getName()) == "trim" and len(cand.getParameterTypes()) == 3:
                    method = cand
                    break
            except Exception:
                continue
        if method is None:
            raise RuntimeError("TrimPipeline.trim not found")
        self._trim_method = method
        return method

    def _load_entry(self):
        ctx = jclass("org.telegram.messenger.ApplicationLoader").applicationContext
        code_dir = str(ctx.getCodeCacheDir().getAbsolutePath())
        data = _blob("dex", DEX_B64)[0]
        h = hashlib.md5(data).hexdigest()[:10]
        dex_path = os.path.join(code_dir, "switch_cut_%s.dex" % h)
        if not os.path.exists(dex_path):
            with open(dex_path, "wb") as f:
                f.write(data)
            os.chmod(dex_path, 0o400)  # Android 14+: загружаемый dex обязан быть read-only
        else:
            try:
                if (os.stat(dex_path).st_mode & 0o777) != 0o400:
                    os.chmod(dex_path, 0o400)
            except Exception:
                pass
        System = jclass("java.lang.System")
        props = System.getProperties()
        reg_key = "switch_cut.loader.v2.%s" % h
        loader = props.get(reg_key)
        if loader is None:
            try:
                sdk = int(jclass("android.os.Build").VERSION.SDK_INT)
            except Exception:
                sdk = 0
            if sdk >= 27:
                loader = jclass("dalvik.system.DelegateLastClassLoader")(
                    dex_path, None, ctx.getClassLoader())
                kind = "DelegateLastClassLoader"
            else:
                boot = jclass("java.lang.ClassLoader").getSystemClassLoader().getParent()
                loader = jclass("dalvik.system.DexClassLoader")(
                    dex_path, code_dir, None, boot)
                kind = "DexClassLoader"
            props.put(reg_key, loader)
            self._log("dex-загрузчик: %s (%s)" % (kind, reg_key))
        entry = loader.loadClass("wq.switchcut.TrimPipeline")
        self._log("dex загружен: %d КБ" % (len(data) // 1024))
        return entry

    # ---------------- хуки ----------------
    def _hook_all(self):
        for name, fn in (
                ("prepareSendingVideo", self._hook_prepare),
                ("камера", self._hook_camera),
                ("кодировщик", self._hook_encoder),
                ("Camera2", self._hook_session),
                ("свои файлы", self._hook_own_paths)):
            try:
                fn()
            except Exception:
                self._log("хуки (%s): %s" % (name, traceback.format_exc()[-500:]))

    def _hook_prepare(self):
        cnt = 0
        try:
            Class = jclass("java.lang.Class")
            cls = Class.forName("org.telegram.messenger.SendMessagesHelper")
            hook = _PrepareHook(self)
            for m in cls.getDeclaredMethods():
                if str(m.getName()) == "prepareSendingVideo":
                    try:
                        res = self.hook_method(m, hook)
                        if res is None:
                            self._log("hook prepareSendingVideo не поставлен (hook_method=None)")
                        else:
                            self._hooked.append(m)
                            cnt += 1
                    except Exception:
                        self._log("hook prepareSendingVideo: " + traceback.format_exc()[-300:])
        except Exception:
            self._log("SendMessagesHelper: " + traceback.format_exc()[-300:])
        self._log("хуков prepareSendingVideo: %d" % cnt)

    def _hook_camera(self):
        try:
            Class = jclass("java.lang.Class")
        except Exception:
            self._log("хуки камеры: " + traceback.format_exc()[-300:])
            return
        cnt = 0
        for cname in ("org.telegram.ui.Components.InstantCameraView",
                      "org.telegram.ui.Components.InstantCameraView2",
                      "org.telegram.ui.Components.InstantCameraViewBase"):
            short = cname.split(".")[-1]
            try:
                cls = Class.forName(cname)
            except Exception as exc:
                self._log("класс камеры не найден: %s (%s)" % (short, exc))
                continue
            try:
                for m in cls.getDeclaredMethods():
                    n = str(m.getName())
                    hook = None
                    if n == "send":
                        hook = _CamHook(self)
                    elif n == "showCamera":
                        hook = _CamShowHook(self)
                    elif n == "togglePause" and cname.endswith(".InstantCameraView"):
                        hook = _LegacyToggleHook(self)
                    elif n == "setupVideoPlayer":
                        hook = _VideoPlayerHook(self)
                    elif n in ("switchCamera", "switchCameraX"):
                        hook = _CamSwitchHook(self)
                    elif n in ("destroy", "cancel"):
                        hook = _CamStopHook(self)
                    else:
                        continue
                    try:
                        res = self.hook_method(m, hook)
                        if res is None:
                            self._log("hook %s.%s не поставлен (hook_method=None)" % (short, n))
                        else:
                            cnt += 1
                    except Exception as exc:
                        self._log("hook %s.%s: %s" % (short, n, exc))
            except Exception:
                self._log(short + ": " + traceback.format_exc()[-300:])
        self._log("хуков камеры: %d" % cnt)

    def _hook_encoder(self):
        try:
            Class = jclass("java.lang.Class")
        except Exception:
            self._log("хуки кодировщика: " + traceback.format_exc()[-300:])
            return
        try:
            cls = Class.forName("org.telegram.ui.Components.InstantCameraView$EncoderRenderer")
        except Exception:
            self._log("EncoderRenderer не найден")
            return
        cnt = 0
        for m in cls.getDeclaredMethods():
            n = str(m.getName())
            try:
                argc = len(m.getParameterTypes())
            except Exception:
                continue
            hook = None
            if n == "onEncoderSurfaceCreated" and argc == 2:
                hook = _EncoderSurfaceHook(self)
            elif n == "onEncoderSurfaceDestroyed" and argc == 0:
                hook = _EncoderDestroyHook(self)
            else:
                continue
            try:
                res = self.hook_method(m, hook)
                if res is None:
                    self._log("hook EncoderRenderer.%s не поставлен (hook_method=None)" % n)
                else:
                    cnt += 1
            except Exception as exc:
                self._log("hook EncoderRenderer.%s: %s" % (n, exc))
        self._log("хуков кодировщика: %d" % cnt)

    def _hook_session(self):
        try:
            Class = jclass("java.lang.Class")
        except Exception:
            self._log("хуки Camera2: " + traceback.format_exc()[-300:])
            return
        try:
            cls = Class.forName("org.telegram.utils.recorder.round.RoundVideoSession")
        except Exception:
            self._log("RoundVideoSession не найден")
            return
        cnt = 0
        for m in cls.getDeclaredMethods():
            n = str(m.getName())
            try:
                argc = len(m.getParameterTypes())
            except Exception:
                continue
            hook = None
            if n == "start" and argc == 0:
                hook = _SessionStartHook(self)
            elif n == "pauseRecording" and argc == 0:
                hook = _SessionPauseHook(self)
            elif n == "resumeRecording" and argc == 0:
                hook = _SessionResumeHook(self)
            elif n == "handleRecordingStarted" and argc == 0:
                hook = _SessionStartedHook(self)
            elif n in ("finish", "cancel", "release"):
                hook = _SessionLifecycleHook(self)
            else:
                continue
            try:
                res = self.hook_method(m, hook)
                if res is None:
                    self._log("hook RoundVideoSession.%s не поставлен (hook_method=None)" % n)
                else:
                    cnt += 1
            except Exception as exc:
                self._log("hook RoundVideoSession.%s: %s" % (n, exc))
        self._log("хуков Camera2: %d" % cnt)

    def _hook_own_paths(self):
        try:
            Class = jclass("java.lang.Class")
        except Exception:
            self._log("хуки своих файлов: " + traceback.format_exc()[-300:])
            return
        cnt = 0
        for cname, mname, kind in (
                ("org.telegram.ui.Components.TelegramRoundVideoUpload",
                 "onOutputStarted", "output"),
                ("org.telegram.ui.Components.InstantCameraView2",
                 "completeSend", "complete")):
            short = cname.split(".")[-1]
            try:
                cls = Class.forName(cname)
                hook = _OwnPathHook(self, kind)
                for m in cls.getDeclaredMethods():
                    if str(m.getName()) == mname:
                        try:
                            res = self.hook_method(m, hook)
                            if res is None:
                                self._log("hook %s.%s не поставлен (hook_method=None)" % (short, mname))
                            else:
                                self._hooked.append(m)
                                cnt += 1
                        except Exception as exc:
                            self._log("hook %s.%s: %s" % (short, mname, exc))
            except Exception as exc:
                self._log("класс %s не найден: %s" % (short, exc))
        self._log("хуков своих файлов: %d" % cnt)

    # ---------------- запись: время и паузы ----------------
    def _recording_elapsed(self):
        t0 = getattr(self, "_recording_t0", None)
        if t0 is None:
            return None
        now = getattr(self, "_recording_paused_at", None)
        if now is None:
            now = time.monotonic()
        paused = float(getattr(self, "_recording_paused_total", 0.0) or 0.0)
        return max(0.0, now - t0 - paused)

    def _start_session(self):
        self._ensure_state()
        self._recording = True
        self._just_finished = False
        self._rec_paused = False
        self._legacy_resuming = False
        self._c2_pause_pending = False
        self._recording_t0 = time.monotonic()
        self._recording_paused_at = None
        self._recording_paused_total = 0.0
        self._camera_switches = []
        self._log("запись начата")

    def _finish_session(self):
        self._ensure_state()
        if not getattr(self, "_recording", False):
            return
        elapsed = self._recording_elapsed()
        if elapsed is None:
            elapsed = 0.0
        snap = (max(0.0, float(elapsed)),
                list(getattr(self, "_camera_switches", None) or []))
        now = time.monotonic()
        with self._snap_lock:
            self._last_snapshot = snap
            ps = self._path_snapshots
            for key in list(self._session_candidate_paths):
                ps[key] = (snap, now)
            self._session_candidate_paths.clear()
            if len(ps) > SNAP_MAX or any(now - v[1] > OWN_PATH_TTL_SEC for v in ps.values()):
                items = sorted(ps.items(), key=lambda kv: kv[1][1])
                for k, (_s, t) in items:
                    if now - t > OWN_PATH_TTL_SEC or len(ps) > SNAP_MAX:
                        ps.pop(k, None)
        self._recording = False
        self._just_finished = True
        self._rec_paused = False
        self._recording_paused_at = None
        self._legacy_resuming = False
        self._c2_pause_pending = False
        self._log("запись завершена: %.2f с, смен камеры: %d" % (
            snap[0], len(snap[1])))

    def _mark_pause(self, paused):
        if getattr(self, "_recording_t0", None) is None:
            return
        if paused:
            if getattr(self, "_recording_paused_at", None) is None:
                self._recording_paused_at = time.monotonic()
        elif getattr(self, "_recording_paused_at", None) is not None:
            now = time.monotonic()
            self._recording_paused_total = float(
                getattr(self, "_recording_paused_total", 0.0) or 0.0
            ) + max(0.0, now - self._recording_paused_at)
            self._recording_paused_at = None

    def _record_switch(self):
        if not getattr(self, "_recording", False):
            self._log("смена камеры до старта записи, пропускаю")
            return
        elapsed = self._recording_elapsed()
        if elapsed is None:
            self._log("смена камеры: нет времени старта записи")
            return
        elapsed = max(0.0, float(elapsed))
        switches = getattr(self, "_camera_switches", None)
        if switches is None:
            switches = []
            self._camera_switches = switches
        if switches and abs(float(switches[-1]) - elapsed) < 0.02:
            return
        switches.append(elapsed)
        self._log("смена камеры записана: %.3f с" % elapsed)

    def _snapshot_for_path(self, path):
        self._ensure_state()
        base = self._base_owned_path(str(path))
        key = self._abs_key(base)
        raw_key = self._abs_key(str(path))
        with self._snap_lock:
            for k in (key, raw_key):
                hit = self._path_snapshots.get(k)
                if hit is not None:
                    return hit[0]
            last = self._last_snapshot
            if last is not None:
                now = time.monotonic()
                self._path_snapshots.setdefault(key, (last, now))
                self._path_snapshots.setdefault(raw_key, (last, now))
                return last
        elapsed = self._recording_elapsed()
        if elapsed is not None:
            return (float(elapsed),
                    list(getattr(self, "_camera_switches", None) or []))
        return (0.0, [])

    # ---------------- параметры обрезки ----------------
    def _switch_cut_ms(self):
        try:
            value = float(str(self.get_setting(
                "switch_cut", SWITCH_CUT_DEFAULT)).replace(",", "."))
        except Exception:
            value = float(SWITCH_CUT_DEFAULT)
        if value != value:
            value = float(SWITCH_CUT_DEFAULT)
        value = max(0.0, min(SWITCH_CUT_MAX_SEC, value))
        return int(round(value * 1000.0))

    def _camera_switch_spec(self, times):
        cap_ms = self._switch_cut_ms()
        if cap_ms <= 0 or not times:
            return ""
        return "%d;%s" % (cap_ms, ";".join("%.3f" % t for t in times))

    def _recording_trim_spec(self, duration, snapshot):
        duration = float(duration or 0.0)
        if duration <= 0.0:
            return ""
        total = 0.0
        raw = []
        if snapshot:
            total = float(snapshot[0] or 0.0)
            raw = list(snapshot[1] or [])
        if not raw:
            return ""
        scale = 1.0
        if duration > 0.05 and total > 0.05:
            scale = duration / total
        times = []
        for started in raw:
            try:
                at = max(0.0, float(started) * scale)
            except Exception:
                continue
            if at >= duration - 0.02:
                continue
            if times and at - times[-1] < 0.05:
                continue
            times.append(at)
        return self._camera_switch_spec(times)

    def _part_trim_spec(self, offset, part_dur, total_dur, snapshot):
        part_dur = float(part_dur or 0.0)
        offset = float(offset or 0.0)
        if part_dur <= 0.0:
            return ""
        total = 0.0
        raw = []
        if snapshot:
            total = float(snapshot[0] or 0.0)
            raw = list(snapshot[1] or [])
        if not raw:
            return ""
        total_dur = float(total_dur or 0.0)
        scale = 1.0
        if total_dur > 0.05 and total > 0.05:
            scale = total_dur / total
        times = []
        for started in raw:
            try:
                at = max(0.0, float(started) * scale)
            except Exception:
                continue
            if at < offset - 0.001:
                continue
            if at >= offset + part_dur - 0.02:
                continue
            rel = max(0.0, at - offset)
            if times and rel - times[-1] < 0.05:
                continue
            times.append(rel)
        return self._camera_switch_spec(times)

    # ---------------- владение файлами ----------------
    def _own_path_text(self, value):
        if value is None:
            return None
        if isinstance(value, os.PathLike):
            try:
                value = os.fspath(value)
            except Exception:
                return None
        if isinstance(value, bytes):
            try:
                value = value.decode("utf-8", "replace")
            except Exception:
                return None
        if not isinstance(value, str):
            for name in ("getAbsolutePath", "getPath"):
                fn = getattr(value, name, None)
                if fn is not None:
                    try:
                        value = fn()
                        break
                    except Exception:
                        pass
            else:
                try:
                    cls = str(value.getClass().getName())
                except Exception:
                    cls = ""
                if cls != "java.io.File":
                    return None
                value = str(value)
        text = str(value or "").strip()
        return text or None

    def _abs_key(self, path):
        try:
            return os.path.abspath(str(path))
        except Exception:
            return str(path)

    def _base_owned_path(self, path):
        text = str(path)
        if text.endswith(".facemask.mp4"):
            return text[:-len(".facemask.mp4")] + ".mp4"
        return text

    def _remember_own_path(self, path):
        self._ensure_state()
        text = self._own_path_text(path)
        if not text:
            return
        key = self._abs_key(text)
        now = time.monotonic()
        with self._own_paths_lock:
            own = self._own_paths
            added = key not in own
            own[key] = now
            if len(own) > OWN_PATH_MAX:
                for old_key in sorted(own, key=own.get)[:len(own) - OWN_PATH_MAX]:
                    own.pop(old_key, None)
            expired = [k for k, t in own.items() if now - t > OWN_PATH_TTL_SEC]
            for k in expired:
                own.pop(k, None)
        with self._snap_lock:
            if (getattr(self, "_recording", False)
                    or not getattr(self, "_just_finished", False)
                    or self._last_snapshot is None):
                self._session_candidate_paths.add(key)
            else:
                self._path_snapshots[key] = (self._last_snapshot, now)
        if added:
            self._log("свой файл: %s" % os.path.basename(text))

    def _remember_own_file(self, value):
        self._remember_own_path(value)

    def _remember_view_files(self, view):
        if view is None:
            return
        for name in ("cameraFile", "encoderFile", "previewFile"):
            try:
                value = self._get_field_value(view, name)
            except Exception:
                value = None
            if value is not None:
                self._remember_own_file(value)

    def _is_own_round_path(self, path):
        self._ensure_state()
        text = self._own_path_text(path)
        if not text:
            return False
        if text.lower().endswith(".switchcut.mp4"):
            return False
        base = self._base_owned_path(text)
        if os.path.basename(base).lower().endswith(".switchcut.mp4"):
            return False
        if _PART_RE.match(os.path.basename(base)):
            return True
        keys = (self._abs_key(text), self._abs_key(base))
        with self._own_paths_lock:
            own = self._own_paths
            return any(k in own for k in keys)

    # ---------------- разбор частей и mp4 ----------------
    def _part_info(self, path):
        name = os.path.basename(str(path))
        if name.endswith(".facemask.mp4"):
            name = name[:-len(".facemask.mp4")] + ".mp4"
        m = _PART_RE.match(name)
        if not m:
            return None
        return m.group(1), int(m.group(2))

    def _part_layout(self, path):
        """(смещение, полная длительность) части ur_<id>_part_NNN.mp4."""
        info = self._part_info(path)
        if info is None:
            return None
        pid, idx = info
        folder = os.path.dirname(str(path))
        try:
            names = os.listdir(folder)
        except Exception:
            names = []
        durs = {}
        for name in names:
            m = _PART_RE.match(name)
            if not m or m.group(1) != pid:
                continue
            try:
                durs[int(m.group(2))] = self._mp4_duration(
                    os.path.join(folder, name))
            except Exception:
                continue
        if all(durs.get(i, 0.0) > 0.0 for i in range(1, idx)):
            offset = sum(durs[i] for i in range(1, idx))
        else:
            # Fallback to the 59 s segment length from fix.plugin.
            offset = (idx - 1) * 59.0
        total = sum(v for v in durs.values() if v > 0.0)
        if total <= offset:
            total = offset + max(durs.get(idx, 0.0), 59.0)
        return offset, total

    def _mp4_duration(self, path):
        """Длительность видео из moov/mvhd (сек). 0.0, если не удалось прочитать."""
        try:
            size = os.path.getsize(path)

            def boxes(start, end):
                pos = start
                with open(path, "rb") as f:
                    while pos + 8 <= end:
                        f.seek(pos)
                        h = f.read(8)
                        if len(h) < 8:
                            break
                        sz = int.from_bytes(h[:4], "big")
                        typ = h[4:8]
                        hdr = 8
                        if sz == 1:
                            h = f.read(8)
                            if len(h) < 8:
                                break
                            sz = int.from_bytes(h, "big")
                            hdr = 16
                        elif sz == 0:
                            sz = end - pos
                        if sz < hdr:
                            break
                        yield pos, sz, typ, hdr
                        pos += sz

            for pos, sz, typ, hdr in boxes(0, size):
                if typ != b"moov":
                    continue
                for p2, s2, t2, h2 in boxes(pos + hdr, pos + sz):
                    if t2 != b"mvhd":
                        continue
                    with open(path, "rb") as f:
                        f.seek(p2 + h2)
                        data = f.read(min(s2 - h2, 40))
                    if len(data) < 20:
                        continue
                    ver = data[0]
                    if ver == 1 and len(data) >= 32:
                        ts = int.from_bytes(data[20:24], "big")
                        dur = int.from_bytes(data[24:32], "big")
                    else:
                        ts = int.from_bytes(data[12:16], "big")
                        dur = int.from_bytes(data[16:20], "big")
                    if ts > 0:
                        return dur / float(ts)
        except Exception:
            pass
        return 0.0

    def _mp4_ready(self, path):
        """Файл дописан: верхнеуровневые боксы идут встык до конца файла и среди них есть moov."""
        try:
            size = os.path.getsize(path)
            have_moov = False
            pos = 0
            with open(path, "rb") as f:
                while pos + 8 <= size:
                    f.seek(pos)
                    h = f.read(8)
                    sz = int.from_bytes(h[:4], "big")
                    typ = h[4:8]
                    if sz == 1:
                        sz = int.from_bytes(f.read(8), "big")
                    elif sz == 0:
                        sz = size - pos
                    if sz < 8 or not all(32 <= c < 127 for c in typ):
                        return False
                    if typ == b"moov":
                        have_moov = True
                    pos += sz
            return have_moov and pos == size
        except Exception:
            return False

    def _wait_ready(self, path, timeout=30.0):
        t0 = time.time()
        last = -1
        while time.time() - t0 < timeout:
            ok = self._mp4_ready(path)
            sz = os.path.getsize(path) if os.path.exists(path) else -1
            if ok and sz == last:
                return True
            last = sz
            time.sleep(0.15)
        self._log("файл так и не дописан за %.0f с" % timeout)
        return False

    # ---------------- хук отправки ----------------
    def _find_args(self, args):
        info_i = path_i = None
        for i in range(len(args)):
            a = args[i]
            if a is None:
                continue
            cn = _cls_name(a)
            if cn.endswith("VideoEditedInfo"):
                info_i = i
            elif path_i is None and cn == "java.lang.String":
                t = str(a)
                if t.lower().endswith(".mp4") and os.path.exists(t):
                    path_i = i
        return info_i, path_i

    def _is_own_resend(self):
        if not getattr(self, "_passthrough", False):
            return False
        tid = getattr(self, "_passthrough_tid", None)
        return tid is None or tid == threading.current_thread().ident

    def _on_prepare_video(self, param):
        self._ensure_state()
        self._log("prepareSendingVideo: хук вызван")
        if self._is_own_resend():
            self._log("  -> повторный вызов после обрезки, пропускаю")
            return
        if not self.get_setting("enabled", True):
            self._log("  -> плагин выключен в настройках")
            return
        args = param.args or []
        n = len(args)
        names = [(_cls_name(args[i]) if args[i] is not None else "null")
                 for i in range(n)]
        self._log("prepareSendingVideo (%d арг.): %s" % (
            n, ", ".join(x.split(".")[-1] for x in names)))
        info_i, path_i = self._find_args(args)
        info = args[info_i] if info_i is not None else None
        is_round = False
        if info is not None:
            try:
                is_round = bool(info.roundVideo)
            except Exception:
                self._log("  -> нет поля roundVideo: "
                          + traceback.format_exc()[-200:])
        if not is_round:
            self._log("  -> это не кружок (roundVideo=false), пропускаю")
            return
        if path_i is None:
            self._log("  -> не нашёл путь к существующему mp4 среди аргументов")
            return
        path = str(args[path_i])
        self._log("  -> кружок: %s" % path)
        if not self._is_own_round_path(path):
            with self._own_paths_lock:
                own_n = len(self._own_paths)
            with self._snap_lock:
                snap_n = len(self._path_snapshots)
            self._log("  -> чужой кружок, не обрезаю (своих путей: %d, снимков: %d): %s" % (
                own_n, snap_n, path))
            return
        if self._switch_cut_ms() <= 0:
            self._log("  -> обрезка выключена (switch_cut=0)")
            return
        if getattr(self, "_recording", False):
            self._finish_session()
        snap = self._snapshot_for_path(path)
        if not snap or not snap[1]:
            self._log("  -> смен камеры не было, обрезка не нужна")
            return
        self._log("  -> смены камеры: %s" % (list(snap[1]),))
        saved = [args[i] for i in range(len(args))]
        job = {
            "path": path,
            "path_i": path_i,
            "info": info,
            "method": param.method,
            "saved": saved,
        }
        start_worker = self._enqueue_send_job(job)
        if start_worker is None:
            self._log("  -> уже идёт обрезка этого файла, пропускаю")
            return
        param.setResult(None)
        self._info("Обрезаю зависание после смены камеры...")
        if start_worker:
            self._bg(self._run_send_queue)

    def _enqueue_send_job(self, job):
        lock = getattr(self, "_send_queue_lock", None)
        if lock is None:
            lock = threading.Lock()
            self._send_queue_lock = lock
        with lock:
            jobs = getattr(self, "_send_jobs", None)
            if jobs is None:
                jobs = []
                self._send_jobs = jobs
            path = job.get("path")
            if (getattr(self, "_send_active_path", None) == path
                    or any(j.get("path") == path for j in jobs)):
                return None
            jobs.append(job)
            if getattr(self, "_send_worker", False):
                return False
            self._send_worker = True
            return True

    def _run_send_queue(self):
        while True:
            lock = getattr(self, "_send_queue_lock", None)
            if lock is None:
                self._send_worker = False
                self._busy = False
                self._send_active_path = None
                return
            with lock:
                jobs = getattr(self, "_send_jobs", None) or []
                if not jobs:
                    self._send_worker = False
                    self._send_active_path = None
                    self._busy = False
                    return
                job = jobs.pop(0)
                self._send_active_path = job.get("path")
                self._busy = True
            try:
                self._process_send_job(job)
            except Exception:
                self._log("очередь обрезки: " + traceback.format_exc()[-500:])

    def _trim_video(self, src, dst, spec):
        try:
            method = self._ensure_trim_method()
            res = method.invoke(None, str(src), str(dst), str(spec))
            if res is None:
                return ""
            text = str(res)
            return "" if text in ("", "None") else text
        except Exception:
            err = traceback.format_exc()[-400:]
            self._log("ошибка вызова trim: " + err)
            return err

    def _fallback_saved(self, job, saved, info):
        path = job["path"]
        fb = path
        # Facemask принимает любую часть ur_* за свой кружок; при ошибке
        # отправляем копию под другим именем, чтобы не запустить маску заново.
        if _PART_RE.match(os.path.basename(path)):
            cand = path[:-4] + ".switchcut_orig.mp4"
            try:
                shutil.copyfile(path, cand)
                fb = cand
            except Exception:
                self._log("резервная копия части: " + traceback.format_exc()[-300:])
        if fb == path:
            return saved
        out = list(saved)
        path_i = job.get("path_i")
        if isinstance(path_i, int) and 0 <= path_i < len(out):
            out[path_i] = fb
        try:
            if info is not None:
                info.originalPath = fb
        except Exception:
            pass
        return out

    def _process_send_job(self, job):
        path = job["path"]
        info = job["info"]
        method = job["method"]
        saved = job["saved"]
        t0 = time.time()
        wait_sec = 0.0
        proc_sec = 0.0
        resend_saved = saved
        err = ""
        noop = False
        try:
            tw = time.time()
            if not self._wait_ready(path):
                err = "запись кружка не завершилась (нет moov)"
            else:
                wait_sec = time.time() - tw
                duration = self._mp4_duration(path)
                layout = self._part_layout(path)
                snap = self._snapshot_for_path(path)
                if layout is not None:
                    total_dur = max(layout[1], layout[0] + duration)
                    spec = self._part_trim_spec(
                        layout[0], duration, total_dur, snap)
                    self._log("часть: смещение %.1f с, длительность %.1f с, всего %.1f с" % (
                        layout[0], duration, total_dur))
                else:
                    spec = self._recording_trim_spec(duration, snap)
                if not spec:
                    self._log("обрезка не нужна: нет подходящих смен камеры")
                    noop = True
                else:
                    self._log("обрезка после смены камеры: " + spec)
                    tmp = path[:-4] + ".switchcut.mp4"
                    tp = time.time()
                    err = self._trim_video(path, tmp, spec)
                    proc_sec = time.time() - tp
                    if not err and (not os.path.exists(tmp)
                                    or os.path.getsize(tmp) < 1000):
                        err = "пустой результат обрезки"
                    if not err:
                        path_i = job.get("path_i")
                        if isinstance(path_i, int) and 0 <= path_i < len(saved):
                            resend_saved = list(saved)
                            resend_saved[path_i] = tmp
                        try:
                            tmp_size = os.path.getsize(tmp)
                            if info is not None:
                                info.estimatedSize = tmp_size
                                # We resend the finished copy, not the file the
                                # encoder is still writing; clear notReadyYet so
                                # the send path cannot wait forever / ANR.
                                info.notReadyYet = False
                                info.originalPath = tmp
                            self._log("отправляю обрезанный файл %s, %d КБ (оригинал не тронут)" % (
                                os.path.basename(tmp), tmp_size // 1024))
                            self._info("Смена камеры обрезана")
                        except Exception:
                            self._log("не удалось подготовить обрезанный файл: "
                                      + traceback.format_exc()[-400:])
        except Exception:
            err = traceback.format_exc()[-500:]
        total = time.time() - t0
        if proc_sec > 0.0:
            self._log("обрезка: ожидание %.2f с, обработка %.2f с, всего %.2f с" % (
                wait_sec, proc_sec, total))
        if err:
            self._log("обрезка не удалась: " + str(err))
            self._error("Обрезка не удалась, отправляю как есть: " + str(err)[:100])
            try:
                if info is not None:
                    info.notReadyYet = False
                    if os.path.exists(path):
                        info.estimatedSize = os.path.getsize(path)
            except Exception:
                pass
            resend_saved = self._fallback_saved(job, saved, info)
        elif noop:
            try:
                if info is not None:
                    info.notReadyYet = False
                    if os.path.exists(path):
                        info.estimatedSize = os.path.getsize(path)
            except Exception:
                pass
            resend_saved = self._fallback_saved(job, saved, info)
        run_on_ui_thread(lambda: self._resend(method, resend_saved))

    # ---------------- повторная отправка ----------------
    def _box(self, tname, v):
        try:
            # java.j* wrappers are essential: Chaquopy would box a Python int
            # as Long and fail Method.invoke for primitive parameters.
            if tname in ("long", "java.lang.Long"):
                return jlong(int(v))
            if tname in ("int", "java.lang.Integer"):
                return jint(int(v))
            if tname in ("boolean", "java.lang.Boolean"):
                return jboolean(bool(v))
            if tname in ("float", "java.lang.Float"):
                return jfloat(float(v))
            if tname in ("double", "java.lang.Double"):
                return jdouble(float(v))
        except Exception:
            self._log("боксинг %s не удался: %s" % (
                tname, traceback.format_exc()[-200:]))
        return v

    def _resend(self, method, saved):
        self._passthrough = True
        self._passthrough_tid = threading.current_thread().ident
        t0 = time.time()
        try:
            if method is not None:
                try:
                    types = [str(t.getName()) for t in method.getParameterTypes()]
                    boxed = [
                        self._box(types[i], saved[i])
                        if i < len(types) and saved[i] is not None else saved[i]
                        for i in range(len(saved))
                    ]
                    method.setAccessible(True)
                    method.invoke(None, *boxed)
                    self._log("отправка запущена повторно (Method.invoke, %.0f мс)" % (
                        (time.time() - t0) * 1000.0))
                    return
                except Exception:
                    self._log("Method.invoke не сработал: "
                              + traceback.format_exc()[-700:])
            try:
                jclass("org.telegram.messenger.SendMessagesHelper").prepareSendingVideo(*saved)
                self._log("отправка запущена повторно (прямой вызов, %.0f мс)" % (
                    (time.time() - t0) * 1000.0))
            except Exception:
                self._log("прямой вызов не удался: " + traceback.format_exc()[-500:])
                self._error("Не удалось отправить кружок после обрезки (см. лог)")
        finally:
            self._passthrough = False
            self._passthrough_tid = None

    # ---------------- рефлексия полей/методов ----------------
    def _find_field(self, obj, name):
        if obj is None:
            return None
        try:
            cls = obj.getClass()
        except Exception:
            return None
        while cls is not None:
            try:
                for field in cls.getDeclaredFields():
                    try:
                        if str(field.getName()) == name:
                            field.setAccessible(True)
                            return field
                    except Exception:
                        continue
            except Exception:
                pass
            try:
                cls = cls.getSuperclass()
            except Exception:
                break
            if cls is not None:
                try:
                    if str(cls.getName()).startswith(("java.", "android.")):
                        break
                except Exception:
                    pass
        return None

    def _get_field_value(self, obj, name):
        field = self._find_field(obj, name)
        if field is None:
            return None
        try:
            return field.get(obj)
        except Exception:
            return None

    def _find_noarg(self, obj, name):
        if obj is None:
            return None
        try:
            cls = obj.getClass()
        except Exception:
            return None
        while cls is not None:
            try:
                for m in cls.getDeclaredMethods():
                    try:
                        if str(m.getName()) == name and len(m.getParameterTypes()) == 0:
                            m.setAccessible(True)
                            return m
                    except Exception:
                        continue
            except Exception:
                pass
            try:
                cls = cls.getSuperclass()
            except Exception:
                break
            if cls is not None:
                try:
                    if str(cls.getName()).startswith(("java.", "android.")):
                        break
                except Exception:
                    pass
        return None

    def _find_boolean_field(self, obj, name):
        field = self._find_field(obj, name)
        if field is None:
            return None
        try:
            if str(field.getType().getName()) == "boolean":
                return field
        except Exception:
            pass
        return None

    def _camera_switch_will_act(self, view, name):
        """False if the host switchCamera/switchCameraX would reject/no-op."""
        if view is None:
            return True

        def read(obj, field_name):
            try:
                field = self._find_field(obj, field_name)
            except Exception:
                field = None
            if field is not None:
                try:
                    return True, self._get_field_value(obj, field_name)
                except Exception:
                    return False, None
            if hasattr(obj, field_name):
                try:
                    return True, getattr(obj, field_name)
                except Exception:
                    pass
            return False, None

        def call_bool(obj, method_name):
            try:
                method = self._find_noarg(obj, method_name)
            except Exception:
                method = None
            if method is not None:
                try:
                    return bool(method.invoke(obj))
                except Exception:
                    pass
            fn = getattr(obj, method_name, None)
            if callable(fn):
                try:
                    return bool(fn())
                except Exception:
                    pass
            return None

        try:
            cname = str(view.getClass().getName())
        except Exception:
            cname = ""
        if name == "switchCamera" and "InstantCameraView2" in cname:
            for field_name in ("session", "stateInfo", "capabilities"):
                present, value = read(view, field_name)
                if present and value is None:
                    return False
            present, info = read(view, "stateInfo")
            if present and info is not None:
                if call_bool(info, "canControlCamera") is False:
                    return False
            present, flipping = read(view, "cameraFlipInProgress")
            if present and bool(flipping):
                return False
            return True
        has_ucx, use_camera_x = read(view, "useCameraX")
        if name == "switchCameraX":
            if has_ucx and not bool(use_camera_x):
                return False
            return True
        if has_ucx and bool(use_camera_x):
            # switchCamera delegates to switchCameraX; let the inner hook own it.
            return False
        has_thread, thread = read(view, "cameraThread")
        if has_thread and thread is None:
            return False
        return True
