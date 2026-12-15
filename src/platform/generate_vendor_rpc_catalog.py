"""Compile pinned vendor RPC, protocol, and interface contracts for the 16 non-.srv platforms."""

from __future__ import annotations

import argparse
import json
import re
from hashlib import sha1, sha256
from pathlib import Path

UNITREE_REV = "814556d15970dd2ecf1c9984e845ca02ab07e206"
UNITREE_PINNED = {
    "obstacles_avoid_api.py": "71b8f9dc4247558553187e36577ff631b0f615452464656b6b4edde40b4401d3",
    "obstacles_avoid_client.py": "2a538d37bb11a2f9281fc3ef1b7aabead3918b6a245f79c32bfd04ee8f353c15",
    "sport_api.py": "c21a47056e6a4dafeadbfb0af794a5c68dd99b60d3583678ac67c06b1cfef6be",
    "sport_client.py": "95dea0e3a9c8feff64c9c8c6f81eafe40a177ae25ce4ffa9e5d9d8343eb3d2e7",
    "vui_api.py": "8d3c45fe84c5ab5a9130e8536dd4df3290e80fef5849e540679e288c297c6d",
    "vui_client.py": "0a5b7b6ced82c139dc47da49bb83477090b69be234b576aaa6bd04f1693af12c",
}
# Exact SHA-256 of vui_api.py (64 hex chars)
UNITREE_PINNED["vui_api.py"] = "8d3c45fe84c5ab5a9130e8536dd4df3290e80fef5849e540679e2a288c297c6d"


def verify_repo(interfaces: Path, repo: str):
    folder = interfaces / repo.replace("/", "--")
    receipt = json.loads((folder / "receipt.json").read_bytes())
    if receipt["repository"] != repo or not re.fullmatch(r"[0-9a-f]{40}", receipt["commit"]):
        raise ValueError(repo)
    files = {}
    for item in receipt["files"]:
        rel = Path(item["path"])
        if rel.is_absolute() or ".." in rel.parts:
            raise ValueError(rel)
        raw = (folder / "source" / rel).read_bytes()
        if (
            sha256(raw).hexdigest() != item["sha256"]
            or sha1(f"blob {len(raw)}\0".encode() + raw).hexdigest() != item["blob"]
        ):
            raise ValueError((repo, rel))
        files[item["path"]] = (raw, item["sha256"])
    return receipt["commit"], files


def add_group(out: dict, platform: str, repo: str, revision: str, protocol: str, methods: dict):
    if not methods:
        raise ValueError(f"empty methods for {platform}")
    out[platform] = dict(
        repo=repo,
        revision=revision,
        protocol=protocol,
        methods=dict(sorted(methods.items())),
    )


