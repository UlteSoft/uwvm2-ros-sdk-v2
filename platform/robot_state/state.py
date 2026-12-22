"""Strict little-endian WRS1, WRJ1 and WDO1 feedback attachments."""
from dataclasses import dataclass
from itertools import chain
import json
import math
import re
import struct

from .full import DigitObservation, RosCodec, RosJointState
from .models import CATALOG
from .registry import HERE, MAX_JOINTS, routes

HEADER = struct.Struct("<4sIQHH")
PAGE = struct.Struct("<4sB3xQII")
MAX_FRAME = 1 + HEADER.size + MAX_JOINTS * (1 + 95 + 3 * 8)
NAME = re.compile(r"[A-Za-z0-9_./-]{1,95}")
ROUTES = routes(CATALOG)
if ROUTES != json.loads((HERE / "routes.json").read_bytes()):
    raise ValueError("state catalog disagrees with the reviewed routes")


@dataclass(frozen=True)
class JointState:
    stamp_ns: int
    names: tuple
    position: tuple
    velocity: tuple = ()
    effort: tuple = ()


class RobotState:
    """One exact model/source version. The version identifies the wire contract."""

    def __init__(self, profile):
        if profile not in ROUTES:
            raise ValueError("select a registered robot state profile")
        self.route = ROUTES[profile]
        self.source = CATALOG[self.route["name"]]
        self.expected = tuple(self.source["joints"])
        self._last_token = 0
        self.kind = self.route["source"]
        if self.kind == "ros2-joint-state":
            self._ros = RosCodec()
        self._layout(self.expected)

    def _layout(self, names):
        # Keep a single validated layout. A site may change its list between
        # snapshots, while a model-bound profile must match the catalog.
        self._names = names
        self._labels = tuple(bytes([len(name)]) + name.encode("ascii") for name in names)
        self._formats = {k: struct.Struct("<" + "".join(f"{len(label)}s{k}d" for label in self._labels))
                         for k in (1, 2, 3)}

    def _motion(self, stamp_ns, position, velocity):
        """Encode both channels from a fixed, ordered MuJoCo model."""
        count = len(self.expected)
        if (not count or self._names != self.expected or type(stamp_ns) is not int or not 0 <= stamp_ns < 1 << 64
                or len(position) != count or len(velocity) != count
                or not all(map(math.isfinite, position)) or not all(map(math.isfinite, velocity))):
            raise ValueError("invalid model sample")
        header = HEADER.pack(b"WRS1", self.route["id"], stamp_ns, count, 1)
        channels = zip(self._labels, position, velocity)
        return header + self._formats[2].pack(*chain.from_iterable(channels))

    def encode(self, sample):
        if self.kind == "ros2-joint-state" and isinstance(sample, RosJointState):
            return self._ros.pack(self.route["id"], sample, MAX_FRAME - 1)
        if self.kind == "digit-observation" and isinstance(sample, DigitObservation):
            return sample.pack(self.route["id"])
        if self.kind in ("ros2-joint-state", "digit-observation") or not isinstance(sample, JointState):
            raise ValueError("wrong observation type for this profile")
        n = len(sample.names)
        if self._names and tuple(sample.names) == self._names:
            if self.expected and len(sample.velocity) and not len(sample.effort):
                return self._motion(sample.stamp_ns, sample.position, sample.velocity)
            channels = [sample.position]
            flags = 0
            if len(sample.velocity):
                channels.append(sample.velocity)
                flags |= 1
            if len(sample.effort):
                channels.append(sample.effort)
                flags |= 2
            if (type(sample.stamp_ns) is not int or not 0 <= sample.stamp_ns < 1 << 64
                    or any(len(a) != n or not all(map(math.isfinite, a)) for a in channels)):
                raise ValueError("invalid model sample")
            head = HEADER.pack(b"WRS1", self.route["id"], sample.stamp_ns, n, flags)
            return head + self._formats[len(channels)].pack(*chain.from_iterable(zip(self._labels, *channels)))
        if (not 1 <= n <= MAX_JOINTS or type(sample.stamp_ns) is not int or not 0 <= sample.stamp_ns < 1 << 64
                or any(not isinstance(s, str) or not NAME.fullmatch(s) for s in sample.names)
                or len(set(sample.names)) != n or len(sample.position) != n
                or any(len(a) not in (0, n) for a in (sample.velocity, sample.effort))):
            raise ValueError("invalid joint state or channel lengths")
        order = sorted(range(n), key=sample.names.__getitem__)
        if self.expected and tuple(sample.names[i] for i in order) != self.expected:
            raise ValueError("unexpected joint layout for this profile")
        flags = int(bool(len(sample.velocity))) + 2 * int(bool(len(sample.effort)))
        out = bytearray(HEADER.pack(b"WRS1", self.route["id"], sample.stamp_ns, n, flags))
        for i in order:
            name = sample.names[i].encode("ascii")
            out.append(len(name))
            out.extend(name)
            for channel in (sample.position, sample.velocity, sample.effort):
                if len(channel):
                    if not math.isfinite(channel[i]):
                        raise ValueError("non-finite joint value")
                    out.extend(struct.pack("<d", channel[i]))
        if not self.expected:
            self._layout(tuple(sample.names[i] for i in order))
        return bytes(out)

    def decode(self, packet):
        if not HEADER.size <= len(packet) < MAX_FRAME:
            raise ValueError("invalid state frame length")
        if self.kind == "ros2-joint-state":
            return self._ros.unpack(self.route["id"], packet)
        if self.kind == "digit-observation":
            return DigitObservation.unpack(self.route["id"], packet)
        magic, pid, stamp, count, flags = HEADER.unpack_from(packet)
        if magic != b"WRS1" or pid != self.route["id"] or not 1 <= count <= MAX_JOINTS or flags > 3:
            raise ValueError("unexpected state frame header")
        width = 1 + flags.bit_count()
        fmt = self._formats[width]
        if count == len(self._names) and len(packet) == HEADER.size + fmt.size:
            raw = fmt.unpack_from(packet, HEADER.size)
            stride = width + 1
            if raw[::stride] == self._labels:
                pos = raw[1::stride]
                vel = raw[2::stride] if flags & 1 else ()
                effort = raw[width::stride] if flags & 2 else ()
                if not all(map(math.isfinite, chain(pos, vel, effort))):
                    raise ValueError("non-finite joint value")
                return JointState(stamp, self._names, pos, vel, effort)
        if self.expected:
            raise ValueError("unexpected model layout")
        names, pos, vel, effort = [], [], [], []
        at = HEADER.size
        for _ in range(count):
            if at >= len(packet):
                raise ValueError("missing joint name")
            size = packet[at]
            at += 1
            if not 1 <= size <= 95 or at + size > len(packet):
                raise ValueError("invalid joint name length")
            name = bytes(packet[at:at + size]).decode("ascii")
            if not NAME.fullmatch(name) or (names and name <= names[-1]):
                raise ValueError("noncanonical joint names")
            names.append(name)
            at += size
            for present, dest in ((True, pos), (flags & 1, vel), (flags & 2, effort)):
                if present:
                    if at + 8 > len(packet):
                        raise ValueError("truncated channel")
                    value, = struct.unpack_from("<d", packet, at)
                    at += 8
                    if not math.isfinite(value):
                        raise ValueError("non-finite joint value")
                    dest.append(value)
        if at != len(packet):
            raise ValueError("unexpected trailing bytes or model layout")
        self._layout(tuple(names))
        return JointState(stamp, self._names, tuple(pos), tuple(vel), tuple(effort))

    def read(self, submit, *, token=None, packet_bytes=4096, frame_bytes=0):
        """submit exchanges packets on an already granted feedback handle."""
        if token is None:
            token = self._last_token + 1
        if (type(token) is not int or not 0 < token < (1 << 64) or type(packet_bytes) is not int
                or type(frame_bytes) is not int or not 0 < packet_bytes <= 65536 or not 0 <= frame_bytes <= MAX_FRAME):
            raise ValueError("invalid attachment limits")
        if frame_bytes:
            if packet_bytes <= PAGE.size or token <= self._last_token:
                raise ValueError("no room for page payload or reused transfer token")
            # Even a lost response consumes the provider's single-use token.
            self._last_token = token
            body, total = bytearray(), 0
            while not total or len(body) < total:
                request = PAGE.pack(b"AGP\1", 3 if total else 2, token, len(body), total)
                result = submit(request)
                if not PAGE.size < len(result) <= packet_bytes:
                    raise ValueError("invalid page length")
                magic, op, ident, offset, size = PAGE.unpack_from(result)
                if (magic != b"AGP\1" or op != 5 or result[5:8] != bytes(3) or ident != token
                        or offset != len(body) or not 0 < size <= frame_bytes or (total and total != size)
                        or len(result) - PAGE.size > size - offset):
                    raise ValueError("invalid feedback page")
                total = size
                body.extend(result[PAGE.size:])
        else:
            body = submit(b"")
            if len(body) > packet_bytes:
                raise ValueError("oversized feedback")
        if not body or body[0]:
            raise ValueError("unsuccessful feedback")
        return self.decode(body[1:])
