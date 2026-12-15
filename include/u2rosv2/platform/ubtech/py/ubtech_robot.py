"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for ubtech."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import ubtech_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ubtech.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 4288009472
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
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 64, 63, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0])

class Profiles:
    PROFILE_TK_SDK_1_0_0 = 4288009472

class WireTypes:
    WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE = 1

class OfficialConstants:
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND = 0
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK = 1
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH = 2
    CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT = 0
    CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT = 1
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION = 1
    CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON = 1
    CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED = 1
    CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP = 3
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY = 2
    CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE = 3
    CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF = 0
    CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE = 0

OFFICIAL_RECORDS = (
    "grab_demo_msgs/GraspCandidate", "grab_demo_msgs/msg/GraspCandidate", "walker_msgs/msg/JointState", "walker_msgs/msg/JointCommand",
    "walker_msgs/msg/WalkCommand", "walker_msgs/msg/HandStatus", "walker_msgs/msg/PowerState", "walker_msgs/srv/TaskCall_Request",
    "walker_msgs/srv/TaskCall_Response", "walker_msgs/srv/GetGaitState_Request", "walker_msgs/srv/GetGaitState_Response", "walker_msgs/msg/BimanualPose",
    "walker_msgs/msg/ImuFeedback", "walker_msgs/srv/SetControlMode_Request", "walker_msgs/srv/SetControlMode_Response", "walker_msgs/msg/WalkStatus",
    "walker_msgs/msg/DualArmTrajectory", "walker_msgs/msg/GripperStatus"
)
ROUTES = (
    "/ubtech/read", "/ubtech/call", "/ubtech/publish"
)
FEEDBACK_ROUTES = (
    "/ubtech/read",
)
COMMAND_ROUTES = (
    "/ubtech/call", "/ubtech/publish"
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
_OBS_REQS = ((14, 0, _obs._S_confidence_LE, _obs._S_confidence_BE, False), (8, 0, _obs._S_pose_pose_position_z_LE, _obs._S_pose_pose_position_z_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<d')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, confidence=0.75, pose_pose_position_z=0.125):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.confidence = confidence
        self.pose_pose_position_z = pose_pose_position_z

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
        rec.confidence = vals[0]
        rec.pose_pose_position_z = vals[1]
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
        pos, big = self._positions[0] if self._positions else (112, False)
        _ENC_ST_0.pack_into(buf, pos, self.confidence)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (60, False)
        _ENC_ST_1.pack_into(buf, pos, self.pose_pose_position_z)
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

_INDEXED_OPS = ('ubtech.wire.encode', 'ubtech.wire.decode', 'ubtech.feedback.submit', 'ubtech.feedback.take', 'ubtech.command.submit', 'ubtech.command.result')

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

    def version(self): return _raw("ubtech.version")
    def profile(self): return _raw("ubtech.profile")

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
        return self._call_io("ubtech.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("ubtech.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("ubtech.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("ubtech.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("ubtech.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("ubtech.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 32
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    WALKER_GAIT_STAND = 0
    WALKER_GAIT_WALK = 1
    WALKER_GAIT_CROUCH = 2
    WALKER_LIMB_UPPER = 1
    WALKER_LIMB_LOWER = 2
    WALKER_HAND_LEFT = 0
    WALKER_HAND_RIGHT = 1
    WALKER_SERVO_ENABLED = 1

class WalkerGaitModeCmd:
    MAGIC = 1464999681
    WIRE_BYTES = 24
    def __init__(self, gait_mode_code=1, servo_power_bit=1, walk_step_hz_x10=15, step_length_mm=220, watchdog_ms=100):
        self.gait_mode_code = gait_mode_code
        self.servo_power_bit = servo_power_bit
        self.walk_step_hz_x10 = walk_step_hz_x10
        self.step_length_mm = step_length_mm
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gait_mode_code, int) and not isinstance(self.gait_mode_code, bool) and 0 <= self.gait_mode_code <= 5 and isinstance(self.servo_power_bit, int) and not isinstance(self.servo_power_bit, bool) and 0 <= self.servo_power_bit <= 1 and isinstance(self.walk_step_hz_x10, int) and not isinstance(self.walk_step_hz_x10, bool) and 5 <= self.walk_step_hz_x10 <= 30 and isinstance(self.step_length_mm, int) and not isinstance(self.step_length_mm, bool) and 0 <= self.step_length_mm <= 450 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 10 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gait_mode_code, self.servo_power_bit, self.walk_step_hz_x10, self.step_length_mm, self.watchdog_ms)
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
        r = cls(gait_mode_code=v0, servo_power_bit=v1, walk_step_hz_x10=v2, step_length_mm=v3, watchdog_ms=v4)
        return r if r.validate() else None

class WalkerLimbJointCmd:
    MAGIC = 1464999682
    WIRE_BYTES = 24
    def __init__(self, limb_group_code=1, joint_index=6, pos_q_mrad=480, vel_dq_mrad_s=950, stiffness_permille=750):
        self.limb_group_code = limb_group_code
        self.joint_index = joint_index
        self.pos_q_mrad = pos_q_mrad
        self.vel_dq_mrad_s = vel_dq_mrad_s
        self.stiffness_permille = stiffness_permille
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.limb_group_code, int) and not isinstance(self.limb_group_code, bool) and 1 <= self.limb_group_code <= 2 and isinstance(self.joint_index, int) and not isinstance(self.joint_index, bool) and 0 <= self.joint_index <= 31 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -3142 <= self.pos_q_mrad <= 3142 and isinstance(self.vel_dq_mrad_s, int) and not isinstance(self.vel_dq_mrad_s, bool) and -6000 <= self.vel_dq_mrad_s <= 6000 and isinstance(self.stiffness_permille, int) and not isinstance(self.stiffness_permille, bool) and 0 <= self.stiffness_permille <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.limb_group_code, self.joint_index, self.pos_q_mrad, self.vel_dq_mrad_s, self.stiffness_permille)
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
        r = cls(limb_group_code=v0, joint_index=v1, pos_q_mrad=v2, vel_dq_mrad_s=v3, stiffness_permille=v4)
        return r if r.validate() else None

class WalkerHandGraspCmd:
    MAGIC = 1464999683
    WIRE_BYTES = 24
    def __init__(self, hand_side_code=1, candidate_score_permille=880, grasp_width_um=48000, grasp_force_mn=12000, object_class_id=12):
        self.hand_side_code = hand_side_code
        self.candidate_score_permille = candidate_score_permille
        self.grasp_width_um = grasp_width_um
        self.grasp_force_mn = grasp_force_mn
        self.object_class_id = object_class_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.hand_side_code, int) and not isinstance(self.hand_side_code, bool) and 0 <= self.hand_side_code <= 1 and isinstance(self.candidate_score_permille, int) and not isinstance(self.candidate_score_permille, bool) and 0 <= self.candidate_score_permille <= 1000 and isinstance(self.grasp_width_um, int) and not isinstance(self.grasp_width_um, bool) and 0 <= self.grasp_width_um <= 95000 and isinstance(self.grasp_force_mn, int) and not isinstance(self.grasp_force_mn, bool) and 500 <= self.grasp_force_mn <= 30000 and isinstance(self.object_class_id, int) and not isinstance(self.object_class_id, bool) and 0 <= self.object_class_id <= 10000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.hand_side_code, self.candidate_score_permille, self.grasp_width_um, self.grasp_force_mn, self.object_class_id)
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
        r = cls(hand_side_code=v0, candidate_score_permille=v1, grasp_width_um=v2, grasp_force_mn=v3, object_class_id=v4)
        return r if r.validate() else None

