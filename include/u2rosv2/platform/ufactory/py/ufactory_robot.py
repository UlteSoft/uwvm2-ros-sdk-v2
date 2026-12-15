"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for ufactory."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import ufactory_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ufactory.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 740312003
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 2
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 20
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 6
ROUTE_SAMPLE_COUNT = 6
FEEDBACK_ROUTE_COUNT = 2
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 96, 64])

class Profiles:
    PROFILE_XARM_ROS2_2_0_0 = 2924500240
    PROFILE_XARM_ROS_1_0_0 = 740312003

class WireTypes:
    WIRE_TYPE_XARM_MSGS_IOSTATE = 1

class OfficialConstants:
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ = 0
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J = 1
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J = 2
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL = 5
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT = 1
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY = 2
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP = 4
    CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT = 8
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE = 3
    CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR = 5
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR = 4
    CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG = 6
    CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT = 16

OFFICIAL_RECORDS = (
    "xarm_msgs/IOState", "xarm_msgs/msg/IOState", "xarm_msgs/msg/RobotMsg", "xarm_msgs/msg/CIOState",
    "xarm_msgs/msg/MoveVelocity", "xarm_msgs/srv/MoveJoint_Request", "xarm_msgs/srv/MoveJoint_Response", "xarm_msgs/srv/MoveCartesian_Request",
    "xarm_msgs/srv/MoveCartesian_Response", "xarm_msgs/srv/SetInt16_Request", "xarm_msgs/srv/SetInt16_Response", "xarm_msgs/srv/GripperMove_Request",
    "xarm_msgs/srv/GripperMove_Response", "xarm_msgs/srv/SetDigitalIO_Request", "xarm_msgs/srv/SetDigitalIO_Response", "xarm_msgs/msg/FtcSnapshot",
    "xarm_msgs/srv/SetFloat32_Request", "xarm_msgs/srv/SetFloat32_Response", "xarm_msgs/srv/Call_Request", "xarm_msgs/srv/Call_Response"
)
ROUTES = (
    "/ufactory/read", "/ufactory/read", "/ufactory/call", "/ufactory/publish",
    "/ufactory/call", "/ufactory/publish"
)
FEEDBACK_ROUTES = (
    "/ufactory/read",
)
COMMAND_ROUTES = (
    "/ufactory/call", "/ufactory/publish"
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
_OBS_REQS = ((0, 0, _obs._S_digital_1_LE, _obs._S_digital_1_BE, False), (1, 0, _obs._S_digital_2_LE, _obs._S_digital_2_BE, False), (2, 0, _obs._S_analog_1_LE, _obs._S_analog_1_BE, False), (3, 0, _obs._S_analog_2_LE, _obs._S_analog_2_BE, False),)
_ENC_ST_0 = struct.Struct('<i')
_ENC_ST_1 = struct.Struct('<i')
_ENC_ST_2 = struct.Struct('<f')
_ENC_ST_3 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, digital_1=1, digital_2=0, analog_1=1.25, analog_2=3.5):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.digital_1 = digital_1
        self.digital_2 = digital_2
        self.analog_1 = analog_1
        self.analog_2 = analog_2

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
        rec.digital_1 = vals[0]
        rec.digital_2 = vals[1]
        rec.analog_1 = vals[2]
        rec.analog_2 = vals[3]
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
        _ENC_ST_0.pack_into(buf, pos, self.digital_1)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (4, False)
        _ENC_ST_1.pack_into(buf, pos, self.digital_2)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (8, False)
        _ENC_ST_2.pack_into(buf, pos, self.analog_1)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[3] if self._positions else (12, False)
        _ENC_ST_3.pack_into(buf, pos, self.analog_2)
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

_INDEXED_OPS = ('ufactory.wire.encode', 'ufactory.wire.decode', 'ufactory.feedback.submit', 'ufactory.feedback.take', 'ufactory.command.submit', 'ufactory.command.result')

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

    def version(self): return _raw("ufactory.version")
    def profile(self): return _raw("ufactory.profile")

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
        return self._call_io("ufactory.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("ufactory.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("ufactory.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("ufactory.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("ufactory.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("ufactory.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 7
DOMAIN_CONTROL_HZ = 250
class DomainEnums:
    XARM_MODE_POS_TRAJ = 0
    XARM_MODE_SERVO_J = 1
    XARM_MODE_JOINT_TEACH = 2
    XARM_MODE_CART_VEL = 5
    XARM_STATE_SPORT = 1
    XARM_STATE_READY = 2
    XARM_STATE_STOP = 4
    XARM_ERR_NONE = 0

class XArmAxisStateModeCmd:
    MAGIC = 1464999937
    WIRE_BYTES = 24
    def __init__(self, motion_enable_bit=1, ctrl_mode_code=1, robot_state_req=0, clean_error_bit=1, axis_dof_cnt=7):
        self.motion_enable_bit = motion_enable_bit
        self.ctrl_mode_code = ctrl_mode_code
        self.robot_state_req = robot_state_req
        self.clean_error_bit = clean_error_bit
        self.axis_dof_cnt = axis_dof_cnt
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motion_enable_bit, int) and not isinstance(self.motion_enable_bit, bool) and 0 <= self.motion_enable_bit <= 1 and isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 0 <= self.ctrl_mode_code <= 7 and isinstance(self.robot_state_req, int) and not isinstance(self.robot_state_req, bool) and 0 <= self.robot_state_req <= 5 and isinstance(self.clean_error_bit, int) and not isinstance(self.clean_error_bit, bool) and 0 <= self.clean_error_bit <= 1 and isinstance(self.axis_dof_cnt, int) and not isinstance(self.axis_dof_cnt, bool) and 5 <= self.axis_dof_cnt <= 7)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motion_enable_bit, self.ctrl_mode_code, self.robot_state_req, self.clean_error_bit, self.axis_dof_cnt)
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
        r = cls(motion_enable_bit=v0, ctrl_mode_code=v1, robot_state_req=v2, clean_error_bit=v3, axis_dof_cnt=v4)
        return r if r.validate() else None

