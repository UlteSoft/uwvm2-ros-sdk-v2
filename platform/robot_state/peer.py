"""One externally managed WROS state source per connected Unix stream."""
import argparse
import json
import math
import re
import select
import socket
import struct
import time
from contextlib import ExitStack
from pathlib import Path

from .full import RosJointState, text_bytes
from .models import load_model, unitree_source
from .state import MAX_FRAME, MAX_JOINTS, NAME, ROUTES, JointState, RobotState

MAGIC = b"WRSPEER1"
HEADER = struct.Struct("<8s32sIIQQ")


NO_DEADLINE_NS = (1 << 63) - 1


def remaining(deadline):
    if deadline == NO_DEADLINE_NS:
        return None
    delta = (deadline - time.monotonic_ns()) / 1e9
    if delta <= 0:
        raise TimeoutError("state deadline expired")
    return delta


class Simulation:
    def __init__(self, api, directory, steps=1, *, unitree=False):
        import mujoco
        import numpy as np
        if api.source["source"] != "mujoco" or not 1 <= steps <= 1000:
            raise ValueError("expected a registered simulation")
        self.api, self.steps = api, steps
        self.engine = mujoco
        self.source, names = api.source, api.expected
        if unitree:
            self.source, names = unitree_source(api.route["name"])
            directory = Path(directory) / self.source["directory"]
        self.model = load_model(directory, self.source)
        self.data = mujoco.MjData(self.model)
        self.slots = [(int(self.model.joint(n).qposadr[0]), int(self.model.joint(n).dofadr[0]))
                      for n in names]
        self._pos = np.array([p for p, _ in self.slots], dtype=np.intp)
        self._vel = np.array([v for _, v in self.slots], dtype=np.intp)

    def read(self, deadline):
        remaining(deadline)
        before = self.data.time
        self.engine.mj_step(self.model, self.data, nstep=self.steps)
        # MuJoCo exposes all warning counters in one live array. Iterating
        # over MjWarningStat wrappers allocates a Python object per warning.
        now = self.data.time
        if not math.isfinite(now) or now <= before or any(self.data.warning.number):
            raise ValueError("unstable model or simulation clock")
        stamp_ns = round(now * 1e9)
        position = self.data.qpos[self._pos].tolist()
        velocity = self.data.qvel[self._vel].tolist()
        if type(self.api) is RobotState and "encode" not in vars(self.api):
            return self.api._motion(stamp_ns, position, velocity)
        return self.api.encode(JointState(stamp_ns, self.api.expected, position, velocity))


