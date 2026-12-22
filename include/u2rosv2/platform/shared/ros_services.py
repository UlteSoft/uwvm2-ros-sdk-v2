"""Bound ROS service clients, independent of ROS and of the selected transport.

The caller supplies the transport already authorized for one service. No call
opens an endpoint or converts a type name into a robot capability. A transport
receives (Service, request_body) and returns response_body, or raises an error.
ROS 1 bodies exclude their TCPROS framing. ROS 2 bodies use CDR1 encapsulation.
"""

from __future__ import annotations

import json
import struct
from pathlib import Path
from types import MappingProxyType

_FORMAT = dict(
    bool="?",
    byte="B",
    int8="b",
    uint8="B",
    int16="h",
    uint16="H",
    int32="i",
    uint32="I",
    int64="q",
    uint64="Q",
    float32="f",
    float64="d",
)
_MAX_BYTES = 32 << 20
_MAX_ITEMS = 1 << 20


class MissingType(ValueError):
    """A pinned service references a message not distributed for this package."""


class _Body:
    def __init__(self, types, ros, data, big):
        self.types = types
        self.ros = ros
        self.offset = 0
        self.items = _MAX_ITEMS
        self.write = data is None
        if self.write:
            if ros == 1 and big:
                raise ValueError("ROS 1 bodies are little endian")
            self.data = bytearray()
        else:
            if not isinstance(data, (bytes, bytearray, memoryview)):
                raise TypeError("expected a byte buffer")
            raw = memoryview(data).cast("B")
            if len(raw) > _MAX_BYTES:
                raise ValueError("body too large")
            if ros == 2:
                if len(raw) < 4 or raw[0] or raw[1] > 1 or raw[2] or raw[3] > 3:
                    raise ValueError("invalid CDR1 header")
                big = not raw[1]
                tail = raw[3]
                if tail and ((len(raw) & 3) or len(raw) < 4 + tail):
                    raise ValueError("invalid CDR1 padding")
                raw = raw[4 : len(raw) - tail]
            self.data = raw
        self.order = ">" if big else "<"

    def span(self, length, alignment=1):
        start = self.offset
        if self.ros == 2:
            start += -start % alignment
        end = start + length
        if end > _MAX_BYTES - (4 if self.ros == 2 else 0):
            raise ValueError("body too large")
        if self.write:
            self.data.extend(bytes(end - self.offset))
        elif end > len(self.data):
            raise ValueError("truncated body")
        self.offset = end
        return start

    def scalar(self, name, value):
        fmt = _FORMAT[name]
        size = struct.calcsize(self.order + fmt)
        pos = self.span(size, size)
        if self.write:
            if fmt == "?":
                valid = type(value) is bool
            elif fmt in "fd":
                valid = type(value) in (int, float)
            else:
                valid = type(value) is int
            if not valid:
                raise TypeError(name)
            try:
                struct.pack_into(self.order + fmt, self.data, pos, value)
            except (struct.error, OverflowError) as e:
                raise ValueError(name) from e
        else:
            if fmt == "?" and self.data[pos] > 1:
                raise ValueError("invalid boolean")
            return struct.unpack_from(self.order + fmt, self.data, pos)[0]

    def field(self, desc, value):
        if isinstance(desc, list):
            subtype, count = desc
            if self.write:
                if not isinstance(value, (list, tuple)) and not (
                    subtype in ("uint8", "byte") and isinstance(value, (bytes, bytearray))
                ):
                    raise TypeError("expected a sequence")
                n = len(value)
                if count > 0 and n != count:
                    raise ValueError("wrong array size")
                if count <= 0:
                    self.scalar("uint32", n)
            else:
                n = count if count > 0 else self.scalar("uint32", None)
            if count < 0 and n > -count:
                raise ValueError("sequence exceeds declared bound")
            self.items -= n
            if self.items < 0:
                raise ValueError("too many elements")
            if self.write:
                for item in value:
                    self.field(subtype, item)
            else:
                return [self.field(subtype, None) for _ in range(n)]
        elif desc.startswith("string"):
            nul = self.ros == 2
            if self.write:
                if not isinstance(value, str):
                    raise TypeError(desc)
                if len(value) > _MAX_BYTES:
                    raise ValueError("string too large")
                raw = value.encode("utf8") + (b"\0" if nul else b"")
                n = len(raw)
                self.scalar("uint32", n)
                start = self.span(n)
                self.data[start : start + n] = raw
            else:
                n = self.scalar("uint32", None)
                start = self.span(n)
                if nul and (not n or self.data[start + n - 1]):
                    raise ValueError("unterminated CDR1 string")
                value = bytes(self.data[start : start + n - nul]).decode("utf8")
            if "<=" in desc and n - nul > int(desc.partition("<=")[2]):
                raise ValueError("string exceeds declared bound")
            return value
        elif desc in _FORMAT:
            return self.scalar(desc, value)
        else:
            return self.record(self.types[desc], value)

    def record(self, fields, values):
        if self.write:
            if not isinstance(values, dict) or set(values) != {name for name, _ in fields}:
                raise ValueError("expected fields " + ", ".join(name for name, _ in fields))
            for name, desc in fields:
                self.field(desc, values[name])
        # rosidl inserts one byte for an otherwise empty CDR record.
        if self.ros == 2 and not fields:
            self.scalar("uint8", 0)
        if not self.write:
            return {name: self.field(desc, None) for name, desc in fields}

    def convert(self, fields, values=None):
        result = self.record(fields, values)
        if self.write:
            header = bytes((0, int(self.order == "<"), 0, 0)) if self.ros == 2 else b""
            return header + bytes(self.data)
        if self.offset != len(self.data):
            raise ValueError("unconsumed bytes")
        return result


