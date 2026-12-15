"""Regression tests for real route catalogues and local Unix framing, without devices.

Each platform imports its own backend modules by unqualified name. Run in a
fresh interpreter per platform. Only the device endpoint is substituted.
"""
from pathlib import Path
import json
import os
import socket
import subprocess
import sys
import time
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2] / "platform"
UNBOUNDED = (1 << 63) - 1


def verify(directory):
    sys.path.insert(0, str(directory))
    import ros_peer as peer
    routes = json.loads((directory / "routes.json").read_bytes())
    candidates = [(key, route) for key, route in routes.items()
                  if route.get("transport") in (None, "ros1", "ros2") and not route.get("native")]
    calls = []

    class Observer:
        def __init__(self, key):
            self.key = key

        def transact(self, data, deadline):
            calls.append((self.key, data, deadline))
            return b"observed"

        def close(self):
            pass

    def exchange(key, route, until, failure=None):
        a, b = socket.socketpair()
        with a, b, patch.object(peer, "RosEndpoint", Observer):
            prefix = (peer.MAGIC, bytes.fromhex(route["sha256"]))
            a.sendall(peer.HEADER.pack(*prefix, 1, 1, until, 1) + b"X")
            a.shutdown(socket.SHUT_WR)
            try:
                peer.serve(b, key, os.getuid(), 64)
            except (ValueError, PermissionError) as exc:
                if failure is None or not isinstance(exc, failure):
                    raise
                assert not calls
                return
            assert failure is None
            assert calls == [(key, b"X", until)]
            calls.clear()
            expected = peer.HEADER.pack(*prefix, 0x80000001, 8, until, 1) + b"observed"
            assert a.recv(len(expected), socket.MSG_WAITALL) == expected

    def guarded(route):
        return route["motion"] or route["requires_interlock"]

    read = next(pair for pair in candidates if not guarded(pair[1]))
    exchange(*read, time.monotonic_ns() + 7200 * 10**9)
    exchange(*read, UNBOUNDED)
    exchange(*read, 1, ValueError)
    exchange(*read, UNBOUNDED + 1, ValueError)
    control = next((pair for pair in candidates if guarded(pair[1])), None)
    if control:
        exchange(*control, UNBOUNDED, PermissionError)
    print(directory.name, len(routes), "interlock" if control else "read-only", "PASS", flush=True)


if __name__ == "__main__":
    if len(sys.argv) == 2:
        verify(ROOT / sys.argv[1])
    else:
        peers = sorted(ROOT.glob("*/ros_peer.py"))
        assert peers
        for path in peers:
            subprocess.run([sys.executable, "-B", __file__, path.parent.name], check=True, timeout=90)
