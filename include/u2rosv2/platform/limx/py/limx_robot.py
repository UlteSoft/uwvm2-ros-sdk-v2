"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for limx."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import limx_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.limx.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 1313700722
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 2
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 18
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 6
ROUTE_SAMPLE_COUNT = 6
FEEDBACK_ROUTE_COUNT = 2
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 228, 63, 5, 0, 0, 0, 102, 114, 97, 109, 101])

class Profiles:
    PROFILE_LIMXSDK_ROS2_1_0_0 = 3293243281
    PROFILE_LIMXSDK_1_0_0 = 1313700722

class WireTypes:
    WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT = 1

class OfficialConstants:
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO = 0
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND = 1
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK = 2
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING = 3
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK = 0
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN = 1
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR = 2
    CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF = 6
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION = 4
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL = 3
    CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF = 31
    CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF = 8
    CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ = 500

OFFICIAL_RECORDS = (
    "limxsdk::msg::perception_msgs::HeightEstimateResult", "limxsdk::msg::RobotCmd", "limxsdk::msg::RobotState", "limxsdk::msg::ImuData",
    "limxsdk::msg::SensorJoy", "limxsdk::msg::DiagnosticValue", "limxsdk::msg::TwistCmd", "limxsdk::msg::WheelState",
    "limxsdk::msg::MotorControlParam", "limxsdk::msg::SafetyLimit", "limxsdk::msg::CalibrationRequest", "limxsdk::msg::CalibrationResponse",
    "limxsdk::srv::SetModeRequest", "limxsdk::srv::SetModeResponse", "limxsdk::srv::CalibrateImuRequest", "limxsdk::srv::CalibrateImuResponse",
    "limxsdk::msg::FootContactState", "limxsdk::msg::PowerMetrics"
)
ROUTES = (
    "/limx/read", "/limx/read", "/limx/call", "/limx/publish",
    "/limx/publish", "/limx/call"
)
FEEDBACK_ROUTES = (
    "/limx/read",
)
COMMAND_ROUTES = (
    "/limx/call", "/limx/publish"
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
_OBS_REQS = ((4, 0, _obs._S_estimate_height_LE, _obs._S_estimate_height_BE, False), (0, 0, _obs._S_header_seq_LE, _obs._S_header_seq_BE, False),)
_ENC_ST_0 = struct.Struct('<d')
_ENC_ST_1 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, estimate_height=0.625, header_seq=524):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.estimate_height = estimate_height
        self.header_seq = header_seq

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
        rec.estimate_height = vals[0]
        rec.header_seq = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.estimate_height)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[1] if self._positions else (0, False)
        _ENC_ST_1.pack_into(buf, pos, self.header_seq)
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

_INDEXED_OPS = ('limx.wire.encode', 'limx.wire.decode', 'limx.feedback.submit', 'limx.feedback.take', 'limx.command.submit', 'limx.command.result')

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

    def version(self): return _raw("limx.version")
    def profile(self): return _raw("limx.profile")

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
        return self._call_io("limx.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("limx.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("limx.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("limx.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("limx.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("limx.command.result", self.capability, req, capacity)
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
    LIMX_MODE_IDLE = 0
    LIMX_MODE_STAND = 1
    LIMX_MODE_WALK = 2
    LIMX_MODE_DAMPING = 3
    LIMX_MOTOR_KP_ACTIVE = 1
    LIMX_PERCEPT_FLAT = 0
    LIMX_PERCEPT_STAIRS = 1
    LIMX_IMU_CALIB_OK = 1

class LimxLocomotionModeCmd:
    MAGIC = 1464996609
    WIRE_BYTES = 24
    def __init__(self, loco_mode_code=2, percept_mode_code=1, motor_enable_bit=1, stand_height_mm=620, watchdog_ms=50):
        self.loco_mode_code = loco_mode_code
        self.percept_mode_code = percept_mode_code
        self.motor_enable_bit = motor_enable_bit
        self.stand_height_mm = stand_height_mm
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.loco_mode_code, int) and not isinstance(self.loco_mode_code, bool) and 0 <= self.loco_mode_code <= 5 and isinstance(self.percept_mode_code, int) and not isinstance(self.percept_mode_code, bool) and 0 <= self.percept_mode_code <= 3 and isinstance(self.motor_enable_bit, int) and not isinstance(self.motor_enable_bit, bool) and 0 <= self.motor_enable_bit <= 1 and isinstance(self.stand_height_mm, int) and not isinstance(self.stand_height_mm, bool) and 350 <= self.stand_height_mm <= 850 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 5 <= self.watchdog_ms <= 2000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.loco_mode_code, self.percept_mode_code, self.motor_enable_bit, self.stand_height_mm, self.watchdog_ms)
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
        r = cls(loco_mode_code=v0, percept_mode_code=v1, motor_enable_bit=v2, stand_height_mm=v3, watchdog_ms=v4)
        return r if r.validate() else None

class LimxPointFootMotorCmd:
    MAGIC = 1464996610
    WIRE_BYTES = 24
    def __init__(self, leg_slot_idx=0, motor_idx=2, q_des_mrad=-450, dq_des_mrad_s=800, tau_ff_mnm=9500):
        self.leg_slot_idx = leg_slot_idx
        self.motor_idx = motor_idx
        self.q_des_mrad = q_des_mrad
        self.dq_des_mrad_s = dq_des_mrad_s
        self.tau_ff_mnm = tau_ff_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.leg_slot_idx, int) and not isinstance(self.leg_slot_idx, bool) and 0 <= self.leg_slot_idx <= 1 and isinstance(self.motor_idx, int) and not isinstance(self.motor_idx, bool) and 0 <= self.motor_idx <= 11 and isinstance(self.q_des_mrad, int) and not isinstance(self.q_des_mrad, bool) and -3142 <= self.q_des_mrad <= 3142 and isinstance(self.dq_des_mrad_s, int) and not isinstance(self.dq_des_mrad_s, bool) and -12000 <= self.dq_des_mrad_s <= 12000 and isinstance(self.tau_ff_mnm, int) and not isinstance(self.tau_ff_mnm, bool) and -80000 <= self.tau_ff_mnm <= 80000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.leg_slot_idx, self.motor_idx, self.q_des_mrad, self.dq_des_mrad_s, self.tau_ff_mnm)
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
        r = cls(leg_slot_idx=v0, motor_idx=v1, q_des_mrad=v2, dq_des_mrad_s=v3, tau_ff_mnm=v4)
        return r if r.validate() else None