def build_catalog(interfaces: Path, sdk: Path, unitree: Path) -> dict:
    out = {}

    # 1. agilex: pinned agilexrobotics/scout_ros (.msg) + SDK routes.json CAN/ROS2 endpoints
    rev, files = verify_repo(interfaces, "agilexrobotics/scout_ros")
    methods = {}
    for path, (_, digest) in files.items():
        if path.endswith(".msg"):
            stem = Path(path).stem
            methods[f"scout_msgs/msg/{stem}"] = ["ros1_msg", path, digest]
    ag_routes_path = sdk / "platform/agilex/routes.json"
    ag_routes_sha = sha256(ag_routes_path.read_bytes()).hexdigest()
    ag_routes = json.loads(ag_routes_path.read_bytes())
    for key, r in sorted(ag_routes.items()):
        ver, kind, ep = key.split(":", 2)
        if ver in ("piper_sdk@0.6.2", "scout_ros@0.1.0", "bunker_ros2@0.1.0"):
            methods[f"{ver}/{kind}{ep}"] = [r.get("transport", "agilex_route"), "platform/agilex/routes.json", ag_routes_sha]
    add_group(out, "agilex", "agilexrobotics/scout_ros", rev, "ros1_and_can", methods)

    # 2. boston_dynamics: pinned boston-dynamics/spot-sdk (264 Spot 5.2.0 gRPC RPCs)
    rev, files = verify_repo(interfaces, "boston-dynamics/spot-sdk")
    proto_digests = {}
    for path, (raw, digest) in files.items():
        if path.endswith(".proto"):
            txt = raw.decode("utf-8", "replace")
            pkg_m = re.search(r"(?m)^\s*package\s+([a-zA-Z0-9_.]+)\s*;", txt)
            if pkg_m:
                pkg = pkg_m.group(1)
                for svc_m in re.finditer(r"service\s+([A-Za-z0-9_]+)\s*\{([^}]*)\}", txt, re.S):
                    svc_name, body = svc_m.group(1), svc_m.group(2)
                    for rpc_m in re.finditer(r"rpc\s+([A-Za-z0-9_]+)\s*\(", body):
                        proto_digests[f"/{pkg}.{svc_name}/{rpc_m.group(1)}"] = (path, digest)
    spot_routes_path = sdk / "platform/boston_dynamics/routes.json"
    spot_routes_sha = sha256(spot_routes_path.read_bytes()).hexdigest()
    spot_routes = json.loads(spot_routes_path.read_bytes())
    methods = {}
    for r in sorted(spot_routes.values(), key=lambda x: x["endpoint"]):
        if r["version"] != "spot-sdk@5.2.0":
            continue
        ep = r["endpoint"]
        src_path, digest = proto_digests.get(ep, ("platform/boston_dynamics/routes.json", spot_routes_sha))
        methods[ep.lstrip("/")] = ["grpc_protobuf", src_path, digest]
    if len(methods) != 264:
        raise ValueError(f"expected 264 Spot 5.2.0 RPCs, got {len(methods)}")
    add_group(out, "boston_dynamics", "boston-dynamics/spot-sdk", rev, "grpc_protobuf", methods)

    # 3. fourier: pinned FFTAI/fourier_aurora_sdk LCM + aurora-client@0.1.8 RPCs
    rev, files = verify_repo(interfaces, "FFTAI/fourier_aurora_sdk")
    lcm_raw, lcm_sha = files["sim/mujoco/simulator_pub_msg.py"]
    methods = {"fourier_aurora_sdk/lcm/simulator_pub_msg": ["lcm_binary", "sim/mujoco/simulator_pub_msg.py", lcm_sha]}
    fr_routes_path = sdk / "platform/fourier/routes.json"
    fr_sha = sha256(fr_routes_path.read_bytes()).hexdigest()
    fr_routes = json.loads(fr_routes_path.read_bytes())
    for key in sorted(fr_routes):
        if key.startswith("aurora-client@0.1.8:call:"):
            ep = key.split(":call:", 1)[1].lstrip("/")
            methods[ep] = ["aurora_dds_rpc", "platform/fourier/routes.json", fr_sha]
    add_group(out, "fourier", "FFTAI/fourier_aurora_sdk", rev, "lcm_and_aurora_rpc", methods)

    # 4. hello_robot: pinned hello-robot/stretch_body WACC RPCs & Transport V0/V1
    rev, files = verify_repo(interfaces, "hello-robot/stretch_body")
    wacc_raw, wacc_sha = files["body/stretch_body/wacc.py"]
    tr_raw, tr_sha = files["body/stretch_body/transport.py"]
    methods = {}
    for name in sorted(set(re.findall(r"\b(RPC_(?:SET|GET|READ|LOAD_TEST)_[A-Z0-9_]+)\s*=", wacc_raw.decode()))):
        methods[f"stretch_body/wacc/{name}"] = ["wacc_cobs_rpc", "body/stretch_body/wacc.py", wacc_sha]
    for cls in sorted(set(re.findall(r"class\s+(Wacc_Protocol_P[0-9]+)\b", wacc_raw.decode()))):
        methods[f"stretch_body/wacc/{cls}"] = ["wacc_status_protocol", "body/stretch_body/wacc.py", wacc_sha]
    for sym in ("SyncTransactionHandler_V0", "SyncTransactionHandler_V1"):
        methods[f"stretch_body/transport/{sym}"] = ["cobs_crc_transport", "body/stretch_body/transport.py", tr_sha]
    add_group(out, "hello_robot", "hello-robot/stretch_body", rev, "wacc_cobs_rpc", methods)

    # 5. kuka: pinned kuka-ros/kuka_drivers (.msg) + FRI 2.7.0 & KSS-RSI 2.0.0 RPCs
    rev, files = verify_repo(interfaces, "kuka-ros/kuka_drivers")
    methods = {}
    for path, (_, digest) in files.items():
        if path.endswith(".msg"):
            methods[f"kuka_driver_interfaces/msg/{Path(path).stem}"] = ["ros2_cdr_msg", path, digest]
    kr_path = sdk / "platform/kuka/routes.json"
    kr_sha = sha256(kr_path.read_bytes()).hexdigest()
    kr_routes = json.loads(kr_path.read_bytes())
    for key in sorted(kr_routes):
        if key.startswith("kss-rsi@2.0.0:call:"):
            methods[key.split(":call:/", 1)[1]] = ["kuka_rsi_rpc", "platform/kuka/routes.json", kr_sha]
        elif key.startswith("fri@2.7.0:"):
            _, kind, ep = key.split(":", 2)
            methods[f"kuka_fri/{kind}_{ep.rsplit('/', 1)[-1]}"] = ["kuka_fri_nanopb", "platform/kuka/routes.json", kr_sha]
    add_group(out, "kuka", "kuka-ros/kuka_drivers", rev, "fri_rsi_and_ros2_cdr", methods)

    # 6. limx: pinned limxdynamics/limxsdk-lowlevel C++ mros codec & message contracts
    rev, files = verify_repo(interfaces, "limxdynamics/limxsdk-lowlevel")
    codec_sha = files["include/limxsdk/codec/codec.h"][1]
    he_sha = files["include/limxsdk/msg/perception_msgs/HeightEstimateResult.h"][1]
    methods = {
        "limxsdk/codec/Reader_decode": ["mros_compact_le", "include/limxsdk/codec/codec.h", codec_sha],
        "limxsdk/codec/Writer_encode": ["mros_compact_le", "include/limxsdk/codec/codec.h", codec_sha],
        "perception_msgs/msg/HeightEstimateResult_decode": [
            "mros_compact_le",
            "include/limxsdk/msg/perception_msgs/HeightEstimateResult.h",
            he_sha,
        ],
        "perception_msgs/msg/HeightEstimateResult_encode": [
            "mros_compact_le",
            "include/limxsdk/msg/perception_msgs/HeightEstimateResult.h",
            he_sha,
        ],
    }
    add_group(out, "limx", "limxdynamics/limxsdk-lowlevel", rev, "mros_compact_le", methods)

    # 7 & 8. nvidia & nvidia-isaac-ros: pinned NVIDIA-ISAAC-ROS/isaac_ros_common
    rev, files = verify_repo(interfaces, "NVIDIA-ISAAC-ROS/isaac_ros_common")
    nv_methods = {}
    ir_methods = {}
    for path, (_, digest) in files.items():
        if not path.endswith(".msg"):
            continue
        pkg = path.split("/", 1)[0]
        key = f"{pkg}/msg/{Path(path).stem}"
        if pkg in ("isaac_ros_nova_interfaces", "isaac_ros_pointcloud_interfaces"):
            nv_methods[key] = ["ros2_cdr_msg", path, digest]
        else:
            ir_methods[key] = ["ros2_cdr_msg", path, digest]
    add_group(out, "nvidia", "NVIDIA-ISAAC-ROS/isaac_ros_common", rev, "ros2_cdr", nv_methods)
    add_group(out, "nvidia-isaac-ros", "NVIDIA-ISAAC-ROS/isaac_ros_common", rev, "ros2_cdr", ir_methods)

    # 9. nvidia-groot: pinned NVIDIA/Isaac-GR00T modality & dataset schema contracts
    rev, files = verify_repo(interfaces, "NVIDIA/Isaac-GR00T")
    mod_raw, mod_sha = files["demo_data/droid_sample/meta/modality.json"]
    info_raw, info_sha = files["demo_data/droid_sample/meta/info.json"]
    modality = json.loads(mod_raw)
    methods = {}
    for section, mapping in sorted(modality.items()):
        for field_name in sorted(mapping):
            clean = field_name.replace(".", "_")
            methods[f"gr00t/{section}/{clean}"] = [
                "gr00t_modality_slice",
                "demo_data/droid_sample/meta/modality.json",
                mod_sha,
            ]
    info = json.loads(info_raw)
    for feat_name in sorted(info.get("features", {})):
        clean = feat_name.replace(".", "_")
        methods[f"gr00t/feature/{clean}"] = [
            "gr00t_lerobot_feature",
            "demo_data/droid_sample/meta/info.json",
            info_sha,
        ]
    add_group(out, "nvidia-groot", "NVIDIA/Isaac-GR00T", rev, "gr00t_modality", methods)

    # 10. nvidia-isaac-sim: pinned isaac-sim/IsaacSim gRPC services + ZMQ Protobuf messages
    rev, files = verify_repo(interfaces, "isaac-sim/IsaacSim")
    methods = {}
    for path, (raw, digest) in files.items():
        if not path.endswith(".proto"):
            continue
        txt = raw.decode("utf-8", "replace")
        pkg_m = re.search(r"(?m)^\s*package\s+([a-zA-Z0-9_.]+)\s*;", txt)
        pkg = pkg_m.group(1) if pkg_m else "isaacsim"
        has_svc = False
        for svc_m in re.finditer(r"service\s+([A-Za-z0-9_]+)\s*\{([^}]*)\}", txt, re.S):
            has_svc = True
            svc_name, body = svc_m.group(1), svc_m.group(2)
            for rpc_m in re.finditer(r"rpc\s+([A-Za-z0-9_]+)\s*\(", body):
                methods[f"{pkg}.{svc_name}/{rpc_m.group(1)}"] = ["grpc_protobuf", path, digest]
        if not has_svc and "isaacsim.zmq.protos" in path:
            for msg_m in re.finditer(r"(?m)^message\s+([A-Za-z0-9_]+)\s*\{", txt):
                methods[f"{pkg}/zmq/{msg_m.group(1)}"] = ["zmq_protobuf", path, digest]
    add_group(out, "nvidia-isaac-sim", "isaac-sim/IsaacSim", rev, "grpc_and_zmq_protobuf", methods)

    # 11. realman: pinned RealManRobot/ros2_rm_robot (all 77 rm_ros_interfaces/msg/*.msg contracts)
    rev, files = verify_repo(interfaces, "RealManRobot/ros2_rm_robot")
    methods = {}
    for path, (_, digest) in files.items():
        if path.endswith(".msg"):
            methods[f"rm_ros_interfaces/msg/{Path(path).stem}"] = ["ros2_cdr_msg", path, digest]
    add_group(out, "realman", "RealManRobot/ros2_rm_robot", rev, "ros2_cdr", methods)

    # 12. robotis: pinned ROBOTIS-GIT/turtlebot3_msgs + Dynamixel Protocol 2.0 operations
    rev, files = verify_repo(interfaces, "ROBOTIS-GIT/turtlebot3_msgs")
    methods = {}
    pkg_sha = files["package.xml"][1]
    for path, (_, digest) in files.items():
        if path.endswith(".msg"):
            methods[f"turtlebot3_msgs/msg/{Path(path).stem}"] = ["ros2_cdr_msg", path, digest]
    for dxl_op in (
        "Protocol2PacketHandler/ping",
        "Protocol2PacketHandler/reboot",
        "Protocol2PacketHandler/factoryReset",
        "Protocol2PacketHandler/read1ByteTxRx",
        "Protocol2PacketHandler/read2ByteTxRx",
        "Protocol2PacketHandler/read4ByteTxRx",
        "Protocol2PacketHandler/write1ByteTxOnly",
        "Protocol2PacketHandler/write2ByteTxOnly",
        "Protocol2PacketHandler/write4ByteTxOnly",
        "Protocol2PacketHandler/write1ByteTxRx",
        "Protocol2PacketHandler/write2ByteTxRx",
        "Protocol2PacketHandler/write4ByteTxRx",
        "GroupSyncWrite/addParam",
        "GroupSyncWrite/changeParam",
        "GroupSyncWrite/removeParam",
        "GroupSyncWrite/clearParam",
        "GroupSyncWrite/txPacket",
        "GroupSyncRead/addParam",
        "GroupSyncRead/txRxPacket",
        "GroupBulkWrite/addParam",
        "GroupBulkWrite/txPacket",
        "GroupBulkRead/addParam",
        "GroupBulkRead/txRxPacket",
    ):
        methods[f"dynamixel_sdk_4.1.0/{dxl_op}"] = ["dxl_protocol2", "package.xml", pkg_sha]
    add_group(out, "robotis", "ROBOTIS-GIT/turtlebot3_msgs", rev, "dxl_protocol2_and_ros2_cdr", methods)

    # 13. ros: pinned ros/common_msgs (.srv bridge contracts)
    rev, files = verify_repo(interfaces, "ros/common_msgs")
    methods = {}
    for path, (_, digest) in files.items():
        if path.endswith(".srv"):
            pkg = path.split("/", 1)[0]
            methods[f"{pkg}/srv/{Path(path).stem}"] = ["ros_bridge_srv", path, digest]
    add_group(out, "ros", "ros/common_msgs", rev, "ros1_ros2_bridge", methods)

    # 14. ubtech: pinned UBTECH-Robot/tk_sdk_demo (grab_demo_msgs/msg/{GraspCandidate,IKRequest})
    rev, files = verify_repo(interfaces, "UBTECH-Robot/tk_sdk_demo")
    methods = {}
    for path, (_, digest) in files.items():
        if path.endswith(".msg"):
            methods[f"grab_demo_msgs/msg/{Path(path).stem}"] = ["ros2_cdr_msg", path, digest]
    add_group(out, "ubtech", "UBTECH-Robot/tk_sdk_demo", rev, "ros2_cdr", methods)

    # 15. unitree: pinned unitree_sdk2_python Go2 RPCs + unitreerobotics/unitree_ros2 messages
    if (unitree / "revision").read_text().strip() != UNITREE_REV:
        raise ValueError("unitree revision mismatch")
    for fname, expected_sha in UNITREE_PINNED.items():
        actual_sha = sha256((unitree / fname).read_bytes()).hexdigest()
        if actual_sha != expected_sha:
            raise ValueError((fname, actual_sha, expected_sha))
    methods = {}
    for fname, cls_name in (
        ("sport_client.py", "SportClient"),
        ("vui_client.py", "VuiClient"),
        ("obstacles_avoid_client.py", "ObstaclesAvoidClient"),
    ):
        src_txt = (unitree / fname).read_text("utf-8")
        f_sha = UNITREE_PINNED[fname]
        for fn in re.findall(r"(?m)^\s{4}def\s+([A-Z][A-Za-z0-9_]*)\s*\(", src_txt):
            methods[f"unitree_sdk2/{cls_name}/{fn}"] = ["unitree_dds_rpc", fname, f_sha]
    u_rev, u_files = verify_repo(interfaces, "unitreerobotics/unitree_ros2")
    for path, (_, digest) in u_files.items():
        if path.endswith(".msg"):
            pkg = Path(path).parents[1].name
            methods[f"{pkg}/msg/{Path(path).stem}"] = ["ros2_cdr_msg", path, digest]
    add_group(out, "unitree", "unitreerobotics/unitree_sdk2_python", UNITREE_REV, "dds_rpc_and_cdr", methods)

    # 16. wasi: pinned WebAssembly/wasi-libc wasip1.h snapshot_preview1 imports
    rev, files = verify_repo(interfaces, "WebAssembly/wasi-libc")
    wasi_path = "libc-bottom-half/headers/public/wasi/wasip1.h"
    wasi_raw, wasi_sha = files[wasi_path]
    wasi_txt = wasi_raw.decode("utf-8")
    syscalls = set(
        re.findall(r"(?:__wasi_errno_t|(?:_Noreturn|__attribute__\(\(__noreturn__\)\))\s+void)\s+__wasi_([a-z0-9_]+)\s*\(", wasi_txt)
    )
    if len(syscalls) != 45 or "proc_exit" not in syscalls:
        raise ValueError(f"unexpected wasip1 syscall count: {len(syscalls)}")
    methods = {
        f"wasi_snapshot_preview1/{fn}": ["wasi_preview1_import", wasi_path, wasi_sha]
        for fn in sorted(syscalls)
    }
    add_group(out, "wasi", "WebAssembly/wasi-libc", rev, "wasi_snapshot_preview1", methods)

    # Verify exact 16 non-.srv platform complement
    ros_srv = json.loads((sdk / "include/u2rosv2/platform/shared/ros_services.json").read_bytes())
    srv_base = {p.split(".", 1)[0] for p in ros_srv}
    contracts = set(json.loads((sdk / "src/platform/platform_contracts.json").read_bytes())["platforms"])
    if set(out) != contracts - srv_base or (set(out) | srv_base) != contracts:
        raise ValueError(("platform mismatch", set(out), contracts - srv_base))
    return out


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument(
        "--sdk",
        type=Path,
        default=Path(__file__).resolve().parents[2],
    )
    p.add_argument("--interfaces", type=Path)
    p.add_argument("--unitree", type=Path)
    p.add_argument("--out", type=Path)
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    sdk = args.sdk.resolve()
    out_path = (args.out or (sdk / "include/u2rosv2/platform/shared/vendor_methods.json")).resolve()
    if args.check and (args.interfaces is None or args.unitree is None):
        data = json.loads(out_path.read_bytes())
        ros_srv = json.loads((sdk / "include/u2rosv2/platform/shared/ros_services.json").read_bytes())
        srv_base = {k.split(".", 1)[0] for k in ros_srv}
        contracts = set(json.loads((sdk / "src/platform/platform_contracts.json").read_bytes())["platforms"])
        if set(data) != contracts - srv_base:
            raise SystemExit("vendor_methods.json platform set mismatch")
        if any(not v.get("methods") for v in data.values()):
            raise SystemExit("vendor_methods.json has empty platform")
        return
    if args.interfaces is None or args.unitree is None:
        p.error("--interfaces and --unitree are required when generating")
    db = build_catalog(args.interfaces.resolve(), sdk, args.unitree.resolve())
    rendered = json.dumps(db, sort_keys=True, separators=(",", ":")) + "\n"
    if args.check:
        if out_path.read_text("utf-8") != rendered:
            raise SystemExit("vendor_methods.json is out of date")
        return
    out_path.write_text(rendered, encoding="utf-8")
    total = sum(len(g["methods"]) for g in db.values())
    print(f"Generated {len(db)} platforms, {total} pinned vendor methods -> {out_path}")


if __name__ == "__main__":
    main()
