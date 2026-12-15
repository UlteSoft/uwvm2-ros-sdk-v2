"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-ros."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import nvidia_isaac_ros_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
DEFAULT_VERSION = 196864
DEFAULT_PROFILE_ID = 3259767355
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
SAMPLE_FRAME = bytes([0, 1, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 128, 2, 0, 0])

class Profiles:
    PROFILE_ISAAC_ROS_3_1_0 = 3259767355

class WireTypes:
    WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE = 1

class OfficialConstants:
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN = 0
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS = 1
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED = 2
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 = 9
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 = 2
    CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST = 1000
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT = 2
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED = 1
    CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST = 3
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 = 10
    CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 = 5
    CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED = 0
    CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST = 0

OFFICIAL_RECORDS = (
    "isaac_ros_tensor_list_interfaces/TensorShape", "isaac_ros_tensor_list_interfaces/msg/TensorShape", "isaac_ros_tensor_list_interfaces/msg/Tensor", "isaac_ros_tensor_list_interfaces/msg/TensorList",
    "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus", "isaac_ros_visual_slam_interfaces/srv/Reset_Request", "isaac_ros_visual_slam_interfaces/srv/Reset_Response", "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request",
    "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagDetection", "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray", "nvblox_msgs/msg/DistanceMapSlice",
    "nvblox_msgs/msg/Mesh", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response", "nvblox_msgs/srv/FilePath_Request",
    "nvblox_msgs/srv/FilePath_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagInfo"
)
ROUTES = (
    "/nvidia_isaac_ros/read", "/nvidia_isaac_ros/call", "/nvidia_isaac_ros/publish"
)
FEEDBACK_ROUTES = (
    "/nvidia_isaac_ros/read",
)
COMMAND_ROUTES = (
    "/nvidia_isaac_ros/call", "/nvidia_isaac_ros/publish"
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
_OBS_REQS = ((0, 0, _obs._S_rank_LE, _obs._S_rank_BE, False), (1, 1, _obs._S_dims_LE, _obs._S_dims_BE, False),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, rank=2, dims=640):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.rank = rank
        self.dims = dims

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
        rec.rank = vals[0]
        rec.dims = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.rank)
        pos, big = self._positions[1] if self._positions else (16, False)
        _ENC_ST_1.pack_into(buf, pos, self.dims)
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

_INDEXED_OPS = ('nvidia_isaac_ros.wire.encode', 'nvidia_isaac_ros.wire.decode', 'nvidia_isaac_ros.feedback.submit', 'nvidia_isaac_ros.feedback.take', 'nvidia_isaac_ros.command.submit', 'nvidia_isaac_ros.command.result')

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

    def version(self): return _raw("nvidia_isaac_ros.version")
    def profile(self): return _raw("nvidia_isaac_ros.profile")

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
        return self._call_io("nvidia_isaac_ros.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("nvidia_isaac_ros.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("nvidia_isaac_ros.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("nvidia_isaac_ros.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("nvidia_isaac_ros.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("nvidia_isaac_ros.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 8
DOMAIN_CONTROL_HZ = 120
class DomainEnums:
    NITROS_GRAPH_UNCONFIGURED = 1
    NITROS_GRAPH_ACTIVE = 3
    NITROS_GPU_ZERO_COPY = 1
    VSLAM_TRACKING_OK = 1
    VSLAM_TRACKING_LOST = 2
    NVBLOX_ESDF_READY = 1
    APRILTAG_DETECTOR_ON = 1
    ISAAC_ROS_SUCCESS = 0

class NitrosGraphConfigCmd:
    MAGIC = 1464997377
    WIRE_BYTES = 24
    def __init__(self, graph_state_req=3, zero_copy_gpu_bit=1, pool_slots_cnt=32, cuda_device_idx=0, fps_target_hz=60):
        self.graph_state_req = graph_state_req
        self.zero_copy_gpu_bit = zero_copy_gpu_bit
        self.pool_slots_cnt = pool_slots_cnt
        self.cuda_device_idx = cuda_device_idx
        self.fps_target_hz = fps_target_hz
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.graph_state_req, int) and not isinstance(self.graph_state_req, bool) and 1 <= self.graph_state_req <= 4 and isinstance(self.zero_copy_gpu_bit, int) and not isinstance(self.zero_copy_gpu_bit, bool) and 0 <= self.zero_copy_gpu_bit <= 1 and isinstance(self.pool_slots_cnt, int) and not isinstance(self.pool_slots_cnt, bool) and 4 <= self.pool_slots_cnt <= 128 and isinstance(self.cuda_device_idx, int) and not isinstance(self.cuda_device_idx, bool) and 0 <= self.cuda_device_idx <= 7 and isinstance(self.fps_target_hz, int) and not isinstance(self.fps_target_hz, bool) and 10 <= self.fps_target_hz <= 240)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.graph_state_req, self.zero_copy_gpu_bit, self.pool_slots_cnt, self.cuda_device_idx, self.fps_target_hz)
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
        r = cls(graph_state_req=v0, zero_copy_gpu_bit=v1, pool_slots_cnt=v2, cuda_device_idx=v3, fps_target_hz=v4)
        return r if r.validate() else None

