"""Offline regression checks for versioned robot adapters. Requires Python protobuf."""
import os
from pathlib import Path
import socket
import sys
import time
import unittest
from unittest.mock import Mock, patch

from google.protobuf import descriptor_pb2, descriptor_pool, message_factory

PLATFORM = Path(__file__).resolve().parents[3] / "platform"
sys.path[:0] = [str(PLATFORM / "ros2/industrial"), str(PLATFORM / "boston_dynamics")]
from industrial import IndustrialROS2, ROUTES, verify_layout
import ros_peer as industrial_peer
import orbit_backend as orbit
import spot


def deadline():
    return time.monotonic_ns() + 2_000_000_000


class SpotProfiles(unittest.TestCase):
    def test_release_specific_descriptor(self):
        self.assertEqual(spot.Spot().version, "spot-sdk@5.0.1")
        name = "bosdyn.api.AprilTagProperties"
        new = spot.Spot("spot-sdk@5.2.0")
        tag = spot.protobuf(name, new.version)(num_observations=3)
        self.assertEqual(new.encode(name, tag), b"\x60\x03")
        self.assertEqual(new.decode(name, b"\x60\x03"), {"num_observations": 3})
        self.assertNotIn("num_observations", spot.protobuf(name).DESCRIPTOR.fields_by_name)
        with self.assertRaises(ValueError):
            spot.Spot().encode(name, tag)
        with self.assertRaises(KeyError):
            spot.protobuf("bosdyn.api.GetFanInformationResponse")
        with self.assertRaises(KeyError):
            spot.protobuf(name, orbit.PROFILE)

    def test_generated_map_class_and_changed_nested_type(self):
        # Python stubs omit derived JSON names even for nested map entries.
        version = "spot-sdk@5.2.0"
        name = "bosdyn.api.GetFanInformationResponse"
        raw = (spot.HERE / spot.DESCRIPTORS[version]).read_bytes()
        vendor = descriptor_pool.DescriptorPool()
        for file in descriptor_pb2.FileDescriptorSet.FromString(raw).file:
            for desc in file.message_type:
                spot._clear_json_names(desc)
            vendor.Add(file)
        cls = message_factory.GetMessageClass(vendor.FindMessageTypeByName(name))
        response = cls()
        response.fan_information["body_fan_0"].frequency = 21.5
        api = spot.Spot(version)
        self.assertEqual(api.encode(name, response), response.SerializeToString(deterministic=True))
        world = "bosdyn.api.WorldObject"
        with self.assertRaises(ValueError):
            api.encode(world, spot.protobuf(world)())

    def test_untrusted_descriptor(self):
        spot.pool.cache_clear()
        try:
            with patch.object(Path, "read_bytes", return_value=b"corrupt"):
                # Keep the reviewed catalog separate from the simulated damaged asset.
                with patch.object(spot, "catalog", return_value={"releases": {
                        spot.DEFAULT: {"descriptor_sha256": "ab" * 32}}}):
                    with self.assertRaisesRegex(ValueError, "descriptor set"):
                        spot.pool(spot.DEFAULT)
        finally:
            spot.pool.cache_clear()


