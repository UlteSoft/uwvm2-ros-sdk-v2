"""Durable local alert relay and separate recipient for supervised Robot State.

The supervisor binds the Unix SEQPACKET socket and passes the bound descriptor
to this service. Listen after changing to the assigned account. Failure ACKs
only follow a durable write at the recipient; a missing ACK is not delivery.
"""
import argparse
import json
import os
from pathlib import Path
import re
import secrets
import socket
import struct
import sys

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from robot_state.unattended import ownership, private_read, encode, _receipt_object, DeploymentError

FIELDS = {"schema", "event_id", "event", "unix_ns", "profile", "hardware_id", "site_uid", "attempt_id", "reason"}


def identity(channel, uid):
    pid, actual, _ = struct.unpack("iII", channel.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12))
    if pid <= 0 or actual != uid:
        raise PermissionError("unexpected alert peer")


def identifier(value):
    return type(value) is str and re.fullmatch("[a-f0-9]{32}", value)


def decode(data):
    event = json.loads(data, object_pairs_hook=_receipt_object)
    if (not isinstance(event, dict) or set(event) != FIELDS or event["schema"] != "wros-observer-alert/1"
            or not identifier(event["event_id"]) or event["event"] not in ("PROBE", "FAIL")
            or type(event["unix_ns"]) is not int or event["unix_ns"] <= 0
            or type(event["site_uid"]) is not int or not 0 < event["site_uid"] < 2**32-1
            or not all(isinstance(event[k], str) and event[k] for k in ("profile", "hardware_id"))
            or event["attempt_id"] is not None and not identifier(event["attempt_id"])
            or event["reason"] is not None and not isinstance(event["reason"], str)):
        raise ValueError("invalid observer alert")
    return event


def commit(root, fd, name, data):
    """Publish by event ID, and treat an identical retry as a duplicate."""
    if os.path.lexists(root / name):
        if private_read(root / name) != data:
            raise ValueError("conflicting alert identifier")
    else:
        temp = ".incoming-" + secrets.token_hex(16)
        with os.fdopen(os.open(temp, os.O_CREAT | os.O_EXCL | os.O_WRONLY | os.O_NOFOLLOW,
                              0o600, dir_fd=fd), "wb") as stream:
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temp, name, src_dir_fd=fd, dst_dir_fd=fd)
    os.fsync(fd)


def forward(message, endpoint):
    address, uid, budget = endpoint
    expected = b"ACK " + message["event_id"].encode()
    with socket.socket(socket.AF_UNIX, socket.SOCK_SEQPACKET) as conn:
        if budget is not None:
            conn.settimeout(budget / 1000)
        conn.connect(str(address))
        identity(conn, uid)
        payload = encode(message)
        if conn.send(payload) != len(payload) or conn.recv(len(expected) + 1) != expected:
            raise OSError("recipient did not acknowledge this alert")


def deliver(root, fd, event, endpoint=None):
    name = event["event_id"] + ".json"
    if event["event"] == "FAIL":
        commit(root, fd, name, encode(event))
    if endpoint is not None:
        forward(event, endpoint)
        if event["event"] == "FAIL":
            os.unlink(name, dir_fd=fd)
            os.fsync(fd)


def replay(root, fd, endpoint):
    for name in sorted(os.listdir(fd)):
        if not re.fullmatch("[a-f0-9]{32}\\.json", name):
            raise ValueError("inspect interrupted alert spool before starting")
        event = decode(private_read(root / name))
        if event["event_id"] + ".json" != name or event["event"] != "FAIL":
            raise ValueError("invalid pending alert")
        deliver(root, fd, event, endpoint)


def serve(server, uid, root, endpoint=None):
    if server.family != socket.AF_UNIX or server.type != socket.SOCK_SEQPACKET:
        raise ValueError("expected bound Unix SEQPACKET server")
    with ownership(root) as fd:
        if endpoint:
            replay(root, fd, endpoint)
        server.listen()
        print("ALERT_READY", flush=True)
        while True:
            conn, _ = server.accept()
            with conn:
                try:
                    identity(conn, uid)
                    body, _, flags, _ = conn.recvmsg(65536)
                    if flags & socket.MSG_TRUNC:
                        raise ValueError("oversize alert packet")
                    event = decode(body)
                    if endpoint and event["event"] == "PROBE":
                        replay(root, fd, endpoint)
                    deliver(root, fd, event, endpoint)
                    ack = b"ACK " + event["event_id"].encode()
                    if conn.send(ack) != len(ack):
                        raise OSError("incomplete acknowledgement")
                except (ValueError, OSError, DeploymentError) as exc:
                    print("DELIVERY_UNCONFIRMED", exc, file=sys.stderr, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bound-fd", type=int, required=True)
    parser.add_argument("--peer-uid", type=int, required=True)
    parser.add_argument("--directory", type=Path, required=True)
    parser.add_argument("--recipient", type=Path)
    parser.add_argument("--recipient-uid", type=int)
    parser.add_argument("--timeout-ms", type=int)
    args = parser.parse_args()
    if (args.recipient is None) != (args.recipient_uid is None):
        parser.error("recipient path and UID must be provided together")
    if args.timeout_ms is not None and (args.timeout_ms <= 0 or not args.recipient):
        parser.error("a positive delivery budget requires a recipient")
    if args.recipient and not args.recipient.is_absolute():
        parser.error("recipient path must be absolute")
    endpoint = (args.recipient, args.recipient_uid, args.timeout_ms) if args.recipient else None
    with socket.socket(fileno=args.bound_fd) as server:
        serve(server, args.peer_uid, args.directory, endpoint)


if __name__ == "__main__":
    main()
