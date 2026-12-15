"""Create robot state reference records using separately supplied sources. No robot connection."""
import argparse
from contextlib import ExitStack
from dataclasses import replace
import hashlib
import json
import os
from pathlib import Path
import socket
import struct
import threading
import time

from robot_state import RosJointState, JointState, RobotState, ROUTES
from robot_state.peer import DigitInput, Simulation, Site, serve


def models(sources, output):
    for tag, route in ROUTES.items():
        if route["source"] != "mujoco":
            continue
        api = RobotState(tag)
        model = api.source
        directory = sources / model["repository"].split("/")[-1] / model["directory"]
        simulation = Simulation(api, directory, steps=8)
        first = simulation.read(time.monotonic_ns() + 10**10)
        second = simulation.read(time.monotonic_ns() + 10**10)
        sample = api.decode(second)
        assert sample.stamp_ns > api.decode(first).stamp_ns
        assert api.encode(sample) == second
        for i, name in enumerate(sample.names):
            assert sample.position[i] == simulation.data.joint(name).qpos[0]
            assert sample.velocity[i] == simulation.data.joint(name).qvel[0]
        (output / (route["name"] + ".bin")).write_bytes(first)
        print(tag, len(sample.names), hashlib.sha256(first).hexdigest(), flush=True)


def digit(packet, header, output, full=False):
    api = RobotState("agility-digit-observation@1.0.0" if full else "agility-digit-llapi@1.0.0")
    if not header or hashlib.sha256(header.read_bytes()).hexdigest() != api.source["header_sha256"]:
        raise ValueError("unreviewed LLAPI header")
    a, b = socket.socketpair()
    with a, b:
        a.sendall(packet.read_bytes())
        a.shutdown(socket.SHUT_WR)
        frame = DigitInput(api, b, os.getuid()).read(time.monotonic_ns() + 10**9)
        assert not b.recv(1)
    sample = api.decode(frame)
    if full:
        assert api.encode(sample) == frame == struct.pack("<4sIHHI107d", b"WDO1", api.route["id"], 1, 76,
                                                        0, *(i + .125 for i in range(107)))
        (output / "agility-digit-observation.bin").write_bytes(frame)
        print(api.route["profile"], 107, "PASS", flush=True)
        return
    for i, name in enumerate(sample.names):
        m = api.source["order"].index(name)
        assert (sample.position[i], sample.velocity[i], sample.effort[i]) == (m + .125, -m * .5, m + .75)
    (output / "agility-digit-llapi.bin").write_bytes(frame)
    print(api.route["profile"], len(sample.names), "PASS", flush=True)


def generic_humanoid(xml, output):
    """A separate physics exercise using DeepMind's example, without any Tesla model claims."""
    import mujoco
    if hashlib.sha256(xml.read_bytes()).hexdigest() != "acc9167550bf20580717a551467e6e8d0d03d1916d24bbe4b734ce11afb99406":
        raise ValueError("unexpected example model")
    model = mujoco.MjModel.from_xml_path(str(xml))
    data = mujoco.MjData(model)
    mujoco.mj_step(model, data, nstep=16)
    assert data.time > 0 and not any(w.number for w in data.warning)
    slots = [i for i in range(model.njnt) if model.jnt_type[i] == mujoco.mjtJoint.mjJNT_HINGE]
    sample = dict(names=["demo/" + model.joint(i).name for i in slots], stamp_ns=round(data.time*1e9),
                  position=[float(data.joint(i).qpos[0]) for i in slots],
                  velocity=[float(data.joint(i).qvel[0]) for i in slots])
    (output / "generic-humanoid.json").write_text(json.dumps(sample, allow_nan=False))
    print("MuJoCo generic humanoid", len(slots), sample["stamp_ns"], "PASS")


# The Optimus source contains synthetic joints only. No Tesla anatomy is inferred.
SITES = {
    "agility-digit": "mj-agility-digit-v3",
    "boston-dynamics-atlas": "mj-bd-atlas",
    "boston-dynamics-stretch": "mj-bd-stretch",
    "tesla-optimus": None,
}


