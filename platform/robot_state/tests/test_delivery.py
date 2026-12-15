"""Local alert recovery. The full multi-UID flow runs in the guest lab."""
from contextlib import ExitStack
import json
import os
from pathlib import Path
import socket
from tempfile import TemporaryDirectory
from unittest import TestCase, main
from unittest.mock import patch

from robot_state import delivery
from robot_state.delivery_service import start


class Delivery(TestCase):
    def setUp(self):
        scope = ExitStack()
        self.addCleanup(scope.close)
        self.directory = Path(scope.enter_context(TemporaryDirectory())).resolve()
        self.message = dict(schema="wros-observer-alert/1", event="FAIL", event_id="a"*32,
                            unix_ns=1, profile="local-read", hardware_id="lab", site_uid=24003,
                            attempt_id="b"*32, reason="unavailable")
        self.relay = self.directory / "relay"
        self.inbox = self.directory / "inbox"
        self.endpoint = (self.inbox / "notify.sock", 24005, None)
        for root in (self.relay, self.inbox):
            root.mkdir(mode=0o700)
        self.fd = scope.enter_context(delivery.ownership(self.relay))
        self.receiving = scope.enter_context(delivery.ownership(self.inbox))
        self.file = self.message["event_id"] + ".json"

    def test_lost_ack_replay_is_idempotent(self):
        def receive(event, endpoint):
            self.assertEqual(endpoint, self.endpoint)
            delivery.deliver(self.inbox, self.receiving, event)

        def lost_ack(event, endpoint):
            receive(event, endpoint)
            raise OSError("recipient committed but ACK lost")

        with patch.object(delivery, "forward", side_effect=lost_ack), self.assertRaises(OSError):
            delivery.deliver(self.relay, self.fd, self.message, self.endpoint)
        saved = self.inbox / self.file
        inode = saved.stat().st_ino
        self.assertEqual(saved.read_bytes(), (self.relay / self.file).read_bytes())
        with patch.object(delivery, "forward", side_effect=receive):
            delivery.replay(self.relay, self.fd, self.endpoint)
        self.assertEqual(list(self.relay.iterdir()), [])
        self.assertEqual(saved.stat().st_ino, inode)
        self.assertEqual(json.loads(saved.read_bytes()), self.message)

    def test_crash_before_persistence_blocks_delivery(self):
        with patch.object(os, "fsync", side_effect=OSError("durability unknown")), \
                patch.object(delivery, "forward") as send, self.assertRaises(OSError):
            delivery.deliver(self.relay, self.fd, self.message, self.endpoint)
        send.assert_not_called()
        with self.assertRaisesRegex(ValueError, "interrupted alert spool"):
            delivery.replay(self.relay, self.fd, self.endpoint)

    def test_failed_delivery_keeps_outbox_and_conflict(self):
        with patch.object(delivery, "forward", side_effect=OSError("offline")), self.assertRaises(OSError):
            delivery.deliver(self.relay, self.fd, self.message, self.endpoint)
        with self.assertRaisesRegex(ValueError, "conflicting"):
            delivery.deliver(self.relay, self.fd, dict(self.message, reason="changed"), self.endpoint)
        self.assertEqual(json.loads((self.relay/self.file).read_bytes()), self.message)

    def test_probe_and_wrong_peer(self):
        with patch.object(delivery, "forward") as forward:
            delivery.deliver(self.relay, self.fd, dict(self.message, event="PROBE"), self.endpoint)
        forward.assert_called_once()
        self.assertEqual(list(self.relay.iterdir()), [])
        left, right = socket.socketpair(type=socket.SOCK_SEQPACKET)
        with left, right, self.assertRaises(PermissionError):
            delivery.identity(left, os.geteuid()+1)

    def test_service_refuses_bad_directory_or_wrong_identity(self):
        with self.assertRaises((PermissionError, ValueError)):
            start(self.directory, os.geteuid())
        with self.assertRaises(PermissionError):
            start(self.directory, os.geteuid()+1)
        bad = self.directory/"notify.sock"
        bad.write_bytes(b"preserve")
        self.directory.chmod(0o710)
        with self.assertRaises(PermissionError):
            start(self.directory, os.geteuid()+1)
        self.assertEqual(bad.read_bytes(), b"preserve")


if __name__ == "__main__":
    main()
