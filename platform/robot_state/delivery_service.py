"""Run a local observer alert relay or recipient under its own service account."""
import argparse
import fcntl
import os
from pathlib import Path
import socket
import stat
import sys

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from robot_state.delivery import serve
from robot_state.unattended import disk_directory


class Listener(socket.socket):
    """Announce readiness after replay, queue ownership and listen succeed."""

    def listen(self, *args):
        super().listen(*args)
        address = os.environ.get("NOTIFY_SOCKET")
        if address:
            if address.startswith("@"):
                address = "\0" + address[1:]
            elif not address.startswith("/"):
                raise ValueError("expected an absolute systemd notify address")
            with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as notification:
                notification.sendto(b"READY=1", address)


def start(base, sender, endpoint=None):
    if os.geteuid() == 0 or not base.is_absolute() or base == Path("/"):
        raise PermissionError("use a dedicated unprivileged service identity and an absolute directory")
    if not 0 <= sender < 2**32-1 or sender == os.geteuid():
        raise ValueError("the sender needs a separate identity")
    if endpoint is not None:
        remote, uid, _ = endpoint
        if not remote.is_absolute() or not 0 < uid < 2**32-1 or uid in (sender, os.geteuid()):
            raise ValueError("expected a distinct unprivileged recipient and absolute socket path")
    disk_directory(base)
    fd = os.open(base, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW | os.O_CLOEXEC)
    try:
        info = os.fstat(fd)
        if (info.st_uid, info.st_gid, stat.S_IMODE(info.st_mode)) != (os.geteuid(), os.getegid(), 0o710):
            raise PermissionError("use a dedicated directory owned by the service and its group, mode 0710")
        fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
        address = base / "notify.sock"
        if os.path.lexists(address):
            stale = address.lstat()
            if not stat.S_ISSOCK(stale.st_mode) or stale.st_uid != info.st_uid:
                raise PermissionError("inspect unexpected alert socket entry")
            os.unlink(address.name, dir_fd=fd)
        with Listener(socket.AF_UNIX, socket.SOCK_SEQPACKET) as server:
            server.bind(str(address))
            try:
                os.chmod(address.name, 0o620, dir_fd=fd)
                serve(server, sender, base / "queue", endpoint)
            finally:
                os.unlink(address.name, dir_fd=fd)
    finally:
        os.close(fd)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--directory", type=Path, required=True)
    parser.add_argument("--peer-uid", type=int, required=True)
    parser.add_argument("--recipient", type=Path)
    parser.add_argument("--recipient-uid", type=int)
    args = parser.parse_args()
    if (args.recipient is None) != (args.recipient_uid is None):
        parser.error("recipient path and identity must be configured together")
    os.umask(0o077)
    start(args.directory, args.peer_uid, (args.recipient, args.recipient_uid, None) if args.recipient else None)


if __name__ == "__main__":
    main()
