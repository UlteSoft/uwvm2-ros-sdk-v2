"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for wasi."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import wasi_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.wasi.v1"
DEFAULT_VERSION = 256
DEFAULT_PROFILE_ID = 127807053
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 18
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 18
SAMPLE_FRAME = bytes([4, 0, 1, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0])

class Profiles:
    PROFILE_WASIP1_0_1_0 = 127807053

class WireTypes:
    WIRE_TYPE_WASI_FDSTAT_T = 1

class OfficialConstants:
    CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN = 0
    CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE = 1
    CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE = 2
    CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY = 3
    CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE = 4
    CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM = 5
    CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM = 6
    CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK = 7
    CONST_WASI_FDSTAT_T_FDFLAG_APPEND = 1
    CONST_WASI_FDSTAT_T_FDFLAG_DSYNC = 2
    CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK = 4
    CONST_WASI_FDSTAT_T_FDFLAG_RSYNC = 8
    CONST_WASI_FDSTAT_T_FDFLAG_SYNC = 16

OFFICIAL_RECORDS = (
    "__wasi_fdstat_t", "__wasi_filestat_t", "__wasi_prestat_t", "__wasi_iovec_t",
    "__wasi_ciovec_t", "__wasi_subscription_t", "__wasi_event_t", "__wasi_subscription_clock_t",
    "__wasi_subscription_fd_readwrite_t", "__wasi_dirent_t", "__wasi_fdstat_set_flags_arg", "__wasi_path_open_arg",
    "__wasi_clockid_t", "__wasi_errno_t", "__wasi_rights_t", "__wasi_whence_t",
    "__wasi_prestat_dir_t", "__wasi_exitcode_t"
)
ROUTES = (
    "/wasi/read", "/wasi/publish", "/wasi/call"
)
FEEDBACK_ROUTES = (
    "/wasi/read",
)
COMMAND_ROUTES = (
    "/wasi/publish", "/wasi/call"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((0, 0, _obs._S_fs_filetype_LE, _obs._S_fs_filetype_BE, False), (2, 0, _obs._S_fs_flags_LE, _obs._S_fs_flags_BE, False), (4, 0, _obs._S_fs_rights_base_LE, _obs._S_fs_rights_base_BE, False), (5, 0, _obs._S_fs_rights_inheriting_LE, _obs._S_fs_rights_inheriting_BE, False),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<H')
_ENC_ST_2 = struct.Struct('<Q')
_ENC_ST_3 = struct.Struct('<Q')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, fs_filetype=4, fs_flags=1, fs_rights_base=66, fs_rights_inheriting=4294967297):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.fs_filetype = fs_filetype
        self.fs_flags = fs_flags
        self.fs_rights_base = fs_rights_base
        self.fs_rights_inheriting = fs_rights_inheriting

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 0, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.fs_filetype = vals[0]
        rec.fs_flags = vals[1]
        rec.fs_rights_base = vals[2]
        rec.fs_rights_inheriting = vals[3]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (0, False)
        _ENC_ST_0.pack_into(buf, pos, self.fs_filetype)
        pos, big = self._positions[1] if self._positions else (2, False)
        _ENC_ST_1.pack_into(buf, pos, self.fs_flags)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
        pos, big = self._positions[2] if self._positions else (8, False)
        _ENC_ST_2.pack_into(buf, pos, self.fs_rights_base)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[3] if self._positions else (16, False)
        _ENC_ST_3.pack_into(buf, pos, self.fs_rights_inheriting)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('wasi.wire.encode', 'wasi.wire.decode', 'wasi.feedback.submit', 'wasi.feedback.take', 'wasi.command.submit', 'wasi.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("wasi.version")
    def profile(self): return _raw("wasi.profile")

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("wasi.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("wasi.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("wasi.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("wasi.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("wasi.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("wasi.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 8
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    WASI_RIGHT_FD_READ = 2
    WASI_RIGHT_FD_SEEK = 4
    WASI_RIGHT_FD_WRITE = 64
    WASI_RIGHT_PATH_OPEN = 8192
    WASI_CLOCK_REALTIME = 0
    WASI_CLOCK_MONOTONIC = 1
    WASI_EVENT_CLOCK = 0
    WASI_ERRNO_SUCCESS = 0

class WasiRightsModeCmd:
    MAGIC = 1465000705
    WIRE_BYTES = 24
    def __init__(self, fd_num=3, filetype_code=3, fdflags_mask=4, rights_base_mask=8198, noinherit_env_bit=1):
        self.fd_num = fd_num
        self.filetype_code = filetype_code
        self.fdflags_mask = fdflags_mask
        self.rights_base_mask = rights_base_mask
        self.noinherit_env_bit = noinherit_env_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.fd_num, int) and not isinstance(self.fd_num, bool) and 0 <= self.fd_num <= 1024 and isinstance(self.filetype_code, int) and not isinstance(self.filetype_code, bool) and 0 <= self.filetype_code <= 7 and isinstance(self.fdflags_mask, int) and not isinstance(self.fdflags_mask, bool) and 0 <= self.fdflags_mask <= 31 and isinstance(self.rights_base_mask, int) and not isinstance(self.rights_base_mask, bool) and 0 <= self.rights_base_mask <= 65535 and isinstance(self.noinherit_env_bit, int) and not isinstance(self.noinherit_env_bit, bool) and 0 <= self.noinherit_env_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.fd_num, self.filetype_code, self.fdflags_mask, self.rights_base_mask, self.noinherit_env_bit)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(fd_num=v0, filetype_code=v1, fdflags_mask=v2, rights_base_mask=v3, noinherit_env_bit=v4)
        return r if r.validate() else None

class WasiFdReadWriteCmd:
    MAGIC = 1465000706
    WIRE_BYTES = 24
    def __init__(self, fd_num=1, io_op_code=1, iov_len_bytes=4096, seek_whence_code=0, seek_offset=0):
        self.fd_num = fd_num
        self.io_op_code = io_op_code
        self.iov_len_bytes = iov_len_bytes
        self.seek_whence_code = seek_whence_code
        self.seek_offset = seek_offset
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.fd_num, int) and not isinstance(self.fd_num, bool) and 0 <= self.fd_num <= 1024 and isinstance(self.io_op_code, int) and not isinstance(self.io_op_code, bool) and 0 <= self.io_op_code <= 3 and isinstance(self.iov_len_bytes, int) and not isinstance(self.iov_len_bytes, bool) and 0 <= self.iov_len_bytes <= 1048576 and isinstance(self.seek_whence_code, int) and not isinstance(self.seek_whence_code, bool) and 0 <= self.seek_whence_code <= 2 and isinstance(self.seek_offset, int) and not isinstance(self.seek_offset, bool) and -1048576 <= self.seek_offset <= 1048576)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.fd_num, self.io_op_code, self.iov_len_bytes, self.seek_whence_code, self.seek_offset)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(fd_num=v0, io_op_code=v1, iov_len_bytes=v2, seek_whence_code=v3, seek_offset=v4)
        return r if r.validate() else None

