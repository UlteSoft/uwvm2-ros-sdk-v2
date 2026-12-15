"""Verify pinned upstream ROS 2 publishers and generate WROS read-only contracts."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import xml.etree.ElementTree as ET

HERE = Path(__file__).resolve().parent
INPUTS = {
    "melfa": ("MitsubishiElectric/melfa_ros2_driver", "72a0430e2190f4e7ef243e4bc91ca0afbd01ced6",
              "melfa_io_controllers/src/melfa_io_controllers.cpp", "/gpio_controller/"),
    "khi": ("Kawasaki-Robotics/khi_ros2", "32a34658cd80343bfe7b7fb82cabce3bfd2b4381",
            "khi_hardware/src/khi_publisher.cpp", "/khi_controller0/khi_publisher/"),
}
# The source and message digests are included in this canonical release hash.
# Reject a different layout under a reviewed revision.
RELEASES = {
    "melfa-ros2@1.0.0": "1c895c84362d9fa6a03c1b0e20ffc445ff4f2c128c8ef3a32d4e9b1e4626a9a9",
    "khi-ros2@1.0.0": "b584ab6444cbe0482a4bccb32f07382d914a6b0b8b34c8e4fdf92d58bfff15f5",
}
KINDS = "bool char byte int8 uint8 int16 uint16 int32 uint32 int64 uint64 float32 float64 string".split()
TIME = "builtin_interfaces/msg/Time"


def fnv(text):
    value = 2166136261
    for byte in text.encode("ascii"):
        value = ((value ^ byte) * 16777619) & 0xffffffff
    return value


def sha(data):
    return hashlib.sha256(data).hexdigest()


def inspect(root, vendor):
    repo, commit, cpp, prefix = INPUTS[vendor]
    package = vendor + "_msgs"
    version = ET.parse(root / package / "package.xml").findtext("version")
    if version != "1.0.0":
        raise ValueError("unexpected version for " + package)
    source = (root / cpp).read_bytes()
    topics = re.findall(r'create_publisher<'+package+r'::msg::(\w+)>\(\s*"~/(\w+)"', source.decode())
    if len(topics) != {"melfa": 9, "khi": 2}[vendor]:
        raise ValueError("unexpected publisher inventory")
    records, endpoints = {}, []
    for name, topic in sorted(topics):
        short = f"{package}/msg/{name}"
        path = short + ".msg"
        raw = (root / path).read_bytes()
        fields = []
        for line in raw.decode().splitlines():
            line = line.partition("#")[0].strip()
            if not line:
                continue
            kind, field = line.split()
            length = -1 if kind.endswith("[]") else 0
            kind = kind.removesuffix("[]")
            if kind == "builtin_interfaces/Time":
                records[TIME] = {"fields": [["sec", "int32", 0, None], ["nanosec", "uint32", 0, None]]}
                kind = TIME
            if kind not in KINDS and kind != TIME:
                raise ValueError(kind)
            fields.append([field, kind, length, None])
        records[short] = {"fields": fields, "source": path, "source_sha256": sha(raw)}
        endpoints.append({"name": prefix+topic, "type": short, "role": "read"})
    return {"repo": repo, "revision": commit, "version": version, "ros": 2, "source": cpp,
            "source_sha256": sha(source), "records": records, "endpoints": endpoints, "services": {}}


def write_json(path, data):
    path.write_text(json.dumps(data, sort_keys=True, indent=2) + "\n")


def generate(releases, scene, deployer):
    if set(releases) != set(RELEASES):
        raise ValueError("unexpected industrial ROS 2 releases")
    for profile, release in releases.items():
        encoded = json.dumps(release, sort_keys=True, separators=(",", ":")).encode()
        if sha(encoded) != RELEASES[profile]:
            raise ValueError("unreviewed layout for " + profile)
    # Type ids have the same FNV encoding as other profile-aware wire modules.
    routes, selectors, plans, members, versions = {}, [], [], [], []
    for profile, release in sorted(releases.items()):
        versions.append(f'{{"{profile}",0x{fnv(profile):08x}u,0x010000u,2u}},')
        names = sorted(release["records"])
        start = len(plans)
        for name in names:
            fields = release["records"][name]["fields"]
            plans.append((len(members), len(fields)))
            if name != TIME:
                selectors.append((fnv(profile), fnv(name), len(plans)-1))
            for _, kind, length, _ in fields:
                index = KINDS.index(kind) if kind in KINDS else len(KINDS)+start+names.index(kind)
                members.append((index, length))
        for topic in release["endpoints"]:
            key = f'{profile}:read:{topic["name"]}'
            if key in routes:
                raise ValueError("duplicate topic")
            data = ["wros.industrial.ros2.read.v1", key, release["revision"], topic["type"], release["records"]]
            routes[key] = {"version": profile, "endpoint": topic["name"], "type": topic["type"],
                           "role": "read", "policy": "observe", "request": None, "response": topic["type"],
                           "motion": False, "transport": "ros2",
                           "sha256": sha(json.dumps(data, sort_keys=True, separators=(",", ":")).encode())}
    if len({i[1] for i in selectors}) != len(selectors):
        raise ValueError("wire type collision")
    write_json(HERE / "catalog.json", {"releases": releases})
    write_json(HERE / "routes.json", routes)
    (scene / "platform_industrial_ros2_profiles.inc").write_text("\n".join(versions)+"\n")
    def rows(entries):
        return ", ".join(f"{{{a},{b}}}" for a, b in entries)
    wire = [f'inline constexpr agibot::field industrial_fields[]{{{rows(members)}}};',
            f'inline constexpr agibot::plan industrial_plans[]{{{rows(plans)}}};',
            'inline constexpr industrial_type industrial_types[]{']
    wire += [f'    {{0x{p:08x}u,0x{t:08x}u,{i}u}},' for p,t,i in selectors]
    (scene / "platform_industrial_ros2_tables.inc").write_text("\n".join(wire+["};"])+"\n")
    cpp = ["inline constexpr std::string_view industrial_names[]{"]
    cpp += [f'    "{key}",' for key in sorted(routes)]
    cpp += ["};", "inline constexpr endpoint industrial_endpoints[]{"]
    rust = {}
    for key, row in sorted(routes.items()):
        digest = bytes.fromhex(row["sha256"])
        words = ",".join(f"0x{n:016x}ULL" for n in struct.unpack("<4Q", digest))
        cpp.append("    {{" + words + "}," + f'0x{fnv(row["version"]):08x}u,0u,0u,0x{fnv(row["type"]):08x}u,'
                   + "false,platform_extensions::platform_id::ros2,0},")
        rust[key] = ('    Route { key: "' + key + '", operation: "ros2.read", digest: ['
                     + ",".join(map(str,digest)) + "] },")
    (scene / "platform_industrial_ros2_routes.inc").write_text("\n".join(cpp+["};"])+"\n")
    path = deployer / "src/remaining_routes.rs"
    text = path.read_text()
    start = text.index("pub const ROS2_VERSIONS:")
    end = text.index("\n];", start)
    versions, header, *lines = text[start:end].splitlines()
    previous = json.loads(versions.split("= &")[1].rstrip(";"))
    tags = list(dict.fromkeys(previous+sorted(releases)))
    for line in lines:
        key = line.split('"')[1]
        if key.split(":", 1)[0] not in releases:
            rust[key] = line
    version_line = "pub const ROS2_VERSIONS: &[&str] = &"+json.dumps(tags, separators=(",", ":"))+";"
    path.write_text(text[:start]+"\n".join([version_line,header,*[rust[k] for k in sorted(rust)]])+text[end:])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runtime", required=True, type=Path)
    parser.add_argument("--deployer", required=True, type=Path)
    parser.add_argument("--upstream", type=Path, help="parent of pinned melfa and khi source checkouts")
    args = parser.parse_args()
    if args.upstream:
        releases = {vendor+"-ros2@1.0.0": inspect(args.upstream / vendor, vendor) for vendor in INPUTS}
    else:
        releases = json.loads((HERE / "catalog.json").read_bytes())["releases"]
    generate(releases, args.runtime / "src/uwvm2/imported/ros/scene", args.deployer)
