"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for ros1."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import ros1_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros1.v1"
DEFAULT_VERSION = 69376
DEFAULT_PROFILE_ID = 2787983830
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 1
OFFICIAL_RECORD_COUNT = 20
OFFICIAL_CONSTANT_COUNT = 13
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([45, 1, 0, 0, 128, 23, 180, 44])

class Profiles:
    PROFILE_NOETIC_1_15_0 = 2787983830

class WireTypes:
    WIRE_TYPE_STD_MSGS_TIME = 1

class OfficialConstants:
    CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING = 0
    CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE = 1
    CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED = 2
    CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED = 3
    CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED = 4
    CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED = 5
    CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY = 1
    CONST_STD_MSGS_TIME_TIME_WIRE_BYTES = 8
    CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING = 7
    CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED = 8
    CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST = 9
    CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE = 2
    CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES = 8

OFFICIAL_RECORDS = (
    "std_msgs/Time", "std_msgs/Duration", "std_msgs/Header", "std_msgs/String",
    "std_msgs/Bool", "std_msgs/Float64MultiArray", "std_srvs/EmptyRequest", "std_srvs/EmptyResponse",
    "std_srvs/SetBoolRequest", "std_srvs/SetBoolResponse", "std_srvs/TriggerRequest", "std_srvs/TriggerResponse",
    "actionlib_msgs/GoalID", "actionlib_msgs/GoalStatus", "actionlib_msgs/GoalStatusArray", "std_srvs/SetBool",
    "std_srvs/Trigger", "actionlib_msgs/GoalIDArray", "rosgraph_msgs/Log", "geometry_msgs/Twist"
)
ROUTES = (
    "/ros1/read", "/ros1/call", "/ros1/publish"
)
FEEDBACK_ROUTES = (
    "/ros1/read",
)
COMMAND_ROUTES = (
    "/ros1/call", "/ros1/publish"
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
_OBS_REQS = ((0, 0, _obs._S_data_sec_LE, _obs._S_data_sec_BE, False), (1, 0, _obs._S_data_nsec_LE, _obs._S_data_nsec_BE, False),)
_ENC_ST_0 = struct.Struct('<I')
_ENC_ST_1 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, data_sec=301, data_nsec=750000000):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.data_sec = data_sec
        self.data_nsec = data_nsec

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
        rec.data_sec = vals[0]
        rec.data_nsec = vals[1]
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
        _ENC_ST_0.pack_into(buf, pos, self.data_sec)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (4, False)
        _ENC_ST_1.pack_into(buf, pos, self.data_nsec)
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

_INDEXED_OPS = ('ros1.wire.encode', 'ros1.wire.decode', 'ros1.feedback.submit', 'ros1.feedback.take', 'ros1.command.submit', 'ros1.command.result')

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

    def version(self): return _raw("ros1.version")
    def profile(self): return _raw("ros1.profile")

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
        return self._call_io("ros1.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("ros1.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("ros1.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("ros1.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("ros1.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("ros1.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 8
DOMAIN_CONTROL_HZ = 200
class DomainEnums:
    ROS1_NODE_STOPPED = 0
    ROS1_NODE_SPINNING = 1
    ROS1_TCP_NODELAY = 1
    ROS1_LATCH_TRUE = 1
    ROS1_GOAL_PENDING = 0
    ROS1_GOAL_ACTIVE = 1
    ROS1_GOAL_SUCCEEDED = 3
    ROS1_PARAM_FOUND = 1

class Ros1NodeLifecycleCmd:
    MAGIC = 1464998913
    WIRE_BYTES = 24
    def __init__(self, spin_mode_code=1, spin_rate_hz=100, tcp_nodelay_bit=1, param_cache_kb=64, master_poll_ms=500):
        self.spin_mode_code = spin_mode_code
        self.spin_rate_hz = spin_rate_hz
        self.tcp_nodelay_bit = tcp_nodelay_bit
        self.param_cache_kb = param_cache_kb
        self.master_poll_ms = master_poll_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.spin_mode_code, int) and not isinstance(self.spin_mode_code, bool) and 0 <= self.spin_mode_code <= 2 and isinstance(self.spin_rate_hz, int) and not isinstance(self.spin_rate_hz, bool) and 1 <= self.spin_rate_hz <= 1000 and isinstance(self.tcp_nodelay_bit, int) and not isinstance(self.tcp_nodelay_bit, bool) and 0 <= self.tcp_nodelay_bit <= 1 and isinstance(self.param_cache_kb, int) and not isinstance(self.param_cache_kb, bool) and 1 <= self.param_cache_kb <= 4096 and isinstance(self.master_poll_ms, int) and not isinstance(self.master_poll_ms, bool) and 10 <= self.master_poll_ms <= 10000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.spin_mode_code, self.spin_rate_hz, self.tcp_nodelay_bit, self.param_cache_kb, self.master_poll_ms)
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
        r = cls(spin_mode_code=v0, spin_rate_hz=v1, tcp_nodelay_bit=v2, param_cache_kb=v3, master_poll_ms=v4)
        return r if r.validate() else None

class Ros1TopicPublishCmd:
    MAGIC = 1464998914
    WIRE_BYTES = 24
    def __init__(self, queue_size_msgs=10, latch_flag_bit=0, header_seq_num=42, stamp_sec=1700000, stamp_subsec_us=25000):
        self.queue_size_msgs = queue_size_msgs
        self.latch_flag_bit = latch_flag_bit
        self.header_seq_num = header_seq_num
        self.stamp_sec = stamp_sec
        self.stamp_subsec_us = stamp_subsec_us
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.queue_size_msgs, int) and not isinstance(self.queue_size_msgs, bool) and 1 <= self.queue_size_msgs <= 1024 and isinstance(self.latch_flag_bit, int) and not isinstance(self.latch_flag_bit, bool) and 0 <= self.latch_flag_bit <= 1 and isinstance(self.header_seq_num, int) and not isinstance(self.header_seq_num, bool) and 0 <= self.header_seq_num <= 10000000 and isinstance(self.stamp_sec, int) and not isinstance(self.stamp_sec, bool) and 0 <= self.stamp_sec <= 10000000 and isinstance(self.stamp_subsec_us, int) and not isinstance(self.stamp_subsec_us, bool) and 0 <= self.stamp_subsec_us <= 999999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.queue_size_msgs, self.latch_flag_bit, self.header_seq_num, self.stamp_sec, self.stamp_subsec_us)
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
        r = cls(queue_size_msgs=v0, latch_flag_bit=v1, header_seq_num=v2, stamp_sec=v3, stamp_subsec_us=v4)
        return r if r.validate() else None