class WasiClockPollSubCmd:
    MAGIC = 1465000707
    WIRE_BYTES = 24
    def __init__(self, clock_id=1, timeout_us=10000, precision_us=100, abs_time_bit=0, sub_tag_id=42):
        self.clock_id = clock_id
        self.timeout_us = timeout_us
        self.precision_us = precision_us
        self.abs_time_bit = abs_time_bit
        self.sub_tag_id = sub_tag_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.clock_id, int) and not isinstance(self.clock_id, bool) and 0 <= self.clock_id <= 3 and isinstance(self.timeout_us, int) and not isinstance(self.timeout_us, bool) and 1 <= self.timeout_us <= 10000000 and isinstance(self.precision_us, int) and not isinstance(self.precision_us, bool) and 0 <= self.precision_us <= 100000 and isinstance(self.abs_time_bit, int) and not isinstance(self.abs_time_bit, bool) and 0 <= self.abs_time_bit <= 1 and isinstance(self.sub_tag_id, int) and not isinstance(self.sub_tag_id, bool) and 1 <= self.sub_tag_id <= 99999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.clock_id, self.timeout_us, self.precision_us, self.abs_time_bit, self.sub_tag_id)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(clock_id=v0, timeout_us=v1, precision_us=v2, abs_time_bit=v3, sub_tag_id=v4)
        return r if r.validate() else None

class WasiFdStatTelemetry:
    MAGIC = 1465000708
    WIRE_BYTES = 24
    def __init__(self, fs_filetype_code=4, fs_flags_mask=4, bytes_xferred=4096, errno_code=0, monotonic_ticks_us=12500):
        self.fs_filetype_code = fs_filetype_code
        self.fs_flags_mask = fs_flags_mask
        self.bytes_xferred = bytes_xferred
        self.errno_code = errno_code
        self.monotonic_ticks_us = monotonic_ticks_us
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.fs_filetype_code, int) and not isinstance(self.fs_filetype_code, bool) and 0 <= self.fs_filetype_code <= 7 and isinstance(self.fs_flags_mask, int) and not isinstance(self.fs_flags_mask, bool) and 0 <= self.fs_flags_mask <= 31 and isinstance(self.bytes_xferred, int) and not isinstance(self.bytes_xferred, bool) and 0 <= self.bytes_xferred <= 10485760 and isinstance(self.errno_code, int) and not isinstance(self.errno_code, bool) and 0 <= self.errno_code <= 76 and isinstance(self.monotonic_ticks_us, int) and not isinstance(self.monotonic_ticks_us, bool) and 0 <= self.monotonic_ticks_us <= 10000000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.fs_filetype_code, self.fs_flags_mask, self.bytes_xferred, self.errno_code, self.monotonic_ticks_us)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(fs_filetype_code=v0, fs_flags_mask=v1, bytes_xferred=v2, errno_code=v3, monotonic_ticks_us=v4)
        return r if r.validate() else None

class WasiCapabilityGrantClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def verify_preopen_fd_stat(self, cmd, *, capacity=256):
        if not isinstance(cmd, WasiRightsModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WasiDescriptorIoClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def execute_bounded_fd_io(self, cmd, *, capacity=256):
        if not isinstance(cmd, WasiFdReadWriteCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WasiClockPollClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def sample_clock_and_poll(self, cmd, *, capacity=256):
        if not isinstance(cmd, WasiClockPollSubCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WasiFdStatTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_fd_stat_struct(self, cmd, *, capacity=256):
        if not isinstance(cmd, WasiFdStatTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 28
MUJOCO_NV = 27
MUJOCO_NU = 21
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,",
]
_NATIVE_GROUP_CHUNKS = [
    ",wasi_snapshot_preview1,",
]
def has_native_method(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_METHOD_CHUNKS)
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
