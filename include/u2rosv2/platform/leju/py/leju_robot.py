"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for leju."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import leju_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 1738202912
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 2
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 17
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 6
ROUTE_SAMPLE_COUNT = 6
FEEDBACK_ROUTE_COUNT = 2
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 110, 190, 0, 0, 204, 247, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 253, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

class Profiles:
    PROFILE_KUAVO_ROS2_1_0_0 = 3019308907
    PROFILE_KUAVO_1_0_0 = 1738202912

class WireTypes:
    WIRE_TYPE_KUAVO_MSGS_BATTERYINFO = 1

class OfficialConstants:
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP = 0
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO = 1
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN = 2
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING = 0
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING = 1
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT = 0
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT = 1
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT = 2
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE = 0
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK = 1
    CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ = 500
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL = 3
    CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK = 0

OFFICIAL_RECORDS = (
    "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
    "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
    "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
    "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
    "kuavo_msgs/srv/fkSrv_Response"
)
ROUTES = (
    "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
    "/leju/call", "/leju/publish"
)
FEEDBACK_ROUTES = (
    "/leju/read",
)
COMMAND_ROUTES = (
    "/leju/publish", "/leju/call"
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
_OBS_REQS = ((1, 0, _obs._S_voltage_LE, _obs._S_voltage_BE, False), (2, 0, _obs._S_current_LE, _obs._S_current_BE, False), (5, 0, _obs._S_percentage_LE, _obs._S_percentage_BE, False), (8, 1, _obs._S_temperatures_LE, _obs._S_temperatures_BE, False),)
_ENC_ST_0 = struct.Struct('<I')
_ENC_ST_1 = struct.Struct('<i')
_ENC_ST_2 = struct.Struct('<B')
_ENC_ST_3 = struct.Struct('<h')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, voltage=48750, current=-2100, percentage=65, temperatures=-3):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.voltage = voltage
        self.current = current
        self.percentage = percentage
        self.temperatures = temperatures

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
        rec.voltage = vals[0]
        rec.current = vals[1]
        rec.percentage = vals[2]
        rec.temperatures = vals[3]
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
        pos, big = self._positions[0] if self._positions else (1, False)
        _ENC_ST_0.pack_into(buf, pos, self.voltage)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (5, False)
        _ENC_ST_1.pack_into(buf, pos, self.current)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (17, False)
        _ENC_ST_2.pack_into(buf, pos, self.percentage)
        pos, big = self._positions[3] if self._positions else (26, False)
        _ENC_ST_3.pack_into(buf, pos, self.temperatures)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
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

_INDEXED_OPS = ('leju.wire.encode', 'leju.wire.decode', 'leju.feedback.submit', 'leju.feedback.take', 'leju.command.submit', 'leju.command.result')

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

    def version(self): return _raw("leju.version")
    def profile(self): return _raw("leju.profile")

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
        return self._call_io("leju.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("leju.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("leju.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("leju.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("leju.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("leju.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 28
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    KUAVO_PHASE_PASSIVE = 0
    KUAVO_PHASE_STAND = 1
    KUAVO_PHASE_TROT_WALK = 2
    KUAVO_PHASE_ARM_TRAJ = 3
    KUAVO_ARM_MODE_AUTO = 2
    KUAVO_HAND_SIDE_LEFT = 0
    KUAVO_HAND_SIDE_RIGHT = 1
    KUAVO_BMS_NORMAL = 1

class KuavoPhaseModeCmd:
    MAGIC = 1464996353
    WIRE_BYTES = 24
    def __init__(self, gait_phase_code=2, arm_ctrl_mode=2, chassis_enable_bit=1, calib_zero_bit=0, watchdog_ms=100):
        self.gait_phase_code = gait_phase_code
        self.arm_ctrl_mode = arm_ctrl_mode
        self.chassis_enable_bit = chassis_enable_bit
        self.calib_zero_bit = calib_zero_bit
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gait_phase_code, int) and not isinstance(self.gait_phase_code, bool) and 0 <= self.gait_phase_code <= 6 and isinstance(self.arm_ctrl_mode, int) and not isinstance(self.arm_ctrl_mode, bool) and 0 <= self.arm_ctrl_mode <= 3 and isinstance(self.chassis_enable_bit, int) and not isinstance(self.chassis_enable_bit, bool) and 0 <= self.chassis_enable_bit <= 1 and isinstance(self.calib_zero_bit, int) and not isinstance(self.calib_zero_bit, bool) and 0 <= self.calib_zero_bit <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 10 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gait_phase_code, self.arm_ctrl_mode, self.chassis_enable_bit, self.calib_zero_bit, self.watchdog_ms)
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
        r = cls(gait_phase_code=v0, arm_ctrl_mode=v1, chassis_enable_bit=v2, calib_zero_bit=v3, watchdog_ms=v4)
        return r if r.validate() else None

class KuavoWholeBodyJointCmd:
    MAGIC = 1464996354
    WIRE_BYTES = 24
    def __init__(self, joint_slot_idx=4, q_des_mrad=320, dq_des_mrad_s=600, cmd_vx_mm_s=450, cmd_wz_mrad_s=0):
        self.joint_slot_idx = joint_slot_idx
        self.q_des_mrad = q_des_mrad
        self.dq_des_mrad_s = dq_des_mrad_s
        self.cmd_vx_mm_s = cmd_vx_mm_s
        self.cmd_wz_mrad_s = cmd_wz_mrad_s
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.joint_slot_idx, int) and not isinstance(self.joint_slot_idx, bool) and 0 <= self.joint_slot_idx <= 27 and isinstance(self.q_des_mrad, int) and not isinstance(self.q_des_mrad, bool) and -3142 <= self.q_des_mrad <= 3142 and isinstance(self.dq_des_mrad_s, int) and not isinstance(self.dq_des_mrad_s, bool) and -8000 <= self.dq_des_mrad_s <= 8000 and isinstance(self.cmd_vx_mm_s, int) and not isinstance(self.cmd_vx_mm_s, bool) and -1200 <= self.cmd_vx_mm_s <= 1500 and isinstance(self.cmd_wz_mrad_s, int) and not isinstance(self.cmd_wz_mrad_s, bool) and -1200 <= self.cmd_wz_mrad_s <= 1200)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.joint_slot_idx, self.q_des_mrad, self.dq_des_mrad_s, self.cmd_vx_mm_s, self.cmd_wz_mrad_s)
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
        r = cls(joint_slot_idx=v0, q_des_mrad=v1, dq_des_mrad_s=v2, cmd_vx_mm_s=v3, cmd_wz_mrad_s=v4)
        return r if r.validate() else None

