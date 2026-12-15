"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for agilex."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import agilex_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1"
DEFAULT_VERSION = 771
DEFAULT_PROFILE_ID = 3566125322
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 14
WIRE_TYPE_COUNT = 20
OFFICIAL_RECORD_COUNT = 20
OFFICIAL_CONSTANT_COUNT = 14
ROUTE_COUNT = 89
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 66
COMMAND_ROUTE_COUNT = 23
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 0, 0, 0, 0, 96, 82, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 72, 64, 0, 0, 0, 0, 0, 0, 248, 191, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0])

class Profiles:
    PROFILE_BUNKER_ROS2_0_1_0 = 4088204024
    PROFILE_BUNKER_ROS_0_3_3 = 1158266563
    PROFILE_HUNTER_ROS2_0_0_0 = 602953770
    PROFILE_HUNTER_ROS_0_0_0 = 2556491372
    PROFILE_LIMO_ROS2_0_0_1 = 1803409470
    PROFILE_LIMO_ROS_0_0_0 = 2011160489
    PROFILE_RANGER_ROS2_0_0_1 = 3843848140
    PROFILE_RANGER_ROS_0_1_0 = 1994716960
    PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 = 3115481864
    PROFILE_SCOUT_ROS2_0_1_0 = 2966649747
    PROFILE_SCOUT_ROS_0_3_3 = 3566125322
    PROFILE_TITAN_ROS_0_1_0 = 371417601
    PROFILE_TRACER_ROS2_0_1_0 = 3984242740
    PROFILE_TRACER_ROS_0_0_0 = 1704217659

class WireTypes:
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS = 756478153
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS = 1545351409
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE = 1904982770
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE = 3246500489
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD = 3284720527
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE = 3772078606
    WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS = 4263365726

class OfficialConstants:
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH = 2
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF = 0
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON = 1
    CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM = 3
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT = 0
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR = 1
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT = 1
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT = 0
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT = 3
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT = 2
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL = 0
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP = 1
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC = 0
    CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN = 1

OFFICIAL_RECORDS = (
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
    "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
    "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
)
ROUTES = (
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
    "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
    "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
)
FEEDBACK_ROUTES = (
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg"
)
COMMAND_ROUTES = (
    "/reset_odom_integrator", "/ranger_light_control", "/scout_light_control", "/light_control",
    "/cmd_vel"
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
_OBS_REQS = ((0, 0, _obs._S_soc_LE, _obs._S_soc_BE, False), (2, 0, _obs._S_battery_voltage_LE, _obs._S_battery_voltage_BE, False), (3, 0, _obs._S_battery_current_LE, _obs._S_battery_current_BE, False), (5, 0, _obs._S_alarm_status_1_LE, _obs._S_alarm_status_1_BE, False),)
_ENC_ST_0 = struct.Struct('<d')
_ENC_ST_1 = struct.Struct('<d')
_ENC_ST_2 = struct.Struct('<d')
_ENC_ST_3 = struct.Struct('<B')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, soc=73.5, battery_voltage=48.25, battery_current=-1.5, alarm_status_1=2):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.soc = soc
        self.battery_voltage = battery_voltage
        self.battery_current = battery_current
        self.alarm_status_1 = alarm_status_1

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
        rec.soc = vals[0]
        rec.battery_voltage = vals[1]
        rec.battery_current = vals[2]
        rec.alarm_status_1 = vals[3]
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
        _ENC_ST_0.pack_into(buf, pos, self.soc)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[1] if self._positions else (16, False)
        _ENC_ST_1.pack_into(buf, pos, self.battery_voltage)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[2] if self._positions else (24, False)
        _ENC_ST_2.pack_into(buf, pos, self.battery_current)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[3] if self._positions else (40, False)
        _ENC_ST_3.pack_into(buf, pos, self.alarm_status_1)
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

