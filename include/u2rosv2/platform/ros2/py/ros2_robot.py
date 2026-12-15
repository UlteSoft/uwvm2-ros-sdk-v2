"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros2."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import ros2_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros2.v1"
DEFAULT_VERSION = 131072
DEFAULT_PROFILE_ID = 1436092777
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 4
WIRE_TYPE_COUNT = 6
OFFICIAL_RECORD_COUNT = 21
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 17
ROUTE_SAMPLE_COUNT = 12
FEEDBACK_ROUTE_COUNT = 13
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 254, 255, 255, 255, 0, 163, 225, 17])

class Profiles:
    PROFILE_HUMBLE_2_0_0 = 3154917560
    PROFILE_JAZZY_2_0_0 = 1436092777
    PROFILE_KHI_ROS2_1_0_0 = 2383469745
    PROFILE_MELFA_ROS2_1_0_0 = 1090713434

class WireTypes:
    WIRE_TYPE_BUILTIN_INTERFACES_DURATION = 1
    WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT = 391925530
    WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO = 1673698667
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE = 3875915072
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE = 3450438218
    WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE = 1865653082

class OfficialConstants:
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6

OFFICIAL_RECORDS = (
    "builtin_interfaces/Duration", "khi_msgs/msg/ActualCurrent", "khi_msgs/msg/ErrorInfo", "melfa_msgs/msg/ControlMode",
    "melfa_msgs/msg/ControllerType", "melfa_msgs/msg/GpioState", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time",
    "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
    "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/srv/ChangeState_Request", "lifecycle_msgs/srv/ChangeState_Response",
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
    "unique_identifier_msgs/msg/UUID"
)
ROUTES = (
    "/ros2/read", "/ros2/read", "/ros2/publish", "/ros2/publish",
    "/ros2/call", "/ros2/call", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info",
    "/gpio_controller/controller_type", "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
)
FEEDBACK_ROUTES = (
    "/ros2/read", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info", "/gpio_controller/controller_type",
    "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
)
COMMAND_ROUTES = (
    "/ros2/publish", "/ros2/call"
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
_OBS_REQS = ((0, 0, _obs._S_sec_LE, _obs._S_sec_BE, False), (1, 0, _obs._S_nanosec_LE, _obs._S_nanosec_BE, False),)
_ENC_ST_0 = struct.Struct('<i')
_ENC_ST_1 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, sec=-2, nanosec=300000000):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.sec = sec
        self.nanosec = nanosec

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
        rec.sec = vals[0]
        rec.nanosec = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.sec)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (8, False)
        _ENC_ST_1.pack_into(buf, pos, self.nanosec)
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

_INDEXED_OPS = ('ros2.wire.encode', 'ros2.wire.decode', 'ros2.feedback.submit', 'ros2.feedback.take', 'ros2.command.submit', 'ros2.command.result')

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

    def version(self): return _raw("ros2.version")
    def profile(self): return _raw("ros2.profile")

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
        return self._call_io("ros2.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("ros2.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("ros2.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("ros2.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("ros2.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("ros2.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 8
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    ROS2_LC_UNCONFIGURED = 1
    ROS2_LC_INACTIVE = 2
    ROS2_LC_ACTIVE = 3
    ROS2_LC_FINALIZED = 4
    ROS2_QOS_SYSTEM_DEFAULT = 0
    ROS2_QOS_SENSOR_DATA = 1
    ROS2_QOS_RELIABLE = 1
    ROS2_ACTION_EXECUTING = 2

class Ros2LifecycleTransitionCmd:
    MAGIC = 1464999169
    WIRE_BYTES = 24
    def __init__(self, transition_id=3, target_state_id=3, intra_process_bit=1, executor_threads=1, liveliness_ms=500):
        self.transition_id = transition_id
        self.target_state_id = target_state_id
        self.intra_process_bit = intra_process_bit
        self.executor_threads = executor_threads
        self.liveliness_ms = liveliness_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.transition_id, int) and not isinstance(self.transition_id, bool) and 1 <= self.transition_id <= 7 and isinstance(self.target_state_id, int) and not isinstance(self.target_state_id, bool) and 1 <= self.target_state_id <= 4 and isinstance(self.intra_process_bit, int) and not isinstance(self.intra_process_bit, bool) and 0 <= self.intra_process_bit <= 1 and isinstance(self.executor_threads, int) and not isinstance(self.executor_threads, bool) and 1 <= self.executor_threads <= 16 and isinstance(self.liveliness_ms, int) and not isinstance(self.liveliness_ms, bool) and 10 <= self.liveliness_ms <= 10000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.transition_id, self.target_state_id, self.intra_process_bit, self.executor_threads, self.liveliness_ms)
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
        r = cls(transition_id=v0, target_state_id=v1, intra_process_bit=v2, executor_threads=v3, liveliness_ms=v4)
        return r if r.validate() else None

class Ros2QosPublishCmd:
    MAGIC = 1464999170
    WIRE_BYTES = 24
    def __init__(self, reliability_code=1, durability_code=1, history_depth=10, deadline_ms=20, duration_sec=2):
        self.reliability_code = reliability_code
        self.durability_code = durability_code
        self.history_depth = history_depth
        self.deadline_ms = deadline_ms
        self.duration_sec = duration_sec
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.reliability_code, int) and not isinstance(self.reliability_code, bool) and 0 <= self.reliability_code <= 2 and isinstance(self.durability_code, int) and not isinstance(self.durability_code, bool) and 0 <= self.durability_code <= 2 and isinstance(self.history_depth, int) and not isinstance(self.history_depth, bool) and 1 <= self.history_depth <= 1024 and isinstance(self.deadline_ms, int) and not isinstance(self.deadline_ms, bool) and 1 <= self.deadline_ms <= 10000 and isinstance(self.duration_sec, int) and not isinstance(self.duration_sec, bool) and 0 <= self.duration_sec <= 86400)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.reliability_code, self.durability_code, self.history_depth, self.deadline_ms, self.duration_sec)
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
        r = cls(reliability_code=v0, durability_code=v1, history_depth=v2, deadline_ms=v3, duration_sec=v4)
        return r if r.validate() else None

