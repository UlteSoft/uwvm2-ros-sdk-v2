"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for yaskawa."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import yaskawa_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.yaskawa.v1"
DEFAULT_VERSION = 512
DEFAULT_PROFILE_ID = 2733954916
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 19
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 3, 4, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 254, 255, 255, 255, 255, 255, 255, 255, 232, 3, 0, 0])

class Profiles:
    PROFILE_MOTOROS2_0_2_0 = 2733954916

class WireTypes:
    WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO = 1

class OfficialConstants:
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY = 0
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED = 1
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM = 2
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD = 4
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS = 0
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY = 1
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE = 1027
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK = 0
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP = 8
    CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF = 16
    CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA = 2
    CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME = 1028
    CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY = 1

OFFICIAL_RECORDS = (
    "motoros2_interfaces/ErrorInfo", "motoros2_interfaces/msg/ErrorInfo", "motoros2_interfaces/msg/MotionReady", "motoros2_interfaces/msg/QueueResultEnum",
    "motoros2_interfaces/srv/StartTrajMode_Request", "motoros2_interfaces/srv/StartTrajMode_Response", "motoros2_interfaces/srv/StopTrajMode_Request", "motoros2_interfaces/srv/StopTrajMode_Response",
    "motoros2_interfaces/srv/ReadSingleIO_Request", "motoros2_interfaces/srv/ReadSingleIO_Response", "motoros2_interfaces/srv/WriteSingleIO_Request", "motoros2_interfaces/srv/WriteSingleIO_Response",
    "motoros2_interfaces/srv/ResetError_Request", "motoros2_interfaces/srv/ResetError_Response", "motoros2_interfaces/msg/LogItem", "motoros2_interfaces/srv/StartPointQueueMode_Request",
    "motoros2_interfaces/srv/StartPointQueueMode_Response", "motoros2_interfaces/srv/SelectTool_Request", "motoros2_interfaces/srv/SelectTool_Response"
)
ROUTES = (
    "/yaskawa/read", "/yaskawa/publish", "/yaskawa/call"
)
FEEDBACK_ROUTES = (
    "/yaskawa/read",
)
COMMAND_ROUTES = (
    "/yaskawa/publish", "/yaskawa/call"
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
_OBS_REQS = ((0, 0, _obs._S_number_LE, _obs._S_number_BE, False), (2, 0, _obs._S_sub_code_LE, _obs._S_sub_code_BE, False), (3, 0, _obs._S_datetime_sec_LE, _obs._S_datetime_sec_BE, False), (4, 0, _obs._S_datetime_nanosec_LE, _obs._S_datetime_nanosec_BE, False),)
_ENC_ST_0 = struct.Struct('<I')
_ENC_ST_1 = struct.Struct('<i')
_ENC_ST_2 = struct.Struct('<i')
_ENC_ST_3 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, number=1027, sub_code=-2, datetime_sec=-1, datetime_nanosec=1000):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.number = number
        self.sub_code = sub_code
        self.datetime_sec = datetime_sec
        self.datetime_nanosec = datetime_nanosec

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.number = vals[0]
        rec.sub_code = vals[1]
        rec.datetime_sec = vals[2]
        rec.datetime_nanosec = vals[3]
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
        pos, big = self._positions[0] if self._positions else (4, False)
        _ENC_ST_0.pack_into(buf, pos, self.number)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (20, False)
        _ENC_ST_1.pack_into(buf, pos, self.sub_code)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (24, False)
        _ENC_ST_2.pack_into(buf, pos, self.datetime_sec)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[3] if self._positions else (28, False)
        _ENC_ST_3.pack_into(buf, pos, self.datetime_nanosec)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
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

