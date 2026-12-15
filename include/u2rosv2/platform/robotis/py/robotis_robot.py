"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for robotis."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import robotis_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1"
DEFAULT_VERSION = 66054
DEFAULT_PROFILE_ID = 169880558
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 2
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 18
OFFICIAL_CONSTANT_COUNT = 16
ROUTE_COUNT = 6
ROUTE_SAMPLE_COUNT = 6
FEEDBACK_ROUTE_COUNT = 2
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 151, 255, 255, 255, 44, 1, 0, 0, 0, 0, 68, 65])

class Profiles:
    PROFILE_TURTLEBOT3_ROS2_2_2_6 = 2017983292
    PROFILE_TURTLEBOT3_1_2_6 = 169880558

class WireTypes:
    WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE = 1

class OfficialConstants:
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD = 2
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 = 2
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR = 2
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON = 1
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF = 2
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE = 0
    CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE = 1
    CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 = 2
    CONST_DYNAMIXEL_SDK_COMM_SUCCESS = 0
    CONST_DYNAMIXEL_SDK_COMM_TX_FAIL = -1001

OFFICIAL_RECORDS = (
    "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
    "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
    "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
    "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
    "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
)
ROUTES = (
    "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
    "/robotis/publish", "/robotis/publish"
)
FEEDBACK_ROUTES = (
    "/robotis/read",
)
COMMAND_ROUTES = (
    "/robotis/call", "/robotis/publish"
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
_OBS_REQS = ((4, 0, _obs._S_bumper_LE, _obs._S_bumper_BE, False), (11, 0, _obs._S_left_encoder_LE, _obs._S_left_encoder_BE, False), (12, 0, _obs._S_right_encoder_LE, _obs._S_right_encoder_BE, False), (13, 0, _obs._S_battery_LE, _obs._S_battery_BE, False),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<i')
_ENC_ST_2 = struct.Struct('<i')
_ENC_ST_3 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, bumper=3, left_encoder=-105, right_encoder=300, battery=12.25):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.bumper = bumper
        self.left_encoder = left_encoder
        self.right_encoder = right_encoder
        self.battery = battery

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
        rec.bumper = vals[0]
        rec.left_encoder = vals[1]
        rec.right_encoder = vals[2]
        rec.battery = vals[3]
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
        pos, big = self._positions[0] if self._positions else (21, False)
        _ENC_ST_0.pack_into(buf, pos, self.bumper)
        pos, big = self._positions[1] if self._positions else (37, False)
        _ENC_ST_1.pack_into(buf, pos, self.left_encoder)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (41, False)
        _ENC_ST_2.pack_into(buf, pos, self.right_encoder)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[3] if self._positions else (45, False)
        _ENC_ST_3.pack_into(buf, pos, self.battery)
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

_INDEXED_OPS = ('robotis.wire.encode', 'robotis.wire.decode', 'robotis.feedback.submit', 'robotis.feedback.take', 'robotis.command.submit', 'robotis.command.result')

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

    def version(self): return _raw("robotis.version")
    def profile(self): return _raw("robotis.profile")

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
        return self._call_io("robotis.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("robotis.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("robotis.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("robotis.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("robotis.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("robotis.command.result", self.capability, req, capacity)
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
    DXL_TORQUE_DISABLE = 0
    DXL_TORQUE_ENABLE = 1
    DXL_MODE_CURRENT = 0
    DXL_MODE_VELOCITY = 1
    DXL_MODE_POSITION = 3
    DXL_MODE_EXT_POSITION = 4
    TB3_BUMPER_NONE = 0
    DXL_COMM_SUCCESS = 0

class DynamixelOperatingModeCmd:
    MAGIC = 1464998401
    WIRE_BYTES = 24
    def __init__(self, dxl_motor_id=1, operating_mode=3, torque_enable_bit=1, protocol_ver=2, baudrate_code=3):
        self.dxl_motor_id = dxl_motor_id
        self.operating_mode = operating_mode
        self.torque_enable_bit = torque_enable_bit
        self.protocol_ver = protocol_ver
        self.baudrate_code = baudrate_code
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.dxl_motor_id, int) and not isinstance(self.dxl_motor_id, bool) and 1 <= self.dxl_motor_id <= 252 and isinstance(self.operating_mode, int) and not isinstance(self.operating_mode, bool) and 0 <= self.operating_mode <= 16 and isinstance(self.torque_enable_bit, int) and not isinstance(self.torque_enable_bit, bool) and 0 <= self.torque_enable_bit <= 1 and isinstance(self.protocol_ver, int) and not isinstance(self.protocol_ver, bool) and 1 <= self.protocol_ver <= 2 and isinstance(self.baudrate_code, int) and not isinstance(self.baudrate_code, bool) and 0 <= self.baudrate_code <= 7)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.dxl_motor_id, self.operating_mode, self.torque_enable_bit, self.protocol_ver, self.baudrate_code)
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
        r = cls(dxl_motor_id=v0, operating_mode=v1, torque_enable_bit=v2, protocol_ver=v3, baudrate_code=v4)
        return r if r.validate() else None

class DynamixelSyncGoalCmd:
    MAGIC = 1464998402
    WIRE_BYTES = 24
    def __init__(self, servo_count=4, target_motor_id=2, goal_tick_pos=2048, profile_vel_ticks=150, goal_current_ma=600):
        self.servo_count = servo_count
        self.target_motor_id = target_motor_id
        self.goal_tick_pos = goal_tick_pos
        self.profile_vel_ticks = profile_vel_ticks
        self.goal_current_ma = goal_current_ma
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.servo_count, int) and not isinstance(self.servo_count, bool) and 1 <= self.servo_count <= 12 and isinstance(self.target_motor_id, int) and not isinstance(self.target_motor_id, bool) and 1 <= self.target_motor_id <= 252 and isinstance(self.goal_tick_pos, int) and not isinstance(self.goal_tick_pos, bool) and -1048575 <= self.goal_tick_pos <= 1048575 and isinstance(self.profile_vel_ticks, int) and not isinstance(self.profile_vel_ticks, bool) and 0 <= self.profile_vel_ticks <= 32767 and isinstance(self.goal_current_ma, int) and not isinstance(self.goal_current_ma, bool) and -5000 <= self.goal_current_ma <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.servo_count, self.target_motor_id, self.goal_tick_pos, self.profile_vel_ticks, self.goal_current_ma)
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
        r = cls(servo_count=v0, target_motor_id=v1, goal_tick_pos=v2, profile_vel_ticks=v3, goal_current_ma=v4)
        return r if r.validate() else None