_INDEXED_OPS = ('agilex.wire.encode', 'agilex.wire.decode', 'agilex.feedback.submit', 'agilex.feedback.take', 'agilex.command.submit', 'agilex.command.result')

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

    def version(self): return _raw("agilex.version")
    def profile(self): return _raw("agilex.profile")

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
        return self._call_io("agilex.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("agilex.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("agilex.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("agilex.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("agilex.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("agilex.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 6
DOMAIN_CONTROL_HZ = 200
class DomainEnums:
    AGILEX_CTRL_IDLE = 0
    AGILEX_CTRL_CAN = 1
    AGILEX_CTRL_RC = 2
    AGILEX_LIGHT_CONST_ON = 1
    AGILEX_LIGHT_BREATH = 2
    AGILEX_PARK_OFF = 0
    AGILEX_PARK_ON = 1
    AGILEX_GRIPPER_ENABLE = 1

class AgilexChassisModeCmd:
    MAGIC = 1464992513
    WIRE_BYTES = 24
    def __init__(self, ctrl_mode_code=1, park_brake_flag=0, can_bus_idx=0, base_state_req=1, watchdog_ms=100):
        self.ctrl_mode_code = ctrl_mode_code
        self.park_brake_flag = park_brake_flag
        self.can_bus_idx = can_bus_idx
        self.base_state_req = base_state_req
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 0 <= self.ctrl_mode_code <= 3 and isinstance(self.park_brake_flag, int) and not isinstance(self.park_brake_flag, bool) and 0 <= self.park_brake_flag <= 1 and isinstance(self.can_bus_idx, int) and not isinstance(self.can_bus_idx, bool) and 0 <= self.can_bus_idx <= 3 and isinstance(self.base_state_req, int) and not isinstance(self.base_state_req, bool) and 0 <= self.base_state_req <= 4 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 20 <= self.watchdog_ms <= 2000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.ctrl_mode_code, self.park_brake_flag, self.can_bus_idx, self.base_state_req, self.watchdog_ms)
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
        r = cls(ctrl_mode_code=v0, park_brake_flag=v1, can_bus_idx=v2, base_state_req=v3, watchdog_ms=v4)
        return r if r.validate() else None

class AgilexTwistArmCmd:
    MAGIC = 1464992514
    WIRE_BYTES = 24
    def __init__(self, drive_mode_code=1, arm_joint_idx=0, linear_x_mm_s=600, angular_z_mrad_s=300, joint_pos_mrad=420):
        self.drive_mode_code = drive_mode_code
        self.arm_joint_idx = arm_joint_idx
        self.linear_x_mm_s = linear_x_mm_s
        self.angular_z_mrad_s = angular_z_mrad_s
        self.joint_pos_mrad = joint_pos_mrad
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.drive_mode_code, int) and not isinstance(self.drive_mode_code, bool) and 0 <= self.drive_mode_code <= 3 and isinstance(self.arm_joint_idx, int) and not isinstance(self.arm_joint_idx, bool) and 0 <= self.arm_joint_idx <= 5 and isinstance(self.linear_x_mm_s, int) and not isinstance(self.linear_x_mm_s, bool) and -3000 <= self.linear_x_mm_s <= 3000 and isinstance(self.angular_z_mrad_s, int) and not isinstance(self.angular_z_mrad_s, bool) and -2500 <= self.angular_z_mrad_s <= 2500 and isinstance(self.joint_pos_mrad, int) and not isinstance(self.joint_pos_mrad, bool) and -3142 <= self.joint_pos_mrad <= 3142)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.drive_mode_code, self.arm_joint_idx, self.linear_x_mm_s, self.angular_z_mrad_s, self.joint_pos_mrad)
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
        r = cls(drive_mode_code=v0, arm_joint_idx=v1, linear_x_mm_s=v2, angular_z_mrad_s=v3, joint_pos_mrad=v4)
        return r if r.validate() else None

class AgilexPiperGripperCmd:
    MAGIC = 1464992515
    WIRE_BYTES = 24
    def __init__(self, gripper_enable_flag=1, stroke_um=35000, effort_mn=15000, light_mode_code=1, light_pct=80):
        self.gripper_enable_flag = gripper_enable_flag
        self.stroke_um = stroke_um
        self.effort_mn = effort_mn
        self.light_mode_code = light_mode_code
        self.light_pct = light_pct
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gripper_enable_flag, int) and not isinstance(self.gripper_enable_flag, bool) and 0 <= self.gripper_enable_flag <= 1 and isinstance(self.stroke_um, int) and not isinstance(self.stroke_um, bool) and 0 <= self.stroke_um <= 70000 and isinstance(self.effort_mn, int) and not isinstance(self.effort_mn, bool) and 500 <= self.effort_mn <= 50000 and isinstance(self.light_mode_code, int) and not isinstance(self.light_mode_code, bool) and 0 <= self.light_mode_code <= 3 and isinstance(self.light_pct, int) and not isinstance(self.light_pct, bool) and 0 <= self.light_pct <= 100)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gripper_enable_flag, self.stroke_um, self.effort_mn, self.light_mode_code, self.light_pct)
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
        r = cls(gripper_enable_flag=v0, stroke_um=v1, effort_mn=v2, light_mode_code=v3, light_pct=v4)
        return r if r.validate() else None

class AgilexPlatformTelemetry:
    MAGIC = 1464992516
    WIRE_BYTES = 24
    def __init__(self, ctrl_mode_code=1, bms_voltage_mv=26400, bms_current_ma=3200, meas_vel_mm_s=595, fault_code_word=0):
        self.ctrl_mode_code = ctrl_mode_code
        self.bms_voltage_mv = bms_voltage_mv
        self.bms_current_ma = bms_current_ma
        self.meas_vel_mm_s = meas_vel_mm_s
        self.fault_code_word = fault_code_word
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 0 <= self.ctrl_mode_code <= 3 and isinstance(self.bms_voltage_mv, int) and not isinstance(self.bms_voltage_mv, bool) and 20000 <= self.bms_voltage_mv <= 30500 and isinstance(self.bms_current_ma, int) and not isinstance(self.bms_current_ma, bool) and -50000 <= self.bms_current_ma <= 50000 and isinstance(self.meas_vel_mm_s, int) and not isinstance(self.meas_vel_mm_s, bool) and -3000 <= self.meas_vel_mm_s <= 3000 and isinstance(self.fault_code_word, int) and not isinstance(self.fault_code_word, bool) and 0 <= self.fault_code_word <= 65535)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.ctrl_mode_code, self.bms_voltage_mv, self.bms_current_ma, self.meas_vel_mm_s, self.fault_code_word)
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
        r = cls(ctrl_mode_code=v0, bms_voltage_mv=v1, bms_current_ma=v2, meas_vel_mm_s=v3, fault_code_word=v4)
        return r if r.validate() else None

class AgilexChassisModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def enable_can_control_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, AgilexChassisModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AgilexMobilityArmClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_motion_twist_or_joint(self, cmd, *, capacity=256):
        if not isinstance(cmd, AgilexTwistArmCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AgilexPiperGripperClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_gripper_and_lights(self, cmd, *, capacity=256):
        if not isinstance(cmd, AgilexPiperGripperCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AgilexPlatformTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_bms_and_motion(self, cmd, *, capacity=256):
        if not isinstance(cmd, AgilexPlatformTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 8
MUJOCO_NV = 8
MUJOCO_NU = 7
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,",
]
_NATIVE_GROUP_CHUNKS = [
    ",scout_msgs,piper_msgs,ugv_sdk,",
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
