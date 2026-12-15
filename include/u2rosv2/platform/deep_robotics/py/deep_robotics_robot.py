"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import deep_robotics_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
DEFAULT_VERSION = 65792
DEFAULT_PROFILE_ID = 247606524
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 21
WIRE_TYPE_COUNT = 44
OFFICIAL_RECORD_COUNT = 44
OFFICIAL_CONSTANT_COUNT = 14
ROUTE_COUNT = 435
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 197
COMMAND_ROUTE_COUNT = 238
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 64, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 65])

class Profiles:
    PROFILE_DR02_MONITOR_1_0_0 = 1560655757
    PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708
    PROFILE_DR02_PRO_1_4_0 = 2278995488
    PROFILE_DR02_STD_SIM_1_2_0 = 4005795130
    PROFILE_DR02_STD_1_3_0 = 2332643467
    PROFILE_DRDDS_1_1_0 = 247606524
    PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450
    PROFILE_LITE3_UDP_0_1_0 = 2832499959
    PROFILE_LITE3_1_3_0 = 3602970516
    PROFILE_M20_MONITOR_1_0_0 = 2963382702
    PROFILE_M20_PRO_1_4_1 = 2960084068
    PROFILE_M20_1_4_1 = 1139889934
    PROFILE_M20S_MONITOR_1_0_0 = 3213968151
    PROFILE_M20S_1_4_1 = 13283751
    PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645
    PROFILE_S10_MONITOR_1_0_0 = 3586260183
    PROFILE_S10_PIPER_1_0_0 = 1476170863
    PROFILE_S10_1_4_1 = 422194407
    PROFILE_X30_MONITOR_3_0_26 = 4011931858
    PROFILE_X30_ROS1_4_0_0 = 3741754872
    PROFILE_X30_UDP_2_2_90 = 83968907

class WireTypes:
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506
    WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598
    WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074
    WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664
    WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733
    WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903
    WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839
    WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161
    WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406
    WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057
    WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958
    WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293
    WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262
    WIRE_TYPE_DRDDS_MSG_STEER = 2889427812
    WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608
    WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268
    WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479
    WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309
    WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092
    WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825
    WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190
    WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622
    WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911
    WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382
    WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359
    WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254

class OfficialConstants:
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2
    CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1
    CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0

OFFICIAL_RECORDS = (
    "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
    "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
    "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
    "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
    "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
    "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
    "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
    "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
    "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
    "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
)
ROUTES = (
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
    "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
)
FEEDBACK_ROUTES = (
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD"
)
COMMAND_ROUTES = (
    "/monitor/3145730/4194305", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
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
_OBS_REQS = ((0, 0, _obs._S_roll_LE, _obs._S_roll_BE, False), (2, 0, _obs._S_yaw_LE, _obs._S_yaw_BE, False), (5, 0, _obs._S_omega_z_LE, _obs._S_omega_z_BE, False), (8, 0, _obs._S_acc_z_LE, _obs._S_acc_z_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<f')
_ENC_ST_3 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, roll=0.25, yaw=-0.75, omega_z=1.5, acc_z=9.5):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.roll = roll
        self.yaw = yaw
        self.omega_z = omega_z
        self.acc_z = acc_z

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
        rec.roll = vals[0]
        rec.yaw = vals[1]
        rec.omega_z = vals[2]
        rec.acc_z = vals[3]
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
        _ENC_ST_0.pack_into(buf, pos, self.roll)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (12, False)
        _ENC_ST_1.pack_into(buf, pos, self.yaw)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (24, False)
        _ENC_ST_2.pack_into(buf, pos, self.omega_z)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[3] if self._positions else (36, False)
        _ENC_ST_3.pack_into(buf, pos, self.acc_z)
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

_INDEXED_OPS = ('deep_robotics.wire.encode', 'deep_robotics.wire.decode', 'deep_robotics.feedback.submit', 'deep_robotics.feedback.take', 'deep_robotics.command.submit', 'deep_robotics.command.result')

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

    def version(self): return _raw("deep_robotics.version")
    def profile(self): return _raw("deep_robotics.profile")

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
        return self._call_io("deep_robotics.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("deep_robotics.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("deep_robotics.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("deep_robotics.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("deep_robotics.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("deep_robotics.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 12
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    DR_MODE_PASSIVE = 0
    DR_MODE_STAND_UP = 1
    DR_MODE_TROT = 2
    DR_MODE_JOINT_RT = 4
    DR_GAIT_NORMAL = 0
    DR_GAIT_STAIRS = 1
    DR_PAYLOAD_POWER_ON = 1
    DR_IMU_NOMINAL = 0

class DeepRoboticsGaitModeCmd:
    MAGIC = 1464993537
    WIRE_BYTES = 24
    def __init__(self, robot_mode_code=2, gait_type_code=1, body_height_mm=320, stand_enable_bit=1, watchdog_ms=100):
        self.robot_mode_code = robot_mode_code
        self.gait_type_code = gait_type_code
        self.body_height_mm = body_height_mm
        self.stand_enable_bit = stand_enable_bit
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.robot_mode_code, int) and not isinstance(self.robot_mode_code, bool) and 0 <= self.robot_mode_code <= 6 and isinstance(self.gait_type_code, int) and not isinstance(self.gait_type_code, bool) and 0 <= self.gait_type_code <= 4 and isinstance(self.body_height_mm, int) and not isinstance(self.body_height_mm, bool) and 180 <= self.body_height_mm <= 480 and isinstance(self.stand_enable_bit, int) and not isinstance(self.stand_enable_bit, bool) and 0 <= self.stand_enable_bit <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 10 <= self.watchdog_ms <= 2000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.robot_mode_code, self.gait_type_code, self.body_height_mm, self.stand_enable_bit, self.watchdog_ms)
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
        r = cls(robot_mode_code=v0, gait_type_code=v1, body_height_mm=v2, stand_enable_bit=v3, watchdog_ms=v4)
        return r if r.validate() else None

class DeepRoboticsJointTorqueCmd:
    MAGIC = 1464993538
    WIRE_BYTES = 24
    def __init__(self, leg_index=0, joint_index=2, pos_q_mrad=-780, vel_dq_mrad_s=1500, torque_ff_mnm=12000):
        self.leg_index = leg_index
        self.joint_index = joint_index
        self.pos_q_mrad = pos_q_mrad
        self.vel_dq_mrad_s = vel_dq_mrad_s
        self.torque_ff_mnm = torque_ff_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.leg_index, int) and not isinstance(self.leg_index, bool) and 0 <= self.leg_index <= 3 and isinstance(self.joint_index, int) and not isinstance(self.joint_index, bool) and 0 <= self.joint_index <= 11 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -3142 <= self.pos_q_mrad <= 3142 and isinstance(self.vel_dq_mrad_s, int) and not isinstance(self.vel_dq_mrad_s, bool) and -12000 <= self.vel_dq_mrad_s <= 12000 and isinstance(self.torque_ff_mnm, int) and not isinstance(self.torque_ff_mnm, bool) and -80000 <= self.torque_ff_mnm <= 80000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.leg_index, self.joint_index, self.pos_q_mrad, self.vel_dq_mrad_s, self.torque_ff_mnm)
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
        r = cls(leg_index=v0, joint_index=v1, pos_q_mrad=v2, vel_dq_mrad_s=v3, torque_ff_mnm=v4)
        return r if r.validate() else None

class DeepRoboticsPayloadIoCmd:
    MAGIC = 1464993539
    WIRE_BYTES = 24
    def __init__(self, payload_rail_bit=1, lidar_power_bit=1, headlight_pct=75, gait_step_height_mm=90, aux_port_idx=1):
        self.payload_rail_bit = payload_rail_bit
        self.lidar_power_bit = lidar_power_bit
        self.headlight_pct = headlight_pct
        self.gait_step_height_mm = gait_step_height_mm
        self.aux_port_idx = aux_port_idx
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.payload_rail_bit, int) and not isinstance(self.payload_rail_bit, bool) and 0 <= self.payload_rail_bit <= 1 and isinstance(self.lidar_power_bit, int) and not isinstance(self.lidar_power_bit, bool) and 0 <= self.lidar_power_bit <= 1 and isinstance(self.headlight_pct, int) and not isinstance(self.headlight_pct, bool) and 0 <= self.headlight_pct <= 100 and isinstance(self.gait_step_height_mm, int) and not isinstance(self.gait_step_height_mm, bool) and 20 <= self.gait_step_height_mm <= 180 and isinstance(self.aux_port_idx, int) and not isinstance(self.aux_port_idx, bool) and 0 <= self.aux_port_idx <= 7)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.payload_rail_bit, self.lidar_power_bit, self.headlight_pct, self.gait_step_height_mm, self.aux_port_idx)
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
        r = cls(payload_rail_bit=v0, lidar_power_bit=v1, headlight_pct=v2, gait_step_height_mm=v3, aux_port_idx=v4)
        return r if r.validate() else None