class OrbitReads(unittest.TestCase):
    def setUp(self):
        self.api = spot.Spot(orbit.PROFILE)
        env = patch.dict(os.environ, ORBIT_URL="https://orbit.example", ORBIT_TOKEN_FILE="site.token")
        env.start()
        self.addCleanup(env.stop)

    def route(self, method):
        return self.api._routes[orbit.PROFILE + ":call:" + method]

    def test_reject_unsafe_origin_and_nonread_route(self):
        route = self.route(orbit.LIST_ROBOTS)
        for invalid in ("http://host", "https://name:password@host", "https://host/api", "https://host?url=x"):
            with self.subTest(invalid=invalid), patch.dict(os.environ, ORBIT_URL=invalid):
                with self.assertRaises(ValueError):
                    orbit.OrbitEndpoint(route)
        with self.assertRaises(ValueError):
            orbit.OrbitEndpoint(dict(route, policy="operator"))

    def test_reject_invalid_request_before_network(self):
        route = self.route(orbit.LIST_ROBOTS)
        peer = orbit.OrbitEndpoint(route)
        with patch.object(peer, "_get") as get:
            for body in (b"", b"\1", b"\0\x08\x65", b"\0\x18\x01", b"\0\x08\x00"):
                with self.subTest(body=body), self.assertRaises(ValueError):
                    peer.transact(body, deadline())
            with self.assertRaises(TimeoutError):
                peer.transact(b"\0", 0)
            get.assert_not_called()

    def test_page_and_robot_identity(self):
        peer = orbit.OrbitEndpoint(self.route(orbit.LIST_ROBOTS))
        for meta in ({"limit": 25, "offset": 1, "count": 5},
                     {"limit": 25, "offset": 0, "count": False},
                     {"limit": 25, "offset": 0, "count": 0}):
            with patch.object(peer, "_get", return_value={"items": [{"id": "x"}], "page": meta}):
                with self.assertRaises(ValueError):
                    peer.transact(b"\0", deadline())
        route = self.route(orbit.GET_ROBOT)
        peer = orbit.OrbitEndpoint(route)
        with patch.object(peer, "_get", return_value={"id": "other"}) as get:
            for value in ("", "..", "../robot", "a/b", "a\nb"):
                with self.assertRaises(ValueError):
                    peer.transact(b"\0" + self.api.encode(route["request"], {"id": value}), deadline())
            get.assert_not_called()
            with self.assertRaisesRegex(ValueError, "mismatch"):
                peer.transact(b"\0" + self.api.encode(route["request"], {"id": "robot 1"}), deadline())
            self.assertEqual(get.call_args.args[0], orbit.ROBOTS + "/robot%201")

    def test_no_redirect_or_large_response(self):
        peer = orbit.OrbitEndpoint(self.route(orbit.LIST_WALKS))
        with patch.object(Path, "read_text", return_value="test-token"), patch.object(orbit, "HTTPSConnection") as conn:
            reply = conn.return_value.getresponse.return_value
            reply.status = 302
            with self.assertRaises(OSError):
                peer.transact(b"\0", deadline())
            conn.return_value.request.assert_called_once()
            conn.return_value.close.assert_called_once()
            reply.status = 200
            reply.headers.get_content_type.return_value = "application/json"
            reply.length = orbit.MAX_JSON + 1
            with self.assertRaisesRegex(ValueError, "oversized"):
                peer.transact(b"\0", deadline())
            reply.read1.assert_not_called()


class IndustrialTelemetry(unittest.TestCase):
    def test_only_reads_and_matching_profile(self):
        self.assertEqual(len(ROUTES), 11)
        api = IndustrialROS2("melfa-ros2@1.0.0")
        for key, row in ROUTES.items():
            self.assertEqual((row["role"], row["request"], row["motion"]), ("read", None, False))
            submit = Mock()
            request = {} if row["version"] == api.version else None
            with self.assertRaises(ValueError):
                api.exchange(key, request, submit, token=1, packet_bytes=4096)
            submit.assert_not_called()

    def test_cdr_layout_and_topic(self):
        api = IndustrialROS2("melfa-ros2@1.0.0")
        name, topic = "melfa_msgs/msg/ControllerType", "/gpio_controller/controller_type"
        state = {"controller_type": "CR800"}
        for big in (True, False):
            sample = api.encode(name, state, big_endian=big)
            submit = Mock(return_value=b"\0" + sample)
            self.assertEqual(api.read(topic, submit, token=1), state)
            submit.assert_called_once_with(b"")
            with self.assertRaises(ValueError):
                api.decode(name, sample[:-1])
        cls = Mock()
        cls.get_fields_and_field_types.return_value = {"wrong_name": "string"}
        with self.assertRaises(ValueError):
            verify_layout(api, name, lambda _: cls)

    def test_socket_rejects_wrong_uid_and_unreviewed_frames(self):
        key = next(iter(ROUTES))
        digest = bytes.fromhex(ROUTES[key]["sha256"])
        magic = industrial_peer.MAGIC
        sock, other = socket.socketpair()
        with sock, other:
            with self.assertRaises(PermissionError):
                industrial_peer.serve(sock, key, os.getuid() + 1, 4096, Mock())
        for fields in ((magic, bytes(32), 1, 0, deadline(), 1),
                       (magic, digest, 2, 0, deadline(), 1),
                       (magic, digest, 1, 1, deadline(), 1),
                       (magic, digest, 1, 0, 0, 1),
                       (magic, digest, 1, 0, deadline(), 0)):
            source = Mock()
            client, peer = socket.socketpair()
            with client, peer:
                client.sendall(industrial_peer.HEADER.pack(*fields))
                client.shutdown(socket.SHUT_WR)
                with self.assertRaises(ValueError):
                    industrial_peer.serve(peer, key, os.getuid(), 4096, lambda _: source)
                source.read.assert_not_called()
                source.close.assert_called_once_with()


if __name__ == "__main__":
    unittest.main()