class VisualSlamPoseQueryCmd:
    MAGIC = 1464997378
    WIRE_BYTES = 24
    def __init__(self, tracking_op_code=1, imu_fusion_bit=1, init_x_mm=0, init_y_mm=0, init_yaw_mrad=0):
        self.tracking_op_code = tracking_op_code
        self.imu_fusion_bit = imu_fusion_bit
        self.init_x_mm = init_x_mm
        self.init_y_mm = init_y_mm
        self.init_yaw_mrad = init_yaw_mrad
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.tracking_op_code, int) and not isinstance(self.tracking_op_code, bool) and 0 <= self.tracking_op_code <= 4 and isinstance(self.imu_fusion_bit, int) and not isinstance(self.imu_fusion_bit, bool) and 0 <= self.imu_fusion_bit <= 1 and isinstance(self.init_x_mm, int) and not isinstance(self.init_x_mm, bool) and -100000 <= self.init_x_mm <= 100000 and isinstance(self.init_y_mm, int) and not isinstance(self.init_y_mm, bool) and -100000 <= self.init_y_mm <= 100000 and isinstance(self.init_yaw_mrad, int) and not isinstance(self.init_yaw_mrad, bool) and -3142 <= self.init_yaw_mrad <= 3142)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.tracking_op_code, self.imu_fusion_bit, self.init_x_mm, self.init_y_mm, self.init_yaw_mrad)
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
        r = cls(tracking_op_code=v0, imu_fusion_bit=v1, init_x_mm=v2, init_y_mm=v3, init_yaw_mrad=v4)
        return r if r.validate() else None

class NvbloxMeshSliceCmd:
    MAGIC = 1464997379
    WIRE_BYTES = 24
    def __init__(self, esdf_slice_enable=1, voxel_size_mm=50, slice_height_mm=450, clear_radius_mm=8000, mesh_rate_hz=10):
        self.esdf_slice_enable = esdf_slice_enable
        self.voxel_size_mm = voxel_size_mm
        self.slice_height_mm = slice_height_mm
        self.clear_radius_mm = clear_radius_mm
        self.mesh_rate_hz = mesh_rate_hz
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.esdf_slice_enable, int) and not isinstance(self.esdf_slice_enable, bool) and 0 <= self.esdf_slice_enable <= 1 and isinstance(self.voxel_size_mm, int) and not isinstance(self.voxel_size_mm, bool) and 10 <= self.voxel_size_mm <= 500 and isinstance(self.slice_height_mm, int) and not isinstance(self.slice_height_mm, bool) and -500 <= self.slice_height_mm <= 3000 and isinstance(self.clear_radius_mm, int) and not isinstance(self.clear_radius_mm, bool) and 500 <= self.clear_radius_mm <= 50000 and isinstance(self.mesh_rate_hz, int) and not isinstance(self.mesh_rate_hz, bool) and 1 <= self.mesh_rate_hz <= 60)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.esdf_slice_enable, self.voxel_size_mm, self.slice_height_mm, self.clear_radius_mm, self.mesh_rate_hz)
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
        r = cls(esdf_slice_enable=v0, voxel_size_mm=v1, slice_height_mm=v2, clear_radius_mm=v3, mesh_rate_hz=v4)
        return r if r.validate() else None

class NitrosPerfTelemetry:
    MAGIC = 1464997380
    WIRE_BYTES = 24
    def __init__(self, vslam_state_code=1, tracked_features=420, tensor_height_px=480, tensor_width_px=640, pipeline_lat_us=4800):
        self.vslam_state_code = vslam_state_code
        self.tracked_features = tracked_features
        self.tensor_height_px = tensor_height_px
        self.tensor_width_px = tensor_width_px
        self.pipeline_lat_us = pipeline_lat_us
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.vslam_state_code, int) and not isinstance(self.vslam_state_code, bool) and 0 <= self.vslam_state_code <= 4 and isinstance(self.tracked_features, int) and not isinstance(self.tracked_features, bool) and 0 <= self.tracked_features <= 8192 and isinstance(self.tensor_height_px, int) and not isinstance(self.tensor_height_px, bool) and 64 <= self.tensor_height_px <= 4096 and isinstance(self.tensor_width_px, int) and not isinstance(self.tensor_width_px, bool) and 64 <= self.tensor_width_px <= 4096 and isinstance(self.pipeline_lat_us, int) and not isinstance(self.pipeline_lat_us, bool) and 100 <= self.pipeline_lat_us <= 100000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.vslam_state_code, self.tracked_features, self.tensor_height_px, self.tensor_width_px, self.pipeline_lat_us)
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
        r = cls(vslam_state_code=v0, tracked_features=v1, tensor_height_px=v2, tensor_width_px=v3, pipeline_lat_us=v4)
        return r if r.validate() else None

class NitrosGraphLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def activate_nitros_pipeline(self, cmd, *, capacity=256):
        if not isinstance(cmd, NitrosGraphConfigCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class VisualSlamTrackingClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def run_visual_slam_reset(self, cmd, *, capacity=256):
        if not isinstance(cmd, VisualSlamPoseQueryCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class NvbloxReconstructionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def update_nvblox_esdf_slice(self, cmd, *, capacity=256):
        if not isinstance(cmd, NvbloxMeshSliceCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class NitrosPerfTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_tensor_and_slam_metrics(self, cmd, *, capacity=256):
        if not isinstance(cmd, NitrosPerfTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 7
MUJOCO_NV = 7
MUJOCO_NU = 7
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,",
]
_NATIVE_GROUP_CHUNKS = [
    ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,",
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
