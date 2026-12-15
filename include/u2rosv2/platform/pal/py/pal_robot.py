"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for pal."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import pal_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.pal.v1"
DEFAULT_VERSION = 3840
DEFAULT_PROFILE_ID = 3372065317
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
SAMPLE_FRAME = bytes([3, 0, 0, 135, 66])

class Profiles:
    PROFILE_PAL_MSGS_0_15_0 = 3372065317
    PROFILE_PAL_MSGS_ROS2_2_0_0 = 3179888030

class WireTypes:
    WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE = 1

class OfficialConstants:
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL = 5
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH = 4
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM = 3
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW = 2
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW = 1
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED = 1
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND = -1
    CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE = 100
    CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN = 0
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT = -2
    CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION = -3
    CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE = 10
    CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF = 7

OFFICIAL_RECORDS = (
    "pal_device_msgs/BatteryState", "pal_device_msgs/msg/BatteryState", "pal_device_msgs/msg/LedBlinkParams", "pal_device_msgs/msg/LedDataArrayParams",
    "pal_device_msgs/srv/TimedColourEffect_Request", "pal_device_msgs/srv/TimedColourEffect_Response", "play_motion_msgs/action/PlayMotion_Goal", "play_motion_msgs/action/PlayMotion_Result",
    "play_motion_msgs/action/PlayMotion_Feedback", "pal_interaction_msgs/msg/TtsMark", "pal_interaction_msgs/action/Tts_Goal", "pal_interaction_msgs/action/Tts_Result",
    "pal_control_msgs/msg/ActuatorCurrentLimit", "pal_device_msgs/msg/BumperState", "pal_device_msgs/msg/ShutdownAndWakeUpParams", "pal_control_msgs/msg/MotionCurrentLimit",
    "control_msgs/action/FollowJointTrajectory_Goal", "control_msgs/action/FollowJointTrajectory_Result"
)
ROUTES = (
    "/pal/read", "/pal/read", "/pal/call", "/pal/publish",
    "/pal/call", "/pal/publish"
)
FEEDBACK_ROUTES = (
    "/pal/read",
)
COMMAND_ROUTES = (
    "/pal/call", "/pal/publish"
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
_OBS_REQS = ((0, 0, _obs._S_charge_state_LE, _obs._S_charge_state_BE, False), (1, 0, _obs._S_battery_percentage_LE, _obs._S_battery_percentage_BE, False),)
_ENC_ST_0 = struct.Struct('<b')
_ENC_ST_1 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, charge_state=3, battery_percentage=67.5):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.charge_state = charge_state
        self.battery_percentage = battery_percentage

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
        rec.charge_state = vals[0]
        rec.battery_percentage = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.charge_state)
        pos, big = self._positions[1] if self._positions else (1, False)
        _ENC_ST_1.pack_into(buf, pos, self.battery_percentage)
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

_INDEXED_OPS = ('pal.wire.encode', 'pal.wire.decode', 'pal.feedback.submit', 'pal.feedback.take', 'pal.command.submit', 'pal.command.result')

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

    def version(self): return _raw("pal.version")
    def profile(self): return _raw("pal.profile")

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
        return self._call_io("pal.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("pal.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("pal.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("pal.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("pal.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("pal.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 14
DOMAIN_CONTROL_HZ = 200
class DomainEnums:
    PAL_CHARGE_FULL = 5
    PAL_CHARGE_HIGH = 4
    PAL_CHARGE_MEDIUM = 3
    PAL_CHARGE_LOW = 2
    PAL_MOTION_STOPPED = 0
    PAL_MOTION_ACTIVE = 2
    PAL_GRIPPER_OPEN = 1
    PAL_TTS_EN = 1

class PalPlayMotionModeCmd:
    MAGIC = 1464997889
    WIRE_BYTES = 24
    def __init__(self, motion_preset_code=2, skip_planning_bit=0, controller_slot_idx=1, activate_ctrl_bit=1, watchdog_ms=250):
        self.motion_preset_code = motion_preset_code
        self.skip_planning_bit = skip_planning_bit
        self.controller_slot_idx = controller_slot_idx
        self.activate_ctrl_bit = activate_ctrl_bit
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motion_preset_code, int) and not isinstance(self.motion_preset_code, bool) and 0 <= self.motion_preset_code <= 12 and isinstance(self.skip_planning_bit, int) and not isinstance(self.skip_planning_bit, bool) and 0 <= self.skip_planning_bit <= 1 and isinstance(self.controller_slot_idx, int) and not isinstance(self.controller_slot_idx, bool) and 0 <= self.controller_slot_idx <= 7 and isinstance(self.activate_ctrl_bit, int) and not isinstance(self.activate_ctrl_bit, bool) and 0 <= self.activate_ctrl_bit <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 20 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motion_preset_code, self.skip_planning_bit, self.controller_slot_idx, self.activate_ctrl_bit, self.watchdog_ms)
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
        r = cls(motion_preset_code=v0, skip_planning_bit=v1, controller_slot_idx=v2, activate_ctrl_bit=v3, watchdog_ms=v4)
        return r if r.validate() else None

class PalWholeBodyJointCmd:
    MAGIC = 1464997890
    WIRE_BYTES = 24
    def __init__(self, group_idx=1, joint_idx=3, torso_lift_mm=200, arm_q_mrad=650, base_vx_mm_s=300):
        self.group_idx = group_idx
        self.joint_idx = joint_idx
        self.torso_lift_mm = torso_lift_mm
        self.arm_q_mrad = arm_q_mrad
        self.base_vx_mm_s = base_vx_mm_s
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.group_idx, int) and not isinstance(self.group_idx, bool) and 0 <= self.group_idx <= 3 and isinstance(self.joint_idx, int) and not isinstance(self.joint_idx, bool) and 0 <= self.joint_idx <= 13 and isinstance(self.torso_lift_mm, int) and not isinstance(self.torso_lift_mm, bool) and 0 <= self.torso_lift_mm <= 350 and isinstance(self.arm_q_mrad, int) and not isinstance(self.arm_q_mrad, bool) and -2749 <= self.arm_q_mrad <= 2749 and isinstance(self.base_vx_mm_s, int) and not isinstance(self.base_vx_mm_s, bool) and -1000 <= self.base_vx_mm_s <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.group_idx, self.joint_idx, self.torso_lift_mm, self.arm_q_mrad, self.base_vx_mm_s)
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
        r = cls(group_idx=v0, joint_idx=v1, torso_lift_mm=v2, arm_q_mrad=v3, base_vx_mm_s=v4)
        return r if r.validate() else None

