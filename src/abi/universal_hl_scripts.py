"""Emit universal ROS 1 / ROS 2 / SE(3) TF2 / 38-domain high-level SDKs for Python and 7 interpreters."""
from __future__ import annotations

from pathlib import Path

from indexed_scripts import indexed_script

BASE = Path("include/u2rosv2/universal")


def _sc_camel(name: str) -> str:
    return "".join(part.capitalize() for part in name.replace("-", "_").split("_") if part)


def _emit_python(summary: dict) -> dict[Path, str]:
    dom_tup = ", ".join(repr(d) for d in summary["domains"])
    op_tup = ", ".join(repr(o) for o in summary["operations"])
    sch_tup = ", ".join(repr(s) for s in summary["schemas"])
    status_dict = ", ".join(f"{v}: {k!r}" for k, v in summary["statuses"])
    op_meta = {
        r["name"]: (r["domain"], r["member"], r["kind"])
        for dom in summary["domains"]
        for r in summary["ops_by_domain"][dom]
    }
    dom_ops_src = ",\n    ".join(
        f"{d!r}: ({', '.join(repr(op) for op in summary['domain_ops'][d])},)"
        if len(summary["domain_ops"][d]) == 1
        else f"{d!r}: ({', '.join(repr(op) for op in summary['domain_ops'][d])})"
        for d in summary["domains"]
    )
    sch_cnt_src = ", ".join(
        f"{s['name']!r}: {s['field_count']}" for s in summary["schema_details"]
    )
    dom_props = "\n".join(
        f"    @property\n    def {d.replace('-', '_')}(self):\n        return _domain_module({d!r})"
        for d in summary["domains"]
    )
    fac_blocks = []
    for cls, dom, doc in summary["facades"]:
        ms = []
        for mname, op in summary["facade_methods"].get(cls, ()):
            op_dom, op_mem, op_kind = op_meta[op]
            if op_kind == "abi":
                ms.append(
                    f"    def {mname}(self) -> int:\n"
                    f"        return _domain_module({op_dom!r}).abi_version()"
                )
            elif op_kind == "cap_open":
                ms.append(
                    f"    def {mname}(self, alias: str | bytes, *, memory: int = 0):\n"
                    f"        return _domain_module({op_dom!r}).open_record(alias, memory=memory)"
                )
            elif op_kind == "cap_close":
                ms.append(
                    f"    def {mname}(self, handle: int | None = None) -> int:\n"
                    f"        return _domain_module({op_dom!r}).close_record(self.cap if handle is None else handle)"
                )
            else:
                ms.append(
                    f"    def {mname}(self, req: bytes = b'', *, capacity: int = 512, memory: int = 0):\n"
                    f"        return _domain_module({op_dom!r}).{op_mem}_record(self.cap, req, capacity=capacity, memory=memory)"
                )
        methods_src = ("\n\n" + "\n\n".join(ms)) if ms else ""
        fac_blocks.append(
            f"class {cls}:\n"
            f'    """{doc}."""\n'
            f"    DOMAIN = {dom!r}\n\n"
            f"    def __init__(self, cap: int = 0, handle: int = 0) -> None:\n"
            f"        self.cap = cap\n        self.handle = handle\n        self.generation = 0\n        self.seq = 0\n\n"
            f"    def next_seq(self) -> int:\n"
            f"        self.seq += 1\n        return self.seq"
            f"{methods_src}"
        )
    facades = "\n\n".join(fac_blocks)
    universal_py = f'''"""Universal high-level u2rosv2 SDK: complete contract registry, LE wire codec, ROS 1, ROS 2 XCDRv1, SE(3) TF2, and 23 domain facades."""
import importlib
import struct

_S_U32_LE = struct.Struct("<I")
_S_U32_BE = struct.Struct(">I")
_S_I32_LE = struct.Struct("<i")
_S_I32_BE = struct.Struct(">i")
_S_U64_LE = struct.Struct("<Q")
_S_I64_LE = struct.Struct("<q")
_S_F64_LE = struct.Struct("<d")
_S_2Q_LE = struct.Struct("<2Q")
_S_2Q_BE = struct.Struct(">2Q")
_S_2Q_I64 = struct.Struct("<2Qq")
_S_6Q = struct.Struct("<6Q")
_S_4Q = struct.Struct("<4Q")
_S_2I64_LE = struct.Struct("<2q")
_S_2I64_BE = struct.Struct(">2q")
_S_I64_BE = struct.Struct(">q")
_S_TIME_LE = struct.Struct("<iI")
_S_TIME_BE = struct.Struct(">iI")
_S_HDR_ROS1 = struct.Struct("<IiII")
_S_HDR_CDR_LE = struct.Struct("<iII")
_S_HDR_CDR_BE = struct.Struct(">iII")
_S_POSE_LE = struct.Struct("<7d")
_S_POSE_BE = struct.Struct(">7d")
_S_TWIST_LE = struct.Struct("<6d")
_S_TWIST_BE = struct.Struct(">6d")
_S_BOOL_RESP = struct.Struct("<BI")
_S_CDR_BOOL_RESP_LE = struct.Struct("<B3xI")
_S_CDR_BOOL_RESP_BE = struct.Struct(">B3xI")

DOMAIN_COUNT = {summary['domain_count']}
OPERATION_COUNT = {summary['operation_count']}
STATUS_COUNT = {summary['status_count']}
SCHEMA_COUNT = {summary['schema_count']}

DOMAINS = ({dom_tup})
OPERATIONS = ({op_tup})
SCHEMAS = ({sch_tup})
_DOMAIN_SET = frozenset(DOMAINS)
_OP_SET = frozenset(OPERATIONS)
_SCHEMA_SET = frozenset(SCHEMAS)
STATUS_NAMES = {{{status_dict}}}
DOMAIN_OPS: dict[str, tuple[str, ...]] = {{
    {dom_ops_src}
}}
SCHEMA_FIELD_COUNTS: dict[str, int] = {{{sch_cnt_src}}}


def has_domain(name: str) -> bool:
    return name in _DOMAIN_SET


def has_operation(name: str) -> bool:
    return name in _OP_SET


def has_schema(name: str) -> bool:
    return name in _SCHEMA_SET


def status_name(code: int) -> str:
    return STATUS_NAMES.get(code, "unknown")


def domain_op_count(name: str) -> int:
    return len(DOMAIN_OPS.get(name, ()))


def domain_operations(name: str) -> tuple[str, ...]:
    return DOMAIN_OPS.get(name, ())


def schema_field_count(name: str) -> int:
    return SCHEMA_FIELD_COUNTS.get(name, 0)


def _domain_module(domain: str):
    pkg = __package__ or "uwrosv2"
    mod = domain.replace("-", "_")
    return importlib.import_module("." + mod, pkg)


class _DomainsNamespace:
    """Categorized access to all 38 universal u2rosv2 domain modules."""
{dom_props}

    def __getattr__(self, name: str):
        cand = name.replace("_", "-")
        if has_domain(name):
            return _domain_module(name)
        if has_domain(cand):
            return _domain_module(cand)
        raise AttributeError(f"unknown domain: {{name!r}}")


Domains = _DomainsNamespace()


class CapabilityOwner:
    """Scoped owner for an opened capability handle."""

    def __init__(self, cap: int = 0) -> None:
        self.cap = int(cap)

    @property
    def is_open(self) -> bool:
        return self.cap != 0

    def release(self) -> int:
        c = self.cap
        self.cap = 0
        return c

    def close(self) -> int:
        c = self.cap
        self.cap = 0
        if c == 0:
            return 0
        return _domain_module("capability").close_record(c)

    def __enter__(self) -> "CapabilityOwner":
        return self

    def __exit__(self, _exc_type, _exc, _tb) -> None:
        self.close()


class RequestKey:
    def __init__(self, session: int = 0, sequence: int = 0) -> None:
        self.session = int(session)
        self.sequence = int(sequence)

    def encode(self) -> bytes:
        return struct.pack("<2Q", self.session, self.sequence)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "RequestKey":
        if len(buf) != 16:
            raise ValueError("bad RequestKey length")
        return cls(*struct.unpack("<2Q", buf))

    unpack = decode


class Stamp:
    def __init__(self, clock: int = 0, epoch: int = 0, nanoseconds: int = 0) -> None:
        self.clock = int(clock)
        self.epoch = int(epoch)
        self.nanoseconds = int(nanoseconds)

    def encode(self) -> bytes:
        return struct.pack("<2Qq", self.clock, self.epoch, self.nanoseconds)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "Stamp":
        if len(buf) != 24:
            raise ValueError("bad Stamp length")
        return cls(*struct.unpack("<2Qq", buf))

    unpack = decode


class CreationReceipt:
    def __init__(
        self,
        key: int = 0,
        request: int = 0,
        state: int = 0,
        status: int = 0,
        effect: int = 0,
        cleanup_debt: int = 0,
    ) -> None:
        self.key = int(key)
        self.request = int(request)
        self.state = int(state)
        self.status = int(status)
        self.effect = int(effect)
        self.cleanup_debt = 1 if cleanup_debt else 0

    def encode(self) -> bytes:
        return struct.pack(
            "<6Q",
            self.key,
            self.request,
            self.state,
            self.status,
            self.effect,
            1 if self.cleanup_debt else 0,
        )

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "CreationReceipt":
        if len(buf) != 48:
            raise ValueError("bad CreationReceipt length")
        return cls(*struct.unpack("<6Q", buf))

    unpack = decode


class ReservationRef:
    def __init__(self, endpoint: int = 0, generation: int = 0, sequence: int = 0, nonce: int = 0) -> None:
        self.endpoint = int(endpoint)
        self.generation = int(generation)
        self.sequence = int(sequence)
        self.nonce = int(nonce)

    def encode(self) -> bytes:
        return struct.pack("<4Q", self.endpoint, self.generation, self.sequence, self.nonce)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "ReservationRef":
        if len(buf) != 32:
            raise ValueError("bad ReservationRef length")
        return cls(*struct.unpack("<4Q", buf))

    unpack = decode


class ReadyRecord:
    def __init__(self, source: int = 0, token: int = 0, events: int = 0, sequence: int = 0) -> None:
        self.source = int(source)
        self.token = int(token)
        self.events = int(events)
        self.sequence = int(sequence)

    def encode(self) -> bytes:
        return struct.pack("<4Q", self.source, self.token, self.events, self.sequence)

    pack = encode

    @classmethod
    def decode(cls, buf: bytes) -> "ReadyRecord":
        if len(buf) != 32:
            raise ValueError("bad ReadyRecord length")
        return cls(*struct.unpack("<4Q", buf))

    unpack = decode


class WireWriter:
    def __init__(self) -> None:
        self._buf = bytearray()

    def write_u32(self, v: int) -> None:
        self._buf.extend(_S_U32_LE.pack(v))

    def write_i32(self, v: int) -> None:
        self._buf.extend(_S_I32_LE.pack(v))

    def write_u64(self, v: int) -> None:
        self._buf.extend(_S_U64_LE.pack(v))

    def write_i64(self, v: int) -> None:
        self._buf.extend(_S_I64_LE.pack(v))

    def write_f64(self, v: float) -> None:
        self._buf.extend(_S_F64_LE.pack(v))

    def write_blob(self, b: bytes) -> None:
        self.write_u64(len(b))
        self._buf.extend(b)

    def write_text(self, s: str) -> None:
        self.write_blob(s.encode("utf-8"))

    def bytes(self) -> bytes:
        return bytes(self._buf)


class WireReader:
    def __init__(self, data: bytes) -> None:
        self._mv = memoryview(data)
        self._pos = 0

    def read_u32(self) -> int:
        if len(self._mv) - self._pos < 4:
            raise ValueError("truncated u32")
        v = _S_U32_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 4
        return v

    def read_i32(self) -> int:
        if len(self._mv) - self._pos < 4:
            raise ValueError("truncated i32")
        v = _S_I32_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 4
        return v

    def read_u64(self) -> int:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated u64")
        v = _S_U64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_i64(self) -> int:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated i64")
        v = _S_I64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_f64(self) -> float:
        if len(self._mv) - self._pos < 8:
            raise ValueError("truncated f64")
        v = _S_F64_LE.unpack_from(self._mv, self._pos)[0]
        self._pos += 8
        return v

    def read_blob(self) -> bytes:
        saved = self._pos
        n = self.read_u64()
        if n > len(self._mv) - self._pos:
            self._pos = saved
            raise ValueError("truncated blob")
        b = bytes(self._mv[self._pos:self._pos + n])
        self._pos += n
        return b

    def read_text(self) -> str:
        saved = self._pos
        try:
            return self.read_blob().decode("utf-8")
        except Exception:
            self._pos = saved
            raise

    @property
    def complete(self) -> bool:
        return self._pos == len(self._mv)


def tf2_compose(a_pos, a_quat, b_pos, b_quat):
    px, py, pz = float(b_pos[0]), float(b_pos[1]), float(b_pos[2])
    ax, ay, az, aw = float(a_quat[0]), float(a_quat[1]), float(a_quat[2]), float(a_quat[3])
    cx = ay * pz - az * py + aw * px
    cy = az * px - ax * pz + aw * py
    cz = ax * py - ay * px + aw * pz
    bx, by, bz, bw = float(b_quat[0]), float(b_quat[1]), float(b_quat[2]), float(b_quat[3])
    return (
        (float(a_pos[0]) + px + 2.0 * (ay * cz - az * cy),
         float(a_pos[1]) + py + 2.0 * (az * cx - ax * cz),
         float(a_pos[2]) + pz + 2.0 * (ax * cy - ay * cx)),
        (aw * bx + ax * bw + ay * bz - az * by,
         aw * by - ax * bz + ay * bw + az * bx,
         aw * bz + ax * by - ay * bx + az * bw,
         aw * bw - ax * bx - ay * by - az * bz),
    )


class Ros1Codec:
    @staticmethod
    def encode_string(s: str) -> bytes:
        b = s.encode("utf-8")
        return _S_U32_LE.pack(len(b)) + b

    @staticmethod
    def decode_string(buf: bytes) -> str:
        if len(buf) < 4:
            raise ValueError("truncated ROS1 String")
        (n,) = _S_U32_LE.unpack_from(buf, 0)
        if n != len(buf) - 4:
            raise ValueError("length mismatch")
        return bytes(buf[4:]).decode("utf-8")

    @staticmethod
    def encode_time(sec: int, nsec: int) -> bytes:
        return _S_TIME_LE.pack(sec, nsec)

    @staticmethod
    def decode_time(buf: bytes):
        if len(buf) != 8:
            raise ValueError("bad Time size")
        return _S_TIME_LE.unpack(buf)

    @staticmethod
    def encode_header(seq: int, sec: int, nsec: int, frame_id: str) -> bytes:
        f = frame_id.encode("utf-8")
        return _S_HDR_ROS1.pack(seq, sec, nsec, len(f)) + f

    @staticmethod
    def decode_header(buf: bytes):
        if len(buf) < 16:
            raise ValueError("truncated Header")
        seq, sec, nsec, n = _S_HDR_ROS1.unpack_from(buf, 0)
        if n != len(buf) - 16:
            raise ValueError("length mismatch")
        return seq, sec, nsec, bytes(buf[16:]).decode("utf-8")

    @staticmethod
    def encode_pose(pos, quat) -> bytes:
        return _S_POSE_LE.pack(pos[0], pos[1], pos[2], quat[0], quat[1], quat[2], quat[3])

    @staticmethod
    def decode_pose(buf: bytes):
        if len(buf) != 56:
            raise ValueError("bad Pose size")
        v = _S_POSE_LE.unpack(buf)
        return v[:3], v[3:]

    @staticmethod
    def encode_twist(lin, ang) -> bytes:
        return _S_TWIST_LE.pack(lin[0], lin[1], lin[2], ang[0], ang[1], ang[2])

    @staticmethod
    def decode_twist(buf: bytes):
        if len(buf) != 48:
            raise ValueError("bad Twist size")
        v = _S_TWIST_LE.unpack(buf)
        return v[:3], v[3:]

    @staticmethod
    def encode_set_bool_req(data: bool) -> bytes:
        return b"\\x01" if data else b"\\x00"

    @staticmethod
    def decode_set_bool_req(buf: bytes) -> bool:
        if len(buf) != 1 or buf[0] > 1:
            raise ValueError("bad SetBoolReq")
        return buf[0] != 0

    @staticmethod
    def encode_set_bool_resp(success: bool, message: str) -> bytes:
        m = message.encode("utf-8")
        return _S_BOOL_RESP.pack(1 if success else 0, len(m)) + m

    @staticmethod
    def decode_set_bool_resp(buf: bytes):
        if len(buf) < 5 or buf[0] > 1:
            raise ValueError("bad SetBoolResp")
        ok, n = _S_BOOL_RESP.unpack_from(buf, 0)
        if n != len(buf) - 5:
            raise ValueError("length mismatch")
        return ok != 0, bytes(buf[5:]).decode("utf-8")

    @staticmethod
    def encode_add_two_ints_req(a: int, b: int) -> bytes:
        return _S_2I64_LE.pack(a, b)

    @staticmethod
    def decode_add_two_ints_req(buf: bytes):
        if len(buf) != 16:
            raise ValueError("bad AddTwoIntsReq")
        return _S_2I64_LE.unpack(buf)

    @staticmethod
    def encode_add_two_ints_resp(s: int) -> bytes:
        return _S_I64_LE.pack(s)

    @staticmethod
    def decode_add_two_ints_resp(buf: bytes) -> int:
        if len(buf) != 8:
            raise ValueError("bad AddTwoIntsResp")
        return _S_I64_LE.unpack(buf)[0]


class Cdr1Codec:
    @staticmethod
    def _hdr(buf: bytes) -> bool:
        if len(buf) < 4 or buf[0] != 0 or buf[1] > 1 or buf[2] != 0 or buf[3] > 3:
            raise ValueError("invalid XCDRv1 encapsulation header")
        return buf[1] == 0

    @staticmethod
    def _hdr_fixed(buf: bytes) -> bool:
        if len(buf) < 4 or buf[0] != 0 or buf[1] > 1 or buf[2] != 0 or buf[3] != 0:
            raise ValueError("invalid fixed XCDRv1 encapsulation header")
        return buf[1] == 0

    @staticmethod
    def _check_tail(tail: int, end: int, total: int) -> None:
        left = total - end
        exp_tail = (4 - ((end - 4) & 3)) & 3
        if left > 3 or tail != left or (tail != 0 and tail != exp_tail):
            raise ValueError("bad XCDRv1 trailing alignment padding")

    @staticmethod
    def _enc(be: bool) -> bytes:
        return b"\\x00\\x00\\x00\\x00" if be else b"\\x00\\x01\\x00\\x00"

    @classmethod
    def encode_string(cls, s: str, *, big_endian: bool = False) -> bytes:
        b = s.encode("utf-8")
        if b"\\x00" in b:
            raise ValueError("interior NUL forbidden in XCDRv1 string")
        return cls._enc(big_endian) + (_S_U32_BE if big_endian else _S_U32_LE).pack(len(b) + 1) + b + b"\\x00"

    @classmethod
    def decode_string(cls, buf: bytes) -> str:
        be = cls._hdr(buf)
        if len(buf) < 9:
            raise ValueError("truncated XCDRv1 String")
        (n,) = (_S_U32_BE if be else _S_U32_LE).unpack_from(buf, 4)
        end = 8 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 String")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[8:end - 1])
        if b"\\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 String")
        return raw.decode("utf-8")

    @classmethod
    def encode_time(cls, sec: int, nsec: int, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_TIME_BE if big_endian else _S_TIME_LE).pack(sec, nsec)

    @classmethod
    def decode_time(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 12:
            raise ValueError("bad XCDRv1 Time")
        return (_S_TIME_BE if be else _S_TIME_LE).unpack_from(buf, 4)

    @classmethod
    def encode_header(cls, sec: int, nsec: int, frame_id: str, *, big_endian: bool = False) -> bytes:
        f = frame_id.encode("utf-8")
        if b"\\x00" in f:
            raise ValueError("interior NUL forbidden in XCDRv1 Header frame_id")
        return cls._enc(big_endian) + (_S_HDR_CDR_BE if big_endian else _S_HDR_CDR_LE).pack(sec, nsec, len(f) + 1) + f + b"\\x00"

    @classmethod
    def decode_header(cls, buf: bytes):
        be = cls._hdr(buf)
        if len(buf) < 17:
            raise ValueError("truncated XCDRv1 Header")
        sec, nsec, n = (_S_HDR_CDR_BE if be else _S_HDR_CDR_LE).unpack_from(buf, 4)
        end = 16 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 Header")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[16:end - 1])
        if b"\\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 Header")
        return sec, nsec, raw.decode("utf-8")

    @classmethod
    def encode_pose(cls, pos, quat, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_POSE_BE if big_endian else _S_POSE_LE).pack(pos[0], pos[1], pos[2], quat[0], quat[1], quat[2], quat[3])

    @classmethod
    def decode_pose(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 60:
            raise ValueError("bad XCDRv1 Pose")
        v = (_S_POSE_BE if be else _S_POSE_LE).unpack_from(buf, 4)
        return v[:3], v[3:]

    @classmethod
    def encode_twist(cls, lin, ang, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_TWIST_BE if big_endian else _S_TWIST_LE).pack(lin[0], lin[1], lin[2], ang[0], ang[1], ang[2])

    @classmethod
    def decode_twist(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 52:
            raise ValueError("bad XCDRv1 Twist")
        v = (_S_TWIST_BE if be else _S_TWIST_LE).unpack_from(buf, 4)
        return v[:3], v[3:]

    @classmethod
    def encode_set_bool_req(cls, data: bool, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (b"\\x01\\x00\\x00\\x00" if data else b"\\x00\\x00\\x00\\x00")

    @classmethod
    def decode_set_bool_req(cls, buf: bytes) -> bool:
        cls._hdr(buf)
        ok = (len(buf) == 5 and buf[3] == 0) or (len(buf) == 8 and buf[3] in (0, 3) and buf[5] == 0 and buf[6] == 0 and buf[7] == 0)
        if not ok or buf[4] > 1:
            raise ValueError("bad XCDRv1 SetBoolReq")
        return buf[4] != 0

    @classmethod
    def encode_set_bool_resp(cls, success: bool, message: str, *, big_endian: bool = False) -> bytes:
        m = message.encode("utf-8")
        if b"\\x00" in m:
            raise ValueError("interior NUL forbidden in XCDRv1 SetBoolResp")
        return cls._enc(big_endian) + (_S_CDR_BOOL_RESP_BE if big_endian else _S_CDR_BOOL_RESP_LE).pack(1 if success else 0, len(m) + 1) + m + b"\\x00"

    @classmethod
    def decode_set_bool_resp(cls, buf: bytes):
        be = cls._hdr(buf)
        if len(buf) < 13 or buf[4] > 1 or buf[5] != 0 or buf[6] != 0 or buf[7] != 0:
            raise ValueError("bad XCDRv1 SetBoolResp")
        (n,) = (_S_U32_BE if be else _S_U32_LE).unpack_from(buf, 8)
        end = 12 + n
        if n == 0 or end > len(buf) or buf[end - 1] != 0:
            raise ValueError("bad XCDRv1 SetBoolResp")
        cls._check_tail(buf[3], end, len(buf))
        raw = bytes(buf[12:end - 1])
        if b"\\x00" in raw:
            raise ValueError("interior NUL in XCDRv1 SetBoolResp")
        return buf[4] != 0, raw.decode("utf-8")

    @classmethod
    def encode_add_two_ints_req(cls, a: int, b: int, *, big_endian: bool = False) -> bytes:
        return cls._enc(big_endian) + (_S_2I64_BE if big_endian else _S_2I64_LE).pack(a, b)

    @classmethod
    def decode_add_two_ints_req(cls, buf: bytes):
        be = cls._hdr_fixed(buf)
        if len(buf) != 20:
            raise ValueError("bad XCDRv1 AddTwoIntsReq")
        return (_S_2I64_BE if be else _S_2I64_LE).unpack_from(buf, 4)


{facades}
'''
    init_py = '''"""Python bindings for the uwvm_ros_v2 capability ABI."""
try:
    from .memory import Buffer
except ImportError:
    Buffer = None
from .universal import (
    DOMAIN_COUNT, OPERATION_COUNT, STATUS_COUNT, SCHEMA_COUNT,
    DOMAINS, OPERATIONS, SCHEMAS,
    has_domain, has_operation, has_schema, status_name,
    domain_op_count, domain_operations, schema_field_count,
    Domains, CapabilityOwner, RequestKey, Stamp, CreationReceipt, ReservationRef, ReadyRecord,
    WireWriter, WireReader, Ros1Codec, Cdr1Codec, tf2_compose,
    Context, Node, Publisher, Subscriber, Service, Action,
    Parameter, TransformBuffer, Lifecycle, Clock, Timer, Rate,
    WaitSet, QoS, Logger, Control, Sensor, Device, Driver,
    Artifact, Recording, Replay, ModuleCall,
)
'''
    return {
        BASE / "py/uwrosv2/universal.py": universal_py,
        BASE / "py/uwrosv2/__init__.py": init_py,
    }


