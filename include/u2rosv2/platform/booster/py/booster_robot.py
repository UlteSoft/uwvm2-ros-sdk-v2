"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for booster."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import booster_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1"
DEFAULT_VERSION = 0
DEFAULT_PROFILE_ID = 1381128135
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 3
WIRE_TYPE_COUNT = 44
OFFICIAL_RECORD_COUNT = 44
OFFICIAL_CONSTANT_COUNT = 22
ROUTE_COUNT = 256
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 77
COMMAND_ROUTE_COUNT = 179
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 65, 0, 0, 0, 0])

class Profiles:
    PROFILE_DDS_0_1_0 = 2156572553
    PROFILE_ROBOCUP_0_0_0 = 3719475107
    PROFILE_ROS2_0_0_0 = 1381128135

class WireTypes:
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER = 133884411
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG = 921379441
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE = 1212298560
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND = 1328383740
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG = 1539807115
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE = 1566055396
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD = 1574650312
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE = 1590628540
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD = 1741710169
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG = 1759816953
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID = 1794595277
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS = 1896550415
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE = 1912194301
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS = 2035415419
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST = 2423911084
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG = 2625770875
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST = 2949663358
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG = 3202059037
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE = 3345205692
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM = 3398891788
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE = 3714408117
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE = 3785134926
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE = 3951959874
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG = 4207518768

class OfficialConstants:
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK = 1
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END = 1
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD = 0
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START = 1
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN = 0
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP = 1
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK = 0
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK = 0
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN = 2
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING = 1
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP = 3
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY = 0
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL = 0
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL = 1
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2

OFFICIAL_RECORDS = (
    "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
    "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
    "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
    "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
    "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
    "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
)
ROUTES = (
    "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
    "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
)
FEEDBACK_ROUTES = (
    "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
    "/booster/audio/events", "/booster/audio/progress"
)
COMMAND_ROUTES = (
    "/CameraApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/booster_rpc_service"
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
_OBS_REQS = ((0, 1, _obs._S_rpy_LE, _obs._S_rpy_BE, False), (1, 1, _obs._S_gyro_LE, _obs._S_gyro_BE, False), (2, 1, _obs._S_acc_LE, _obs._S_acc_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, rpy=0.25, gyro=-1.5, acc=9.75):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.rpy = rpy
        self.gyro = gyro
        self.acc = acc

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
        rec.rpy = vals[0]
        rec.gyro = vals[1]
        rec.acc = vals[2]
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
        pos, big = self._positions[0] if self._positions else (8, False)
        _ENC_ST_0.pack_into(buf, pos, self.rpy)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (20, False)
        _ENC_ST_1.pack_into(buf, pos, self.gyro)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (32, False)
        _ENC_ST_2.pack_into(buf, pos, self.acc)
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

_INDEXED_OPS = ('booster.wire.encode', 'booster.wire.decode', 'booster.feedback.submit', 'booster.feedback.take', 'booster.command.submit', 'booster.command.result')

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

    def version(self): return _raw("booster.version")
    def profile(self): return _raw("booster.profile")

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
        return self._call_io("booster.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("booster.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("booster.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("booster.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("booster.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("booster.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 23
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    BOOSTER_MODE_DAMPING = 0
    BOOSTER_MODE_PREPARE = 1
    BOOSTER_MODE_WALKING = 2
    BOOSTER_MODE_CUSTOM = 3
    BOOSTER_HAND_LEFT = 0
    BOOSTER_HAND_RIGHT = 1
    BOOSTER_LED_READY = 2
    BOOSTER_SUBTITLE_EN = 1

class BoosterLocoModeCmd:
    MAGIC = 1464992769
    WIRE_BYTES = 24
    def __init__(self, loco_mode_code=2, prepare_height_mm=680, gait_enable_bit=1, recover_trigger_bit=0, api_token_id=2001):
        self.loco_mode_code = loco_mode_code
        self.prepare_height_mm = prepare_height_mm
        self.gait_enable_bit = gait_enable_bit
        self.recover_trigger_bit = recover_trigger_bit
        self.api_token_id = api_token_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.loco_mode_code, int) and not isinstance(self.loco_mode_code, bool) and 0 <= self.loco_mode_code <= 5 and isinstance(self.prepare_height_mm, int) and not isinstance(self.prepare_height_mm, bool) and 200 <= self.prepare_height_mm <= 900 and isinstance(self.gait_enable_bit, int) and not isinstance(self.gait_enable_bit, bool) and 0 <= self.gait_enable_bit <= 1 and isinstance(self.recover_trigger_bit, int) and not isinstance(self.recover_trigger_bit, bool) and 0 <= self.recover_trigger_bit <= 1 and isinstance(self.api_token_id, int) and not isinstance(self.api_token_id, bool) and 1000 <= self.api_token_id <= 9999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.loco_mode_code, self.prepare_height_mm, self.gait_enable_bit, self.recover_trigger_bit, self.api_token_id)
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
        r = cls(loco_mode_code=v0, prepare_height_mm=v1, gait_enable_bit=v2, recover_trigger_bit=v3, api_token_id=v4)
        return r if r.validate() else None

class BoosterLowMotorCmd:
    MAGIC = 1464992770
    WIRE_BYTES = 24
    def __init__(self, motor_slot_idx=4, pos_q_mrad=350, vel_dq_mrad_s=900, kp_gain_milli=45000, kd_gain_milli=2500):
        self.motor_slot_idx = motor_slot_idx
        self.pos_q_mrad = pos_q_mrad
        self.vel_dq_mrad_s = vel_dq_mrad_s
        self.kp_gain_milli = kp_gain_milli
        self.kd_gain_milli = kd_gain_milli
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motor_slot_idx, int) and not isinstance(self.motor_slot_idx, bool) and 0 <= self.motor_slot_idx <= 22 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -3142 <= self.pos_q_mrad <= 3142 and isinstance(self.vel_dq_mrad_s, int) and not isinstance(self.vel_dq_mrad_s, bool) and -8000 <= self.vel_dq_mrad_s <= 8000 and isinstance(self.kp_gain_milli, int) and not isinstance(self.kp_gain_milli, bool) and 0 <= self.kp_gain_milli <= 500000 and isinstance(self.kd_gain_milli, int) and not isinstance(self.kd_gain_milli, bool) and 0 <= self.kd_gain_milli <= 50000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motor_slot_idx, self.pos_q_mrad, self.vel_dq_mrad_s, self.kp_gain_milli, self.kd_gain_milli)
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
        r = cls(motor_slot_idx=v0, pos_q_mrad=v1, vel_dq_mrad_s=v2, kp_gain_milli=v3, kd_gain_milli=v4)
        return r if r.validate() else None

class BoosterHeadHandAuxCmd:
    MAGIC = 1464992771
    WIRE_BYTES = 24
    def __init__(self, hand_side_code=0, head_pitch_mrad=150, head_yaw_mrad=-100, hand_close_permille=500, led_pattern_code=2):
        self.hand_side_code = hand_side_code
        self.head_pitch_mrad = head_pitch_mrad
        self.head_yaw_mrad = head_yaw_mrad
        self.hand_close_permille = hand_close_permille
        self.led_pattern_code = led_pattern_code
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.hand_side_code, int) and not isinstance(self.hand_side_code, bool) and 0 <= self.hand_side_code <= 1 and isinstance(self.head_pitch_mrad, int) and not isinstance(self.head_pitch_mrad, bool) and -600 <= self.head_pitch_mrad <= 600 and isinstance(self.head_yaw_mrad, int) and not isinstance(self.head_yaw_mrad, bool) and -1200 <= self.head_yaw_mrad <= 1200 and isinstance(self.hand_close_permille, int) and not isinstance(self.hand_close_permille, bool) and 0 <= self.hand_close_permille <= 1000 and isinstance(self.led_pattern_code, int) and not isinstance(self.led_pattern_code, bool) and 0 <= self.led_pattern_code <= 7)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.hand_side_code, self.head_pitch_mrad, self.head_yaw_mrad, self.hand_close_permille, self.led_pattern_code)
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
        r = cls(hand_side_code=v0, head_pitch_mrad=v1, head_yaw_mrad=v2, hand_close_permille=v3, led_pattern_code=v4)
        return r if r.validate() else None

