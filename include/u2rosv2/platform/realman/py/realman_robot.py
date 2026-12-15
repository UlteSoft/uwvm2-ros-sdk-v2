"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for realman."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import realman_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.realman.v1"
DEFAULT_VERSION = 131584
DEFAULT_PROFILE_ID = 1788676199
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
SAMPLE_FRAME = bytes([0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 2, 1, 2])

class Profiles:
    PROFILE_RM_ROS2_2_2_0 = 1788676199

class WireTypes:
    WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE = 1

class OfficialConstants:
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 = 6
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 = 7
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT = 100
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE = 350
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN = 1
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP = 2
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 = 2
    CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT = 1
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT = 20
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED = 500
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 = 5
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 = 10
    CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP = 0

OFFICIAL_RECORDS = (
    "rm_ros_interfaces/Jointerrorcode", "rm_ros_interfaces/msg/Jointerrorcode", "rm_ros_interfaces/msg/Movej", "rm_ros_interfaces/msg/Movel",
    "rm_ros_interfaces/msg/Movec", "rm_ros_interfaces/msg/Jointpos", "rm_ros_interfaces/msg/Gripperpick", "rm_ros_interfaces/msg/Gripperset",
    "rm_ros_interfaces/msg/Handposture", "rm_ros_interfaces/msg/Sixforce", "rm_ros_interfaces/msg/Armcurrentstate", "rm_ros_interfaces/msg/Setrealtimepush",
    "rm_ros_interfaces/msg/Stop", "rm_ros_interfaces/msg/Jointspeed", "rm_ros_interfaces/msg/Cartepos", "rm_ros_interfaces/msg/Liftstate",
    "rm_ros_interfaces/srv/Getarmstate_Request", "rm_ros_interfaces/srv/Getarmstate_Response"
)
ROUTES = (
    "/realman/read", "/realman/call", "/realman/publish"
)
FEEDBACK_ROUTES = (
    "/realman/read",
)
COMMAND_ROUTES = (
    "/realman/call", "/realman/publish"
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
_OBS_REQS = ((0, 1, _obs._S_joint_error_LE, _obs._S_joint_error_BE, False), (1, 0, _obs._S_dof_LE, _obs._S_dof_BE, False),)
_ENC_ST_0 = struct.Struct('<H')
_ENC_ST_1 = struct.Struct('<B')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, joint_error=258, dof=2):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.joint_error = joint_error
        self.dof = dof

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
        rec.joint_error = vals[0]
        rec.dof = vals[1]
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
        pos, big = self._positions[0] if self._positions else (10, False)
        _ENC_ST_0.pack_into(buf, pos, self.joint_error)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
        pos, big = self._positions[1] if self._positions else (12, False)
        _ENC_ST_1.pack_into(buf, pos, self.dof)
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

_INDEXED_OPS = ('realman.wire.encode', 'realman.wire.decode', 'realman.feedback.submit', 'realman.feedback.take', 'realman.command.submit', 'realman.command.result')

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

    def version(self): return _raw("realman.version")
    def profile(self): return _raw("realman.profile")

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
        return self._call_io("realman.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("realman.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("realman.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("realman.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("realman.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("realman.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 7
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    REALMAN_ARM_DISABLED = 0
    REALMAN_ARM_ENABLED = 1
    REALMAN_MOVE_JOINT = 1
    REALMAN_MOVE_CANFD = 2
    REALMAN_GRIPPER_RELEASE = 0
    REALMAN_GRIPPER_PICK = 1
    REALMAN_COLLISION_STAGE_2 = 2
    REALMAN_ERR_NONE = 0

class RealmanArmEnableCmd:
    MAGIC = 1464998145
    WIRE_BYTES = 24
    def __init__(self, arm_enable_bit=1, clear_err_bit=1, collision_stage=3, work_frame_idx=0, tool_frame_idx=1):
        self.arm_enable_bit = arm_enable_bit
        self.clear_err_bit = clear_err_bit
        self.collision_stage = collision_stage
        self.work_frame_idx = work_frame_idx
        self.tool_frame_idx = tool_frame_idx
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.arm_enable_bit, int) and not isinstance(self.arm_enable_bit, bool) and 0 <= self.arm_enable_bit <= 1 and isinstance(self.clear_err_bit, int) and not isinstance(self.clear_err_bit, bool) and 0 <= self.clear_err_bit <= 1 and isinstance(self.collision_stage, int) and not isinstance(self.collision_stage, bool) and 0 <= self.collision_stage <= 8 and isinstance(self.work_frame_idx, int) and not isinstance(self.work_frame_idx, bool) and 0 <= self.work_frame_idx <= 10 and isinstance(self.tool_frame_idx, int) and not isinstance(self.tool_frame_idx, bool) and 0 <= self.tool_frame_idx <= 10)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.arm_enable_bit, self.clear_err_bit, self.collision_stage, self.work_frame_idx, self.tool_frame_idx)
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
        r = cls(arm_enable_bit=v0, clear_err_bit=v1, collision_stage=v2, work_frame_idx=v3, tool_frame_idx=v4)
        return r if r.validate() else None

