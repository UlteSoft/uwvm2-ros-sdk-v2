"""Compile pinned vendor ROS service contracts. Requires rosbags 0.10.11 at generation time only."""

import argparse
import json
import re
import xml.etree.ElementTree as ET
from collections import defaultdict
from functools import lru_cache
from hashlib import sha1, sha256
from pathlib import Path
from zipfile import ZipFile

from rosbags.typesys import Stores, get_types_from_msg, get_typestore

REPOS = {
    "abb": "ros-industrial/abb_robot_driver_interfaces",
    "booster": "BoosterRobotics/robocup_demo",
    "deep_robotics": "DeepRoboticsLab/sdk_deploy",
    "clearpath": "clearpathrobotics/clearpath_msgs",
    "dobot": "Dobot-Arm/DOBOT_6Axis_ROS2_V4",
    "doosan": "DoosanRobotics/doosan-robot",
    "elephant": "elephantrobotics/mycobot_ros",
    "fanuc": "FANUC-CORPORATION/fanuc_driver",
    "flexiv": "flexivrobotics/flexiv_ros2",
    "franka": "frankarobotics/franka_ros2",
    "kinova": "Kinovarobotics/ros_kortex",
    "leju": "LejuRobotics/kuavo-ros-opensource",
    "pal": "pal-robotics/pal_msgs",
    "ros1": "ros/common_msgs",
    "ros2": "ros2/common_interfaces",
    "ros2.lifecycle": "ros2/rcl_interfaces",
    "trossen": "Interbotix/interbotix_ros_core",
    "ufactory": "xArm-Developer/xarm_ros",
    "universal_robots": "UniversalRobots/Universal_Robots_ROS2_Driver",
    "yaskawa": "Yaskawa-Global/motoros2_interfaces",
}


def pinned(root, repo):
    folder = root / repo.replace("/", "--")
    receipt = json.loads((folder / "receipt.json").read_bytes())
    if receipt["repository"] != repo or not re.fullmatch("[0-9a-f]{40}", receipt["commit"]):
        raise ValueError(repo)
    for item in receipt["files"]:
        key = Path(item["path"])
        if key.name != "package.xml" and key.suffix not in (".srv", ".msg"):
            continue
        if key.is_absolute() or ".." in key.parts:
            raise ValueError(key)
        b = (folder / "source" / key).read_bytes()
        if (
            sha256(b).hexdigest() != item["sha256"]
            or sha1(f"blob {len(b)}\0".encode() + b).hexdigest() != item["blob"]
        ):
            raise ValueError(key)
        yield key, b, receipt["commit"]


def aimdk(path, expected):
    if sha256(path.read_bytes()).hexdigest() != expected:
        raise ValueError("AimDK revision")
    with ZipFile(path) as z:
        for n in z.namelist():
            if n.endswith((".srv", ".msg")) and "/aimdk_msgs/" in n:
                yield Path(n.split("/", 1)[1]), z.read(n), expected


def fields(raw, key):
    # The parser consumes text. The catalog still hashes the original vendor bytes.
    raw = raw.replace("\r\n", "\n")
    if key in (
        "ur_dashboard_msgs/msg/GenerateFlightReport_Request",
        "ur_dashboard_msgs/msg/GenerateSupportFile_Request",
    ):
        raw = re.sub(r"(?m)^(string (?:dir_path|report_type)) [^\n]+$", r"\1", raw)
    _, lst = get_types_from_msg(raw, key)[key]
    return [[name, fieldtype(desc)] for name, desc in lst]


def fieldtype(desc):
    kind, arg = desc
    if kind == 1:
        if arg[1]:
            return arg[0] + "<=" + str(arg[1])
        return arg[0]
    if kind == 2:
        return arg
    if kind in (3, 4):
        return [fieldtype(arg[0]), arg[1] if kind == 3 else -arg[1]]
    raise ValueError(desc)


@lru_cache
def defaults(ros):
    store = get_typestore(Stores.ROS1_NOETIC if ros == 1 else Stores.ROS2_HUMBLE)
    return {k: [[name, fieldtype(t)] for name, t in f] for k, (_, f) in store.fielddefs.items()}


def collect(group, items):
    packages = {}
    files = []
    for key, b, revision in items:
        if key.name == "package.xml":
            doc = ET.fromstring(b)
            packages[key.parent] = (doc.findtext("name").strip(), 2 if b"ament" in b else 1)
        else:
            files.append((key, b, revision))
    out = defaultdict(dict)
    for key, b, revision in sorted(files):
        if group == "agibot":
            pkg, ros = "aimdk_msgs", 2
        else:
            package = next((packages[p] for p in key.parents if p in packages), None)
            if not package:
                raise ValueError(("missing package.xml", key))
            pkg, ros = package
        ns = group
        if group == "doosan":
            ns += "." + key.parts[0]
        if group == "leju" and ros == 2:
            ns += ".ros2"
        name = pkg + "/" + key.suffix[1:] + "/" + key.stem
        entry = (ros, revision, key, b)
        dup = out[ns].get(name)
        if dup and b != dup[-1]:
            raise ValueError(("ambiguous", group, key, dup[2]))
        out[ns][name] = entry
    return out