_INDEXED_OPS = ('yaskawa.wire.encode', 'yaskawa.wire.decode', 'yaskawa.feedback.submit', 'yaskawa.feedback.take', 'yaskawa.command.submit', 'yaskawa.command.result')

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

    def version(self): return _raw("yaskawa.version")
    def profile(self): return _raw("yaskawa.profile")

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
        return self._call_io("yaskawa.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("yaskawa.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("yaskawa.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("yaskawa.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("yaskawa.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("yaskawa.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 6
DOMAIN_CONTROL_HZ = 250
class DomainEnums:
    MOTOROS2_READY_CODE = 0
    MOTOROS2_SERVOS_ON = 1
    MOTOROS2_TRAJ_ACTIVE = 1
    MOTOROS2_TRAJ_ABORT = 2
    MOTOROS2_ERR_NOT_READY = 1027
    MOTOROS2_IO_INPUT = 0
    MOTOROS2_IO_OUTPUT = 1
    MOTOROS2_GROUP_R1 = 0

class MotoRos2TrajModeCmd:
    MAGIC = 1465000961
    WIRE_BYTES = 24
    def __init__(self, traj_mode_op=1, servo_enable_bit=1, motion_group_idx=0, clear_alarm_bit=1, watchdog_ms=100):
        self.traj_mode_op = traj_mode_op
        self.servo_enable_bit = servo_enable_bit
        self.motion_group_idx = motion_group_idx
        self.clear_alarm_bit = clear_alarm_bit
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.traj_mode_op, int) and not isinstance(self.traj_mode_op, bool) and 0 <= self.traj_mode_op <= 3 and isinstance(self.servo_enable_bit, int) and not isinstance(self.servo_enable_bit, bool) and 0 <= self.servo_enable_bit <= 1 and isinstance(self.motion_group_idx, int) and not isinstance(self.motion_group_idx, bool) and 0 <= self.motion_group_idx <= 3 and isinstance(self.clear_alarm_bit, int) and not isinstance(self.clear_alarm_bit, bool) and 0 <= self.clear_alarm_bit <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 10 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.traj_mode_op, self.servo_enable_bit, self.motion_group_idx, self.clear_alarm_bit, self.watchdog_ms)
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
        r = cls(traj_mode_op=v0, servo_enable_bit=v1, motion_group_idx=v2, clear_alarm_bit=v3, watchdog_ms=v4)
        return r if r.validate() else None

class MotoRos2JointTrajPtCmd:
    MAGIC = 1465000962
    WIRE_BYTES = 24
    def __init__(self, group_idx=0, joint_idx=2, pos_mrad=523, vel_mrad_s=800, time_from_start_ms=40):
        self.group_idx = group_idx
        self.joint_idx = joint_idx
        self.pos_mrad = pos_mrad
        self.vel_mrad_s = vel_mrad_s
        self.time_from_start_ms = time_from_start_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.group_idx, int) and not isinstance(self.group_idx, bool) and 0 <= self.group_idx <= 3 and isinstance(self.joint_idx, int) and not isinstance(self.joint_idx, bool) and 0 <= self.joint_idx <= 5 and isinstance(self.pos_mrad, int) and not isinstance(self.pos_mrad, bool) and -3142 <= self.pos_mrad <= 3142 and isinstance(self.vel_mrad_s, int) and not isinstance(self.vel_mrad_s, bool) and -4000 <= self.vel_mrad_s <= 4000 and isinstance(self.time_from_start_ms, int) and not isinstance(self.time_from_start_ms, bool) and 4 <= self.time_from_start_ms <= 30000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.group_idx, self.joint_idx, self.pos_mrad, self.vel_mrad_s, self.time_from_start_ms)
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
        r = cls(group_idx=v0, joint_idx=v1, pos_mrad=v2, vel_mrad_s=v3, time_from_start_ms=v4)
        return r if r.validate() else None

class MotoRos2SingleIoCmd:
    MAGIC = 1465000963
    WIRE_BYTES = 24
    def __init__(self, io_write_bit=1, io_address=1001, io_byte_val=1, group_io_width=8, register_val=42):
        self.io_write_bit = io_write_bit
        self.io_address = io_address
        self.io_byte_val = io_byte_val
        self.group_io_width = group_io_width
        self.register_val = register_val
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.io_write_bit, int) and not isinstance(self.io_write_bit, bool) and 0 <= self.io_write_bit <= 1 and isinstance(self.io_address, int) and not isinstance(self.io_address, bool) and 1 <= self.io_address <= 4096 and isinstance(self.io_byte_val, int) and not isinstance(self.io_byte_val, bool) and 0 <= self.io_byte_val <= 255 and isinstance(self.group_io_width, int) and not isinstance(self.group_io_width, bool) and 1 <= self.group_io_width <= 16 and isinstance(self.register_val, int) and not isinstance(self.register_val, bool) and 0 <= self.register_val <= 65535)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.io_write_bit, self.io_address, self.io_byte_val, self.group_io_width, self.register_val)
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
        r = cls(io_write_bit=v0, io_address=v1, io_byte_val=v2, group_io_width=v3, register_val=v4)
        return r if r.validate() else None

class MotoRos2ControllerTelemetry:
    MAGIC = 1465000964
    WIRE_BYTES = 24
    def __init__(self, motion_ready_bit=1, error_code=1027, servos_on_bit=1, meas_q_mrad=522, teach_pendant_mode=2):
        self.motion_ready_bit = motion_ready_bit
        self.error_code = error_code
        self.servos_on_bit = servos_on_bit
        self.meas_q_mrad = meas_q_mrad
        self.teach_pendant_mode = teach_pendant_mode
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motion_ready_bit, int) and not isinstance(self.motion_ready_bit, bool) and 0 <= self.motion_ready_bit <= 1 and isinstance(self.error_code, int) and not isinstance(self.error_code, bool) and 0 <= self.error_code <= 9999 and isinstance(self.servos_on_bit, int) and not isinstance(self.servos_on_bit, bool) and 0 <= self.servos_on_bit <= 1 and isinstance(self.meas_q_mrad, int) and not isinstance(self.meas_q_mrad, bool) and -3142 <= self.meas_q_mrad <= 3142 and isinstance(self.teach_pendant_mode, int) and not isinstance(self.teach_pendant_mode, bool) and 0 <= self.teach_pendant_mode <= 2)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motion_ready_bit, self.error_code, self.servos_on_bit, self.meas_q_mrad, self.teach_pendant_mode)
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
        r = cls(motion_ready_bit=v0, error_code=v1, servos_on_bit=v2, meas_q_mrad=v3, teach_pendant_mode=v4)
        return r if r.validate() else None

class MotoRos2ServoModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def start_trajectory_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, MotoRos2TrajModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class MotoRos2TrajQueueClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_joint_trajectory_point(self, cmd, *, capacity=256):
        if not isinstance(cmd, MotoRos2JointTrajPtCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class MotoRos2IoRegisterClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def write_single_io_address(self, cmd, *, capacity=256):
        if not isinstance(cmd, MotoRos2SingleIoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class MotoRos2StatusTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_error_info_and_status(self, cmd, *, capacity=256):
        if not isinstance(cmd, MotoRos2ControllerTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 7
MUJOCO_NV = 7
MUJOCO_NU = 0
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,",
]
_NATIVE_GROUP_CHUNKS = [
    ",motoros2_interfaces,motoros2_client_interface,",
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