class LimxSensorCalibCmd:
    MAGIC = 1464996611
    WIRE_BYTES = 24
    def __init__(self, calib_action_code=1, height_grid_hz=30, imu_rate_hz=500, frame_width_cells=64, diag_verbose_bit=1):
        self.calib_action_code = calib_action_code
        self.height_grid_hz = height_grid_hz
        self.imu_rate_hz = imu_rate_hz
        self.frame_width_cells = frame_width_cells
        self.diag_verbose_bit = diag_verbose_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.calib_action_code, int) and not isinstance(self.calib_action_code, bool) and 0 <= self.calib_action_code <= 3 and isinstance(self.height_grid_hz, int) and not isinstance(self.height_grid_hz, bool) and 5 <= self.height_grid_hz <= 100 and isinstance(self.imu_rate_hz, int) and not isinstance(self.imu_rate_hz, bool) and 100 <= self.imu_rate_hz <= 1000 and isinstance(self.frame_width_cells, int) and not isinstance(self.frame_width_cells, bool) and 8 <= self.frame_width_cells <= 256 and isinstance(self.diag_verbose_bit, int) and not isinstance(self.diag_verbose_bit, bool) and 0 <= self.diag_verbose_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.calib_action_code, self.height_grid_hz, self.imu_rate_hz, self.frame_width_cells, self.diag_verbose_bit)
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
        r = cls(calib_action_code=v0, height_grid_hz=v1, imu_rate_hz=v2, frame_width_cells=v3, diag_verbose_bit=v4)
        return r if r.validate() else None

class LimxDiagnosticTelemetry:
    MAGIC = 1464996612
    WIRE_BYTES = 24
    def __init__(self, loco_mode_code=2, est_height_mm=615, imu_pitch_mrad=10, batt_voltage_mv=50400, diag_fault_mask=0):
        self.loco_mode_code = loco_mode_code
        self.est_height_mm = est_height_mm
        self.imu_pitch_mrad = imu_pitch_mrad
        self.batt_voltage_mv = batt_voltage_mv
        self.diag_fault_mask = diag_fault_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.loco_mode_code, int) and not isinstance(self.loco_mode_code, bool) and 0 <= self.loco_mode_code <= 5 and isinstance(self.est_height_mm, int) and not isinstance(self.est_height_mm, bool) and 0 <= self.est_height_mm <= 1200 and isinstance(self.imu_pitch_mrad, int) and not isinstance(self.imu_pitch_mrad, bool) and -1570 <= self.imu_pitch_mrad <= 1570 and isinstance(self.batt_voltage_mv, int) and not isinstance(self.batt_voltage_mv, bool) and 36000 <= self.batt_voltage_mv <= 58800 and isinstance(self.diag_fault_mask, int) and not isinstance(self.diag_fault_mask, bool) and 0 <= self.diag_fault_mask <= 255)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.loco_mode_code, self.est_height_mm, self.imu_pitch_mrad, self.batt_voltage_mv, self.diag_fault_mask)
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
        r = cls(loco_mode_code=v0, est_height_mm=v1, imu_pitch_mrad=v2, batt_voltage_mv=v3, diag_fault_mask=v4)
        return r if r.validate() else None

class LimxStandLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def switch_locomotion_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, LimxLocomotionModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class LimxLowLevelMotorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_robot_cmd(self, cmd, *, capacity=256):
        if not isinstance(cmd, LimxPointFootMotorCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class LimxImuCalibrationClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def trigger_perception_and_calib(self, cmd, *, capacity=256):
        if not isinstance(cmd, LimxSensorCalibCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class LimxDiagnosticTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_height_and_diag(self, cmd, *, capacity=256):
        if not isinstance(cmd, LimxDiagnosticTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 13
MUJOCO_NV = 12
MUJOCO_NU = 6
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,",
]
_NATIVE_GROUP_CHUNKS = [
    ",limxsdk,limxsdk::msg::perception_msgs,",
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
