import gzip
import json
import struct
import zipfile

import pytest

import facemask as fm

PNG = b"\x89PNG\r\n\x1a\n" + b"fake-png-body"


def _gltf_dict(with_texture=True):
    pos = struct.pack("<9f", 0, 0, 0, 1, 0, 0, 0, 1, 0)
    uv = struct.pack("<6f", 0, 0, 1, 0, 0, 1)
    idx = struct.pack("<3H", 0, 1, 2)
    bin_blob = pos + uv + idx + (PNG if with_texture else b"")
    views = [
        {"buffer": 0, "byteOffset": 0, "byteLength": 36},
        {"buffer": 0, "byteOffset": 36, "byteLength": 24},
        {"buffer": 0, "byteOffset": 60, "byteLength": 6},
    ]
    g = {
        "asset": {"version": "2.0"},
        "scene": 0,
        "scenes": [{"nodes": [0]}],
        "nodes": [{"mesh": 0, "translation": [10, 0, 0]}],
        "meshes": [{"primitives": [{"attributes": {"POSITION": 0, "TEXCOORD_0": 1}, "indices": 2, "material": 0}]}],
        "materials": [{"pbrMetallicRoughness": {"baseColorTexture": {"index": 0}}}],
        "textures": [{"source": 0}],
        "images": [{"bufferView": 3, "mimeType": "image/png"}],
        "buffers": [{"byteLength": len(bin_blob)}],
        "bufferViews": views,
        "accessors": [
            {"bufferView": 0, "componentType": 5126, "count": 3, "type": "VEC3"},
            {"bufferView": 1, "componentType": 5126, "count": 3, "type": "VEC2"},
            {"bufferView": 2, "componentType": 5123, "count": 3, "type": "SCALAR"},
        ],
    }
    if with_texture:
        views.append({"buffer": 0, "byteOffset": 66, "byteLength": len(PNG)})
    else:
        g["materials"] = [{}]
        del g["textures"], g["images"]
    return g, bin_blob


def _write_glb(path, g, bin_blob):
    jb = json.dumps(g).encode()
    jb += b" " * ((4 - len(jb) % 4) % 4)
    bb = bin_blob + b"\x00" * ((4 - len(bin_blob) % 4) % 4)
    total = 12 + 8 + len(jb) + 8 + len(bb)
    data = struct.pack("<4sII", b"glTF", 2, total)
    data += struct.pack("<II", len(jb), 0x4E4F534A) + jb
    data += struct.pack("<II", len(bb), 0x004E4942) + bb
    path.write_bytes(data)


def test_glb_triangle_transform_uv_texture(tmp_path):
    g, bb = _gltf_dict()
    p = tmp_path / "model.glb"
    _write_glb(p, g, bb)
    st = fm.glb_import(str(p), str(tmp_path))
    assert st["triangles"] == 1 and st["vertices"] == 3
    assert st["texture"] == "texture.png"
    assert (tmp_path / "texture.png").read_bytes() == PNG
    obj = (tmp_path / "model.obj").read_text()
    assert "v 10 0 0" in obj          # translation ноды применена
    assert "v 11 0 0" in obj
    assert "vt 0 1" in obj            # V перевёрнут (glTF → OBJ)
    # результат сразу пригоден для prebake
    new, st2 = fm.obj_optimize(obj)
    assert st2["tris_out"] == 1


def test_glb_without_texture(tmp_path):
    g, bb = _gltf_dict(with_texture=False)
    p = tmp_path / "m.glb"
    _write_glb(p, g, bb)
    st = fm.glb_import(str(p), str(tmp_path))
    assert st["texture"] is None
    assert (tmp_path / "model.obj").exists()


def test_gltf_external_bin(tmp_path):
    g, bb = _gltf_dict(with_texture=False)
    g["buffers"] = [{"uri": "data.bin", "byteLength": len(bb)}]
    (tmp_path / "data.bin").write_bytes(bb)
    p = tmp_path / "scene.gltf"
    p.write_text(json.dumps(g))
    st = fm.glb_import(str(p), str(tmp_path))
    assert st["triangles"] == 1


def test_gzipped_glb(tmp_path):
    g, bb = _gltf_dict()
    p = tmp_path / "model.glb"
    _write_glb(p, g, bb)
    p.write_bytes(gzip.compress(p.read_bytes()))
    st = fm.glb_import(str(p), str(tmp_path))
    assert st["triangles"] == 1
    assert (tmp_path / "model.obj").exists()


def test_zip_named_as_glb(tmp_path):
    g, bb = _gltf_dict()
    inner = tmp_path / "inner.glb"
    _write_glb(inner, g, bb)
    zpath = tmp_path / "archive.glb"
    with zipfile.ZipFile(zpath, "w") as z:
        z.write(inner, "model/inner.glb")
    out = tmp_path / "out"
    out.mkdir()
    st = fm.glb_import(str(zpath), str(out))
    assert st["triangles"] == 1
    assert (out / "model.obj").exists()
    assert (out / "texture.png").exists()


def test_binary_not_gltf_clear_error(tmp_path):
    p = tmp_path / "bad.gltf"
    p.write_bytes(b"0123456789ab" + b"\x8b\x00\x00\x00")
    with pytest.raises(ValueError, match="ZIP|бинарные"):
        fm.glb_import(str(p), str(tmp_path))


def test_draco_rejected(tmp_path):
    g, bb = _gltf_dict()
    g["meshes"][0]["primitives"][0]["extensions"] = {"KHR_draco_mesh_compression": {"bufferView": 0}}
    p = tmp_path / "d.glb"
    _write_glb(p, g, bb)
    with pytest.raises(ValueError, match="Draco"):
        fm.glb_import(str(p), str(tmp_path))


def test_node_hierarchy_matrices(tmp_path):
    g, bb = _gltf_dict()
    g["nodes"] = [{"children": [1], "scale": [2, 2, 2]}, {"mesh": 0, "translation": [1, 0, 0]}]
    p = tmp_path / "h.glb"
    _write_glb(p, g, bb)
    fm.glb_import(str(p), str(tmp_path))
    obj = (tmp_path / "model.obj").read_text()
    assert "v 2 0 0" in obj           # (translate 1) * scale 2
    assert "v 4 0 0" in obj           # (1+1) * 2
