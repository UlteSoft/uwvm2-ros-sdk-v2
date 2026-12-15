"""Use unittest without any network, model downloads or site packages."""
from concurrent.futures import ThreadPoolExecutor
from contextlib import ExitStack
from pathlib import Path
import os
import socket
import struct
import tempfile
import time
from types import SimpleNamespace
import unittest

from robot_state import RosJointState, DigitObservation, JointState, RobotState, ROUTES, MAX_FRAME
from robot_state.models import verify_hash
from robot_state.peer import NO_DEADLINE_NS, remaining, DigitInput, HEADER, MAGIC, Site, credentials, receive_exact, serve
from robot_state.state import PAGE


def sample(api):
    names = api.expected or ("arm/a", "arm/b")
    pos = tuple(i + 0.125 for i in range(len(names)))
    if api.kind == "ros2-joint-state":
        return RosJointState(-1, 234, "base", names, (), pos, pos)
    if api.kind == "digit-observation":
        return DigitObservation(.125, True, 94, *(pos[:n] for n in (3,4,3,3,4,3,3,3,20,20,20,10,10)))
    return JointState(1234, names, pos, pos, pos)


class StateTests(unittest.TestCase):
    def setUp(self):
        self.api = RobotState("tesla-optimus-site@1.0.0")
        self.raw = self.api.encode(sample(self.api))

    def test_profiles(self):
        self.assertEqual(len({r["sha256"] for r in ROUTES.values()}), len(ROUTES))
        for tag in ROUTES:
            with self.subTest(profile=tag):
                api = RobotState(tag)
                data = sample(api)
                raw = api.encode(data)
                self.assertEqual(api.decode(raw), data)
                self.assertEqual(api.read(lambda request: bytes(1) + raw, packet_bytes=MAX_FRAME), data)
                if tag != self.api.route["profile"]:
                    with self.assertRaises(ValueError):
                        self.api.decode(raw)
                if api.expected:
                    with self.assertRaises(ValueError):
                        api.encode(JointState(1, ["unknown"], [0]))
        with self.assertRaises(ValueError):
            RobotState("tesla-optimus-site")

    def test_invalid_records(self):
        self.assertEqual(self.api.decode(self.api.encode(JointState(0, ["b", "a"], [3, 7]))).position, (7, 3))
        for value in [float("nan"), float("inf"), float("-inf")]:
            with self.assertRaises(ValueError):
                self.api.encode(JointState(0, ["a"], [value]))
        for bad in [JointState(-1, ["a"], [1]), JointState(0, ["a", "a"], [1, 2]),
                    JointState(0, ["unexpected name"], [1]), JointState(0, ["a"], [1], [2, 3]),
                    JointState(0, [], []), JointState(0, ["x"*96], [1])]:
            with self.assertRaises(ValueError):
                self.api.encode(bad)
        raw = self.raw
        for bad in [raw[:n] for n in range(len(raw))] + [
                raw + bytes(1), raw[:18] + b"\x04" + raw[19:], raw.replace(b"arm/b", b"arm/a"),
                raw.replace(b"arm/b", b"arm/0"), raw[:-8] + struct.pack("<d", float("nan"))]:
            with self.assertRaises(ValueError):
                self.api.decode(bad)
        names = [str(i).zfill(95) for i in range(128)]
        vals = [0.0] * 128
        self.assertEqual(len(self.api.encode(JointState(0, names, vals, vals, vals))), MAX_FRAME - 1)

    def test_page_assembly_and_token_lifetime(self):
        body = bytes(1) + self.raw
        tokens = []
        def exchange(req):
            magic, op, token, offset, size = PAGE.unpack(req)
            self.assertEqual((magic, op, size), (b"AGP\1", 3 if offset else 2, len(body) if offset else 0))
            if not offset:
                tokens.append(token)
            return PAGE.pack(magic, 5, token, offset, len(body)) + body[offset:offset+7]
        for _ in range(2):
            self.assertEqual(self.api.read(exchange, packet_bytes=31, frame_bytes=100), sample(self.api))
        self.assertEqual(tokens, [1, 2])
        with self.assertRaises(ValueError):
            self.api.read(exchange, token=2, frame_bytes=100)
        for off in [0, 4, 5, 8, 16, 19, 23]:
            def damaged(req):
                page = bytearray(exchange(req))
                page[off] ^= 128
                return page
            with self.assertRaises(ValueError):
                self.api.read(damaged, frame_bytes=100)

    def test_source_principals(self):
        a, b = socket.socketpair()
        with a, b:
            with self.assertRaises(PermissionError):
                credentials(a, os.getuid() + 1)
            ll = RobotState("agility-digit-llapi@1.0.0")
            source = DigitInput(ll, a, os.getuid())
            for body in [self.raw, ll.encode(sample(ll))]:
                b.sendall(struct.pack("<I", len(body)) + body)
                if body == self.raw:
                    with self.assertRaises(ValueError):
                        source.read(time.monotonic_ns() + 10**9)
                else:
                    self.assertEqual(source.read(time.monotonic_ns() + 10**9), body)
            b.sendall(struct.pack("<I", len(body)) + body)
            with self.assertRaisesRegex(ValueError, "timestamp"):
                source.read(time.monotonic_ns() + 10**9)
            b.sendall(struct.pack("<I", MAX_FRAME))
            with self.assertRaises(ValueError):
                source.read(time.monotonic_ns() + 10**9)

    def test_long_and_unbounded_observations(self):
        # Exercise the real wire header and socket timeout, including on 32-bit hosts.
        self.assertIsNone(remaining(NO_DEADLINE_NS))
        for until in [time.monotonic_ns() + 7200 * 10**9, NO_DEADLINE_NS, 1, NO_DEADLINE_NS + 1]:
            seen = []
            source = SimpleNamespace(read=lambda d: seen.append(d) or self.raw)
            header = [MAGIC, bytes.fromhex(self.api.route["sha256"]), 1, 0, until, 1]
            a, b = socket.socketpair()
            with a, b:
                a.sendall(HEADER.pack(*header))
                a.shutdown(socket.SHUT_WR)
                if until in (1, NO_DEADLINE_NS + 1):
                    with self.assertRaises(ValueError):
                        serve(b, self.api, os.getuid(), source)
                    self.assertFalse(seen)
                else:
                    serve(b, self.api, os.getuid(), source)
                    self.assertEqual(seen, [until])
                    self.assertEqual(HEADER.unpack(a.recv(HEADER.size))[4], until)
                    self.assertEqual(a.recv(len(self.raw)+1), b"\0" + self.raw)

    def test_cancel_pending_digit_on_driver_exit(self):
        api = RobotState("agility-digit-observation@1.0.0")
        a, b = socket.socketpair()
        c, d = socket.socketpair()
        with a, b, c, d:
            source = DigitInput(api, d, os.getuid())
            a.sendall(HEADER.pack(MAGIC, bytes.fromhex(api.route["sha256"]), 1, 0, NO_DEADLINE_NS, 1))
            a.close()
            with self.assertRaises(EOFError):
                serve(b, api, os.getuid(), source)

    def test_only_one_read_per_sequence(self):
        api = self.api
        calls = []
        def read(deadline):
            calls.append(deadline)
            return self.raw
        source = SimpleNamespace(read=read)
        head = [MAGIC, bytes.fromhex(api.route["sha256"]), 1, 0, time.monotonic_ns()+10**10, 1]
        for i, value in enumerate([b"WRONG", bytes(32), 2, 1, 0, 0]):
            a, b = socket.socketpair()
            with a, b:
                bad = head.copy()
                bad[i] = value
                a.sendall(HEADER.pack(*bad))
                a.shutdown(socket.SHUT_WR)
                with self.assertRaises(ValueError):
                    serve(b, api, os.getuid(), source)
        self.assertFalse(calls)
        a, b = socket.socketpair()
        with ThreadPoolExecutor(1) as pool, a, b:
            response = pool.submit(serve, b, api, os.getuid(), source)
            a.sendall(HEADER.pack(*head) * 2)
            a.shutdown(socket.SHUT_WR)
            with self.assertRaises(ValueError):
                response.result(3)
            reply = receive_exact(a, HEADER.size + len(self.raw) + 1, head[4])
            self.assertEqual(reply, HEADER.pack(*head[:2], 0x80000001, len(self.raw)+1, *head[4:]) + b"\0"+self.raw)
            self.assertEqual(calls, [head[4]])

    def test_site_freshness_policy(self):
        binding = dict(profile=self.api.route["profile"], joints=["a"], topic="/test", frame_id="base")
        with ExitStack() as stack:
            for age, future in ((1, None), (None, 0), (0, 0), (1, -1), (True, 0), (1, 2.0)):
                config = dict(binding)
                if age is not None:
                    config["max_age_ns"] = age
                if future is not None:
                    config["max_future_ns"] = future
                with self.assertRaisesRegex(ValueError, "max_age_ns"):
                    Site(self.api, config, stack)
        site = Site.__new__(Site)
        site.api, site.config = self.api, dict(binding, max_age_ns=100, max_future_ns=5)
        site.publisher_gid = site.last_stamp = None
        clock = SimpleNamespace(nanoseconds=10**9 + 101)
        endpoint = SimpleNamespace(node_name="sensor", node_namespace="/", endpoint_gid=bytes([1]))
        site.node = SimpleNamespace(get_publishers_info_by_topic=lambda _: [endpoint],
                                    get_clock=lambda: SimpleNamespace(now=lambda: clock))
        stamp = SimpleNamespace(sec=1, nanosec=0)
        msg = SimpleNamespace(header=SimpleNamespace(frame_id="base", stamp=stamp),
                              name=["a"], position=[2], velocity=[], effort=[])
        for ns, reason in ((0, "stale"), (107, "future")):
            stamp.nanosec = ns
            with self.assertRaisesRegex(ValueError, reason):
                site.receive(msg, {})
            self.assertIsNone(site.last_stamp)
            self.assertIsNone(site.pending)
        stamp.nanosec = 1
        site.receive(msg, {})
        clock.nanoseconds += 1
        with self.assertRaisesRegex(ValueError, "stale"):
            site.read(NO_DEADLINE_NS)
        self.assertIsNone(site.pending)
        stamp.nanosec = 107
        site.receive(msg, {})
        self.assertEqual(self.api.decode(site.read(NO_DEADLINE_NS)).position, (2,))
        clock.nanoseconds = 0
        with self.assertRaisesRegex(ValueError, "unset"):
            site.receive(msg, {})

    def test_site_binding(self):
        with ExitStack() as stack:
            for topic, joints in [("/ok", []), ("/ok", ["a", "a"]), ("relative", ["a"])]:
                with self.assertRaises(ValueError):
                    Site(self.api, dict(profile=self.api.route["profile"], joints=joints, topic=topic, frame_id=""), stack)
        site = Site.__new__(Site)
        site.api, site.config = self.api, dict(joints=["a"], frame_id="base", topic="/test", publisher="/site/robot")
        site.publisher_gid = site.last_stamp = None
        endpoint = SimpleNamespace(node_name="robot", node_namespace="/site", endpoint_gid=[1] * 16)
        endpoints = [endpoint]
        site.node = SimpleNamespace(get_publishers_info_by_topic=lambda topic: endpoints)
        msg = SimpleNamespace(header=SimpleNamespace(frame_id="foreign", stamp=SimpleNamespace(sec=1, nanosec=0)),
                              name=["a"], position=[2], velocity=[], effort=[])
        with self.assertRaises(ValueError):
            site.receive(msg, {})
        msg.header.frame_id = "base"
        msg.name = ["b"]
        with self.assertRaises(ValueError):
            site.receive(msg, {})
        msg.name = ["a"]
        site.receive(msg, {})
        self.assertEqual(self.api.decode(site.pending).position, (2,))
        for second in (1, 0):
            msg.header.stamp.sec = second
            with self.assertRaisesRegex(ValueError, "timestamp"):
                site.receive(msg, {})
            self.assertIsNone(site.pending)
        msg.header.stamp.sec = 2
        with self.assertRaisesRegex(ValueError, "publisher"):
            site.receive(msg, {"publisher_gid": bytes([4] * 16)})
        endpoints.append(endpoint)
        with self.assertRaisesRegex(ValueError, "publisher"):
            site.receive(msg, {})
        endpoints.pop()
        endpoint.endpoint_gid = [2] * 16
        with self.assertRaisesRegex(ValueError, "endpoint"):
            site.receive(msg, {})
        endpoint.endpoint_gid = [1] * 16
        site.receive(msg, {"publisher_gid": bytes(endpoint.endpoint_gid)})
        self.assertEqual(site.last_stamp, 2_000_000_000)

    def test_deployment_documents(self):
        from robot_state.deployment import documents, write
        import xml.etree.ElementTree as ET
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            for name in ("guest.wasm", "provider"):
                (root / name).write_bytes(b"fixture")
            ids = dict(vm_uid=24101, driver_uid=24102, site_uid=24003)
            with self.assertRaises(TypeError):
                documents(root, next(iter(ROUTES)), **ids)
            uid = dict(**ids, vm_memory_bytes=3 << 30, vm_pids=94, vm_cpu_micros=280000,
                       driver_memory_bytes=713 << 20, driver_pids=71, driver_cpu_micros=63000)
            for tag, route in ROUTES.items():
                xml, rights = documents(root, tag, **uid)
                endpoint = xml.find("driver/attachment")
                self.assertEqual(xml.find("vm").get("robot-state-version"), tag)
                self.assertNotIn("request-millis", endpoint.attrib)
                for prefix, node in (("vm", xml.find("vm")), ("driver", endpoint)):
                    for key in ("memory-bytes", "pids", "cpu-micros"):
                        self.assertEqual(int(node.get(key)), uid[prefix + "_" + key.replace("-", "_")])
                self.assertEqual(endpoint.get("robot-state-route"), route["key"])
                self.assertEqual(endpoint.get("contract-sha256"), route["sha256"])
                self.assertEqual(rights.find("driver-resource").get("operation"), route["key"])
                self.assertIsNone(rights.find("local-resource"))
            for opts in [dict(vm_uid=0), dict(driver_uid=24101), dict(site_uid=24102),
                         dict(frame_bytes=24), dict(frame_bytes=MAX_FRAME+1), dict(vm_pids=True),
                         dict(driver_pids=65537), dict(vm_cpu_micros=999), dict(driver_cpu_micros=100000001),
                         dict(vm_memory_bytes=1 << 64), dict(driver_memory_bytes=0)]:
                with self.assertRaises(ValueError):
                    documents(root, tag, **dict(uid, **opts))
            self.assertIsNone(rights.find("interface[@name='robot_state.codec']"))
            bounded, _ = documents(root, tag, request_millis=7200000, **uid)
            self.assertEqual(bounded.find("driver/attachment").get("request-millis"), "7200000")
            for value in (0, -1, True, 9223372036855):
                with self.assertRaises(ValueError):
                    documents(root, tag, request_millis=value, **uid)
            _, requested = documents(root, tag, wire_codec=True, **uid)
            self.assertEqual(requested.find("interface[@name='robot_state.codec']").get("expose"), "allow")
            write(root, tag, steady_clock=True, **uid)
            self.assertEqual(len(ET.parse(root/"rights.xml").findall("local-resource")), 2)
            with self.assertRaises(FileExistsError):
                write(root, tag, **uid)
            (root/"provider").unlink()
            (root/"provider").symlink_to(root/"guest.wasm")
            with self.assertRaises(OSError):
                documents(root, tag, **uid)

    def test_asset_tampering(self):
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            path = root / "model.xml"
            src = dict(format="mjcf")
            path.write_bytes(b"<mujoco/>")
            before = verify_hash(root, src)
            path.write_bytes(b"<changed/>")
            self.assertNotEqual(verify_hash(root, src), before)
            (root / "alias.xml").symlink_to(path)
            with self.assertRaises(ValueError):
                verify_hash(root, src)
