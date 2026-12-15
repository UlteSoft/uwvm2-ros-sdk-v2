"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-groot."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import nvidia_groot_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 3366076661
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
SAMPLE_FRAME = bytes([0, 0, 0, 0, 0, 0, 0, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 64, 63, 0, 0, 0, 0, 0, 0, 128, 190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

class Profiles:
    PROFILE_GROOT_1_0_0 = 3366076661

class WireTypes:
    WIRE_TYPE_DROID_OBSERVATION_STATE = 1

class OfficialConstants:
    CONST_GR00T_EMBODIMENTTAG_GR1 = 1
    CONST_GR00T_EMBODIMENTTAG_OXE_DROID = 2
    CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT = 31
    CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON = 16
    CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST = 4
    CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES = 68
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE = 1
    CONST_GR00T_ACTIONCHUNK_MAX_DOF = 32
    CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID = 24
    CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 = 28
    CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS = 16
    CONST_GR00T_POLICYMETADATA_INFERENCE_HZ = 50
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE = 0

OFFICIAL_RECORDS = (
    "DROID observation.state", "gr00t/ObservationBatch", "gr00t/ActionChunk", "gr00t/PolicyMetadata",
    "gr00t/EmbodimentTag", "gr00t/VideoFrameToken", "gr00t/LanguageInstruction", "gr00t/ProprioState32",
    "gr00t/ActionHorizon16", "gr00t/SafetyActionClamp", "gr00t/GetActionRequest", "gr00t/GetActionResponse",
    "gr00t/EmbodimentStats", "gr00t/ModalityConfig", "gr00t/JointStateFrame", "gr00t/DenoisingSchedule",
    "gr00t/ResetPolicyRequest", "gr00t/ResetPolicyResponse"
)
ROUTES = (
    "/nvidia_groot/read", "/nvidia_groot/publish", "/nvidia_groot/call"
)
FEEDBACK_ROUTES = (
    "/nvidia_groot/read",
)
COMMAND_ROUTES = (
    "/nvidia_groot/publish", "/nvidia_groot/call"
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
_OBS_REQS = ((0, 1, _obs._S_eef_9d_LE, _obs._S_eef_9d_BE, False), (1, 0, _obs._S_gripper_position_LE, _obs._S_gripper_position_BE, False), (2, 1, _obs._S_joint_position_LE, _obs._S_joint_position_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, eef_9d=0.125, gripper_position=0.75, joint_position=-0.25):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.eef_9d = eef_9d
        self.gripper_position = gripper_position
        self.joint_position = joint_position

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
        rec.eef_9d = vals[0]
        rec.gripper_position = vals[1]
        rec.joint_position = vals[2]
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
        _ENC_ST_0.pack_into(buf, pos, self.eef_9d)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (36, False)
        _ENC_ST_1.pack_into(buf, pos, self.gripper_position)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (44, False)
        _ENC_ST_2.pack_into(buf, pos, self.joint_position)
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

_INDEXED_OPS = ('nvidia_groot.wire.encode', 'nvidia_groot.wire.decode', 'nvidia_groot.feedback.submit', 'nvidia_groot.feedback.take', 'nvidia_groot.command.submit', 'nvidia_groot.command.result')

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

    def version(self): return _raw("nvidia_groot.version")
    def profile(self): return _raw("nvidia_groot.profile")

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
        return self._call_io("nvidia_groot.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("nvidia_groot.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("nvidia_groot.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("nvidia_groot.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("nvidia_groot.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("nvidia_groot.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 16
DOMAIN_CONTROL_HZ = 100
class DomainEnums:
    GROOT_POLICY_IDLE = 0
    GROOT_POLICY_WARMUP = 1
    GROOT_POLICY_INFER = 2
    GROOT_EMBODIMENT_GR1 = 1
    GROOT_EMBODIMENT_FRANKA = 2
    GROOT_DIFFUSION_STEPS_4 = 4
    GROOT_CHUNK_READY = 1
    GROOT_SAFETY_CLAMP_ON = 1

class GrootPolicyConfigCmd:
    MAGIC = 1464997121
    WIRE_BYTES = 24
    def __init__(self, policy_mode_code=2, embodiment_id=1, denoising_steps=4, action_horizon=16, safety_clamp_bit=1):
        self.policy_mode_code = policy_mode_code
        self.embodiment_id = embodiment_id
        self.denoising_steps = denoising_steps
        self.action_horizon = action_horizon
        self.safety_clamp_bit = safety_clamp_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.policy_mode_code, int) and not isinstance(self.policy_mode_code, bool) and 0 <= self.policy_mode_code <= 3 and isinstance(self.embodiment_id, int) and not isinstance(self.embodiment_id, bool) and 1 <= self.embodiment_id <= 16 and isinstance(self.denoising_steps, int) and not isinstance(self.denoising_steps, bool) and 1 <= self.denoising_steps <= 16 and isinstance(self.action_horizon, int) and not isinstance(self.action_horizon, bool) and 1 <= self.action_horizon <= 32 and isinstance(self.safety_clamp_bit, int) and not isinstance(self.safety_clamp_bit, bool) and 0 <= self.safety_clamp_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.policy_mode_code, self.embodiment_id, self.denoising_steps, self.action_horizon, self.safety_clamp_bit)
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
        r = cls(policy_mode_code=v0, embodiment_id=v1, denoising_steps=v2, action_horizon=v3, safety_clamp_bit=v4)
        return r if r.validate() else None

class GrootActionChunkCmd:
    MAGIC = 1464997122
    WIRE_BYTES = 24
    def __init__(self, horizon_step_idx=0, dof_channel_idx=2, delta_q_mrad=85, eef_vel_mm_s=220, confidence_permille=940):
        self.horizon_step_idx = horizon_step_idx
        self.dof_channel_idx = dof_channel_idx
        self.delta_q_mrad = delta_q_mrad
        self.eef_vel_mm_s = eef_vel_mm_s
        self.confidence_permille = confidence_permille
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.horizon_step_idx, int) and not isinstance(self.horizon_step_idx, bool) and 0 <= self.horizon_step_idx <= 15 and isinstance(self.dof_channel_idx, int) and not isinstance(self.dof_channel_idx, bool) and 0 <= self.dof_channel_idx <= 15 and isinstance(self.delta_q_mrad, int) and not isinstance(self.delta_q_mrad, bool) and -500 <= self.delta_q_mrad <= 500 and isinstance(self.eef_vel_mm_s, int) and not isinstance(self.eef_vel_mm_s, bool) and -800 <= self.eef_vel_mm_s <= 800 and isinstance(self.confidence_permille, int) and not isinstance(self.confidence_permille, bool) and 100 <= self.confidence_permille <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.horizon_step_idx, self.dof_channel_idx, self.delta_q_mrad, self.eef_vel_mm_s, self.confidence_permille)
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
        r = cls(horizon_step_idx=v0, dof_channel_idx=v1, delta_q_mrad=v2, eef_vel_mm_s=v3, confidence_permille=v4)
        return r if r.validate() else None

class GrootObservationTokenCmd:
    MAGIC = 1464997123
    WIRE_BYTES = 24
    def __init__(self, camera_rig_mask=3, img_width_px=224, img_height_px=224, proprio_dim=17, prompt_hash_id=4201):
        self.camera_rig_mask = camera_rig_mask
        self.img_width_px = img_width_px
        self.img_height_px = img_height_px
        self.proprio_dim = proprio_dim
        self.prompt_hash_id = prompt_hash_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.camera_rig_mask, int) and not isinstance(self.camera_rig_mask, bool) and 1 <= self.camera_rig_mask <= 15 and isinstance(self.img_width_px, int) and not isinstance(self.img_width_px, bool) and 64 <= self.img_width_px <= 1280 and isinstance(self.img_height_px, int) and not isinstance(self.img_height_px, bool) and 64 <= self.img_height_px <= 720 and isinstance(self.proprio_dim, int) and not isinstance(self.proprio_dim, bool) and 7 <= self.proprio_dim <= 64 and isinstance(self.prompt_hash_id, int) and not isinstance(self.prompt_hash_id, bool) and 1 <= self.prompt_hash_id <= 999999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.camera_rig_mask, self.img_width_px, self.img_height_px, self.proprio_dim, self.prompt_hash_id)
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
        r = cls(camera_rig_mask=v0, img_width_px=v1, img_height_px=v2, proprio_dim=v3, prompt_hash_id=v4)
        return r if r.validate() else None

class GrootInferenceTelemetry:
    MAGIC = 1464997124
    WIRE_BYTES = 24
    def __init__(self, policy_state_code=2, infer_latency_us=14500, active_horizon_len=16, proprio_q_mrad=410, clamp_triggered_bit=0):
        self.policy_state_code = policy_state_code
        self.infer_latency_us = infer_latency_us
        self.active_horizon_len = active_horizon_len
        self.proprio_q_mrad = proprio_q_mrad
        self.clamp_triggered_bit = clamp_triggered_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.policy_state_code, int) and not isinstance(self.policy_state_code, bool) and 0 <= self.policy_state_code <= 3 and isinstance(self.infer_latency_us, int) and not isinstance(self.infer_latency_us, bool) and 100 <= self.infer_latency_us <= 100000 and isinstance(self.active_horizon_len, int) and not isinstance(self.active_horizon_len, bool) and 1 <= self.active_horizon_len <= 32 and isinstance(self.proprio_q_mrad, int) and not isinstance(self.proprio_q_mrad, bool) and -3142 <= self.proprio_q_mrad <= 3142 and isinstance(self.clamp_triggered_bit, int) and not isinstance(self.clamp_triggered_bit, bool) and 0 <= self.clamp_triggered_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.policy_state_code, self.infer_latency_us, self.active_horizon_len, self.proprio_q_mrad, self.clamp_triggered_bit)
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
        r = cls(policy_state_code=v0, infer_latency_us=v1, active_horizon_len=v2, proprio_q_mrad=v3, clamp_triggered_bit=v4)
        return r if r.validate() else None

class GrootPolicyLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def load_and_warmup_policy(self, cmd, *, capacity=256):
        if not isinstance(cmd, GrootPolicyConfigCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class GrootActionChunkClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def validate_and_dispatch_action_chunk(self, cmd, *, capacity=256):
        if not isinstance(cmd, GrootActionChunkCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class GrootObservationTokenClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def encode_multi_modal_observation(self, cmd, *, capacity=256):
        if not isinstance(cmd, GrootObservationTokenCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class GrootInferenceTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def monitor_policy_latency(self, cmd, *, capacity=256):
        if not isinstance(cmd, GrootInferenceTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 36
MUJOCO_NV = 35
MUJOCO_NU = 29
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,",
]
_NATIVE_GROUP_CHUNKS = [
    ",gr00t.model.policy,gr00t.eval.service,DROID,",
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