class RealmanMoveJServoCmd:
    MAGIC = 1464998146
    WIRE_BYTES = 24
    def __init__(self, cmd_kind_code=2, joint_idx=2, angle_mdeg=45000, speed_pct=40, follow_flag_bit=1):
        self.cmd_kind_code = cmd_kind_code
        self.joint_idx = joint_idx
        self.angle_mdeg = angle_mdeg
        self.speed_pct = speed_pct
        self.follow_flag_bit = follow_flag_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.cmd_kind_code, int) and not isinstance(self.cmd_kind_code, bool) and 1 <= self.cmd_kind_code <= 3 and isinstance(self.joint_idx, int) and not isinstance(self.joint_idx, bool) and 0 <= self.joint_idx <= 6 and isinstance(self.angle_mdeg, int) and not isinstance(self.angle_mdeg, bool) and -360000 <= self.angle_mdeg <= 360000 and isinstance(self.speed_pct, int) and not isinstance(self.speed_pct, bool) and 1 <= self.speed_pct <= 100 and isinstance(self.follow_flag_bit, int) and not isinstance(self.follow_flag_bit, bool) and 0 <= self.follow_flag_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.cmd_kind_code, self.joint_idx, self.angle_mdeg, self.speed_pct, self.follow_flag_bit)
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
        r = cls(cmd_kind_code=v0, joint_idx=v1, angle_mdeg=v2, speed_pct=v3, follow_flag_bit=v4)
        return r if r.validate() else None

class RealmanForceGripperCmd:
    MAGIC = 1464998147
    WIRE_BYTES = 24
    def __init__(self, effector_op_code=1, gripper_speed_u16=500, gripper_force_u16=350, force_zero_bit=1, hand_posture_idx=2):
        self.effector_op_code = effector_op_code
        self.gripper_speed_u16 = gripper_speed_u16
        self.gripper_force_u16 = gripper_force_u16
        self.force_zero_bit = force_zero_bit
        self.hand_posture_idx = hand_posture_idx
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.effector_op_code, int) and not isinstance(self.effector_op_code, bool) and 0 <= self.effector_op_code <= 3 and isinstance(self.gripper_speed_u16, int) and not isinstance(self.gripper_speed_u16, bool) and 1 <= self.gripper_speed_u16 <= 1000 and isinstance(self.gripper_force_u16, int) and not isinstance(self.gripper_force_u16, bool) and 50 <= self.gripper_force_u16 <= 1000 and isinstance(self.force_zero_bit, int) and not isinstance(self.force_zero_bit, bool) and 0 <= self.force_zero_bit <= 1 and isinstance(self.hand_posture_idx, int) and not isinstance(self.hand_posture_idx, bool) and 0 <= self.hand_posture_idx <= 40)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.effector_op_code, self.gripper_speed_u16, self.gripper_force_u16, self.force_zero_bit, self.hand_posture_idx)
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
        r = cls(effector_op_code=v0, gripper_speed_u16=v1, gripper_force_u16=v2, force_zero_bit=v3, hand_posture_idx=v4)
        return r if r.validate() else None

class RealmanArmTelemetry:
    MAGIC = 1464998148
    WIRE_BYTES = 24
    def __init__(self, arm_err_code=0, joint_err_mask=0, meas_angle_mdeg=44990, joint_current_ma=1600, force_fz_mn=2400):
        self.arm_err_code = arm_err_code
        self.joint_err_mask = joint_err_mask
        self.meas_angle_mdeg = meas_angle_mdeg
        self.joint_current_ma = joint_current_ma
        self.force_fz_mn = force_fz_mn
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.arm_err_code, int) and not isinstance(self.arm_err_code, bool) and 0 <= self.arm_err_code <= 65535 and isinstance(self.joint_err_mask, int) and not isinstance(self.joint_err_mask, bool) and 0 <= self.joint_err_mask <= 255 and isinstance(self.meas_angle_mdeg, int) and not isinstance(self.meas_angle_mdeg, bool) and -360000 <= self.meas_angle_mdeg <= 360000 and isinstance(self.joint_current_ma, int) and not isinstance(self.joint_current_ma, bool) and -20000 <= self.joint_current_ma <= 20000 and isinstance(self.force_fz_mn, int) and not isinstance(self.force_fz_mn, bool) and -200000 <= self.force_fz_mn <= 200000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.arm_err_code, self.joint_err_mask, self.meas_angle_mdeg, self.joint_current_ma, self.force_fz_mn)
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
        r = cls(arm_err_code=v0, joint_err_mask=v1, meas_angle_mdeg=v2, joint_current_ma=v3, force_fz_mn=v4)
        return r if r.validate() else None

class RealmanArmStateClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_arm_power_and_collision(self, cmd, *, capacity=256):
        if not isinstance(cmd, RealmanArmEnableCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class RealmanCanfdMoveClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_movej_canfd(self, cmd, *, capacity=256):
        if not isinstance(cmd, RealmanMoveJServoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class RealmanForceGripperClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def pick_gripper_and_zero_force(self, cmd, *, capacity=256):
        if not isinstance(cmd, RealmanForceGripperCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class RealmanRealtimeTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_joint_error_and_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, RealmanArmTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 6
MUJOCO_NV = 6
MUJOCO_NU = 0
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,",
]
_NATIVE_GROUP_CHUNKS = [
    ",rm_ros_interfaces,rm_driver,rm_control,",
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