class Site:
    """The site selects the publisher, topic, frame and joint names independently of the guest."""
    def __init__(self, api, config, resources):
        if (api.kind not in ("ros2", "ros2-joint-state") or config.get("profile") != api.route["profile"]
                or not re.fullmatch(r"(?:/[a-zA-Z_][a-zA-Z_0-9]*)+", config.get("topic", ""))
                or not isinstance(config.get("frame_id"), str)):
            raise ValueError("invalid site binding")
        names = config["joints"]
        if api.kind == "ros2-joint-state":
            text_bytes(config["frame_id"], 0, 255)
        if (not isinstance(names, list) or not 1 <= len(names) <= MAX_JOINTS
                or any(not isinstance(s, str) or not (NAME.fullmatch(s) if api.kind == "ros2" else text_bytes(s, 1, 95))
                       for s in names)
                or len(names) != len(set(names))):
            raise ValueError("invalid site joint allowlist")
        expected = config.get("publisher")
        if expected is not None and (not isinstance(expected, str)
                or not re.fullmatch(r"(?:/[a-zA-Z_][a-zA-Z_0-9]*)+", expected)):
            raise ValueError("publisher must be a fully qualified ROS node name")
        pinned = config.get("publisher_gid")
        if pinned is not None and (not isinstance(pinned, str)
                or not re.fullmatch(r"(?:[0-9a-fA-F]{2})+", pinned) or not any(bytes.fromhex(pinned))):
            raise ValueError("invalid publisher_gid")
        if "max_age_ns" in config or "max_future_ns" in config:
            age, future = config.get("max_age_ns"), config.get("max_future_ns")
            if type(age) is not int or age <= 0 or type(future) is not int or future < 0:
                raise ValueError("set both max_age_ns (positive) and max_future_ns (nonnegative) in site time")
        self.api, self.config = api, dict(config, joints=tuple(names))
        self.publisher_gid = bytes.fromhex(pinned) if pinned else None
        self.last_stamp = None
        self.pending = None
        import rclpy
        from rclpy.context import Context
        from rclpy.executors import SingleThreadedExecutor
        from rclpy.qos import qos_profile_sensor_data
        from sensor_msgs.msg import JointState as Message

        context = Context()
        rclpy.init(args=[], context=context)
        resources.callback(context.try_shutdown)
        node = rclpy.create_node("wros_state_observer", context=context, use_global_arguments=False,
                                 enable_rosout=False, start_parameter_services=False)
        resources.callback(node.destroy_node)
        self.executor = SingleThreadedExecutor(context=context)
        resources.callback(self.executor.shutdown)
        self.node = node
        self.executor.add_node(node)
        resources.callback(self.executor.remove_node, node)
        node.create_subscription(Message, config["topic"], self.receive, qos_profile_sensor_data)

    def _sender(self, info):
        # Some rclpy versions expose a dict without a per-message GID.
        # Bind the single discovered endpoint for this session. Graph data
        # does not replace DDS authentication or publisher access control.
        peers = self.node.get_publishers_info_by_topic(self.config["topic"])
        if len(peers) != 1:
            raise ValueError("site requires exactly one ROS publisher")
        endpoint = peers[0]
        name = endpoint.node_namespace.rstrip("/") + "/" + endpoint.node_name
        if self.config.get("publisher", name) != name:
            raise ValueError("unexpected publisher node")
        gid = bytes(endpoint.endpoint_gid)
        origin = info.get("publisher_gid") if isinstance(info, dict) else getattr(info, "publisher_gid", None)
        if not any(gid) or (self.publisher_gid is not None and gid != self.publisher_gid):
            raise ValueError("unexpected publisher endpoint")
        if origin is not None and bytes(origin) != gid:
            raise ValueError("message publisher does not match discovered endpoint")
        return gid

    def _check_stamp(self, ns):
        # Header time and the local ROS clock must share a trusted epoch.
        # This is independent of the monotonic deadline for receiving data.
        if "max_age_ns" not in self.config:
            return
        now = self.node.get_clock().now().nanoseconds
        if now <= 0 or ns <= 0:
            raise ValueError("site clock or sample timestamp is unset")
        if now - ns > self.config["max_age_ns"]:
            raise ValueError("stale site timestamp")
        if ns - now > self.config["max_future_ns"]:
            raise ValueError("future site timestamp")

    def receive(self, msg, info):
        self.pending = None
        gid = self._sender(info)
        stamp = msg.header.stamp
        if (msg.header.frame_id != self.config["frame_id"] or len(msg.name) != len(self.config["joints"])
                or set(msg.name) != set(self.config["joints"]) or not 0 <= stamp.nanosec < 10**9):
            raise ValueError("unexpected site metadata")
        ns = int(stamp.sec) * 10**9 + int(stamp.nanosec)
        self._check_stamp(ns)
        if self.last_stamp is not None and ns <= self.last_stamp:
            raise ValueError("duplicate or out-of-order site timestamp")
        sample = (RosJointState.from_ros(msg) if self.api.kind == "ros2-joint-state" else
                  JointState(ns, msg.name, msg.position, msg.velocity, msg.effort))
        frame = self.api.encode(sample)
        self.publisher_gid, self.last_stamp, self.pending = gid, ns, frame

    def read(self, deadline, peer=None):
        while self.pending is None:
            if peer is not None and peer.poll(0):
                raise EOFError("driver disconnected during observation")
            left = remaining(deadline)
            self.executor.spin_once(timeout_sec=0.05 if left is None else min(left, 0.05))
        frame, self.pending = self.pending, None
        self._check_stamp(self.last_stamp)
        return frame