class DynamixelRegisterIoCmd:
    MAGIC = 1464998403
    WIRE_BYTES = 24
    def __init__(self, reg_addr=116, reg_width_bytes=4, reg_val=2048, tb3_sound_id=1, led_status_bit=1):
        self.reg_addr = reg_addr
        self.reg_width_bytes = reg_width_bytes
        self.reg_val = reg_val
        self.tb3_sound_id = tb3_sound_id
        self.led_status_bit = led_status_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.reg_addr, int) and not isinstance(self.reg_addr, bool) and 0 <= self.reg_addr <= 650 and isinstance(self.reg_width_bytes, int) and not isinstance(self.reg_width_bytes, bool) and 1 <= self.reg_width_bytes <= 4 and isinstance(self.reg_val, int) and not isinstance(self.reg_val, bool) and -1000000 <= self.reg_val <= 1000000 and isinstance(self.tb3_sound_id, int) and not isinstance(self.tb3_sound_id, bool) and 0 <= self.tb3_sound_id <= 6 and isinstance(self.led_status_bit, int) and not isinstance(self.led_status_bit, bool) and 0 <= self.led_status_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.reg_addr, self.reg_width_bytes, self.reg_val, self.tb3_sound_id, self.led_status_bit)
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
        r = cls(reg_addr=v0, reg_width_bytes=v1, reg_val=v2, tb3_sound_id=v3, led_status_bit=v4)
        return r if r.validate() else None

class DynamixelBusTelemetry:
    MAGIC = 1464998404
    WIRE_BYTES = 24
    def __init__(self, bumper_state_mask=0, batt_voltage_mv=11800, left_enc_ticks=4096, right_enc_ticks=4100, hw_err_status=0):
        self.bumper_state_mask = bumper_state_mask
        self.batt_voltage_mv = batt_voltage_mv
        self.left_enc_ticks = left_enc_ticks
        self.right_enc_ticks = right_enc_ticks
        self.hw_err_status = hw_err_status
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.bumper_state_mask, int) and not isinstance(self.bumper_state_mask, bool) and 0 <= self.bumper_state_mask <= 15 and isinstance(self.batt_voltage_mv, int) and not isinstance(self.batt_voltage_mv, bool) and 9500 <= self.batt_voltage_mv <= 13200 and isinstance(self.left_enc_ticks, int) and not isinstance(self.left_enc_ticks, bool) and -10000000 <= self.left_enc_ticks <= 10000000 and isinstance(self.right_enc_ticks, int) and not isinstance(self.right_enc_ticks, bool) and -10000000 <= self.right_enc_ticks <= 10000000 and isinstance(self.hw_err_status, int) and not isinstance(self.hw_err_status, bool) and 0 <= self.hw_err_status <= 255)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.bumper_state_mask, self.batt_voltage_mv, self.left_enc_ticks, self.right_enc_ticks, self.hw_err_status)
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
        r = cls(bumper_state_mask=v0, batt_voltage_mv=v1, left_enc_ticks=v2, right_enc_ticks=v3, hw_err_status=v4)
        return r if r.validate() else None

class DynamixelTorqueModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_operating_mode_and_torque(self, cmd, *, capacity=256):
        if not isinstance(cmd, DynamixelOperatingModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DynamixelSyncWriteClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def group_sync_write_goal_positions(self, cmd, *, capacity=256):
        if not isinstance(cmd, DynamixelSyncGoalCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DynamixelControlTableClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def write_control_table_register(self, cmd, *, capacity=256):
        if not isinstance(cmd, DynamixelRegisterIoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DynamixelBusTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_turtle_bot3_sensor_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, DynamixelBusTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 27
MUJOCO_NV = 26
MUJOCO_NU = 20
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,",
]
_NATIVE_GROUP_CHUNKS = [
    ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,",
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