class KuavoDexHandHeadCmd:
    MAGIC = 1464996355
    WIRE_BYTES = 24
    def __init__(self, hand_side_code=1, finger_mask=31, grasp_permille=700, head_yaw_mrad=100, head_pitch_mrad=-150):
        self.hand_side_code = hand_side_code
        self.finger_mask = finger_mask
        self.grasp_permille = grasp_permille
        self.head_yaw_mrad = head_yaw_mrad
        self.head_pitch_mrad = head_pitch_mrad
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.hand_side_code, int) and not isinstance(self.hand_side_code, bool) and 0 <= self.hand_side_code <= 1 and isinstance(self.finger_mask, int) and not isinstance(self.finger_mask, bool) and 0 <= self.finger_mask <= 63 and isinstance(self.grasp_permille, int) and not isinstance(self.grasp_permille, bool) and 0 <= self.grasp_permille <= 1000 and isinstance(self.head_yaw_mrad, int) and not isinstance(self.head_yaw_mrad, bool) and -1200 <= self.head_yaw_mrad <= 1200 and isinstance(self.head_pitch_mrad, int) and not isinstance(self.head_pitch_mrad, bool) and -600 <= self.head_pitch_mrad <= 600)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.hand_side_code, self.finger_mask, self.grasp_permille, self.head_yaw_mrad, self.head_pitch_mrad)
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
        r = cls(hand_side_code=v0, finger_mask=v1, grasp_permille=v2, head_yaw_mrad=v3, head_pitch_mrad=v4)
        return r if r.validate() else None

class KuavoHumanoidTelemetry:
    MAGIC = 1464996356
    WIRE_BYTES = 24
    def __init__(self, gait_phase_code=2, pack_voltage_mv=51200, batt_soc_pct=86, joint_q_mrad=318, temp_max_mc=38500):
        self.gait_phase_code = gait_phase_code
        self.pack_voltage_mv = pack_voltage_mv
        self.batt_soc_pct = batt_soc_pct
        self.joint_q_mrad = joint_q_mrad
        self.temp_max_mc = temp_max_mc
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gait_phase_code, int) and not isinstance(self.gait_phase_code, bool) and 0 <= self.gait_phase_code <= 6 and isinstance(self.pack_voltage_mv, int) and not isinstance(self.pack_voltage_mv, bool) and 38000 <= self.pack_voltage_mv <= 58800 and isinstance(self.batt_soc_pct, int) and not isinstance(self.batt_soc_pct, bool) and 0 <= self.batt_soc_pct <= 100 and isinstance(self.joint_q_mrad, int) and not isinstance(self.joint_q_mrad, bool) and -3142 <= self.joint_q_mrad <= 3142 and isinstance(self.temp_max_mc, int) and not isinstance(self.temp_max_mc, bool) and -10000 <= self.temp_max_mc <= 90000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gait_phase_code, self.pack_voltage_mv, self.batt_soc_pct, self.joint_q_mrad, self.temp_max_mc)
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
        r = cls(gait_phase_code=v0, pack_voltage_mv=v1, batt_soc_pct=v2, joint_q_mrad=v3, temp_max_mc=v4)
        return r if r.validate() else None

class KuavoPhaseLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def change_gait_phase_and_arm_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, KuavoPhaseModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KuavoWholeBodyMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_whole_body_cmd(self, cmd, *, capacity=256):
        if not isinstance(cmd, KuavoWholeBodyJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KuavoDexHandHeadClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def control_dex_hand_and_head(self, cmd, *, capacity=256):
        if not isinstance(cmd, KuavoDexHandHeadCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KuavoHumanoidTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_battery_and_sensors(self, cmd, *, capacity=256):
        if not isinstance(cmd, KuavoHumanoidTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 15
MUJOCO_NV = 13
MUJOCO_NU = 3
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,",
]
_NATIVE_GROUP_CHUNKS = [
    ",kuavo_msgs,kuavo_sdk,",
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
