"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-sim."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import nvidia_isaac_sim_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
DEFAULT_VERSION = 262656
DEFAULT_PROFILE_ID = 3884460128
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 19
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 5, 0, 0, 0, 160, 172, 185, 3])

class Profiles:
    PROFILE_ISAAC_SIM_4_2_0 = 3884460128

class WireTypes:
    WIRE_TYPE_ROSGRAPH_MSGS_CLOCK = 1

class OfficialConstants:
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED = 0
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING = 1
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED = 2
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING = 3
    CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE = 1
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ = 240
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED = 1
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH = 4
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING = 4
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ = 60
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED = 1
    CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF = 21
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH = 4

OFFICIAL_RECORDS = (
    "rosgraph_msgs/Clock", "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock", "rosgraph_msgs/msg/Clock", "builtin_interfaces/msg/Time",
    "simulation_interfaces/msg/SimulationState", "simulation_interfaces/srv/SetSimulationState_Request", "simulation_interfaces/srv/SetSimulationState_Response", "simulation_interfaces/srv/StepSimulation_Request",
    "simulation_interfaces/srv/StepSimulation_Response", "simulation_interfaces/srv/GetEntityState_Request", "simulation_interfaces/srv/GetEntityState_Response", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/PointCloud2", "simulation_interfaces/srv/GetSimulationState_Request", "simulation_interfaces/srv/GetSimulationState_Response",
    "simulation_interfaces/srv/ResetSimulation_Request", "simulation_interfaces/srv/ResetSimulation_Response", "rosgraph_msgs/msg/TopicStatistics"
)
ROUTES = (
    "/nvidia_isaac_sim/read", "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
)
FEEDBACK_ROUTES = (
    "/nvidia_isaac_sim/read",
)
COMMAND_ROUTES = (
    "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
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
_OBS_REQS = ((0, 0, _obs._S_clock_sec_LE, _obs._S_clock_sec_BE, False), (1, 0, _obs._S_clock_nanosec_LE, _obs._S_clock_nanosec_BE, False),)
_ENC_ST_0 = struct.Struct('<i')
_ENC_ST_1 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, clock_sec=5, clock_nanosec=62500000):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.clock_sec = clock_sec
        self.clock_nanosec = clock_nanosec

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
        rec.clock_sec = vals[0]
        rec.clock_nanosec = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.clock_sec)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (8, False)
        _ENC_ST_1.pack_into(buf, pos, self.clock_nanosec)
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

_INDEXED_OPS = ('nvidia_isaac_sim.wire.encode', 'nvidia_isaac_sim.wire.decode', 'nvidia_isaac_sim.feedback.submit', 'nvidia_isaac_sim.feedback.take', 'nvidia_isaac_sim.command.submit', 'nvidia_isaac_sim.command.result')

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

    def version(self): return _raw("nvidia_isaac_sim.version")
    def profile(self): return _raw("nvidia_isaac_sim.profile")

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
        return self._call_io("nvidia_isaac_sim.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("nvidia_isaac_sim.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("nvidia_isaac_sim.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("nvidia_isaac_sim.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("nvidia_isaac_sim.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("nvidia_isaac_sim.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 8
DOMAIN_CONTROL_HZ = 240
class DomainEnums:
    ISAAC_SIM_TIMELINE_STOP = 0
    ISAAC_SIM_TIMELINE_PLAY = 1
    ISAAC_SIM_TIMELINE_PAUSE = 2
    ISAAC_SIM_CTRL_POSITION = 1
    ISAAC_SIM_CTRL_VELOCITY = 2
    ISAAC_SIM_SENSOR_RGBD = 1
    ISAAC_SIM_PHYSX_GPU = 1
    ISAAC_SIM_STEP_OK = 0

class IsaacSimStepModeCmd:
    MAGIC = 1464997633
    WIRE_BYTES = 24
    def __init__(self, timeline_state_code=1, physx_gpu_bit=1, physics_dt_us=4166, substeps_cnt=2, step_frames_cnt=1):
        self.timeline_state_code = timeline_state_code
        self.physx_gpu_bit = physx_gpu_bit
        self.physics_dt_us = physics_dt_us
        self.substeps_cnt = substeps_cnt
        self.step_frames_cnt = step_frames_cnt
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.timeline_state_code, int) and not isinstance(self.timeline_state_code, bool) and 0 <= self.timeline_state_code <= 3 and isinstance(self.physx_gpu_bit, int) and not isinstance(self.physx_gpu_bit, bool) and 0 <= self.physx_gpu_bit <= 1 and isinstance(self.physics_dt_us, int) and not isinstance(self.physics_dt_us, bool) and 1000 <= self.physics_dt_us <= 50000 and isinstance(self.substeps_cnt, int) and not isinstance(self.substeps_cnt, bool) and 1 <= self.substeps_cnt <= 32 and isinstance(self.step_frames_cnt, int) and not isinstance(self.step_frames_cnt, bool) and 0 <= self.step_frames_cnt <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.timeline_state_code, self.physx_gpu_bit, self.physics_dt_us, self.substeps_cnt, self.step_frames_cnt)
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
        r = cls(timeline_state_code=v0, physx_gpu_bit=v1, physics_dt_us=v2, substeps_cnt=v3, step_frames_cnt=v4)
        return r if r.validate() else None

class IsaacSimArticulationCmd:
    MAGIC = 1464997634
    WIRE_BYTES = 24
    def __init__(self, drive_mode_code=1, joint_index=3, target_pos_mrad=785, target_vel_mrad_s=1200, max_effort_mnm=25000):
        self.drive_mode_code = drive_mode_code
        self.joint_index = joint_index
        self.target_pos_mrad = target_pos_mrad
        self.target_vel_mrad_s = target_vel_mrad_s
        self.max_effort_mnm = max_effort_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.drive_mode_code, int) and not isinstance(self.drive_mode_code, bool) and 1 <= self.drive_mode_code <= 3 and isinstance(self.joint_index, int) and not isinstance(self.joint_index, bool) and 0 <= self.joint_index <= 31 and isinstance(self.target_pos_mrad, int) and not isinstance(self.target_pos_mrad, bool) and -3142 <= self.target_pos_mrad <= 3142 and isinstance(self.target_vel_mrad_s, int) and not isinstance(self.target_vel_mrad_s, bool) and -8000 <= self.target_vel_mrad_s <= 8000 and isinstance(self.max_effort_mnm, int) and not isinstance(self.max_effort_mnm, bool) and 0 <= self.max_effort_mnm <= 200000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.drive_mode_code, self.joint_index, self.target_pos_mrad, self.target_vel_mrad_s, self.max_effort_mnm)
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
        r = cls(drive_mode_code=v0, joint_index=v1, target_pos_mrad=v2, target_vel_mrad_s=v3, max_effort_mnm=v4)
        return r if r.validate() else None

