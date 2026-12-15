"""No external alarm traffic. Use real local Unix credentials and isolated fake ACKs."""
import json
import os
from pathlib import Path
import socket
import tempfile
from threading import Thread
import unittest
from unittest.mock import patch

from robot_state.alarms import AlarmRelay
from robot_state.commission import DeploymentError, Observer


class AlarmTests(unittest.TestCase):
    def setUp(self):
        # Relative socket paths can exceed the Unix socket limit in deep test trees.
        root = Path(tempfile.gettempdir())
        directory = tempfile.TemporaryDirectory(dir=root)
        self.addCleanup(directory.cleanup)
        # Keep the actual socket in TMPDIR even for long build paths.
        fd = os.open(directory.name, os.O_DIRECTORY | os.O_RDONLY)
        self.addCleanup(os.close, fd)
        self.path = Path(f"/proc/self/fd/{fd}/a")
        self.relay = AlarmRelay(self.path, os.getuid(), 3000)
        self.params = dict(profile="tesla-optimus-site-full@1.0.0", hardware_id="cell-2", site_uid=12000)
        self.events = []

    def listen(self, replies):
        server = socket.socket(socket.AF_UNIX, socket.SOCK_SEQPACKET)
        self.addCleanup(server.close)
        server.settimeout(5)
        server.bind(str(self.path))
        server.listen()
        def process():
            for ack in replies:
                with server.accept()[0] as peer:
                    peer.settimeout(5)
                    data = peer.recv(4096)
                    if not data:
                        return
                    self.events.append(json.loads(data))
                    if ack is None:
                        return
                    reply = b"ACK " + self.events[-1]["event_id"].encode()
                    peer.sendall(reply if ack == "ok" else reply + b"!")
        worker = Thread(target=process)
        worker.start()
        self.addCleanup(worker.join)

    def observer(self):
        return Observer(**self.params, **dict.fromkeys(("bundle", "deployer", "runtime", "policy_root",
                        "driver_root", "cgroup_parent", "cosign", "elf_verifier", "scratch_directory",
                        "runtime_elf_signer"), self.path.parent), max_risk=6, alarm=self.relay)

    def test_acknowledged_failure_does_not_turn_into_success(self):
        self.listen(["ok", "ok"])
        with self.assertRaises(FileNotFoundError):
            self.observer().observe("a" * 64, self.path.parent / "receipt.json")
        self.assertEqual([e["event"] for e in self.events], ["PROBE", "FAIL"])
        self.assertIsNone(self.events[1]["attempt_id"])
        self.assertNotEqual(self.events[0]["event_id"], self.events[1]["event_id"])
        self.assertEqual(self.events[1]["hardware_id"], self.params["hardware_id"])

    def test_wrong_relay_uid_gets_no_data(self):
        self.listen(["ok"])
        with self.assertRaises(PermissionError):
            AlarmRelay(self.path, os.getuid() + 1).send("PROBE", **self.params)
        self.assertEqual(self.events, [])

    def test_no_launch_on_wrong_ack(self):
        self.listen(["extra"])
        with patch.object(Observer, "_launch") as launch:
            with self.assertRaisesRegex(DeploymentError, "not started"):
                self.observer().observe("a" * 64, self.path.parent / "receipt.json")
            launch.assert_not_called()

    def test_missing_failure_ack_is_reported(self):
        self.listen(["ok", None])
        with self.assertRaisesRegex(DeploymentError, "delivery unconfirmed"):
            self.observer().observe("a" * 64, self.path.parent / "receipt.json")