def ros(output, path, use_generic):
    import rclpy
    from sensor_msgs.msg import JointState as Message

    with ExitStack() as scope:
        rclpy.init(args=[])
        scope.callback(rclpy.shutdown)
        node = rclpy.create_node("wros_test_publisher", enable_rosout=False, start_parameter_services=False)
        scope.callback(node.destroy_node)
        if path:
            listener = scope.enter_context(socket.socket(socket.AF_UNIX))
            listener.bind(str(path))
            scope.callback(path.unlink)
            listener.listen(1)
            listener.settimeout(90)
        for profile in sorted(k for k, v in ROUTES.items() if v["source"] in ("ros2", "ros2-joint-state")):
            api = RobotState(profile)
            site = api.route["name"].split("-site")[0]
            source = SITES[site]
            if source:
                sample = RobotState(source + "@1.0.0").decode((output / (source + ".bin")).read_bytes())
            elif use_generic:
                sample = JointState(**json.loads((output / "generic-humanoid.json").read_bytes()))
                if not all(n.startswith("demo/") for n in sample.names):
                    raise ValueError("missing generic fixture label")
            else:
                sample = JointState(5200300400, ["fixture_joint_02", "fixture_joint_01"],
                                    [.02, .01], [.2, .1], [2., 1.])
            topic = "/qualification/" + site.replace("-", "_") + "/joint_states"
            config = dict(profile=api.route["profile"], topic=topic, frame_id="fixture", joints=list(sample.names))
            message = Message()
            message.header.frame_id = config["frame_id"]
            message.header.stamp.sec, message.header.stamp.nanosec = divmod(sample.stamp_ns, 10**9)
            message.name = list(sample.names)
            message.position = list(sample.position)
            message.velocity = list(sample.velocity)
            message.effort = list(sample.effort)
            if api.kind == "ros2-joint-state":
                sample = RosJointState.from_ros(message)
            with ExitStack() as resources:
                pub = node.create_publisher(Message, topic, 10)
                resources.callback(node.destroy_publisher, pub)
                reader = Site(api, config, resources)
                stop = threading.Event()
                def publish():
                    while not stop.wait(.02):
                        if pub.get_subscription_count():
                            pub.publish(message)
                            stamp = message.header.stamp
                            ns = stamp.sec * 10**9 + stamp.nanosec + 20_000_000
                            stamp.sec, stamp.nanosec = divmod(ns, 10**9)
                thread = threading.Thread(target=publish)
                thread.start()
                resources.callback(thread.join)
                resources.callback(stop.set)
                frame = reader.read(time.monotonic_ns() + 10**10)
                # Sensor QoS can skip publications during discovery. Check the
                # actual sample against the generated time grid and all fields.
                seen = api.decode(frame)
                if api.kind == "ros2-joint-state":
                    delta = (seen.sec - sample.sec) * 10**9 + seen.nanosec - sample.nanosec
                    expected = replace(sample, sec=seen.sec, nanosec=seen.nanosec)
                else:
                    delta = seen.stamp_ns - sample.stamp_ns
                    expected = replace(sample, stamp_ns=seen.stamp_ns)
                assert delta >= 0 and delta % 20_000_000 == 0
                assert frame == api.encode(expected)
                (output / (api.route["name"] + ".bin")).write_bytes(frame)
                print(api.route["profile"], len(message.name), "PASS", flush=True)
                if path:
                    for _ in ("int", "aot"):
                        conn, _ = listener.accept()
                        with conn:
                            serve(conn, api, os.getuid(), reader)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--output", type=Path, required=True)
    action = p.add_mutually_exclusive_group(required=True)
    action.add_argument("--sources", type=Path, help="parent directory of the pinned model checkouts")
    action.add_argument("--generic-humanoid-xml", type=Path, help="MuJoCo's generic humanoid example")
    p.add_argument("--use-generic", action="store_true", help="send demo/* joint values on the test ROS graph")
    action.add_argument("--ros", action="store_true", help="run on an isolated ROS 2 test graph")
    action.add_argument("--digit-packet", type=Path, help="stdout of the compiled digit.c fixture")
    action.add_argument("--digit-full-packet", type=Path, help="stdout of the compiled digit_full.c fixture")
    p.add_argument("--digit-header", type=Path)
    p.add_argument("--listen", type=Path, help="serve two VM reads per ROS profile in sorted order")
    args = p.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    if args.sources:
        models(args.sources, args.output)
    elif args.ros:
        ros(args.output, args.listen, args.use_generic)
    elif args.generic_humanoid_xml:
        generic_humanoid(args.generic_humanoid_xml, args.output)
    elif args.digit_full_packet:
        digit(args.digit_full_packet, args.digit_header, args.output, full=True)
    else:
        digit(args.digit_packet, args.digit_header, args.output)