class Ros1ServiceGoalCmd:
    MAGIC = 1464998915
    WIRE_BYTES = 24
    def __init__(self, rpc_kind_code=1, goal_id_num=77, wait_timeout_ms=2000, persistent_bit=1, preempt_req_bit=0):
        self.rpc_kind_code = rpc_kind_code
        self.goal_id_num = goal_id_num
        self.wait_timeout_ms = wait_timeout_ms
        self.persistent_bit = persistent_bit
        self.preempt_req_bit = preempt_req_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rpc_kind_code, int) and not isinstance(self.rpc_kind_code, bool) and 1 <= self.rpc_kind_code <= 2 and isinstance(self.goal_id_num, int) and not isinstance(self.goal_id_num, bool) and 1 <= self.goal_id_num <= 999999 and isinstance(self.wait_timeout_ms, int) and not isinstance(self.wait_timeout_ms, bool) and 10 <= self.wait_timeout_ms <= 60000 and isinstance(self.persistent_bit, int) and not isinstance(self.persistent_bit, bool) and 0 <= self.persistent_bit <= 1 and isinstance(self.preempt_req_bit, int) and not isinstance(self.preempt_req_bit, bool) and 0 <= self.preempt_req_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rpc_kind_code, self.goal_id_num, self.wait_timeout_ms, self.persistent_bit, self.preempt_req_bit)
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
        r = cls(rpc_kind_code=v0, goal_id_num=v1, wait_timeout_ms=v2, persistent_bit=v3, preempt_req_bit=v4)
        return r if r.validate() else None

class Ros1MasterGraphTelemetry:
    MAGIC = 1464998916
    WIRE_BYTES = 24
    def __init__(self, node_state_code=1, time_sec=1700000, time_subsec_us=50000, sub_count=4, dropped_msgs=0):
        self.node_state_code = node_state_code
        self.time_sec = time_sec
        self.time_subsec_us = time_subsec_us
        self.sub_count = sub_count
        self.dropped_msgs = dropped_msgs
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.node_state_code, int) and not isinstance(self.node_state_code, bool) and 0 <= self.node_state_code <= 2 and isinstance(self.time_sec, int) and not isinstance(self.time_sec, bool) and 0 <= self.time_sec <= 10000000 and isinstance(self.time_subsec_us, int) and not isinstance(self.time_subsec_us, bool) and 0 <= self.time_subsec_us <= 999999 and isinstance(self.sub_count, int) and not isinstance(self.sub_count, bool) and 0 <= self.sub_count <= 512 and isinstance(self.dropped_msgs, int) and not isinstance(self.dropped_msgs, bool) and 0 <= self.dropped_msgs <= 100000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.node_state_code, self.time_sec, self.time_subsec_us, self.sub_count, self.dropped_msgs)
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
        r = cls(node_state_code=v0, time_sec=v1, time_subsec_us=v2, sub_count=v3, dropped_msgs=v4)
        return r if r.validate() else None

class Ros1NodeHandleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def init_node_handle_and_rate(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros1NodeLifecycleCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros1TopicPublisherClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_ros1_message(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros1TopicPublishCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros1ServiceActionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def call_service_or_action_goal(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros1ServiceGoalCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class Ros1GraphTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_ros1_time_and_stats(self, cmd, *, capacity=256):
        if not isinstance(cmd, Ros1MasterGraphTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 6
MUJOCO_NV = 6
MUJOCO_NU = 6
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,",
]
_NATIVE_GROUP_CHUNKS = [
    ",roscpp,std_msgs,std_srvs,actionlib_msgs,",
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