def credentials(sock, uid):
    if sock.family != socket.AF_UNIX or sock.type != socket.SOCK_STREAM:
        raise ValueError("expected a Unix stream")
    pid, actual, _ = struct.unpack("3i", sock.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
    if pid <= 0 or uid != actual:
        raise PermissionError("wrong Unix peer")


def receive_exact(sock, n, deadline=None, peer=None):
    data = bytearray()
    while len(data) < n:
        if peer is not None:
            # Also watch the VM-side driver while waiting on the LLAPI stream.
            readable, _, _ = select.select([sock, peer], [], [], remaining(deadline))
            if peer in readable:
                raise EOFError("driver disconnected or pipelined another request")
            if not readable:
                raise TimeoutError("state deadline expired")
        sock.settimeout(remaining(deadline) if deadline is not None else None)
        chunk = sock.recv(n - len(data))
        if not chunk:
            if not data and deadline is None:
                return None
            raise EOFError("truncated state packet")
        data.extend(chunk)
    return bytes(data)


class DigitInput:
    """A separately supervised LLAPI owner sends a length-prefixed WRS1 or WDO1 snapshot per sample."""
    def __init__(self, api, channel, uid):
        if api.kind not in ("digit-llapi", "digit-observation"):
            raise ValueError("wrong Digit source")
        credentials(channel, uid)
        self.channel, self.api = channel, api
        self.last_stamp = None

    def read(self, deadline, peer=None):
        size, = struct.unpack("<I", receive_exact(self.channel, 4, deadline, peer))
        if not 0 < size < MAX_FRAME:
            raise ValueError("invalid Digit observation length")
        packet = receive_exact(self.channel, size, deadline, peer)
        value = self.api.decode(packet)
        stamp = value.stamp_ns if isinstance(value, JointState) else value.time
        if self.last_stamp is not None and stamp <= self.last_stamp:
            raise ValueError("duplicate or out-of-order Digit timestamp")
        self.last_stamp = stamp
        return packet


def serve(sock, api, uid, source, limit=MAX_FRAME):
    credentials(sock, uid)
    if not 0 < limit <= MAX_FRAME:
        raise ValueError("invalid frame limit")
    digest = bytes.fromhex(api.route["sha256"])
    peer = select.poll()
    peer.register(sock, select.POLLHUP | select.POLLERR)
    previous = 0
    while True:
        head = receive_exact(sock, HEADER.size)
        if head is None:
            return
        magic, contract, op, size, deadline, seq = HEADER.unpack(head)
        now = time.monotonic_ns()
        if (magic != MAGIC or contract != digest or op != 1 or size or seq <= previous
                or not now < deadline <= NO_DEADLINE_NS):
            raise ValueError("invalid state request")
        previous = seq
        if isinstance(source, Site):
            frame = source.read(deadline, peer)
        elif isinstance(source, DigitInput):
            frame = source.read(deadline, sock)
        else:
            frame = source.read(deadline)
        if len(frame) + 1 > limit:
            raise ValueError("sample exceeds reserved frame")
        api.decode(frame)
        sock.settimeout(remaining(deadline))
        sock.sendall(HEADER.pack(MAGIC, digest, op | 0x80000000, len(frame) + 1, deadline, seq) + b"\0" + frame)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", required=True, choices=sorted(ROUTES))
    parser.add_argument("--peer-uid", required=True, type=int, help="UID connecting the Unix socket")
    parser.add_argument("--frame-bytes", type=int, default=MAX_FRAME)
    endpoint = parser.add_mutually_exclusive_group(required=True)
    endpoint.add_argument("--connected-fd", type=int)
    endpoint.add_argument("--listen-fd", type=int)
    endpoint.add_argument("--bound-fd", type=int, help="Unix socket bound by a supervisor before dropping privileges")
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--model-directory", type=Path)
    source.add_argument("--unitree-root", type=Path, help="pinned unitree_mujoco checkout for G1, Go2 or H1")
    source.add_argument("--ros-site", type=Path)
    source.add_argument("--digit-fd", type=int)
    parser.add_argument("--digit-uid", type=int)
    parser.add_argument("--steps", type=int, default=1)
    args = parser.parse_args()
    api = RobotState(args.profile)
    with ExitStack() as resources:
        fd = next(fd for fd in (args.connected_fd, args.listen_fd, args.bound_fd) if fd is not None)
        sock = resources.enter_context(socket.socket(fileno=fd))
        if args.bound_fd is not None:
            if sock.family != socket.AF_UNIX or sock.type != socket.SOCK_STREAM or not sock.getsockname():
                raise ValueError("expected a bound Unix stream")
            # The UID at listen(2) is the identity reported to the WROS broker.
            sock.listen(1)
        if args.connected_fd is None:
            sock = resources.enter_context(sock.accept()[0])
        credentials(sock, args.peer_uid)
        if args.model_directory:
            reader = Simulation(api, args.model_directory, args.steps)
        elif args.unitree_root:
            reader = Simulation(api, args.unitree_root, args.steps, unitree=True)
        elif args.ros_site:
            config = json.loads(args.ros_site.read_bytes())
            if not isinstance(config, dict) or not (config.get("publisher") or config.get("publisher_gid")):
                parser.error("--ros-site requires an approved publisher or publisher_gid")
            reader = Site(api, config, resources)
        else:
            if args.digit_uid is None:
                parser.error("--digit-fd needs --digit-uid")
            channel = resources.enter_context(socket.socket(fileno=args.digit_fd))
            reader = DigitInput(api, channel, args.digit_uid)
        serve(sock, api, args.peer_uid, reader, args.frame_bytes)


if __name__ == "__main__":
    main()