def _emit_lua(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_lua = ", ".join(
        f'{d} = {{{", ".join(repr(op) for op in summary["domain_ops"][d])}}}'
        for d in summary["domains"]
    )
    sch_cnt_lua = ", ".join(f'["{s["name"]}"] = {s["field_count"]}' for s in summary["schema_details"])
    idx = existing.rfind("return ")
    head = existing[:idx].rstrip()
    tail = existing[idx:].strip()
    dom_tables = []
    for dom in summary["domains"]:
        entries = []
        for row in summary["ops_by_domain"][dom]:
            op = row["name"]
            mem = row["member"]
            entries.append(f"{mem} = function(cap, req) return M.call_record({op!r}, cap, req) end")
        dom_tables.append(f"M.domains.{dom} = {{ " + ", ".join(entries) + " }")
    fac_list = []
    for cls, dom, _doc in summary["facades"]:
        fl = cls.lower()
        ms = [
            f"{m} = function(self, req) return M.call_record({op!r}, self.cap, req) end"
            for m, op in summary["facade_methods"].get(cls, ())
        ]
        fac_list.append(
            f"function M.new_{fl}(cap, handle) return {{ domain = {dom!r}, cap = cap or 0, handle = handle or 0, generation = 0, seq = 0, "
            + ", ".join(ms) + " } end"
        )
    facades = "\n".join(fac_list)
    add = f"""
M.DOMAIN_COUNT = {summary['domain_count']}
M.OPERATION_COUNT = {summary['operation_count']}
M.STATUS_COUNT = {summary['status_count']}
M.SCHEMA_COUNT = {summary['schema_count']}
M._DOMAIN_SET = {{ {", ".join(f"[{d!r}]=true" for d in summary["domains"])} }}
M._OP_SET = {{ {", ".join(f"[{o!r}]=true" for o in summary["operations"])} }}
M._SCHEMA_SET = {{ {", ".join(f"[{s!r}]=true" for s in summary["schemas"])} }}
M.DOMAIN_OPS = {{ {dom_ops_lua} }}
M.SCHEMA_FIELD_COUNTS = {{ {sch_cnt_lua} }}
M.domains = {{}}
{indexed_script("lua", summary)}
function M.set_carrier(fn) M._carrier = fn end
function M.call_record(op, cap, req)
    if M._carrier then return M._carrier(op, cap or 0, req or "") end
    return 95, ""
end
{chr(10).join(dom_tables)}
function M.has_domain(n) return type(n)=="string" and M._DOMAIN_SET[n]==true end
function M.has_operation(n) return type(n)=="string" and M._OP_SET[n]==true end
function M.has_schema(n) return type(n)=="string" and M._SCHEMA_SET[n]==true end
function M.domain_op_count(d) local t = M.DOMAIN_OPS[d]; return t and #t or 0 end
function M.domain_operations(d) return M.DOMAIN_OPS[d] or {{}} end
function M.schema_field_count(s) return M.SCHEMA_FIELD_COUNTS[s] or 0 end
function M.new_owner(cap) return {{ cap = cap or 0, close = function(self) local st, _ = M.call_record("capability.close", self.cap, ""); self.cap = 0; return st end }} end
function M.encode_creation_receipt(k, r, s, st, ef, cd) return string.pack("<I8I8I8I8I8I8", k, r, s, st, ef, cd and 1 or 0) end
function M.encode_reservation_ref(e, g, s, n) return string.pack("<I8I8I8I8", e, g, s, n) end
function M.encode_ready_record(src, tok, ev, seq) return string.pack("<I8I8I8I8", src, tok, ev, seq) end

local function _valid_utf8(s, forbid_nul)
    if type(s) ~= "string" then return false end
    if forbid_nul and s:find("\\0", 1, true) ~= nil then return false end
    return utf8.len(s) ~= nil
end
local function _cdr_check_tail(tail, ending, total)
    local left = total - ending
    local exp_tail = (4 - ((ending - 4) & 3)) & 3
    return left <= 3 and tail == left and (tail == 0 or tail == exp_tail)
end
function M.tf2_compose(ap, aq, bp, bq)
    local px, py, pz = bp[1], bp[2], bp[3]
    local ax, ay, az, aw = aq[1], aq[2], aq[3], aq[4]
    local cx = ay*pz - az*py + aw*px
    local cy = az*px - ax*pz + aw*py
    local cz = ax*py - ay*px + aw*pz
    local bx, by, bz, bw = bq[1], bq[2], bq[3], bq[4]
    return {{ ap[1]+px+2.0*(ay*cz-az*cy), ap[2]+py+2.0*(az*cx-ax*cz), ap[3]+pz+2.0*(ax*cy-ay*cx) }},
           {{ aw*bx+ax*bw+ay*bz-az*by, aw*by-ax*bz+ay*bw+az*bx, aw*bz+ax*by-ay*bx+az*bw, aw*bw-ax*bx-ay*by-az*bz }}
end
function M.ros1_encode_string(s)
    if not _valid_utf8(s, false) then return nil end
    return string.pack("<I4", #s) .. s
end
function M.ros1_decode_string(b)
    if type(b)~="string" or #b < 4 then return nil end
    local n = string.unpack("<I4", b, 1)
    if n ~= #b - 4 then return nil end
    local s = b:sub(5)
    if not _valid_utf8(s, false) then return nil end
    return s
end
function M.ros1_encode_twist(lin, ang) return string.pack("<dddddd", lin[1], lin[2], lin[3], ang[1], ang[2], ang[3]) end
function M.ros1_decode_twist(b)
    if type(b)~="string" or #b ~= 48 then return nil end
    local lx, ly, lz, ax, ay, az = string.unpack("<dddddd", b, 1)
    return {{ lx, ly, lz }}, {{ ax, ay, az }}
end
function M.ros1_encode_add_two_ints_req(a, b) return string.pack("<i8i8", a, b) end
function M.ros1_decode_set_bool_req(b)
    if type(b)~="string" or #b ~= 1 then return nil end
    local v = b:byte(1)
    if v > 1 then return nil end
    return v ~= 0
end
function M.ros1_decode_set_bool_resp(b)
    if type(b)~="string" or #b < 5 or b:byte(1) > 1 then return nil end
    local n = string.unpack("<I4", b, 2)
    if n ~= #b - 5 then return nil end
    local s = b:sub(6)
    if not _valid_utf8(s, false) then return nil end
    return b:byte(1) ~= 0, s
end
function M.cdr1_encode_string(be, s)
    if not _valid_utf8(s, true) then return nil end
    local fmt = be and ">I4" or "<I4"
    local hdr = be and "\\0\\0\\0\\0" or "\\0\\1\\0\\0"
    return hdr .. string.pack(fmt, #s + 1) .. s .. "\\0"
end
function M.cdr1_decode_string(b)
    if type(b)~="string" or #b < 9 or b:byte(1)~=0 or b:byte(2)>1 or b:byte(3)~=0 or b:byte(4)>3 then return nil end
    local be = (b:byte(2) == 0)
    local n = string.unpack(be and ">I4" or "<I4", b, 5)
    local ending = 8 + n
    if n == 0 or ending > #b or b:byte(ending) ~= 0 or not _cdr_check_tail(b:byte(4), ending, #b) then return nil end
    local s = b:sub(9, ending - 1)
    if not _valid_utf8(s, true) then return nil end
    return s
end
function M.cdr1_encode_twist(be, lin, ang)
    local hdr = be and "\\0\\0\\0\\0" or "\\0\\1\\0\\0"
    local fmt = be and ">dddddd" or "<dddddd"
    return hdr .. string.pack(fmt, lin[1], lin[2], lin[3], ang[1], ang[2], ang[3])
end
function M.cdr1_decode_twist(b)
    if type(b)~="string" or #b ~= 52 or b:byte(1)~=0 or b:byte(2)>1 or b:byte(3)~=0 or b:byte(4)~=0 then return nil end
    local be = (b:byte(2) == 0)
    local lx, ly, lz, ax, ay, az = string.unpack(be and ">dddddd" or "<dddddd", b, 5)
    return {{ lx, ly, lz }}, {{ ax, ay, az }}
end
function M.cdr1_decode_set_bool_req(b)
    if type(b)~="string" or #b < 5 or b:byte(1)~=0 or b:byte(2)>1 or b:byte(3)~=0 then return nil end
    local tail = b:byte(4)
    local ok_len = (#b == 5 and tail == 0) or (#b == 8 and (tail == 0 or tail == 3) and b:byte(6)==0 and b:byte(7)==0 and b:byte(8)==0)
    local v = b:byte(5)
    if not ok_len or v > 1 then return nil end
    return v ~= 0
end
function M.cdr1_decode_set_bool_resp(b)
    if type(b)~="string" or #b < 13 or b:byte(1)~=0 or b:byte(2)>1 or b:byte(3)~=0 or b:byte(4)>3 or b:byte(5)>1 or b:byte(6)~=0 or b:byte(7)~=0 or b:byte(8)~=0 then return nil end
    local be = (b:byte(2) == 0)
    local n = string.unpack(be and ">I4" or "<I4", b, 9)
    local ending = 12 + n
    if n == 0 or ending > #b or b:byte(ending) ~= 0 or not _cdr_check_tail(b:byte(4), ending, #b) then return nil end
    local s = b:sub(13, ending - 1)
    if not _valid_utf8(s, true) then return nil end
    return b:byte(5) ~= 0, s
end
function M.cdr1_encode_add_two_ints_req(be, a, b)
    local hdr = be and "\\0\\0\\0\\0" or "\\0\\1\\0\\0"
    return hdr .. string.pack(be and ">i8i8" or "<i8i8", a, b)
end
function M.cdr1_decode_add_two_ints_req(b)
    if type(b)~="string" or #b ~= 20 or b:byte(1)~=0 or b:byte(2)>1 or b:byte(3)~=0 or b:byte(4)~=0 then return nil end
    local a, bv = string.unpack((b:byte(2)==0) and ">i8i8" or "<i8i8", b, 5)
    return a, bv
end
{facades}
"""
    return head + "\n" + add + "\n" + tail + "\n"


def _script_domain_meta(summary: dict) -> tuple[str, str]:
    dom_ops = {d: summary["domain_ops"][d] for d in summary["domains"]}
    sch_cnts = {s["name"]: s["field_count"] for s in summary["schema_details"]}
    return dom_ops, sch_cnts


def _emit_cl(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_alist = " ".join(
        f'("{d}" . (' + " ".join(f'"{op}"' for op in summary["domain_ops"][d]) + "))"
        for d in summary["domains"]
    )
    sch_cnt_alist = " ".join(f'("{s["name"]}" . {s["field_count"]})' for s in summary["schema_details"])
    cl_facs = " ".join(f":make-{cls.lower()}" for cls, _d, _doc in summary["facades"])
    cl_dom_fns = []
    for dom in summary["domains"]:
        d_sym = dom.replace("_", "-")
        for row in summary["ops_by_domain"][dom]:
            m_sym = row["member"].replace("_", "-")
            cl_dom_fns.append(
                f'(defun {d_sym}-{m_sym} (cap &optional (req nil)) (call-record "{row["name"]}" cap req))'
            )
    cl_fac_fns = []
    for cls, dom, _doc in summary["facades"]:
        fl = cls.lower()
        cl_fac_fns.append(f'(defun make-{fl} (&key (cap 0) (handle 0)) (list :domain "{dom}" :cap cap :handle handle :seq 0))')
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            cl_fac_fns.append(
                f'(defun {fl}-{m_name.replace("_", "-")} (obj &optional (req nil)) (call-record "{op_name}" (getf obj :cap 0) req))'
            )
    return existing.rstrip() + f"""

(defpackage :uwrosv2-universal
  (:use :cl)
  (:export :*domain-count* :*operation-count* :*status-count* :*schema-count*
           :*domain-ops* :*schema-field-counts* :set-carrier :call-record :set-indexed-carrier :call-raw-at
           :domain-op-count :domain-operations :schema-field-count
           :has-domain-p :has-operation-p :has-schema-p
           :f64-to-le-bytes :le-bytes-to-f64 :tf2-compose
           :ros1-encode-string :ros1-decode-string :ros1-encode-twist :ros1-decode-twist
           :ros1-encode-set-bool-req :ros1-decode-set-bool-req :ros1-encode-set-bool-resp :ros1-decode-set-bool-resp
           :cdr1-encode-string :cdr1-decode-string :cdr1-encode-twist :cdr1-decode-twist
           :cdr1-encode-add-two-ints-req :cdr1-decode-add-two-ints-req
           :cdr1-encode-set-bool-req :cdr1-decode-set-bool-req :cdr1-encode-set-bool-resp :cdr1-decode-set-bool-resp
           {cl_facs}))
(in-package :uwrosv2-universal)
(defparameter *domain-count* {summary['domain_count']})
(defparameter *operation-count* {summary['operation_count']})
(defparameter *status-count* {summary['status_count']})
(defparameter *schema-count* {summary['schema_count']})
(defparameter *domains-csv* ",{dom_str},")
(defparameter *operations-csv* ",{op_str},")
(defparameter *schemas-csv* ",{sch_str},")
(defparameter *domain-ops* '({dom_ops_alist}))
(defparameter *schema-field-counts* '({sch_cnt_alist}))
(defparameter *domain-ops-ht* (make-hash-table :test #'equal))
(defparameter *ops-ht* (make-hash-table :test #'equal))
(defparameter *schema-fields-ht* (make-hash-table :test #'equal))
(dolist (entry *domain-ops*)
  (setf (gethash (car entry) *domain-ops-ht*) (cdr entry))
  (dolist (op (cdr entry)) (setf (gethash op *ops-ht*) t)))
(dolist (entry *schema-field-counts*)
  (setf (gethash (car entry) *schema-fields-ht*) (cdr entry)))
{indexed_script("cl", summary)}
(defparameter *carrier-fn* nil)
(defun set-carrier (fn) (setf *carrier-fn* fn))
(defun call-record (op cap &optional (req nil)) (if *carrier-fn* (funcall *carrier-fn* op cap req) (values 95 nil)))
(defun domain-op-count (d) (if (stringp d) (length (gethash d *domain-ops-ht*)) 0))
(defun domain-operations (d) (if (stringp d) (gethash d *domain-ops-ht*) nil))
(defun schema-field-count (s) (if (stringp s) (or (gethash s *schema-fields-ht*) 0) 0))
(defun make-owner (cap) (list :cap cap))
(defun owner-close (o) (prog1 (call-record "capability.close" (getf o :cap 0) nil) (setf (getf o :cap) 0)))
{chr(10).join(cl_dom_fns)}
{chr(10).join(cl_fac_fns)}
(defun has-domain-p (s) (and (stringp s) (not (null (gethash s *domain-ops-ht*)))))
(defun has-operation-p (s) (and (stringp s) (not (null (gethash s *ops-ht*)))))
(defun has-schema-p (s) (and (stringp s) (not (null (gethash s *schema-fields-ht*)))))
(defun u32-to-le-bytes (n)
  (let ((u (logand n #xffffffff)))
    (list (logand u #xff) (logand (ash u -8) #xff) (logand (ash u -16) #xff) (logand (ash u -24) #xff))))
(defun i64-to-le-bytes (n)
  (loop for i from 0 below 8 collect (logand (ash n (* -8 i)) #xff)))
(defun f64-to-le-bytes (x)
  (let ((d (float x 1.0d0)))
    (if (= d 0.0d0)
      (list 0 0 0 0 0 0 0 (if (minusp (float-sign d 1.0d0)) 128 0))
      (multiple-value-bind (sig exp sgn) (integer-decode-float d)
        (let* ((sign (if (minusp sgn) 1 0))
               (nbits (integer-length sig))
               (unbiased (+ exp nbits -1)))
          (multiple-value-bind (bexp mant)
            (cond
              ((< unbiased -1022) (values 0 (logand (ash sig (+ exp 1074)) #xfffffffffffff)))
              ((> unbiased 1023) (values #x7ff 0))
              (t (values (+ unbiased 1023) (logand (ash sig (- 53 nbits)) #xfffffffffffff))))
            (let ((bits (logior (ash sign 63) (ash bexp 52) mant)))
              (loop for i from 0 below 8 collect (logand (ash bits (* -8 i)) #xff)))))))))
(defun le-bytes-to-f64 (b)
  (let ((bits 0))
    (loop for x in b for i from 0 do (setf bits (logior bits (ash (logand x #xff) (* 8 i)))))
    (let* ((sign-bit (logand (ash bits -63) 1))
           (raw-exp (logand (ash bits -52) #x7ff))
           (mant (logand bits #xfffffffffffff))
           (mag (cond
                  ((= raw-exp 0) (if (= mant 0) 0.0d0 (scale-float (float mant 1.0d0) -1074)))
                  ((= raw-exp #x7ff) 0.0d0)
                  (t (scale-float (float (logior (ash 1 52) mant) 1.0d0) (- raw-exp 1075))))))
      (if (= sign-bit 1) (- mag) mag))))
(defun tf2-compose (ap aq bp bq)
  (destructuring-bind (px py pz) bp
    (destructuring-bind (ax ay az aw) aq
      (destructuring-bind (bx by bz bw) bq
        (let* ((cx (+ (- (* ay pz) (* az py)) (* aw px)))
               (cy (+ (- (* az px) (* ax pz)) (* aw py)))
               (cz (+ (- (* ax py) (* ay px)) (* aw pz))))
          (list
            (list (+ (first ap) px (* 2.0d0 (- (* ay cz) (* az cy))))
                  (+ (second ap) py (* 2.0d0 (- (* az cx) (* ax cz))))
                  (+ (third ap) pz (* 2.0d0 (- (* ax cy) (* ay cx)))))
            (list (- (+ (* aw bx) (* ax bw) (* ay bz)) (* az by))
                  (+ (- (* aw by) (* ax bz)) (* ay bw) (* az bx))
                  (+ (- (+ (* aw bz) (* ax by)) (* ay bx)) (* az bw))
                  (- (* aw bw) (* ax bx) (* ay by) (* az bz)))))))))
(defun cl-utf8-bytes (s &optional forbid-nul)
  (let ((acc nil))
    (loop for ch across s
          for cp = (char-code ch)
          do (when (and forbid-nul (= cp 0)) (error "interior NUL forbidden in XCDRv1 string"))
             (cond
               ((< cp #x80) (push cp acc))
               ((< cp #x800)
                (push (logior #xc0 (ash cp -6)) acc)
                (push (logior #x80 (logand cp #x3f)) acc))
               ((< cp #x10000)
                (when (and (>= cp #xd800) (<= cp #xdfff)) (error "surrogate codepoint in UTF-8"))
                (push (logior #xe0 (ash cp -12)) acc)
                (push (logior #x80 (logand (ash cp -6) #x3f)) acc)
                (push (logior #x80 (logand cp #x3f)) acc))
               ((<= cp #x10ffff)
                (push (logior #xf0 (ash cp -18)) acc)
                (push (logior #x80 (logand (ash cp -12) #x3f)) acc)
                (push (logior #x80 (logand (ash cp -6) #x3f)) acc)
                (push (logior #x80 (logand cp #x3f)) acc))
               (t (error "codepoint out of UTF-8 range"))))
    (nreverse acc)))
(defun cl--to-byte-vec (raw)
  (when (or (listp raw) (vectorp raw))
    (let* ((n (length raw)) (v (make-array n :initial-element 0)))
      (if (listp raw)
        (loop for x in raw for i from 0
              do (unless (and (integerp x) (<= 0 x 255)) (return-from cl--to-byte-vec nil))
                 (setf (aref v i) x))
        (dotimes (i n)
          (let ((x (aref raw i)))
            (unless (and (integerp x) (<= 0 x 255)) (return-from cl--to-byte-vec nil))
            (setf (aref v i) x))))
      v)))
(defun cl--get-u32 (v off be)
  (if be
    (logior (ash (aref v off) 24) (ash (aref v (+ off 1)) 16) (ash (aref v (+ off 2)) 8) (aref v (+ off 3)))
    (logior (aref v off) (ash (aref v (+ off 1)) 8) (ash (aref v (+ off 2)) 16) (ash (aref v (+ off 3)) 24))))
(defun cl--get-i64 (v off be)
  (let ((u 0))
    (dotimes (i 8) (setf u (logior u (ash (aref v (+ off (if be (- 7 i) i))) (* 8 i)))))
    (if (logbitp 63 u) (- u #x10000000000000000) u)))
(defun cl--cdr1-check-tail (tail end total)
  (let ((left (- total end))
        (exp-tail (logand (- 4 (logand (- end 4) 3)) 3)))
    (and (<= left 3) (= tail left) (or (= tail 0) (= tail exp-tail)))))
(defun cl--utf8-decode (v start len &optional forbid-nul)
  (let ((out (make-string-output-stream))
        (i start)
        (limit (+ start len)))
    (loop while (< i limit) do
      (let ((b0 (aref v i)) (cp 0) (step 1))
        (cond
          ((< b0 #x80)
           (when (and forbid-nul (= b0 0)) (return-from cl--utf8-decode nil))
           (setf cp b0 step 1))
          ((<= #xc2 b0 #xdf)
           (when (> (+ i 2) limit) (return-from cl--utf8-decode nil))
           (let ((b1 (aref v (+ i 1))))
             (unless (= (logand b1 #xc0) #x80) (return-from cl--utf8-decode nil))
             (setf cp (logior (ash (logand b0 #x1f) 6) (logand b1 #x3f)) step 2)))
          ((<= #xe0 b0 #xef)
           (when (> (+ i 3) limit) (return-from cl--utf8-decode nil))
           (let ((b1 (aref v (+ i 1))) (b2 (aref v (+ i 2))))
             (unless (and (= (logand b1 #xc0) #x80) (= (logand b2 #xc0) #x80)) (return-from cl--utf8-decode nil))
             (when (or (and (= b0 #xe0) (< b1 #xa0)) (and (= b0 #xed) (> b1 #x9f))) (return-from cl--utf8-decode nil))
             (setf cp (logior (ash (logand b0 #x0f) 12) (ash (logand b1 #x3f) 6) (logand b2 #x3f)) step 3)))
          ((<= #xf0 b0 #xf4)
           (when (> (+ i 4) limit) (return-from cl--utf8-decode nil))
           (let ((b1 (aref v (+ i 1))) (b2 (aref v (+ i 2))) (b3 (aref v (+ i 3))))
             (unless (and (= (logand b1 #xc0) #x80) (= (logand b2 #xc0) #x80) (= (logand b3 #xc0) #x80)) (return-from cl--utf8-decode nil))
             (when (or (and (= b0 #xf0) (< b1 #x90)) (and (= b0 #xf4) (> b1 #x8f))) (return-from cl--utf8-decode nil))
             (setf cp (logior (ash (logand b0 #x07) 18) (ash (logand b1 #x3f) 12) (ash (logand b2 #x3f) 6) (logand b3 #x3f)) step 4)))
          (t (return-from cl--utf8-decode nil)))
        (when (>= cp char-code-limit) (return-from cl--utf8-decode nil))
        (write-char (code-char cp) out)
        (incf i step)))
    (get-output-stream-string out)))
(defun ros1-encode-string (s)
  (let ((bytes (cl-utf8-bytes s nil)))
    (append (u32-to-le-bytes (length bytes)) bytes)))
(defun ros1-decode-string (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (>= (length v) 4))
      (let ((n (cl--get-u32 v 0 nil)))
        (when (= n (- (length v) 4))
          (cl--utf8-decode v 4 n nil))))))
(defun ros1-encode-twist (lin ang)
  (loop for v in (append lin ang) append (f64-to-le-bytes v)))
(defun ros1-decode-twist (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (= (length v) 48))
      (let ((vals (loop for i from 0 below 6 collect (le-bytes-to-f64 (loop for j from 0 below 8 collect (aref v (+ (* i 8) j)))))))
        (list (subseq vals 0 3) (subseq vals 3 6))))))
(defun ros1-encode-set-bool-req (val) (list (if val 1 0)))
(defun ros1-decode-set-bool-req (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (= (length v) 1) (<= (aref v 0) 1))
      (values (/= (aref v 0) 0) t))))
(defun ros1-encode-set-bool-resp (ok msg)
  (let ((bytes (cl-utf8-bytes msg nil)))
    (append (list (if ok 1 0)) (u32-to-le-bytes (length bytes)) bytes)))
(defun ros1-decode-set-bool-resp (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (>= (length v) 5) (<= (aref v 0) 1))
      (let ((n (cl--get-u32 v 1 nil)))
        (when (= n (- (length v) 5))
          (let ((s (cl--utf8-decode v 5 n nil)))
            (when s (list (/= (aref v 0) 0) s))))))))
(defun cdr1-encode-string (be s)
  (let* ((hdr (if be (list 0 0 0 0) (list 0 1 0 0)))
         (bytes (cl-utf8-bytes s t))
         (lenb (u32-to-le-bytes (+ (length bytes) 1))))
    (append hdr (if be (reverse lenb) lenb) bytes (list 0))))
(defun cdr1-decode-string (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (>= (length v) 9) (= (aref v 0) 0) (<= (aref v 1) 1) (= (aref v 2) 0) (<= (aref v 3) 3))
      (let* ((be (= (aref v 1) 0)) (n (cl--get-u32 v 4 be)) (end (+ 8 n)))
        (when (and (> n 0) (<= n (- (length v) 8)) (= (aref v (- end 1)) 0) (cl--cdr1-check-tail (aref v 3) end (length v)))
          (cl--utf8-decode v 8 (- n 1) t))))))
(defun cdr1-encode-twist (be lin ang)
  (let ((hdr (if be (list 0 0 0 0) (list 0 1 0 0))))
    (append hdr (loop for v in (append lin ang) for bs = (f64-to-le-bytes v) append (if be (reverse bs) bs)))))
(defun cdr1-decode-twist (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (= (length v) 52) (= (aref v 0) 0) (<= (aref v 1) 1) (= (aref v 2) 0) (= (aref v 3) 0))
      (let* ((be (= (aref v 1) 0))
             (vals (loop for i from 0 below 6
                         collect (let ((bs (loop for j from 0 below 8 collect (aref v (+ 4 (* i 8) j)))))
                                   (le-bytes-to-f64 (if be (nreverse bs) bs))))))
        (list (subseq vals 0 3) (subseq vals 3 6))))))
(defun cdr1-encode-add-two-ints-req (be a b)
  (let ((hdr (if be (list 0 0 0 0) (list 0 1 0 0)))
        (ab (i64-to-le-bytes a)) (bb (i64-to-le-bytes b)))
    (append hdr (if be (reverse ab) ab) (if be (reverse bb) bb))))
(defun cdr1-decode-add-two-ints-req (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (= (length v) 20) (= (aref v 0) 0) (<= (aref v 1) 1) (= (aref v 2) 0) (= (aref v 3) 0))
      (let ((be (= (aref v 1) 0)))
        (list (cl--get-i64 v 4 be) (cl--get-i64 v 12 be))))))
(defun cdr1-encode-set-bool-req (be val) (list 0 (if be 0 1) 0 0 (if val 1 0) 0 0 0))
(defun cdr1-decode-set-bool-req (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (= (aref v 0) 0) (<= (aref v 1) 1) (= (aref v 2) 0) (<= (aref v 3) 3))
      (let ((len (length v)))
        (when (and (<= (aref v 4) 1)
                   (or (and (= len 5) (= (aref v 3) 0))
                       (and (= len 8) (or (= (aref v 3) 0) (= (aref v 3) 3)) (= (aref v 5) 0) (= (aref v 6) 0) (= (aref v 7) 0))))
          (values (/= (aref v 4) 0) t))))))
(defun cdr1-encode-set-bool-resp (be ok msg)
  (let* ((hdr (list 0 (if be 0 1) 0 0 (if ok 1 0) 0 0 0))
         (bytes (cl-utf8-bytes msg t))
         (lenb (u32-to-le-bytes (+ (length bytes) 1))))
    (append hdr (if be (reverse lenb) lenb) bytes (list 0))))
(defun cdr1-decode-set-bool-resp (raw)
  (let ((v (cl--to-byte-vec raw)))
    (when (and v (>= (length v) 13) (= (aref v 0) 0) (<= (aref v 1) 1) (= (aref v 2) 0) (<= (aref v 3) 3) (<= (aref v 4) 1) (= (aref v 5) 0) (= (aref v 6) 0) (= (aref v 7) 0))
      (let* ((be (= (aref v 1) 0)) (n (cl--get-u32 v 8 be)) (end (+ 12 n)))
        (when (and (> n 0) (<= n (- (length v) 12)) (= (aref v (- end 1)) 0) (cl--cdr1-check-tail (aref v 3) end (length v)))
          (let ((s (cl--utf8-decode v 12 (- n 1) t)))
            (when s (list (/= (aref v 4) 0) s))))))))
"""


def _emit_perl(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_pl = ", ".join(
        f"'{d}' => [" + ", ".join(f"'{op}'" for op in summary["domain_ops"][d]) + "]"
        for d in summary["domains"]
    )
    sch_cnt_pl = ", ".join(f"'{s['name']}' => {s['field_count']}" for s in summary["schema_details"])
    pl_doms = []
    for dom in summary["domains"]:
        pkg = _sc_camel(dom)
        subs = [f"sub {r['member']} {{ my ($cap, $req) = @_; return UwRosV2::call_record('{r['name']}', $cap, $req); }}" for r in summary["ops_by_domain"][dom]]
        pl_doms.append(f"package UwRosV2::Domain::{pkg};\n" + "\n".join(subs))
    pl_facs = []
    for cls, dom, _doc in summary["facades"]:
        subs = [
            f"sub new {{ my ($pkg, $cap, $h) = @_; return bless {{ domain => '{dom}', cap => ($cap // 0), handle => ($h // 0), seq => 0 }}, $pkg; }}",
            *(
                f"sub {m} {{ my ($self, $req) = @_; return UwRosV2::call_record('{op}', $self->{{cap}}, $req); }}"
                for m, op in summary["facade_methods"].get(cls, ())
            ),
        ]
        pl_facs.append(f"package UwRosV2::{cls};\n" + "\n".join(subs))
    idx = existing.rfind("1;")
    head = existing[:idx].rstrip()
    return head + f"""
our $DOMAIN_COUNT = {summary['domain_count']};
our $OPERATION_COUNT = {summary['operation_count']};
our $STATUS_COUNT = {summary['status_count']};
our $SCHEMA_COUNT = {summary['schema_count']};
our $DOMAINS_CSV = ",{dom_str},";
our $OPERATIONS_CSV = ",{op_str},";
our $SCHEMAS_CSV = ",{sch_str},";
our %DOMAIN_OPS = ({dom_ops_pl});
our %SCHEMA_FIELD_COUNTS = ({sch_cnt_pl});
{indexed_script("perl", summary)}
our $CARRIER;
sub set_carrier {{ $CARRIER = shift; }}
sub call_record {{ my ($op, $cap, $req) = @_; return $CARRIER ? $CARRIER->($op, $cap // 0, $req // '') : (95, ''); }}
sub domain_op_count {{ my ($d) = @_; return exists($DOMAIN_OPS{{$d}}) ? scalar(@{{$DOMAIN_OPS{{$d}}}}) : 0; }}
sub domain_operations {{ my ($d) = @_; return exists($DOMAIN_OPS{{$d}}) ? @{{$DOMAIN_OPS{{$d}}}} : (); }}
sub schema_field_count {{ my ($s) = @_; return $SCHEMA_FIELD_COUNTS{{$s}} // 0; }}
{chr(10).join(pl_doms)}
{chr(10).join(pl_facs)}
package UwRosV2;
sub has_domain {{ my ($n) = @_; return defined($n) && length($n)>0 && index($n, ',') < 0 && index($DOMAINS_CSV, ",$n,") >= 0 ? 1 : 0; }}
sub has_operation {{ my ($n) = @_; return defined($n) && length($n)>0 && index($n, ',') < 0 && index($OPERATIONS_CSV, ",$n,") >= 0 ? 1 : 0; }}
sub has_schema {{ my ($n) = @_; return defined($n) && length($n)>0 && index($n, ',') < 0 && index($SCHEMAS_CSV, ",$n,") >= 0 ? 1 : 0; }}
sub tf2_compose {{
    my ($ap, $aq, $bp, $bq) = @_;
    my ($px,$py,$pz) = @$bp; my ($ax,$ay,$az,$aw) = @$aq; my ($bx,$by,$bz,$bw) = @$bq;
    my $cx = $ay*$pz - $az*$py + $aw*$px;
    my $cy = $az*$px - $ax*$pz + $aw*$py;
    my $cz = $ax*$py - $ay*$px + $aw*$pz;
    return (
        [$ap->[0]+$px+2.0*($ay*$cz-$az*$cy), $ap->[1]+$py+2.0*($az*$cx-$ax*$cz), $ap->[2]+$pz+2.0*($ax*$cy-$ay*$cx)],
        [$aw*$bx+$ax*$bw+$ay*$bz-$az*$by, $aw*$by-$ax*$bz+$ay*$bw+$az*$bx, $aw*$bz+$ax*$by-$ay*$bx+$az*$bw, $aw*$bw-$ax*$bx-$ay*$by-$az*$bz]
    );
}}
sub _pack_i64_le {{
    my ($v) = @_;
    my $out = "";
    for my $i (0..7) {{
        my $q = int($v / 256);
        my $b = $v - 256 * $q;
        if ($b < 0) {{ $b += 256; $q -= 1; }}
        $out .= chr($b);
        $v = $q;
    }}
    return $out;
}}
sub _valid_utf8 {{
    my ($b, $forbid_nul) = @_;
    return 0 unless defined $b;
    my $n = length($b);
    my $i = 0;
    while ($i < $n) {{
        my $b0 = ord(substr($b, $i, 1));
        if ($b0 < 0x80) {{
            return 0 if $forbid_nul && $b0 == 0;
            $i += 1; next;
        }}
        if ($b0 >= 0xc2 && $b0 <= 0xdf) {{
            return 0 if $i + 2 > $n || (ord(substr($b, $i + 1, 1)) & 0xc0) != 0x80;
            $i += 2; next;
        }}
        if ($b0 >= 0xe0 && $b0 <= 0xef) {{
            return 0 if $i + 3 > $n;
            my $b1 = ord(substr($b, $i + 1, 1));
            my $b2 = ord(substr($b, $i + 2, 1));
            return 0 if ($b1 & 0xc0) != 0x80 || ($b2 & 0xc0) != 0x80;
            return 0 if ($b0 == 0xe0 && $b1 < 0xa0) || ($b0 == 0xed && $b1 > 0x9f);
            $i += 3; next;
        }}
        if ($b0 >= 0xf0 && $b0 <= 0xf4) {{
            return 0 if $i + 4 > $n;
            my $b1 = ord(substr($b, $i + 1, 1));
            my $b2 = ord(substr($b, $i + 2, 1));
            my $b3 = ord(substr($b, $i + 3, 1));
            return 0 if ($b1 & 0xc0) != 0x80 || ($b2 & 0xc0) != 0x80 || ($b3 & 0xc0) != 0x80;
            return 0 if ($b0 == 0xf0 && $b1 < 0x90) || ($b0 == 0xf4 && $b1 > 0x8f);
            $i += 4; next;
        }}
        return 0;
    }}
    return 1;
}}
sub _to_utf8_raw {{
    my ($s, $forbid_nul) = @_;
    return undef unless defined $s;
    my $raw = "$s";
    if (utf8::is_utf8($raw)) {{
        return undef unless utf8::valid($raw);
        utf8::encode($raw);
    }}
    return undef unless _valid_utf8($raw, $forbid_nul);
    return $raw;
}}
sub _cdr_check_tail {{
    my ($tail, $end, $total) = @_;
    my $left = $total - $end;
    my $exp_tail = (4 - (($end - 4) & 3)) & 3;
    return $left <= 3 && $tail == $left && ($tail == 0 || $tail == $exp_tail) ? 1 : 0;
}}
sub ros1_encode_string {{ my ($s) = @_; my $raw = _to_utf8_raw($s, 0); return undef unless defined $raw; return pack("V", length($raw)) . $raw; }}
sub ros1_decode_string {{
    my ($b) = @_;
    return undef if !defined($b) || length($b) < 4;
    my $n = unpack("V", substr($b, 0, 4));
    return undef if $n != length($b) - 4;
    my $s = substr($b, 4);
    return undef unless _valid_utf8($s, 0);
    return $s;
}}
sub ros1_encode_twist {{ my ($l, $a) = @_; return pack("d<6", @$l, @$a); }}
sub ros1_decode_set_bool_req {{
    my ($b) = @_;
    return undef if !defined($b) || length($b) != 1;
    my $v = ord($b);
    return undef if $v > 1;
    return $v ? 1 : 0;
}}
sub ros1_decode_set_bool_resp {{
    my ($b) = @_;
    return () if !defined($b) || length($b) < 5;
    my $ok = ord(substr($b, 0, 1));
    return () if $ok > 1;
    my $n = unpack("V", substr($b, 1, 4));
    return () if $n != length($b) - 5;
    my $s = substr($b, 5);
    return () unless _valid_utf8($s, 0);
    return ($ok ? 1 : 0, $s);
}}
sub cdr1_encode_string {{
    my ($be, $s) = @_;
    my $raw = _to_utf8_raw($s, 1);
    return undef unless defined $raw;
    return ($be?"\\x00\\x00\\x00\\x00":"\\x00\\x01\\x00\\x00") . pack($be?"N":"V", length($raw)+1) . $raw . "\\x00";
}}
sub cdr1_decode_string {{
    my ($b) = @_;
    return undef if !defined($b) || length($b) < 9;
    my ($h0,$h1,$h2,$h3) = unpack("C4", substr($b, 0, 4));
    return undef if $h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 > 3;
    my $be = ($h1 == 0);
    my $n = unpack($be ? "N" : "V", substr($b, 4, 4));
    my $end = 8 + $n;
    return undef if $n == 0 || $end > length($b) || ord(substr($b, $end - 1, 1)) != 0 || !_cdr_check_tail($h3, $end, length($b));
    my $s = substr($b, 8, $n - 1);
    return undef unless _valid_utf8($s, 1);
    return $s;
}}
sub cdr1_encode_twist {{ my ($be, $l, $a) = @_; return ($be?"\\x00\\x00\\x00\\x00":"\\x00\\x01\\x00\\x00") . pack($be?"d>6":"d<6", @$l, @$a); }}
sub cdr1_decode_twist {{
    my ($b) = @_;
    return () if !defined($b) || length($b) != 52;
    my ($h0,$h1,$h2,$h3) = unpack("C4", substr($b, 0, 4));
    return () if $h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 != 0;
    my @v = unpack($h1 == 0 ? "d>6" : "d<6", substr($b, 4, 48));
    return ([@v[0..2]], [@v[3..5]]);
}}
sub cdr1_encode_add_two_ints_req {{
    my ($be, $a, $b) = @_;
    my $ab = _pack_i64_le($a); my $bb = _pack_i64_le($b);
    return ($be?"\\x00\\x00\\x00\\x00":"\\x00\\x01\\x00\\x00") . ($be ? reverse($ab).reverse($bb) : $ab.$bb);
}}
sub _unpack_i64_raw {{
    my ($raw, $be) = @_;
    my $u = unpack($be ? "Q>" : "Q<", $raw);
    return $u >= (1 << 63) ? ($u - (1 << 63)) - (1 << 63) : $u;
}}
sub cdr1_decode_add_two_ints_req {{
    my ($b) = @_;
    return () if !defined($b) || length($b) != 20;
    my ($h0,$h1,$h2,$h3) = unpack("C4", substr($b, 0, 4));
    return () if $h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 != 0;
    my $be = ($h1 == 0);
    return (_unpack_i64_raw(substr($b, 4, 8), $be), _unpack_i64_raw(substr($b, 12, 8), $be));
}}
sub cdr1_decode_set_bool_req {{
    my ($b) = @_;
    return undef if !defined($b);
    my $len = length($b);
    return undef if $len < 5;
    my ($h0,$h1,$h2,$h3,$v) = unpack("C5", substr($b, 0, 5));
    return undef if $h0 != 0 || $h1 > 1 || $h2 != 0;
    my $ok_len = ($len == 5 && $h3 == 0) || ($len == 8 && ($h3 == 0 || $h3 == 3) && substr($b, 5, 3) eq "\\x00\\x00\\x00");
    return undef if !$ok_len || $v > 1;
    return $v ? 1 : 0;
}}
sub cdr1_decode_set_bool_resp {{
    my ($b) = @_;
    return () if !defined($b) || length($b) < 13;
    my ($h0,$h1,$h2,$h3,$ok,$p1,$p2,$p3) = unpack("C8", substr($b, 0, 8));
    return () if $h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 > 3 || $ok > 1 || $p1 != 0 || $p2 != 0 || $p3 != 0;
    my $be = ($h1 == 0);
    my $n = unpack($be ? "N" : "V", substr($b, 8, 4));
    my $end = 12 + $n;
    return () if $n == 0 || $end > length($b) || ord(substr($b, $end - 1, 1)) != 0 || !_cdr_check_tail($h3, $end, length($b));
    my $s = substr($b, 12, $n - 1);
    return () unless _valid_utf8($s, 1);
    return ($ok ? 1 : 0, $s);
}}
1;
"""


def _emit_php(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_php = ", ".join(f"'{d}' => [" + ", ".join(f"'{op}'" for op in summary["domain_ops"][d]) + "]" for d in summary["domains"])
    sch_cnt_php = ", ".join(f"'{s['name']}' => {s['field_count']}" for s in summary["schema_details"])
    php_dom_cls = []
    for dom in summary["domains"]:
        cname = "Domain" + _sc_camel(dom)
        fns = [f"    public static function {r['member']}(int $cap = 0, string $req = ''): array {{ return Universal::callRecord('{r['name']}', $cap, $req); }}" for r in summary["ops_by_domain"][dom]]
        php_dom_cls.append(f"final class {cname} {{\n" + "\n".join(fns) + "\n}")
    php_fac_cls = []
    for cls, dom, _doc in summary["facades"]:
        fns = [
            f"    public function {m}(string $req = ''): array {{ return Universal::callRecord('{op}', $this->cap, $req); }}"
            for m, op in summary["facade_methods"].get(cls, ())
        ]
        php_fac_cls.append(
            f"final class Facade{cls} {{\n    public int $cap;\n    public int $handle;\n    public int $seq = 0;\n"
            f"    public const DOMAIN = '{dom}';\n"
            "    public function __construct(int $cap = 0, int $handle = 0) { $this->cap = $cap; $this->handle = $handle; }\n"
            + "\n".join(fns) + "\n}"
        )
    return existing.rstrip() + f"""

{chr(10).join(php_dom_cls)}
{chr(10).join(php_fac_cls)}
final class Universal {{
    public const DOMAIN_COUNT = {summary['domain_count']};
    public const OPERATION_COUNT = {summary['operation_count']};
    public const STATUS_COUNT = {summary['status_count']};
    public const SCHEMA_COUNT = {summary['schema_count']};
    private const DOMAINS_CSV = ",{dom_str},";
    private const OPS_CSV = ",{op_str},";
    private const SCHEMAS_CSV = ",{sch_str},";
    public static array $DOMAIN_OPS = [{dom_ops_php}];
    public static array $SCHEMA_FIELD_COUNTS = [{sch_cnt_php}];
{indexed_script("php", summary)}
    private static $carrier = null;
    public static function setCarrier(?callable $fn): void {{ self::$carrier = $fn; }}
    public static function callRecord(string $op, int $cap = 0, string $req = ''): array {{ return self::$carrier ? (self::$carrier)($op, $cap, $req) : [95, '']; }}
    public static function domainOpCount(string $d): int {{ return isset(self::$DOMAIN_OPS[$d]) ? count(self::$DOMAIN_OPS[$d]) : 0; }}
    public static function domainOperations(string $d): array {{ return self::$DOMAIN_OPS[$d] ?? []; }}
    public static function schemaFieldCount(string $s): int {{ return self::$SCHEMA_FIELD_COUNTS[$s] ?? 0; }}
    public static function hasDomain(string $n): bool {{ return $n !== "" && strpos($n, ',') === false && strpos(self::DOMAINS_CSV, "," . $n . ",") !== false; }}
    public static function hasOperation(string $n): bool {{ return $n !== "" && strpos($n, ',') === false && strpos(self::OPS_CSV, "," . $n . ",") !== false; }}
    public static function hasSchema(string $n): bool {{ return $n !== "" && strpos($n, ',') === false && strpos(self::SCHEMAS_CSV, "," . $n . ",") !== false; }}
    public static function tf2Compose(array $ap, array $aq, array $bp, array $bq): array {{
        [$px,$py,$pz] = $bp; [$ax,$ay,$az,$aw] = $aq; [$bx,$by,$bz,$bw] = $bq;
        $cx = $ay*$pz - $az*$py + $aw*$px; $cy = $az*$px - $ax*$pz + $aw*$py; $cz = $ax*$py - $ay*$px + $aw*$pz;
        return [
            [$ap[0]+$px+2.0*($ay*$cz-$az*$cy), $ap[1]+$py+2.0*($az*$cx-$ax*$cz), $ap[2]+$pz+2.0*($ax*$cy-$ay*$cx)],
            [$aw*$bx+$ax*$bw+$ay*$bz-$az*$by, $aw*$by-$ax*$bz+$ay*$bw+$az*$bx, $aw*$bz+$ax*$by-$ay*$bx+$az*$bw, $aw*$bw-$ax*$bx-$ay*$by-$az*$bz]
        ];
    }}
    private static function validUtf8(string $s, bool $forbidNul): bool {{
        if ($forbidNul && strpos($s, "\\x00") !== false) return false;
        return preg_match('//u', $s) === 1;
    }}
    private static function cdrCheckTail(int $tail, int $end, int $len): bool {{
        $left = $len - $end;
        $expTail = (4 - (($end - 4) & 3)) & 3;
        return $left <= 3 && $tail === $left && ($tail === 0 || $tail === $expTail);
    }}
    public static function ros1EncodeString(string $s): string {{
        if (!self::validUtf8($s, false)) throw new \\InvalidArgumentException("invalid UTF-8");
        return pack("V", strlen($s)) . $s;
    }}
    public static function ros1DecodeString(string $b): ?string {{
        if (strlen($b) < 4) return null;
        $n = unpack("V", substr($b, 0, 4))[1];
        if ($n !== strlen($b) - 4) return null;
        $s = substr($b, 4);
        return self::validUtf8($s, false) ? $s : null;
    }}
    public static function ros1EncodeTwist(array $l, array $a): string {{
        return pack("e6", $l[0], $l[1], $l[2], $a[0], $a[1], $a[2]);
    }}
    public static function ros1DecodeSetBoolReq(string $b): ?bool {{
        if (strlen($b) !== 1) return null;
        $v = ord($b[0]);
        if ($v > 1) return null;
        return $v !== 0;
    }}
    public static function ros1DecodeSetBoolResp(string $b): ?array {{
        if (strlen($b) < 5) return null;
        $ok = ord($b[0]);
        if ($ok > 1) return null;
        $n = unpack("V", substr($b, 1, 4))[1];
        if ($n !== strlen($b) - 5) return null;
        $s = substr($b, 5);
        return self::validUtf8($s, false) ? [$ok !== 0, $s] : null;
    }}
    public static function cdr1EncodeString(bool $be, string $s): string {{
        if (!self::validUtf8($s, true)) throw new \\InvalidArgumentException("invalid XCDRv1 UTF-8");
        return ($be ? "\\x00\\x00\\x00\\x00" : "\\x00\\x01\\x00\\x00") . pack($be ? "N" : "V", strlen($s) + 1) . $s . "\\x00";
    }}
    public static function cdr1DecodeString(string $b): ?string {{
        $len = strlen($b);
        if ($len < 9 || ord($b[0]) !== 0 || ord($b[1]) > 1 || ord($b[2]) !== 0 || ord($b[3]) > 3) return null;
        $be = (ord($b[1]) === 0);
        $n = unpack($be ? "N" : "V", substr($b, 4, 4))[1];
        $end = 8 + $n;
        if ($n === 0 || $end > $len || ord($b[$end - 1]) !== 0 || !self::cdrCheckTail(ord($b[3]), $end, $len)) return null;
        $s = substr($b, 8, $n - 1);
        return self::validUtf8($s, true) ? $s : null;
    }}
    public static function cdr1EncodeTwist(bool $be, array $l, array $a): string {{
        $f = $be ? "E6" : "e6";
        return ($be ? "\\x00\\x00\\x00\\x00" : "\\x00\\x01\\x00\\x00") . pack($f, $l[0], $l[1], $l[2], $a[0], $a[1], $a[2]);
    }}
    public static function cdr1DecodeTwist(string $b): ?array {{
        if (strlen($b) !== 52 || ord($b[0]) !== 0 || ord($b[1]) > 1 || ord($b[2]) !== 0 || ord($b[3]) !== 0) return null;
        $be = (ord($b[1]) === 0);
        $v = array_values(unpack($be ? "E6" : "e6", substr($b, 4, 48)));
        return [[$v[0], $v[1], $v[2]], [$v[3], $v[4], $v[5]]];
    }}
    public static function cdr1EncodeAddTwoIntsReq(bool $be, int $a, int $b): string {{
        $packI64 = function(int $v) use ($be): string {{
            if (PHP_INT_SIZE >= 8) return pack($be ? "J" : "P", $v);
            $hi = ($v < 0) ? 0xffffffff : 0; $bytes = pack("VV", $v & 0xffffffff, $hi);
            return $be ? strrev($bytes) : $bytes;
        }};
        return ($be ? "\\x00\\x00\\x00\\x00" : "\\x00\\x01\\x00\\x00") . $packI64($a) . $packI64($b);
    }}
    public static function cdr1DecodeAddTwoIntsReq(string $b): ?array {{
        if (strlen($b) !== 20 || ord($b[0]) !== 0 || ord($b[1]) > 1 || ord($b[2]) !== 0 || ord($b[3]) !== 0) return null;
        $be = (ord($b[1]) === 0);
        $fmt = $be ? "J" : "P";
        $u1 = unpack($fmt, substr($b, 4, 8))[1];
        $u2 = unpack($fmt, substr($b, 12, 8))[1];
        return [$u1, $u2];
    }}
    public static function cdr1DecodeSetBoolReq(string $b): ?bool {{
        $len = strlen($b);
        if ($len < 5 || ord($b[0]) !== 0 || ord($b[1]) > 1 || ord($b[2]) !== 0) return null;
        $tail = ord($b[3]);
        $okLen = ($len === 5 && $tail === 0) || ($len === 8 && ($tail === 0 || $tail === 3) && ord($b[5]) === 0 && ord($b[6]) === 0 && ord($b[7]) === 0);
        $v = ord($b[4]);
        if (!$okLen || $v > 1) return null;
        return $v !== 0;
    }}
    public static function cdr1DecodeSetBoolResp(string $b): ?array {{
        $len = strlen($b);
        if ($len < 13 || ord($b[0]) !== 0 || ord($b[1]) > 1 || ord($b[2]) !== 0 || ord($b[3]) > 3 || ord($b[4]) > 1 || ord($b[5]) !== 0 || ord($b[6]) !== 0 || ord($b[7]) !== 0) return null;
        $be = (ord($b[1]) === 0);
        $n = unpack($be ? "N" : "V", substr($b, 8, 4))[1];
        $end = 12 + $n;
        if ($n === 0 || $end > $len || ord($b[$end - 1]) !== 0 || !self::cdrCheckTail(ord($b[3]), $end, $len)) return null;
        $s = substr($b, 12, $n - 1);
        return self::validUtf8($s, true) ? [ord($b[4]) !== 0, $s] : null;
    }}
}}
"""


def _emit_r(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_r = ", ".join(f'`{d}` = c(' + ", ".join(f'"{op}"' for op in summary["domain_ops"][d]) + ")" for d in summary["domains"])
    sch_cnt_r = ", ".join(f'`{s["name"]}` = {s["field_count"]}L' for s in summary["schema_details"])
    r_dom_lists = "\n".join(
        f"uwrosv2_domain_{d} <- list(" + ", ".join(
            f'`{r["member"]}` = function(cap = 0, req = raw(0)) uwrosv2_call_record("{r["name"]}", cap, req)'
            for r in summary["ops_by_domain"][d]
        ) + ")"
        for d in summary["domains"]
    )
    r_facs = "\n".join(
        f"uwrosv2_new_{cls.lower()} <- function(cap = 0, handle = 0) list(domain = \"{dom}\", cap = cap, handle = handle, "
        + ", ".join(f'`{m}` = function(req = raw(0)) uwrosv2_call_record("{op}", cap, req)' for m, op in summary["facade_methods"].get(cls, ())) + ")"
        for cls, dom, _doc in summary["facades"]
    )
    return existing.rstrip() + f"""

UWROSV2_DOMAIN_COUNT <- {summary['domain_count']}L
UWROSV2_OPERATION_COUNT <- {summary['operation_count']}L
UWROSV2_STATUS_COUNT <- {summary['status_count']}L
UWROSV2_SCHEMA_COUNT <- {summary['schema_count']}L
uwrosv2_domains_csv <- ",{dom_str},"
uwrosv2_ops_csv <- ",{op_str},"
uwrosv2_schemas_csv <- ",{sch_str},"
uwrosv2_domain_ops_map <- list({dom_ops_r})
uwrosv2_schema_field_counts <- list({sch_cnt_r})
{indexed_script("r", summary)}
uwrosv2_carrier <- NULL
uwrosv2_set_carrier <- function(fn) uwrosv2_carrier <<- fn
uwrosv2_call_record <- function(op, cap = 0, req = raw(0)) if (!is.null(uwrosv2_carrier)) uwrosv2_carrier(op, cap, req) else list(status = 95L, data = raw(0))
uwrosv2_domain_op_count <- function(d) {{ x <- uwrosv2_domain_ops_map[[d]]; if (is.null(x)) 0L else length(x) }}
uwrosv2_domain_operations <- function(d) uwrosv2_domain_ops_map[[d]]
uwrosv2_schema_field_count <- function(s) {{ x <- uwrosv2_schema_field_counts[[s]]; if (is.null(x)) 0L else x }}
{r_dom_lists}
{r_facs}
uwrosv2_has_domain <- function(n) is.character(n) && length(n) == 1L && !is.na(n) && nzchar(n) && !grepl(",", n, fixed=TRUE) && grepl(paste0(",", n, ","), uwrosv2_domains_csv, fixed=TRUE)
uwrosv2_has_operation <- function(n) is.character(n) && length(n) == 1L && !is.na(n) && nzchar(n) && !grepl(",", n, fixed=TRUE) && grepl(paste0(",", n, ","), uwrosv2_ops_csv, fixed=TRUE)
uwrosv2_has_schema <- function(n) is.character(n) && length(n) == 1L && !is.na(n) && nzchar(n) && !grepl(",", n, fixed=TRUE) && grepl(paste0(",", n, ","), uwrosv2_schemas_csv, fixed=TRUE)
uwrosv2_tf2_compose <- function(ap, aq, bp, bq) {{
  px <- bp[1]; py <- bp[2]; pz <- bp[3]
  ax <- aq[1]; ay <- aq[2]; az <- aq[3]; aw <- aq[4]
  bx <- bq[1]; by <- bq[2]; bz <- bq[3]; bw <- bq[4]
  cx <- ay*pz - az*py + aw*px; cy <- az*px - ax*pz + aw*py; cz <- ax*py - ay*px + aw*pz
  list(
    pos = c(ap[1]+px+2.0*(ay*cz-az*cy), ap[2]+py+2.0*(az*cx-ax*cz), ap[3]+pz+2.0*(ax*cy-ay*cx)),
    quat = c(aw*bx+ax*bw+ay*bz-az*by, aw*by-ax*bz+ay*bw+az*bx, aw*bz+ax*by-ay*bx+az*bw, aw*bw-ax*bx-ay*by-az*bz)
  )
}}
uwrosv2_valid_utf8_raw <- function(b, forbid_nul = FALSE) {{
  if (!is.raw(b)) return(FALSE)
  n <- length(b)
  if (n == 0L) return(TRUE)
  bi <- as.integer(b)
  i <- 1L
  while (i <= n) {{
    b0 <- bi[i]
    if (b0 < 128L) {{
      if (forbid_nul && b0 == 0L) return(FALSE)
      i <- i + 1L
    }} else if (b0 >= 194L && b0 <= 223L) {{
      if (i + 1L > n || bitwAnd(bi[i + 1L], 192L) != 128L) return(FALSE)
      i <- i + 2L
    }} else if (b0 >= 224L && b0 <= 239L) {{
      if (i + 2L > n) return(FALSE)
      b1 <- bi[i + 1L]; b2 <- bi[i + 2L]
      if (bitwAnd(b1, 192L) != 128L || bitwAnd(b2, 192L) != 128L) return(FALSE)
      if ((b0 == 224L && b1 < 160L) || (b0 == 237L && b1 > 159L)) return(FALSE)
      i <- i + 3L
    }} else if (b0 >= 240L && b0 <= 244L) {{
      if (i + 3L > n) return(FALSE)
      b1 <- bi[i + 1L]; b2 <- bi[i + 2L]; b3 <- bi[i + 3L]
      if (bitwAnd(b1, 192L) != 128L || bitwAnd(b2, 192L) != 128L || bitwAnd(b3, 192L) != 128L) return(FALSE)
      if ((b0 == 240L && b1 < 144L) || (b0 == 244L && b1 > 143L)) return(FALSE)
      i <- i + 4L
    }} else {{
      return(FALSE)
    }}
  }}
  TRUE
}}
uwrosv2_to_utf8_raw <- function(s, forbid_nul = FALSE) {{
  if (is.raw(s)) {{
    if (!uwrosv2_valid_utf8_raw(s, forbid_nul)) stop("invalid UTF-8")
    return(s)
  }}
  if (!is.character(s) || length(s) != 1L || is.na(s)) stop("invalid UTF-8")
  b <- tryCatch(charToRaw(enc2utf8(s)), error = function(e) NULL)
  if (is.null(b) || !uwrosv2_valid_utf8_raw(b, forbid_nul)) stop("invalid UTF-8")
  b
}}
uwrosv2_read_u32 <- function(bi, off, be = FALSE) {{
  if (be) as.numeric(bi[off]) * 16777216.0 + as.numeric(bi[off + 1L]) * 65536.0 + as.numeric(bi[off + 2L]) * 256.0 + as.numeric(bi[off + 3L])
  else as.numeric(bi[off]) + as.numeric(bi[off + 1L]) * 256.0 + as.numeric(bi[off + 2L]) * 65536.0 + as.numeric(bi[off + 3L]) * 16777216.0
}}
uwrosv2_cdr_check_tail <- function(tail, ending, total) {{
  left <- total - ending
  exp_tail <- bitwAnd(4L - bitwAnd(as.integer(ending) - 4L, 3L), 3L)
  left >= 0 && left <= 3 && tail == left && (tail == 0L || tail == exp_tail)
}}
uwrosv2_ros1_encode_string <- function(s) {{
  b <- uwrosv2_to_utf8_raw(s, FALSE)
  c(writeBin(as.integer(length(b)), raw(), size=4L, endian="little"), b)
}}
uwrosv2_ros1_decode_string_raw <- function(b) {{
  if (!is.raw(b) || length(b) < 4L) return(NULL)
  bi <- as.integer(b[1:4])
  n <- uwrosv2_read_u32(bi, 1L, FALSE)
  if (n != length(b) - 4L) return(NULL)
  p <- if (n > 0) b[5:(4L + as.integer(n))] else raw(0)
  if (!uwrosv2_valid_utf8_raw(p, FALSE)) return(NULL)
  p
}}
uwrosv2_ros1_decode_string <- function(b) {{
  p <- uwrosv2_ros1_decode_string_raw(b)
  if (is.null(p)) return(NULL)
  if (any(p == as.raw(0L))) return(p)
  s <- rawToChar(p); Encoding(s) <- "UTF-8"; s
}}
uwrosv2_ros1_decode_set_bool_req <- function(b) {{
  if (!is.raw(b) || length(b) != 1L) return(NULL)
  v <- as.integer(b[1])
  if (v > 1L) return(NULL)
  v != 0L
}}
uwrosv2_ros1_decode_set_bool_resp <- function(b) {{
  if (!is.raw(b) || length(b) < 5L) return(NULL)
  bi <- as.integer(b[1:5])
  if (bi[1] > 1L) return(NULL)
  n <- uwrosv2_read_u32(bi, 2L, FALSE)
  if (n != length(b) - 5L) return(NULL)
  p <- if (n > 0) b[6:(5L + as.integer(n))] else raw(0)
  if (!uwrosv2_valid_utf8_raw(p, FALSE)) return(NULL)
  msg <- if (any(p == as.raw(0L))) p else {{ s <- rawToChar(p); Encoding(s) <- "UTF-8"; s }}
  list(success = (bi[1] != 0L), message = msg, message_raw = p)
}}
uwrosv2_ros1_encode_twist <- function(lin, ang) {{
  writeBin(as.double(c(lin, ang)), raw(), size=8L, endian="little")
}}
uwrosv2_cdr1_encode_string <- function(be, s) {{
  hdr <- as.raw(c(0L, if (be) 0L else 1L, 0L, 0L))
  e <- if (be) "big" else "little"
  b <- uwrosv2_to_utf8_raw(s, TRUE)
  c(hdr, writeBin(as.integer(length(b) + 1L), raw(), size=4L, endian=e), b, as.raw(0L))
}}
uwrosv2_cdr1_decode_string <- function(b) {{
  if (!is.raw(b) || length(b) < 9L) return(NULL)
  bi <- as.integer(b[1:8])
  if (bi[1] != 0L || bi[2] > 1L || bi[3] != 0L || bi[4] > 3L) return(NULL)
  be <- (bi[2] == 0L)
  n <- uwrosv2_read_u32(bi, 5L, be)
  ending <- 8.0 + n
  if (n <= 0 || ending > length(b) || b[as.integer(ending)] != as.raw(0L) || !uwrosv2_cdr_check_tail(bi[4], ending, length(b))) return(NULL)
  sl <- as.integer(n - 1)
  p <- if (sl > 0L) b[9:(8L + sl)] else raw(0)
  if (!uwrosv2_valid_utf8_raw(p, TRUE)) return(NULL)
  s <- rawToChar(p); Encoding(s) <- "UTF-8"; s
}}
uwrosv2_cdr1_encode_twist <- function(be, lin, ang) {{
  hdr <- as.raw(c(0L, if (be) 0L else 1L, 0L, 0L))
  c(hdr, writeBin(as.double(c(lin, ang)), raw(), size=8L, endian=if (be) "big" else "little"))
}}
uwrosv2_cdr1_decode_twist <- function(b) {{
  if (!is.raw(b) || length(b) != 52L) return(NULL)
  bi <- as.integer(b[1:4])
  if (bi[1] != 0L || bi[2] > 1L || bi[3] != 0L || bi[4] != 0L) return(NULL)
  v <- readBin(b[5:52], "double", n=6L, size=8L, endian=if (bi[2] == 0L) "big" else "little")
  list(linear = v[1:3], angular = v[4:6])
}}
uwrosv2_cdr1_encode_add_two_ints_req <- function(be, a, b) {{
  hdr <- as.raw(c(0L, if (be) 0L else 1L, 0L, 0L))
  e <- if (be) "big" else "little"
  i64bytes <- function(v) {{
    v <- as.numeric(v)
    hi <- floor(v / 4294967296.0) %% 4294967296.0
    lo <- v %% 4294967296.0
    lo_u <- as.raw(c(lo %% 256, floor(lo / 256) %% 256, floor(lo / 65536) %% 256, floor(lo / 16777216) %% 256))
    hi_u <- as.raw(c(hi %% 256, floor(hi / 256) %% 256, floor(hi / 65536) %% 256, floor(hi / 16777216) %% 256))
    raw8 <- c(lo_u, hi_u)
    if (be) rev(raw8) else raw8
  }}
  c(hdr, i64bytes(a), i64bytes(b))
}}
uwrosv2_cdr1_decode_add_two_ints_req <- function(b) {{
  if (!is.raw(b) || length(b) != 20L) return(NULL)
  bi <- as.integer(b)
  if (bi[1] != 0L || bi[2] > 1L || bi[3] != 0L || bi[4] != 0L) return(NULL)
  be <- (bi[2] == 0L)
  dec_i64 <- function(off) {{
    lo <- uwrosv2_read_u32(bi, if (be) off + 4L else off, be)
    hi <- uwrosv2_read_u32(bi, if (be) off else off + 4L, be)
    if (hi >= 2147483648.0) hi <- hi - 4294967296.0
    hi * 4294967296.0 + lo
  }}
  c(dec_i64(5L), dec_i64(13L))
}}
uwrosv2_cdr1_decode_set_bool_req <- function(b) {{
  if (!is.raw(b)) return(NULL)
  len <- length(b)
  if (len != 5L && len != 8L) return(NULL)
  bi <- as.integer(b)
  if (bi[1] != 0L || bi[2] > 1L || bi[3] != 0L) return(NULL)
  tail <- bi[4]
  ok_len <- (len == 5L && tail == 0L) || (len == 8L && (tail == 0L || tail == 3L) && bi[6] == 0L && bi[7] == 0L && bi[8] == 0L)
  if (!ok_len || bi[5] > 1L) return(NULL)
  bi[5] != 0L
}}
uwrosv2_cdr1_decode_set_bool_resp <- function(b) {{
  if (!is.raw(b) || length(b) < 13L) return(NULL)
  bi <- as.integer(b[1:12])
  if (bi[1] != 0L || bi[2] > 1L || bi[3] != 0L || bi[4] > 3L || bi[5] > 1L || bi[6] != 0L || bi[7] != 0L || bi[8] != 0L) return(NULL)
  be <- (bi[2] == 0L)
  n <- uwrosv2_read_u32(bi, 9L, be)
  ending <- 12.0 + n
  if (n <= 0 || ending > length(b) || b[as.integer(ending)] != as.raw(0L) || !uwrosv2_cdr_check_tail(bi[4], ending, length(b))) return(NULL)
  sl <- as.integer(n - 1)
  p <- if (sl > 0L) b[13:(12L + sl)] else raw(0)
  if (!uwrosv2_valid_utf8_raw(p, TRUE)) return(NULL)
  s <- rawToChar(p); Encoding(s) <- "UTF-8"
  list(success = (bi[5] != 0L), message = s)
}}
"""


def _emit_ruby(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_rb = ", ".join(f'"{d}" => [' + ", ".join(f'"{op}"' for op in summary["domain_ops"][d]) + "]" for d in summary["domains"])
    sch_cnt_rb = ", ".join(f'"{s["name"]}" => {s["field_count"]}' for s in summary["schema_details"])
    rb_doms = []
    for dom in summary["domains"]:
        mname = _sc_camel(dom) + "Domain"
        fns = [f"    def self.{r['member']}(cap = 0, req = ''); UwRosV2.call_record('{r['name']}', cap, req); end" for r in summary["ops_by_domain"][dom]]
        rb_doms.append(f"  module {mname}\n" + "\n".join(fns) + "\n  end")
    rb_facs = []
    for cls, dom, _doc in summary["facades"]:
        fns = [f"    def {m}(req = ''); UwRosV2.call_record('{op}', @cap, req); end" for m, op in summary["facade_methods"].get(cls, ())]
        rb_facs.append(
            f"  class {cls}\n    attr_accessor :cap, :handle, :seq\n    DOMAIN = '{dom}'\n"
            "    def initialize(cap = 0, handle = 0); @cap = cap; @handle = handle; @seq = 0; end\n"
            "    def next_seq; @seq += 1; end\n" + "\n".join(fns) + "\n  end"
        )
    idx = existing.rfind("end")
    head = existing[:idx].rstrip()
    return head + f"""
  DOMAIN_COUNT = {summary['domain_count']}
  OPERATION_COUNT = {summary['operation_count']}
  STATUS_COUNT = {summary['status_count']}
  SCHEMA_COUNT = {summary['schema_count']}
  DOMAINS_SET = {{ {", ".join(f'"{d}" => true' for d in summary["domains"])} }}.freeze
  OPS_SET = {{ {", ".join(f'"{o}" => true' for o in summary["operations"])} }}.freeze
  SCHEMAS_SET = {{ {", ".join(f'"{s}" => true' for s in summary["schemas"])} }}.freeze
  DOMAIN_OPS = {{ {dom_ops_rb} }}.freeze
  SCHEMA_FIELD_COUNTS = {{ {sch_cnt_rb} }}.freeze
{indexed_script("ruby", summary)}
  def self.set_carrier(&blk); @carrier = blk; end
  def self.call_record(op, cap = 0, req = ''); @carrier ? @carrier.call(op, cap, req) : [95, '']; end
  def self.domain_op_count(d); (DOMAIN_OPS[d] || []).length; end
  def self.domain_operations(d); DOMAIN_OPS[d] || []; end
  def self.schema_field_count(s); SCHEMA_FIELD_COUNTS[s] || 0; end
{chr(10).join(rb_doms)}
{chr(10).join(rb_facs)}
  def self.has_domain?(n); DOMAINS_SET.key?(n); end
  def self.has_operation?(n); OPS_SET.key?(n); end
  def self.has_schema?(n); SCHEMAS_SET.key?(n); end
  def self.u32_le(v); [v].pack("V").bytes; end
  def self.i64_le(v); [v].pack("q<").bytes; end
  def self.f64_le(x); [x.to_f].pack("E").bytes; end
  def self.tf2_compose(ap, aq, bp, bq)
    px, py, pz = bp[0], bp[1], bp[2]; ax, ay, az, aw = aq[0], aq[1], aq[2], aq[3]; bx, by, bz, bw = bq[0], bq[1], bq[2], bq[3]
    cx = ay*pz - az*py + aw*px; cy = az*px - ax*pz + aw*py; cz = ax*py - ay*px + aw*pz
    [[ap[0]+px+2.0*(ay*cz-az*cy), ap[1]+py+2.0*(az*cx-ax*cz), ap[2]+pz+2.0*(ax*cy-ay*cx)],
     [aw*bx+ax*bw+ay*bz-az*by, aw*by-ax*bz+ay*bw+az*bx, aw*bz+ax*by-ay*bx+az*bw, aw*bw-ax*bx-ay*by-az*bz]]
  end
  def self._utf8_bytes(s, forbid_nul)
    raise ArgumentError, "expected String" unless s.is_a?(String)
    u = if s.encoding == Encoding::UTF_8
          s
        elsif s.encoding == Encoding::ASCII_8BIT
          s.b.force_encoding(Encoding::UTF_8)
        else
          s.encode(Encoding::UTF_8)
        end
    raise ArgumentError, "invalid UTF-8" unless u.valid_encoding?
    ub = u.b
    raise ArgumentError, "interior NUL forbidden in XCDRv1 string" if forbid_nul && ub.include?("\\x00")
    ub
  end
  def self._to_bytes(b)
    return b if b.is_a?(String)
    return nil unless b.is_a?(Array)
    b.each do |x|
      return nil unless x.is_a?(Integer) && x >= 0 && x <= 255
    end
    b.pack("C*")
  end
  def self._valid_utf8_bytes?(raw, forbid_nul)
    return false if forbid_nul && raw.include?("\\x00")
    raw.b.force_encoding(Encoding::UTF_8).valid_encoding?
  end
  def self._cdr_check_tail?(tail, ending, total)
    left = total - ending
    exp_tail = (4 - ((ending - 4) & 3)) & 3
    left <= 3 && tail == left && (tail == 0 || tail == exp_tail)
  end
  def self.ros1_encode_string(s)
    u = _utf8_bytes(s, false)
    [u.bytesize, u].pack("Va*").bytes
  end
  def self.ros1_decode_string(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize < 4
    n = b.unpack1("V")
    return nil if n != b.bytesize - 4
    s = b.byteslice(4, n)
    return nil unless _valid_utf8_bytes?(s, false)
    s.force_encoding(Encoding::UTF_8)
  end
  def self.ros1_encode_twist(l, a); (l + a).pack("E6").bytes; end
  def self.ros1_decode_set_bool_req(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize != 1
    v = b.getbyte(0)
    return nil if v > 1
    v != 0
  end
  def self.ros1_decode_set_bool_resp(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize < 5
    ok = b.getbyte(0)
    return nil if ok > 1
    n = b.byteslice(1, 4).unpack1("V")
    return nil if n != b.bytesize - 5
    s = b.byteslice(5, n)
    return nil unless _valid_utf8_bytes?(s, false)
    [ok != 0, s.force_encoding(Encoding::UTF_8)]
  end
  def self.cdr1_encode_string(be, s)
    u = _utf8_bytes(s, true)
    [0, be ? 0 : 1, 0, 0, u.bytesize + 1, u, 0].pack(be ? "C4Na*C" : "C4Va*C").bytes
  end
  def self.cdr1_decode_string(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize < 9
    h0, h1, h2, h3 = b.byteslice(0, 4).unpack("C4")
    return nil if h0 != 0 || h1 > 1 || h2 != 0 || h3 > 3
    be = (h1 == 0)
    n = b.byteslice(4, 4).unpack1(be ? "N" : "V")
    ending = 8 + n
    return nil if n == 0 || ending > b.bytesize || b.getbyte(ending - 1) != 0 || !_cdr_check_tail?(h3, ending, b.bytesize)
    s = b.byteslice(8, n - 1)
    return nil unless _valid_utf8_bytes?(s, true)
    s.force_encoding(Encoding::UTF_8)
  end
  def self.cdr1_encode_twist(be, l, a)
    [0, be ? 0 : 1, 0, 0, l[0].to_f, l[1].to_f, l[2].to_f, a[0].to_f, a[1].to_f, a[2].to_f].pack(be ? "C4G6" : "C4E6").bytes
  end
  def self.cdr1_decode_twist(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize != 52
    h0, h1, h2, h3 = b.byteslice(0, 4).unpack("C4")
    return nil if h0 != 0 || h1 > 1 || h2 != 0 || h3 != 0
    v = b.byteslice(4, 48).unpack(h1 == 0 ? "G6" : "E6")
    [v[0, 3], v[3, 3]]
  end
  def self.cdr1_encode_add_two_ints_req(be, a, b)
    [0, be ? 0 : 1, 0, 0, a, b].pack(be ? "C4q>2" : "C4q<2").bytes
  end
  def self.cdr1_decode_add_two_ints_req(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize != 20
    h0, h1, h2, h3 = b.byteslice(0, 4).unpack("C4")
    return nil if h0 != 0 || h1 > 1 || h2 != 0 || h3 != 0
    b.byteslice(4, 16).unpack(h1 == 0 ? "q>2" : "q<2")
  end
  def self.cdr1_decode_set_bool_req(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize < 5
    h0, h1, h2, h3 = b.byteslice(0, 4).unpack("C4")
    return nil if h0 != 0 || h1 > 1 || h2 != 0
    len = b.bytesize
    ok_len = (len == 5 && h3 == 0) || (len == 8 && (h3 == 0 || h3 == 3) && b.getbyte(5) == 0 && b.getbyte(6) == 0 && b.getbyte(7) == 0)
    v = b.getbyte(4)
    return nil if !ok_len || v > 1
    v != 0
  end
  def self.cdr1_decode_set_bool_resp(raw_in)
    b = _to_bytes(raw_in)
    return nil if b.nil? || b.bytesize < 13
    h0, h1, h2, h3, ok, p1, p2, p3 = b.byteslice(0, 8).unpack("C8")
    return nil if h0 != 0 || h1 > 1 || h2 != 0 || h3 > 3 || ok > 1 || p1 != 0 || p2 != 0 || p3 != 0
    be = (h1 == 0)
    n = b.byteslice(8, 4).unpack1(be ? "N" : "V")
    ending = 12 + n
    return nil if n == 0 || ending > b.bytesize || b.getbyte(ending - 1) != 0 || !_cdr_check_tail?(h3, ending, b.bytesize)
    s = b.byteslice(12, n - 1)
    return nil unless _valid_utf8_bytes?(s, true)
    [ok != 0, s.force_encoding(Encoding::UTF_8)]
  end
end
"""


def _emit_tcl(summary: dict, existing: str) -> str:
    dom_str = ",".join(summary["domains"])
    op_str = ",".join(summary["operations"])
    sch_str = ",".join(summary["schemas"])
    dom_ops_tcl = "\n".join(
        f'    set domain_ops({d}) [list {" ".join(summary["domain_ops"][d])}]' for d in summary["domains"]
    )
    sch_cnt_tcl = " ".join(f'{s["name"]} {s["field_count"]}' for s in summary["schema_details"])
    tcl_doms = []
    for dom in summary["domains"]:
        procs = [
            f'        proc {r["member"]} {{cap {{req ""}}}} {{ return [::uwrosv2::call_record "{r["name"]}" $cap $req] }}'
            for r in summary["ops_by_domain"][dom]
        ]
        tcl_doms.append(f"    namespace eval {dom} {{\n" + "\n".join(procs) + "\n    }")
    tcl_facs = []
    for cls, _dom, _doc in summary["facades"]:
        fl = cls.lower()
        for m, op in summary["facade_methods"].get(cls, ()):
            tcl_facs.append(f'    proc {fl}_{m} {{cap {{req ""}}}} {{ return [call_record "{op}" $cap $req] }}')
    idx = existing.rfind("}")
    head = existing[:idx].rstrip()
    return head + f"""
    variable domain_count {summary['domain_count']}
    variable operation_count {summary['operation_count']}
    variable status_count {summary['status_count']}
    variable schema_count {summary['schema_count']}
    variable domains_csv ",{dom_str},"
    variable ops_csv ",{op_str},"
    variable schemas_csv ",{sch_str},"
{indexed_script("tcl", summary)}
    variable carrier ""
    array set domain_ops {{}}
{dom_ops_tcl}
    array set schema_field_counts [list {sch_cnt_tcl}]
    proc set_carrier {{fn}} {{ variable carrier; set carrier $fn }}
    proc call_record {{op cap {{req ""}}}} {{ variable carrier; if {{$carrier ne ""}} {{ return [uplevel #0 [list {{*}}$carrier $op $cap $req]] }}; return [list 95 ""] }}
    proc domain_op_count {{d}} {{ variable domain_ops; if {{[info exists domain_ops($d)]}} {{ return [llength $domain_ops($d)] }}; return 0 }}
    proc domain_operations {{d}} {{ variable domain_ops; if {{[info exists domain_ops($d)]}} {{ return $domain_ops($d) }}; return {{}} }}
    proc schema_field_count {{s}} {{ variable schema_field_counts; if {{[info exists schema_field_counts($s)]}} {{ return $schema_field_counts($s) }}; return 0 }}
{chr(10).join(tcl_doms)}
{chr(10).join(tcl_facs)}
    proc has_domain {{n}} {{ variable domains_csv; expr {{$n ne "" && [string first "," $n] < 0 && [string first ",$n," $domains_csv] >= 0}} }}
    proc has_operation {{n}} {{ variable ops_csv; expr {{$n ne "" && [string first "," $n] < 0 && [string first ",$n," $ops_csv] >= 0}} }}
    proc has_schema {{n}} {{ variable schemas_csv; expr {{$n ne "" && [string first "," $n] < 0 && [string first ",$n," $schemas_csv] >= 0}} }}
    proc tf2_compose {{ap aq bp bq}} {{
        lassign $ap axp ayp azp; lassign $bp px py pz
        lassign $aq ax ay az aw; lassign $bq bx by bz bw
        set cx [expr {{$ay*$pz - $az*$py + $aw*$px}}]
        set cy [expr {{$az*$px - $ax*$pz + $aw*$py}}]
        set cz [expr {{$ax*$py - $ay*$px + $aw*$pz}}]
        list [list [expr {{$axp+$px+2.0*($ay*$cz-$az*$cy)}}] [expr {{$ayp+$py+2.0*($az*$cx-$ax*$cz)}}] [expr {{$azp+$pz+2.0*($ax*$cy-$ay*$cx)}}]] \\
             [list [expr {{$aw*$bx+$ax*$bw+$ay*$bz-$az*$by}}] [expr {{$aw*$by-$ax*$bz+$ay*$bw+$az*$bx}}] [expr {{$aw*$bz+$ax*$by-$ay*$bx+$az*$bw}}] [expr {{$aw*$bw-$ax*$bx-$ay*$by-$az*$bz}}]]
    }}
    proc valid_utf8_bytes {{raw forbid_nul}} {{
        if {{$raw eq ""}} {{ return 1 }}
        set xs {{}}
        binary scan $raw cu* xs
        set n [llength $xs]
        if {{$n != [string length $raw]}} {{ return 0 }}
        set i 0
        while {{$i < $n}} {{
            set b0 [lindex $xs $i]
            if {{$b0 < 0x80}} {{
                if {{$forbid_nul && $b0 == 0}} {{ return 0 }}
                incr i
            }} elseif {{$b0 >= 0xc2 && $b0 <= 0xdf}} {{
                if {{$i + 2 > $n}} {{ return 0 }}
                if {{([lindex $xs [expr {{$i + 1}}]] & 0xc0) != 0x80}} {{ return 0 }}
                incr i 2
            }} elseif {{$b0 >= 0xe0 && $b0 <= 0xef}} {{
                if {{$i + 3 > $n}} {{ return 0 }}
                set b1 [lindex $xs [expr {{$i + 1}}]]
                set b2 [lindex $xs [expr {{$i + 2}}]]
                if {{($b1 & 0xc0) != 0x80 || ($b2 & 0xc0) != 0x80}} {{ return 0 }}
                if {{($b0 == 0xe0 && $b1 < 0xa0) || ($b0 == 0xed && $b1 > 0x9f)}} {{ return 0 }}
                incr i 3
            }} elseif {{$b0 >= 0xf0 && $b0 <= 0xf4}} {{
                if {{$i + 4 > $n}} {{ return 0 }}
                set b1 [lindex $xs [expr {{$i + 1}}]]
                set b2 [lindex $xs [expr {{$i + 2}}]]
                set b3 [lindex $xs [expr {{$i + 3}}]]
                if {{($b1 & 0xc0) != 0x80 || ($b2 & 0xc0) != 0x80 || ($b3 & 0xc0) != 0x80}} {{ return 0 }}
                if {{($b0 == 0xf0 && $b1 < 0x90) || ($b0 == 0xf4 && $b1 > 0x8f)}} {{ return 0 }}
                incr i 4
            }} else {{
                return 0
            }}
        }}
        return 1
    }}
    proc _cdr_check_tail {{tail ending total}} {{
        set left [expr {{$total - $ending}}]
        set exp_tail [expr {{(4 - (($ending - 4) & 3)) & 3}}]
        expr {{$left <= 3 && $tail == $left && ($tail == 0 || $tail == $exp_tail)}}
    }}
    proc ros1_encode_string_bytes {{raw}} {{
        if {{![valid_utf8_bytes $raw 0]}} {{ error "invalid UTF-8" }}
        return [binary format i1a* [string length $raw] $raw]
    }}
    proc ros1_encode_string {{s}} {{
        set raw [encoding convertto utf-8 $s]
        if {{![valid_utf8_bytes $raw 0]}} {{ error "invalid UTF-8" }}
        return [binary format i1a* [string length $raw] $raw]
    }}
    proc ros1_decode_string_bytes {{b}} {{
        set blen [string length $b]
        if {{$blen < 4}} {{ return [list 0] }}
        binary scan [string range $b 0 3] iu1 n
        if {{$n != $blen - 4}} {{ return [list 0] }}
        set raw [string range $b 4 end]
        if {{![valid_utf8_bytes $raw 0]}} {{ return [list 0] }}
        return [list 1 $raw]
    }}
    proc ros1_decode_string {{b}} {{
        set r [ros1_decode_string_bytes $b]
        if {{![lindex $r 0]}} {{ return [list 0] }}
        return [list 1 [encoding convertfrom utf-8 [lindex $r 1]]]
    }}
    proc ros1_encode_twist {{l a}} {{ return [binary format q6 [list {{*}}$l {{*}}$a]] }}
    proc ros1_decode_set_bool_req {{b}} {{
        if {{[string length $b] != 1}} {{ return [list 0] }}
        binary scan $b cu1 v
        if {{$v > 1}} {{ return [list 0] }}
        return [list 1 [expr {{$v != 0}}]]
    }}
    proc ros1_decode_set_bool_resp {{b}} {{
        set blen [string length $b]
        if {{$blen < 5}} {{ return [list 0] }}
        binary scan [string range $b 0 4] cu1iu1 ok n
        if {{$ok > 1 || $n != $blen - 5}} {{ return [list 0] }}
        set raw [string range $b 5 end]
        if {{![valid_utf8_bytes $raw 0]}} {{ return [list 0] }}
        return [list 1 [expr {{$ok != 0}}] $raw]
    }}
    proc cdr1_encode_string_bytes {{be raw}} {{
        if {{![valid_utf8_bytes $raw 1]}} {{ error "invalid XCDRv1 UTF-8" }}
        set fmt [expr {{$be ? "c4I1a*c1" : "c4i1a*c1"}}]
        return [binary format $fmt [list 0 [expr {{$be ? 0 : 1}}] 0 0] [expr {{[string length $raw] + 1}}] $raw 0]
    }}
    proc cdr1_encode_string {{be s}} {{
        set raw [encoding convertto utf-8 $s]
        if {{![valid_utf8_bytes $raw 1]}} {{ error "invalid XCDRv1 UTF-8" }}
        set fmt [expr {{$be ? "c4I1a*c1" : "c4i1a*c1"}}]
        return [binary format $fmt [list 0 [expr {{$be ? 0 : 1}}] 0 0] [expr {{[string length $raw] + 1}}] $raw 0]
    }}
    proc cdr1_decode_string_bytes {{b}} {{
        set blen [string length $b]
        if {{$blen < 9}} {{ return [list 0] }}
        binary scan [string range $b 0 3] cu4 hdr
        lassign $hdr h0 h1 h2 h3
        if {{$h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 > 3}} {{ return [list 0] }}
        set be [expr {{$h1 == 0}}]
        binary scan [string range $b 4 7] [expr {{$be ? "Iu1" : "iu1"}}] n
        set ending [expr {{8 + $n}}]
        if {{$n == 0 || $ending > $blen}} {{ return [list 0] }}
        binary scan [string index $b [expr {{$ending - 1}}]] cu1 term
        if {{$term != 0 || ![_cdr_check_tail $h3 $ending $blen]}} {{ return [list 0] }}
        set raw [string range $b 8 [expr {{$ending - 2}}]]
        if {{![valid_utf8_bytes $raw 1]}} {{ return [list 0] }}
        return [list 1 $raw]
    }}
    proc cdr1_decode_string {{b}} {{
        set r [cdr1_decode_string_bytes $b]
        if {{![lindex $r 0]}} {{ return [list 0] }}
        return [list 1 [encoding convertfrom utf-8 [lindex $r 1]]]
    }}
    proc cdr1_encode_twist {{be l a}} {{
        set hdr [binary format c4 [list 0 [expr {{$be ? 0 : 1}}] 0 0]]
        set fmt [expr {{$be ? "Q6" : "q6"}}]
        return "$hdr[binary format $fmt [list {{*}}$l {{*}}$a]]"
    }}
    proc cdr1_decode_twist {{b}} {{
        if {{[string length $b] != 52}} {{ return [list 0] }}
        binary scan [string range $b 0 3] cu4 hdr
        lassign $hdr h0 h1 h2 h3
        if {{$h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 != 0}} {{ return [list 0] }}
        binary scan [string range $b 4 51] [expr {{$h1 == 0 ? "Q6" : "q6"}}] vs
        return [list 1 [lrange $vs 0 2] [lrange $vs 3 5]]
    }}
    proc cdr1_encode_add_two_ints_req {{be a b}} {{
        set hdr [binary format c4 [list 0 [expr {{$be ? 0 : 1}}] 0 0]]
        set fmt [expr {{$be ? "W2" : "w2"}}]
        return "$hdr[binary format $fmt [list $a $b]]"
    }}
    proc cdr1_decode_add_two_ints_req {{b}} {{
        if {{[string length $b] != 20}} {{ return [list 0] }}
        binary scan [string range $b 0 3] cu4 hdr
        lassign $hdr h0 h1 h2 h3
        if {{$h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 != 0}} {{ return [list 0] }}
        binary scan [string range $b 4 19] [expr {{$h1 == 0 ? "W2" : "w2"}}] vs
        return [list 1 [lindex $vs 0] [lindex $vs 1]]
    }}
    proc cdr1_decode_set_bool_req {{b}} {{
        set blen [string length $b]
        if {{$blen != 5 && $blen != 8}} {{ return [list 0] }}
        binary scan $b cu* bs
        lassign $bs h0 h1 h2 h3 v
        if {{$h0 != 0 || $h1 > 1 || $h2 != 0 || $v > 1}} {{ return [list 0] }}
        set ok_len [expr {{($blen == 5 && $h3 == 0) || ($blen == 8 && ($h3 == 0 || $h3 == 3) && [lindex $bs 5] == 0 && [lindex $bs 6] == 0 && [lindex $bs 7] == 0)}}]
        if {{!$ok_len}} {{ return [list 0] }}
        return [list 1 [expr {{$v != 0}}]]
    }}
    proc cdr1_decode_set_bool_resp {{b}} {{
        set blen [string length $b]
        if {{$blen < 13}} {{ return [list 0] }}
        binary scan [string range $b 0 7] cu8 hdr
        lassign $hdr h0 h1 h2 h3 ok p1 p2 p3
        if {{$h0 != 0 || $h1 > 1 || $h2 != 0 || $h3 > 3 || $ok > 1 || $p1 != 0 || $p2 != 0 || $p3 != 0}} {{ return [list 0] }}
        set be [expr {{$h1 == 0}}]
        binary scan [string range $b 8 11] [expr {{$be ? "Iu1" : "iu1"}}] n
        set ending [expr {{12 + $n}}]
        if {{$n == 0 || $ending > $blen}} {{ return [list 0] }}
        binary scan [string index $b [expr {{$ending - 1}}]] cu1 term
        if {{$term != 0 || ![_cdr_check_tail $h3 $ending $blen]}} {{ return [list 0] }}
        set raw [string range $b 12 [expr {{$ending - 2}}]]
        if {{![valid_utf8_bytes $raw 1]}} {{ return [list 0] }}
        return [list 1 [expr {{$ok != 0}}] $raw]
    }}
}}
"""


def render_scripts(summary: dict, base_files: dict[Path, str]) -> dict[Path, str]:
    """Emit Python and all 7 interpreter universal ROS 1 / ROS 2 / TF2 high-level SDKs."""
    out = _emit_python(summary)
    out.update({
        BASE / "cl/uwrosv2.lisp": _emit_cl(summary, base_files[BASE / "cl/uwrosv2.lisp"]),
        BASE / "lua/uwrosv2.lua": _emit_lua(summary, base_files[BASE / "lua/uwrosv2.lua"]),
        BASE / "perl/UwRosV2.pm": _emit_perl(summary, base_files[BASE / "perl/UwRosV2.pm"]),
        BASE / "php/uwrosv2.php": _emit_php(summary, base_files[BASE / "php/uwrosv2.php"]),
        BASE / "r/uwrosv2.R": _emit_r(summary, base_files[BASE / "r/uwrosv2.R"]),
        BASE / "ruby/uwrosv2.rb": _emit_ruby(summary, base_files[BASE / "ruby/uwrosv2.rb"]),
        BASE / "tcl/uwrosv2.tcl": _emit_tcl(summary, base_files[BASE / "tcl/uwrosv2.tcl"]),
    })
    return out