class DeepRoboticsStateTelemetry:
    MAGIC = 1464993540
    WIRE_BYTES = 24
    def __init__(self, robot_mode_code=2, imu_roll_mrad=8, foot_contact_mask=10, batt_voltage_mv=49500, joint_temp_mc=43000):
        self.robot_mode_code = robot_mode_code
        self.imu_roll_mrad = imu_roll_mrad
        self.foot_contact_mask = foot_contact_mask
        self.batt_voltage_mv = batt_voltage_mv
        self.joint_temp_mc = joint_temp_mc
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.robot_mode_code, int) and not isinstance(self.robot_mode_code, bool) and 0 <= self.robot_mode_code <= 6 and isinstance(self.imu_roll_mrad, int) and not isinstance(self.imu_roll_mrad, bool) and -1570 <= self.imu_roll_mrad <= 1570 and isinstance(self.foot_contact_mask, int) and not isinstance(self.foot_contact_mask, bool) and 0 <= self.foot_contact_mask <= 15 and isinstance(self.batt_voltage_mv, int) and not isinstance(self.batt_voltage_mv, bool) and 36000 <= self.batt_voltage_mv <= 58800 and isinstance(self.joint_temp_mc, int) and not isinstance(self.joint_temp_mc, bool) and -10000 <= self.joint_temp_mc <= 95000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.robot_mode_code, self.imu_roll_mrad, self.foot_contact_mask, self.batt_voltage_mv, self.joint_temp_mc)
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
        r = cls(robot_mode_code=v0, imu_roll_mrad=v1, foot_contact_mask=v2, batt_voltage_mv=v3, joint_temp_mc=v4)
        return r if r.validate() else None

class DeepRoboticsGaitModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_locomotion_gait(self, cmd, *, capacity=256):
        if not isinstance(cmd, DeepRoboticsGaitModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DeepRoboticsJointTorqueClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_leg_joint_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, DeepRoboticsJointTorqueCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DeepRoboticsPayloadIoClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def configure_payload_rails(self, cmd, *, capacity=256):
        if not isinstance(cmd, DeepRoboticsPayloadIoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class DeepRoboticsStateTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_imu_and_contact(self, cmd, *, capacity=256):
        if not isinstance(cmd, DeepRoboticsStateTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 19
MUJOCO_NV = 18
MUJOCO_NU = 12
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,",
]
_NATIVE_GROUP_CHUNKS = [
    ",drdds,dr_sdk,",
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
