import pytest

import facemask as fm

QUAD = """# comment
mtllib x.mtl
v 0 0 0
v 1 0 0
v 1 1 0
v 0 1 0
v 9 9 9
vn 0 0 1
vt 0 0
vt 1 0
vt 1 1
vt 0 1
usemtl m
f 1/1/1 2/2/1 3/3/1 4/4/1
"""


def test_quad_triangulated_and_cleaned():
    new, st = fm.obj_optimize(QUAD)
    assert st["tris_in"] == 2 and st["tris_out"] == 2
    assert st["v_in"] == 5 and st["v_out"] == 4          # неиспользуемая вершина выброшена
    assert "vn " not in new and "mtllib" not in new and "usemtl" not in new
    assert "9 9 9" not in new
    assert sum(1 for ln in new.splitlines() if ln.startswith("f ")) == 2
    for ln in new.splitlines():
        if ln.startswith("f "):
            assert len(ln.split()) == 4                  # только треугольники


def test_negative_indices():
    obj = "v 0 0 0\nv 1 0 0\nv 0 1 0\nf -3 -2 -1\n"
    new, st = fm.obj_optimize(obj)
    assert st["tris_out"] == 1
    assert "f 1 2 3" in new


def test_welding_duplicates():
    obj = ("v 0 0 0\nv 1 0 0\nv 0 1 0\n"
           "v 0 0 0\nv 1 0 0\nv 0 1 0\n"
           "f 1 2 3\nf 4 5 6\n")
    new, st = fm.obj_optimize(obj)
    assert st["v_out"] == 3                              # сварка по квантованной позиции
    assert st["tris_out"] == 1                           # дубль грани удалён


def test_no_uv_faces_plain():
    obj = "v 0 0 0\nv 1 0 0\nv 0 1 0\nf 1//1 2//1 3//1\n"
    new, _ = fm.obj_optimize(obj)
    assert "f 1 2 3" in new and "vt " not in new


def test_empty_raises():
    with pytest.raises(ValueError):
        fm.obj_optimize("v 0 0 0\n")


def _grid(n):
    lines = []
    for y in range(n):
        for x in range(n):
            lines.append("v %d %d 0" % (x, y))
    for y in range(n - 1):
        for x in range(n - 1):
            a = y * n + x + 1
            b = a + 1
            c = a + n
            d = c + 1
            lines.append("f %d %d %d" % (a, b, c))
            lines.append("f %d %d %d" % (b, d, c))
    return "\n".join(lines)


def test_heavy_mesh_decimated():
    obj = _grid(150)                                     # 44402 треугольника > порога 30000
    new, st = fm.obj_optimize(obj)
    assert st["tris_in"] == 2 * 149 * 149
    assert st["decimated"] is True
    assert st["tris_out"] < st["tris_in"]
    assert st["tris_out"] <= fm.OBJ_MAX_TRIS
    assert st["v_out"] < st["v_in"]


def test_light_mesh_not_decimated():
    new, st = fm.obj_optimize(_grid(20))
    assert st["decimated"] is False
    assert st["tris_out"] == st["tris_in"]


def test_quantization_short_numbers():
    obj = "v 0.123456789 1.000000001 0\nv 1 0 0\nv 0 1 0\nf 1 2 3\n"
    new, _ = fm.obj_optimize(obj)
    assert "v 0.12346 1 0" in new


def test_anchors_preserved_and_ignored_by_faces():
    obj = (
        "v 0 0 0\nv 1 0 0\nv 0 1 0\n"
        "v 9 9 9\n"                                   # обычная неиспользуемая — вон
        "v -1 -1 -1 # anchor\nv 1 1 1 # anchor\n"
        "f 1 2 3\n"
    )
    new, st = fm.obj_optimize(obj)
    assert st["anchors"] == 2
    assert st["v_in"] == 6 and st["v_out"] == 5       # 3 геом. + 2 якоря
    assert "9 9 9" not in new
    anchors = [ln for ln in new.splitlines() if ln.endswith("# anchor")]
    assert anchors == ["v -1 -1 -1 # anchor", "v 1 1 1 # anchor"]
    assert "f 1 2 3" in new
    # Повторная оптимизация идемпотентна и не теряет якоря.
    again, st2 = fm.obj_optimize(new)
    assert st2["anchors"] == 2 and st2["v_out"] == 5
    assert again.count("# anchor") == 2 and "f 1 2 3" in again


def test_negative_indices_count_anchors():
    # Всего 5 v-строк; -5..-3 указывают на первые три геометрические вершины.
    obj = (
        "v 0 0 0\nv 1 0 0\nv 0 1 0\n"
        "v -1 -1 -1 # anchor\nv 1 1 1 # anchor\n"
        "f -5 -4 -3\n"
    )
    new, st = fm.obj_optimize(obj)
    assert st["tris_out"] == 1 and "f 1 2 3" in new
    assert new.count("# anchor") == 2
    assert st["anchors"] == 2
