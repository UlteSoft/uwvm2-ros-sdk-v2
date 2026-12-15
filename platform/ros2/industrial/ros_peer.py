"""One read-only ROS 2 subscription per authenticated industrial driver connection."""
import argparse
from contextlib import ExitStack
import select
import socket
import struct
import time

from industrial import IndustrialROS2, ROUTES, verify_layout, wire

HEADER = struct.Struct("<8s32sIIQQ")
MAGIC = b"INDROS2\0"


NO_DEADLINE_NS = (1 << 63) - 1


def remaining(deadline):
    if deadline == NO_DEADLINE_NS:
        return None
    wait = (deadline - time.monotonic_ns()) / 1e9
    if wait <= 0:
        raise TimeoutError("industrial ROS 2 deadline expired")
    return wait


class Subscriber:
    def __init__(self, route):
        import rclpy
        from rclpy.context import Context
        from rclpy.executors import SingleThreadedExecutor
        from rosidl_runtime_py.utilities import get_message

        self.api = IndustrialROS2(route["version"])
        self.name = route["response"]
        self.pending = None
        cls = verify_layout(self.api, self.name, get_message)
        with ExitStack() as resources:
            context = Context()
            rclpy.init(args=[], context=context)
            resources.callback(context.try_shutdown)
            node = rclpy.create_node("wros_industrial_telemetry", context=context,
                                     use_global_arguments=False, enable_rosout=False,
                                     start_parameter_services=False)
            resources.callback(node.destroy_node)
            self.executor = SingleThreadedExecutor(context=context)
            resources.callback(self.executor.shutdown)
            self.executor.add_node(node)
            resources.callback(self.executor.remove_node, node)
            node.create_subscription(cls, route["endpoint"], self._receive, 1, raw=True)
            self.resources = resources.pop_all()

    def _receive(self, data):
        self.pending = data

    def read(self, deadline, limit, peer=None):
        while self.pending is None:
            if peer is not None and peer.poll(0):
                raise EOFError("driver disconnected during observation")
            left = remaining(deadline)
            self.executor.spin_once(timeout_sec=0.05 if left is None else min(left, 0.05))
        raw, self.pending = self.pending, None
        if len(raw) > limit:
            raise ValueError("ROS sample exceeds frame limit")
        # Validate RMW padding and re-encode to the canonical little-endian CDR1 frame.
        decoded = self.api.decode(self.name, raw, rmw_buffer=True)
        return b"\0" + self.api.encode(self.name, decoded)

    def close(self):
        self.resources.close()


def serve(conn, key, peer_uid, frame_bytes, factory=Subscriber):
    if conn.family != socket.AF_UNIX or conn.type != socket.SOCK_STREAM or not 0 < frame_bytes <= wire.MAX_FRAME:
        raise ValueError("invalid industrial driver connection")
    _, uid, _ = struct.unpack("3i", conn.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
    if uid != peer_uid:
        raise PermissionError("unexpected industrial driver UID")
    route = ROUTES[key]
    if route["role"] != "read" or route["request"] or route["motion"]:
        raise PermissionError("only telemetry reads are supported")
    digest = bytes.fromhex(route["sha256"])
    source = factory(route)
    peer = select.poll()
    peer.register(conn, select.POLLHUP | select.POLLERR)
    last = 0
    try:
        while True:
            conn.settimeout(None)
            head = conn.recv(HEADER.size, socket.MSG_WAITALL)
            if not head:
                return
            if len(head) != HEADER.size:
                raise ValueError("truncated driver request")
            magic, expected, op, size, deadline, seq = HEADER.unpack(head)
            if (magic != MAGIC or expected != digest or op != 1 or size or seq <= last
                    or not time.monotonic_ns() < deadline <= NO_DEADLINE_NS):
                raise ValueError("rejected industrial driver request")
            last = seq
            body = (source.read(deadline, frame_bytes, peer) if isinstance(source, Subscriber)
                    else source.read(deadline, frame_bytes))
            if not body or len(body) > frame_bytes or body[0]:
                raise ValueError("invalid industrial response")
            conn.settimeout(remaining(deadline))
            conn.sendall(HEADER.pack(MAGIC, digest, op | 0x80000000, len(body), deadline, seq) + body)
    finally:
        source.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--route", choices=sorted(ROUTES), required=True)
    parser.add_argument("--peer-uid", type=int, required=True)
    parser.add_argument("--frame-bytes", type=int, default=wire.MAX_FRAME)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--connected-fd", type=int)
    group.add_argument("--listen-fd", type=int)
    args = parser.parse_args()
    fd = args.connected_fd if args.listen_fd is None else args.listen_fd
    with socket.socket(fileno=fd) as sock:
        if args.listen_fd is None:
            serve(sock, args.route, args.peer_uid, args.frame_bytes)
        else:
            with sock.accept()[0] as conn:
                serve(conn, args.route, args.peer_uid, args.frame_bytes)


if __name__ == "__main__":
    main()