class XArmServoJointCmd:
    MAGIC = 1464999938
    WIRE_BYTES = 24
    def __init__(self, servo_stream_bit=1, axis_index=2, angle_mdeg=45000, speed_mdeg_s=30000, acc_mdeg_s2=60000):
        self.servo_stream_bit = servo_stream_bit
        self.axis_index = axis_index
        self.angle_mdeg = angle_mdeg
        self.speed_mdeg_s = speed_mdeg_s
        self.acc_mdeg_s2 = acc_mdeg_s2
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.servo_stream_bit, int) and not isinstance(self.servo_stream_bit, bool) and 0 <= self.servo_stream_bit <= 1 and isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 6 and isinstance(self.angle_mdeg, int) and not isinstance(self.angle_mdeg, bool) and -360000 <= self.angle_mdeg <= 360000 and isinstance(self.speed_mdeg_s, int) and not isinstance(self.speed_mdeg_s, bool) and 100 <= self.speed_mdeg_s <= 180000 and isinstance(self.acc_mdeg_s2, int) and not isinstance(self.acc_mdeg_s2, bool) and 100 <= self.acc_mdeg_s2 <= 500000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.servo_stream_bit, self.axis_index, self.angle_mdeg, self.speed_mdeg_s, self.acc_mdeg_s2)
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
        r = cls(servo_stream_bit=v0, axis_index=v1, angle_mdeg=v2, speed_mdeg_s=v3, acc_mdeg_s2=v4)
        return r if r.validate() else None

class XArmGripperIoCmd:
    MAGIC = 1464999939
    WIRE_BYTES = 24
    def __init__(self, gripper_enable_bit=1, gripper_pos_ticks=450, gripper_speed_ticks=1500, tgpio_do_mask=1, cgpio_do_mask=2):
        self.gripper_enable_bit = gripper_enable_bit
        self.gripper_pos_ticks = gripper_pos_ticks
        self.gripper_speed_ticks = gripper_speed_ticks
        self.tgpio_do_mask = tgpio_do_mask
        self.cgpio_do_mask = cgpio_do_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gripper_enable_bit, int) and not isinstance(self.gripper_enable_bit, bool) and 0 <= self.gripper_enable_bit <= 1 and isinstance(self.gripper_pos_ticks, int) and not isinstance(self.gripper_pos_ticks, bool) and 0 <= self.gripper_pos_ticks <= 850 and isinstance(self.gripper_speed_ticks, int) and not isinstance(self.gripper_speed_ticks, bool) and 100 <= self.gripper_speed_ticks <= 5000 and isinstance(self.tgpio_do_mask, int) and not isinstance(self.tgpio_do_mask, bool) and 0 <= self.tgpio_do_mask <= 3 and isinstance(self.cgpio_do_mask, int) and not isinstance(self.cgpio_do_mask, bool) and 0 <= self.cgpio_do_mask <= 255)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gripper_enable_bit, self.gripper_pos_ticks, self.gripper_speed_ticks, self.tgpio_do_mask, self.cgpio_do_mask)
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
        r = cls(gripper_enable_bit=v0, gripper_pos_ticks=v1, gripper_speed_ticks=v2, tgpio_do_mask=v3, cgpio_do_mask=v4)
        return r if r.validate() else None

class XArmRealtimeTelemetry:
    MAGIC = 1464999940
    WIRE_BYTES = 24
    def __init__(self, err_code=0, warn_code=0, digital_io_word=1, meas_q_mdeg=44990, collision_sens=3):
        self.err_code = err_code
        self.warn_code = warn_code
        self.digital_io_word = digital_io_word
        self.meas_q_mdeg = meas_q_mdeg
        self.collision_sens = collision_sens
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.err_code, int) and not isinstance(self.err_code, bool) and 0 <= self.err_code <= 255 and isinstance(self.warn_code, int) and not isinstance(self.warn_code, bool) and 0 <= self.warn_code <= 255 and isinstance(self.digital_io_word, int) and not isinstance(self.digital_io_word, bool) and 0 <= self.digital_io_word <= 65535 and isinstance(self.meas_q_mdeg, int) and not isinstance(self.meas_q_mdeg, bool) and -360000 <= self.meas_q_mdeg <= 360000 and isinstance(self.collision_sens, int) and not isinstance(self.collision_sens, bool) and 0 <= self.collision_sens <= 5)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.err_code, self.warn_code, self.digital_io_word, self.meas_q_mdeg, self.collision_sens)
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
        r = cls(err_code=v0, warn_code=v1, digital_io_word=v2, meas_q_mdeg=v3, collision_sens=v4)
        return r if r.validate() else None

class XArmMotionStateClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def enable_and_configure_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, XArmAxisStateModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class XArmServoMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_servo_joint_setpoint(self, cmd, *, capacity=256):
        if not isinstance(cmd, XArmServoJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class XArmGripperCioClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def control_gripper_and_gpio(self, cmd, *, capacity=256):
        if not isinstance(cmd, XArmGripperIoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class XArmRealtimeTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_io_and_error_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, XArmRealtimeTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 6
MUJOCO_NV = 6
MUJOCO_NU = 6
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,",
]
_NATIVE_GROUP_CHUNKS = [
    ",xarm_msgs,xarm_api,XArmAPI,",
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