class WalkerHumanoidTelemetry:
    MAGIC = 1464999684
    WIRE_BYTES = 24
    def __init__(self, gait_mode_code=1, batt_soc_pct=84, joint_q_mrad=479, servo_temp_mc=39500, grasp_contact_bit=1):
        self.gait_mode_code = gait_mode_code
        self.batt_soc_pct = batt_soc_pct
        self.joint_q_mrad = joint_q_mrad
        self.servo_temp_mc = servo_temp_mc
        self.grasp_contact_bit = grasp_contact_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gait_mode_code, int) and not isinstance(self.gait_mode_code, bool) and 0 <= self.gait_mode_code <= 5 and isinstance(self.batt_soc_pct, int) and not isinstance(self.batt_soc_pct, bool) and 0 <= self.batt_soc_pct <= 100 and isinstance(self.joint_q_mrad, int) and not isinstance(self.joint_q_mrad, bool) and -3142 <= self.joint_q_mrad <= 3142 and isinstance(self.servo_temp_mc, int) and not isinstance(self.servo_temp_mc, bool) and 0 <= self.servo_temp_mc <= 90000 and isinstance(self.grasp_contact_bit, int) and not isinstance(self.grasp_contact_bit, bool) and 0 <= self.grasp_contact_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gait_mode_code, self.batt_soc_pct, self.joint_q_mrad, self.servo_temp_mc, self.grasp_contact_bit)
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
        r = cls(gait_mode_code=v0, batt_soc_pct=v1, joint_q_mrad=v2, servo_temp_mc=v3, grasp_contact_bit=v4)
        return r if r.validate() else None

class WalkerGaitLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def switch_walker_gait_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, WalkerGaitModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WalkerLimbMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_limb_joint_target(self, cmd, *, capacity=256):
        if not isinstance(cmd, WalkerLimbJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WalkerHandGraspClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def execute_grasp_candidate(self, cmd, *, capacity=256):
        if not isinstance(cmd, WalkerHandGraspCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class WalkerHumanoidTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_walker_telemetry(self, cmd, *, capacity=256):
        if not isinstance(cmd, WalkerHumanoidTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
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
    ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,",
]
_NATIVE_GROUP_CHUNKS = [
    ",grab_demo_msgs,walker_msgs,tk_sdk,",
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