class BoosterDiagTelemetry:
    MAGIC = 1464992772
    WIRE_BYTES = 24
    def __init__(self, loco_mode_code=2, imu_pitch_mrad=12, body_vx_mm_s=800, batt_soc_pct=89, temp_max_mc=41200):
        self.loco_mode_code = loco_mode_code
        self.imu_pitch_mrad = imu_pitch_mrad
        self.body_vx_mm_s = body_vx_mm_s
        self.batt_soc_pct = batt_soc_pct
        self.temp_max_mc = temp_max_mc
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.loco_mode_code, int) and not isinstance(self.loco_mode_code, bool) and 0 <= self.loco_mode_code <= 5 and isinstance(self.imu_pitch_mrad, int) and not isinstance(self.imu_pitch_mrad, bool) and -1570 <= self.imu_pitch_mrad <= 1570 and isinstance(self.body_vx_mm_s, int) and not isinstance(self.body_vx_mm_s, bool) and -2000 <= self.body_vx_mm_s <= 2500 and isinstance(self.batt_soc_pct, int) and not isinstance(self.batt_soc_pct, bool) and 0 <= self.batt_soc_pct <= 100 and isinstance(self.temp_max_mc, int) and not isinstance(self.temp_max_mc, bool) and -10000 <= self.temp_max_mc <= 95000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.loco_mode_code, self.imu_pitch_mrad, self.body_vx_mm_s, self.batt_soc_pct, self.temp_max_mc)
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
        r = cls(loco_mode_code=v0, imu_pitch_mrad=v1, body_vx_mm_s=v2, batt_soc_pct=v3, temp_max_mc=v4)
        return r if r.validate() else None

class BoosterLocoModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def change_locomotion_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, BoosterLocoModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class BoosterLowMotorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_low_level_motor_cmd(self, cmd, *, capacity=256):
        if not isinstance(cmd, BoosterLowMotorCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class BoosterHeadHandAuxClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def rotate_head_and_control_hand(self, cmd, *, capacity=256):
        if not isinstance(cmd, BoosterHeadHandAuxCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class BoosterDiagTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_imu_and_motor_diag(self, cmd, *, capacity=256):
        if not isinstance(cmd, BoosterDiagTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 30
MUJOCO_NV = 29
MUJOCO_NU = 23
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,",
]
_NATIVE_GROUP_CHUNKS = [
    ",booster_interface,booster_robotics_sdk,",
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