class Service:
    """One versioned service type. Input keys must match its request exactly."""

    def __init__(self, platform, name, definition, group, *, layout=None):
        self.platform, self.name = platform, name
        self.repository, self.revision = group["repo"], group["revision"]
        self.ros, self.source, self.sha256, self._request, self._response = definition
        self.layout = name if layout is None else layout
        if self.layout != name:
            other = group["methods"][self.layout]
            if self.ros != other[0] or self.sha256 != other[2]:
                raise ValueError(("incompatible service layout", name, self.layout))
            self._request, self._response = other[3:]
        self._types = group["types"]
        self.request_fields = tuple(key for key, _ in self._request)
        self.response_fields = tuple(key for key, _ in self._response)
        pending = list(self._request + self._response)
        seen = set()
        while pending:
            _, desc = pending.pop()
            base = desc[0] if isinstance(desc, list) else desc
            if "/" in base and base not in seen:
                seen.add(base)
                if base not in self._types:
                    raise MissingType((platform, name, base))
                pending.extend(self._types[base])

    def encode_request(self, values, *, big_endian=False):
        return _Body(self._types, self.ros, None, big_endian).convert(self._request, values)

    def decode_request(self, body):
        if body is None:
            raise TypeError("missing request")
        return _Body(self._types, self.ros, body, False).convert(self._request)

    def encode_response(self, values, *, big_endian=False):
        return _Body(self._types, self.ros, None, big_endian).convert(self._response, values)

    def decode_response(self, body):
        if body is None:
            raise TypeError("missing response")
        return _Body(self._types, self.ros, body, False).convert(self._response)

    def bind(self, exchange, *, big_endian=False):
        """Bind one authorized exchange. A transport error is never retried."""
        if not callable(exchange):
            raise TypeError("expected an exchange callback")

        def invoke(**request):
            data = self.encode_request(request, big_endian=big_endian)
            return self.decode_response(exchange(self, data))

        invoke.__name__ = self.name.rsplit("/", 1)[-1]
        return invoke


class Services:
    """Select an exact platform/version and package before looking up a service."""

    def __init__(self, path=None, *, allow_leju_compat=False):
        self._allow_leju_compat = allow_leju_compat
        source = Path(path) if path else Path(__file__).with_name("ros_services.json")
        self._groups = json.loads(source.read_bytes())

    @property
    def platforms(self):
        return tuple(self._groups)

    def names(self, platform):
        return tuple(self._groups[platform]["methods"])

    def service(self, platform, name):
        group = self._groups[platform]
        layout = None
        if self._allow_leju_compat and platform == "leju":
            layout = group.get("compatibility", {}).get(name)
        return Service(platform, name, group["methods"][name], group, layout=layout)

    def package(self, platform, package, resolve):
        """Build named methods. resolve(service) supplies each binding individually."""
        methods = {}
        for name in self.names(platform):
            if name.split("/")[0] == package:
                item = self.service(platform, name)
                methods[name.rsplit("/", 1)[-1]] = item.bind(resolve(item))
        if not methods:
            raise KeyError((platform, package))
        return MappingProxyType(methods)