class PalGripperSpeechCmd:
    MAGIC = 1464997891
    WIRE_BYTES = 24
    def __init__(self, gripper_op_code=1, finger_gap_um=45000, effort_mn=18000, tts_phrase_id=12, head_tilt_mrad=-200):
        self.gripper_op_code = gripper_op_code
        self.finger_gap_um = finger_gap_um
        self.effort_mn = effort_mn
        self.tts_phrase_id = tts_phrase_id
        self.head_tilt_mrad = head_tilt_mrad
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gripper_op_code, int) and not isinstance(self.gripper_op_code, bool) and 0 <= self.gripper_op_code <= 2 and isinstance(self.finger_gap_um, int) and not isinstance(self.finger_gap_um, bool) and 0 <= self.finger_gap_um <= 90000 and isinstance(self.effort_mn, int) and not isinstance(self.effort_mn, bool) and 500 <= self.effort_mn <= 45000 and isinstance(self.tts_phrase_id, int) and not isinstance(self.tts_phrase_id, bool) and 0 <= self.tts_phrase_id <= 1024 and isinstance(self.head_tilt_mrad, int) and not isinstance(self.head_tilt_mrad, bool) and -980 <= self.head_tilt_mrad <= 790)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gripper_op_code, self.finger_gap_um, self.effort_mn, self.tts_phrase_id, self.head_tilt_mrad)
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
        r = cls(gripper_op_code=v0, finger_gap_um=v1, effort_mn=v2, tts_phrase_id=v3, head_tilt_mrad=v4)
        return r if r.validate() else None

class PalControllerTelemetry:
    MAGIC = 1464997892
    WIRE_BYTES = 24
    def __init__(self, charge_level_code=4, batt_voltage_mv=25200, torso_meas_mm=199, arm_meas_mrad=648, estop_active_bit=0):
        self.charge_level_code = charge_level_code
        self.batt_voltage_mv = batt_voltage_mv
        self.torso_meas_mm = torso_meas_mm
        self.arm_meas_mrad = arm_meas_mrad
        self.estop_active_bit = estop_active_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.charge_level_code, int) and not isinstance(self.charge_level_code, bool) and 0 <= self.charge_level_code <= 5 and isinstance(self.batt_voltage_mv, int) and not isinstance(self.batt_voltage_mv, bool) and 21000 <= self.batt_voltage_mv <= 29400 and isinstance(self.torso_meas_mm, int) and not isinstance(self.torso_meas_mm, bool) and 0 <= self.torso_meas_mm <= 350 and isinstance(self.arm_meas_mrad, int) and not isinstance(self.arm_meas_mrad, bool) and -2749 <= self.arm_meas_mrad <= 2749 and isinstance(self.estop_active_bit, int) and not isinstance(self.estop_active_bit, bool) and 0 <= self.estop_active_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.charge_level_code, self.batt_voltage_mv, self.torso_meas_mm, self.arm_meas_mrad, self.estop_active_bit)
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
        r = cls(charge_level_code=v0, batt_voltage_mv=v1, torso_meas_mm=v2, arm_meas_mrad=v3, estop_active_bit=v4)
        return r if r.validate() else None

class PalMotionManagerClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def execute_play_motion_preset(self, cmd, *, capacity=256):
        if not isinstance(cmd, PalPlayMotionModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class PalWholeBodyTrajClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_torso_and_arm_goal(self, cmd, *, capacity=256):
        if not isinstance(cmd, PalWholeBodyJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class PalGripperTtsClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def command_gripper_and_tts(self, cmd, *, capacity=256):
        if not isinstance(cmd, PalGripperSpeechCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class PalDiagnosticsClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_battery_and_diagnostics(self, cmd, *, capacity=256):
        if not isinstance(cmd, PalControllerTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 29
MUJOCO_NV = 28
MUJOCO_NU = 14
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",PlayMotionClient::sendGoal,PlayMotionClient::cancelMotion,PlayMotionClient::isMotionAvailable,ControllerManager::switchControllers,TorsoController::sendPositionGoal,ArmController::followJointTrajectory,GripperController::setGapWidth,HeadController::pointHeadAt,TtsActionClient::speakText,BatteryMonitor::getBatteryLevel,LedManager::setColourEffect,SafetyMonitor::getEmergencyStop,PlayMotionClient::listMotions,HeadController::getHeadPosition,GripperController::getGapWidth,BatteryMonitor::getPowerSource,",
]
_NATIVE_GROUP_CHUNKS = [
    ",pal_device_msgs,play_motion_msgs,pal_interaction_msgs,",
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
