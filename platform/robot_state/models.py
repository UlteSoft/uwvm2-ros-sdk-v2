"""Verify model inputs before opening MuJoCo. Model files are supplied separately."""
import hashlib
import json
import xml.etree.ElementTree as ET
from pathlib import Path

HERE = Path(__file__).resolve().parent
CATALOG = json.loads((HERE / "models.json").read_bytes())
SUFFIXES = {".xml", ".stl", ".obj", ".msh", ".ply", ".jpg", ".jpeg", ".png", ".exr", ".bmp",
            ".urdf", ".bin", ".skn", ".mjb", ".tga", ".hfield", ".sdf", ".dds", ".vfs", ".hdr"}


def asset_files(directory, source):
    if source["format"] == "drc-urdf":
        return [directory / source[key] for key in ("entry", "head")]
    return sorted(p for p in directory.rglob("*") if p.suffix.lower() in SUFFIXES and p.is_file())


def verify_hash(directory, source):
    root = Path(directory).resolve(strict=True)
    fingerprint = hashlib.sha256()
    for path in asset_files(root, source):
        if path.resolve(strict=True) != path or not path.is_file():
            raise ValueError("expected regular model input")
        fingerprint.update(path.relative_to(root).as_posix().encode() + b"\0")
        fingerprint.update(hashlib.sha256(path.read_bytes()).digest())
    return fingerprint.hexdigest()


def load_model(directory, source):
    import mujoco
    root = Path(directory).resolve(strict=True)
    if source["source"] != "mujoco" or verify_hash(root, source) != source["assets_sha256"]:
        raise ValueError("model does not match this profile")
    entry = root / source["entry"]
    if source["format"] == "drc-urdf":
        # OSRF's v5 Xacro uses the Multisense v4 head. Preserve all inertial and
        # collision elements. Discard only the visual DAE meshes for MuJoCo.
        robot = ET.parse(entry).getroot()
        robot.extend(ET.parse(root / source["head"]).getroot())
        for link in robot.findall("link"):
            for visual in link.findall("visual"):
                link.remove(visual)
        model = mujoco.MjModel.from_xml_string(ET.tostring(robot, encoding="unicode"))
    else:
        model = mujoco.MjModel.from_xml_path(str(entry))
    names = sorted(model.joint(i).name for i in range(model.njnt)
                   if model.jnt_type[i] in (mujoco.mjtJoint.mjJNT_SLIDE, mujoco.mjtJoint.mjJNT_HINGE)
                   and model.joint(i).name)
    if names != source["joints"] or [model.nq, model.nv, model.nu] != source["dimensions"]:
        raise ValueError("unexpected model layout")
    return model


# An opt-in second source for the existing wire profiles. Keep the original
# catalog and its hashes intact. Each hash covers the entire model directory.
UNITREE_REVISION = "1eb6642e3f3fdfb7fb13a9794fd6a2dd93ea0e7d"
UNITREE_MODELS = {
    "mj-unitree-g1": ("g1", "scene_29dof.xml", "0a73bdded887a059ab3c25c41889cf4741f9e2a867df2f27f3292b090bf4644e"),
    "mj-unitree-go2": ("go2", "scene.xml", "4d9a98b8605a68b1df73b042e6b1fca0cb5f09aae1e8957b63bf3372d7ca7b0c"),
    "mj-unitree-h1": ("h1", "scene.xml", "b97716a6e49545b42b30a767dfad30bf799aba87ee75fe16d80101b7bf93667c"),
}


def unitree_source(profile):
    if profile not in UNITREE_MODELS:
        raise ValueError("no registered Unitree model for this profile")
    folder, entry, digest = UNITREE_MODELS[profile]
    source = dict(CATALOG[profile], directory="unitree_robots/" + folder, entry=entry,
                  repository="unitreerobotics/unitree_mujoco", revision=UNITREE_REVISION,
                  assets_sha256=digest)
    names = tuple(source["joints"])
    if folder == "h1":
        # Preserve the vendor's dummy joint in physics. The 19-joint SDK
        # contract carries only the articulated joints, in the existing order.
        names = tuple(name + "_joint" for name in names)
        source.update(joints=sorted((*names, "not_use_joint")), dimensions=[27, 26, 20])
    return source, names