def generate(root, aim, expected, geographic):
    groups = {}
    for group, repo in sorted(REPOS.items()):
        groups.update(collect(group, pinned(root, repo)))
    groups.update(collect("agibot", aimdk(aim, expected)))
    # Source: ros-geographic-info/geographic_info/geographic_msgs/msg
    for stem, digest in {
        "GeoPoint": "d843f20b4aeb6703958e4180524b3dbe80657af50a841b147fafc1efa43d9be2",
        "GeoPose": "e73d777935ab82ff6b76c0e5a15c1fb7dc31d30712dc2a1fd6614ea5f06ccf64",
    }.items():
        b = (geographic / (stem + ".msg")).read_bytes()
        if sha256(b).hexdigest() != digest:
            raise ValueError(stem)
        key = "geographic_msgs/msg/" + stem
        groups["leju"][key] = (1, digest, key + ".msg", b)
    results = {}
    for ns, files in groups.items():
        methods = {}
        service_revisions = set()
        types = {}
        sources = {}
        unknown = set()
        problems = {}
        for name, (ros, rev, key, b) in files.items():
            if "/srv/" not in name:
                continue

            service_revisions.add(rev)

            def add(t):
                if t in types:
                    return
                if t in files:
                    _, _, key2, b2 = files[t]
                    types[t] = parse(b2.decode("utf-8-sig"), t)
                    sources[t] = [str(key2), sha256(b2).hexdigest()]
                elif t in defaults(ros):
                    types[t] = defaults(ros)[t]
                    for _, u in types[t]:
                        if isinstance(u, list):
                            u = u[0]
                        if "/" in u:
                            add(u)
                else:
                    unknown.add(t)

            def parse(raw, t):
                fields_ = fields(raw, t)
                for _, u in fields_:
                    if isinstance(u, list):
                        u = u[0]
                    if "/" in u:
                        add(u)
                return fields_

            try:
                sections = re.split(r"(?m)^[ \t]*---+[ \t]*(?:#.*)?\r?$", b.decode("utf-8-sig"))
                if len(sections) == 1 and name == "pal_device_msgs/srv/ShutdownAndWakeUpRobot":
                    sections.append("")
                if len(sections) != 2:
                    raise ValueError("missing service separator")
                defs = []
                for i, side in enumerate(("Request", "Response")):
                    desc = parse(sections[i], name.replace("/srv/", "/msg/") + "_" + side)
                    defs.append(desc)
                methods[name] = [ros, str(key), sha256(b).hexdigest(), *defs]
            except Exception as e:
                problems[name] = str(e)[:180]
        if methods or problems:
            if problems:
                raise ValueError((ns, problems))
            if unknown and (
                ns != "leju"
                or unknown != {"kuavo_sdk/msg/twoArmHandPoseCmdFree", "kuavo_sdk/msg/twoArmHandPoseFree"}
            ):
                raise ValueError((ns, unknown))
            # Only .srv files identify the provider. Auxiliary .msg files
            # (in particular GeoPose) have independent source digests.
            if len(service_revisions) != 1:
                raise ValueError(("mixed service revisions", ns, service_revisions))
            print(ns, len(methods), sorted(unknown), flush=True)
            results[ns] = dict(
                repo=REPOS.get(ns.split(".")[0] if ns.startswith(("leju.", "doosan.")) else ns, "AimDK"),
                revision=service_revisions.pop(),
                methods=methods,
                types=types,
                sources=sources,
                unresolved=sorted(unknown),
                invalid=problems,
            )
            if unknown:
                # Both exact .srv copies are present in this commit, but the
                # kuavo_sdk message package is incomplete. Keep strict lookup
                # unchanged. Expose only an opt-in, named compatibility route.
                aliases = {}
                for stem in ("fkSrvFree", "twoArmHandPoseCmdFreeSrv"):
                    alias = "kuavo_sdk/srv/" + stem
                    target = "motion_capture_ik/srv/" + stem
                    if methods[alias][0] != 1 or methods[target][0] != 1 or files[alias][-1] != files[target][-1]:
                        raise ValueError(("divergent Leju service", alias, target))
                    aliases[alias] = target
                results[ns]["compatibility"] = aliases
    return results


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--interfaces", type=Path, required=True)
    p.add_argument("--aimdk", type=Path, required=True)
    p.add_argument("--contracts", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--geographic", type=Path, required=True)
    p.add_argument("--check", action="store_true")
    a = p.parse_args()
    expected = json.loads(a.contracts.read_bytes())["observation"]["sources"][0]["revision"]
    db = generate(a.interfaces, a.aimdk, expected, a.geographic)
    text = json.dumps(db, sort_keys=True, separators=(",", ":")) + "\n"
    if a.check:
        if a.out.read_bytes() != text.encode():
            raise SystemExit("ROS service catalog is stale")
    else:
        a.out.write_text(text)


if __name__ == "__main__":
    main()