class Ros2ActionGoalCmd:
    MAGIC = 1464999171
    WIRE_BYTES = 24
    def __init__(self, goal_op_code=1, uuid_tag_hi=2048, feedback_rate_hz=50, timeout_ms=5000, cancel_all_bit=0):
        self.goal_op_code = goal_op_code
        self.uuid_tag_hi = uuid_tag_hi
        self.feedback_rate_hz = feedback_rate_hz
        self.timeout_ms = timeout_ms
        self.cancel_all_bit = cancel_all_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.goal_op_code, int) and not isinstance(self.goal_op_code, bool) and 1 <= self.goal_op_code <= 4 and isinstance(self.uuid_tag_hi, int) and not isinstance(self.uuid_tag_hi, bool) and 1 <= self.uuid_tag_hi <= 999999 and isinstance(self.feedback_rate_hz, int) and not isinstance(self.feedback_rate_hz, bool) and 1 <= self.feedback_rate_hz <= 500 and isinstance(self.timeout_ms, int) and not isinstance(self.timeout_ms, bool) and 10 <= self.timeout_ms <= 60000 and isinstance(self.cancel_all_bit, int) and not isinstance(self.cancel_all_bit, bool) and 0 <= self.cancel_all_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.goal_op_code, self.uuid_tag_hi, self.feedback_rate_hz, self.timeout_ms, self.cancel_all_bit)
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
        r = cls(goal_op_code=v0, uuid_tag_hi=v1, feedback_rate_hz=v2, timeout_ms=v3, cancel_all_bit=v4)
        return r if r.validate() else None

class Ros2ExecutorTelemetry:
    MAGIC = 1464999172
    WIRE_BYTES = 24
    def __init__(self, lifecycle_state_id=3, dur_sec=4, dur_subsec_us=50000, qos_deadline_missed=0, executor_jitter_us=42):
        self.lifecycle_state_id = lifecycle_state_id
        self.dur_sec = dur_sec
        self.dur_subsec_us = dur_subsec_us
        self.qos_deadline_missed = qos_deadline_missed
        self.executor_jitter_us = executor_jitter_us
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.lifecycle_state_id, int) and not isinstance(self.lifecycle_state_id, bool) and 1 <= self.lifecycle_state_id <= 4 and isinstance(self.dur_sec, int) and not isinstance(self.dur_sec, bool) and -1000000 <= self.dur_sec <= 1000000 and isinstance(self.dur_subsec_us, int) and not isinstance(self.dur_subsec_us, bool) and 0 <= self.dur_subsec_us <= 999999 and isinstance(self.qos_deadline_missed, int) and not isinstance(self.qos_deadline_missed, bool) and 0 <= self.qos_deadline_missed <= 10000 and isinstance(self.executor_jitter_us, int) and not isinstance(self.executor_jitter_us, bool) and 0 <= self.executor_jitter_us <= 50000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.lifecycle_state_id, self.dur_sec, self.dur_subsec_us, self.qos_deadline_missed, self.executor_jitter_us)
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
        r = cls(lifecycle_state_id=v0, dur_sec=v1, dur_subsec_us=v2, qos_deadline_missed=v3, executor_jitter_us=v4)
        return r if r.validate() else None

class Ros2LifecycleNodeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def trigger_lifecycle_transition(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros2LifecycleTransitionCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros2QosPublisherClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_with_qos_profile(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros2QosPublishCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros2ActionServiceClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_goal_or_cancel_action(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros2ActionGoalCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros2ExecutorTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_duration_and_qos_metrics(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros2ExecutorTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 13
MUJOCO_NV = 13
MUJOCO_NU = 8
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,",
]
_NATIVE_GROUP_CHUNKS = [
    ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,",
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
