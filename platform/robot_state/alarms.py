"""Acknowledged local handoff to an independently managed site alarm relay."""
from dataclasses import dataclass
import json
from pathlib import Path
import secrets
import socket
import struct
import time


@dataclass(frozen=True)
class AlarmRelay:
    path: Path
    uid: int
    timeout_ms: int | None = None

    def __post_init__(self):
        if not self.path.is_absolute() or type(self.uid) is not int or not 0 <= self.uid < 2**32 - 1:
            raise ValueError("alarm relay needs an absolute path and the service UID")
        if self.timeout_ms is not None and (type(self.timeout_ms) is not int or self.timeout_ms < 1):
            raise ValueError("alarm handoff budget must be a positive number of milliseconds")

    def send(self, event, *, profile, hardware_id, site_uid, attempt_id=None, reason=None):
        """A successful ACK only confirms receipt at the configured local relay."""
        if event not in ("PROBE", "FAIL"):
            raise ValueError("unexpected observer alarm type")
        nonce = secrets.token_hex(16)
        record = dict(schema="wros-observer-alert/1", event_id=nonce, event=event, unix_ns=time.time_ns(),
                      profile=profile, hardware_id=hardware_id, site_uid=site_uid,
                      attempt_id=attempt_id, reason=reason)
        payload = json.dumps(record, ensure_ascii=True, separators=(",", ":")).encode()
        expected = b"ACK " + nonce.encode()
        with socket.socket(socket.AF_UNIX, socket.SOCK_SEQPACKET) as peer:
            if self.timeout_ms is not None:
                try:
                    peer.settimeout(self.timeout_ms / 1000)
                except OverflowError as exc:
                    raise ValueError("alarm handoff budget is not representable") from exc
            peer.connect(str(self.path))
            pid, uid, _ = struct.unpack("iII", peer.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
            if pid <= 0 or uid != self.uid:
                raise PermissionError("unexpected alarm relay identity")
            if peer.send(payload) != len(payload):
                raise OSError("incomplete alarm handoff")
            # An extra byte also distinguishes a longer packet sharing the ACK prefix.
            if peer.recv(len(expected) + 1) != expected:
                raise OSError("missing or mismatched alarm acknowledgement")
        return nonce