class IsaacSimSensorRigCmd:
    MAGIC = 1464997635
    WIRE_BYTES = 24
    def __init__(self, rtx_lidar_enable=1, rgbd_camera_enable=1, render_width_px=640, render_height_px=480, publish_fps_hz=30):
        self.rtx_lidar_enable = rtx_lidar_enable
        self.rgbd_camera_enable = rgbd_camera_enable
        self.render_width_px = render_width_px
        self.render_height_px = render_height_px
        self.publish_fps_hz = publish_fps_hz
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rtx_lidar_enable, int) and not isinstance(self.rtx_lidar_enable, bool) and 0 <= self.rtx_lidar_enable <= 1 and isinstance(self.rgbd_camera_enable, int) and not isinstance(self.rgbd_camera_enable, bool) and 0 <= self.rgbd_camera_enable <= 1 and isinstance(self.render_width_px, int) and not isinstance(self.render_width_px, bool) and 64 <= self.render_width_px <= 1920 and isinstance(self.render_height_px, int) and not isinstance(self.render_height_px, bool) and 64 <= self.render_height_px <= 1080 and isinstance(self.publish_fps_hz, int) and not isinstance(self.publish_fps_hz, bool) and 5 <= self.publish_fps_hz <= 120)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rtx_lidar_enable, self.rgbd_camera_enable, self.render_width_px, self.render_height_px, self.publish_fps_hz)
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
        r = cls(rtx_lidar_enable=v0, rgbd_camera_enable=v1, render_width_px=v2, render_height_px=v3, publish_fps_hz=v4)
        return r if r.validate() else None

class IsaacSimPhysicsTelemetry:
    MAGIC = 1464997636
    WIRE_BYTES = 24
    def __init__(self, timeline_state_code=1, sim_sec=42, sim_subsec_us=50000, physx_step_us=1250, active_contacts=4):
        self.timeline_state_code = timeline_state_code
        self.sim_sec = sim_sec
        self.sim_subsec_us = sim_subsec_us
        self.physx_step_us = physx_step_us
        self.active_contacts = active_contacts
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.timeline_state_code, int) and not isinstance(self.timeline_state_code, bool) and 0 <= self.timeline_state_code <= 3 and isinstance(self.sim_sec, int) and not isinstance(self.sim_sec, bool) and 0 <= self.sim_sec <= 8640000 and isinstance(self.sim_subsec_us, int) and not isinstance(self.sim_subsec_us, bool) and 0 <= self.sim_subsec_us <= 999999 and isinstance(self.physx_step_us, int) and not isinstance(self.physx_step_us, bool) and 10 <= self.physx_step_us <= 50000 and isinstance(self.active_contacts, int) and not isinstance(self.active_contacts, bool) and 0 <= self.active_contacts <= 10000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.timeline_state_code, self.sim_sec, self.sim_subsec_us, self.physx_step_us, self.active_contacts)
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
        r = cls(timeline_state_code=v0, sim_sec=v1, sim_subsec_us=v2, physx_step_us=v3, active_contacts=v4)
        return r if r.validate() else None

class IsaacSimTimelineClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_simulation_timeline(self, cmd, *, capacity=256):
        if not isinstance(cmd, IsaacSimStepModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class IsaacSimArticulationClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def command_articulation_joints(self, cmd, *, capacity=256):
        if not isinstance(cmd, IsaacSimArticulationCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class IsaacSimSensorCaptureClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def configure_rtx_sensor_rig(self, cmd, *, capacity=256):
        if not isinstance(cmd, IsaacSimSensorRigCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class IsaacSimPhysicsTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_sim_clock_telemetry(self, cmd, *, capacity=256):
        if not isinstance(cmd, IsaacSimPhysicsTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 28
MUJOCO_NV = 27
MUJOCO_NU = 21
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,",
]
_NATIVE_GROUP_CHUNKS = [
    ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,",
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
