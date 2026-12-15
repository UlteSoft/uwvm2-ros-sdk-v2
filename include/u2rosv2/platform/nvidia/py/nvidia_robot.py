"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for nvidia."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import nvidia_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia.v1"
DEFAULT_VERSION = 196864
DEFAULT_PROFILE_ID = 4155559655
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
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 120, 86, 52, 18, 177, 203, 116, 0, 0, 0, 0, 0, 5, 0, 0, 0, 1, 0, 0, 0])

class Profiles:
    PROFILE_ISAAC_NOVA_3_1_0 = 4155559655

class WireTypes:
    WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS = 1

class OfficialConstants:
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED = 1
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY = 2
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT = 0
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT = 1
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL = 0
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN = 1
    CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS = 2
    CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS = 1
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT = 2
    CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER = 3
    CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS = 0
    CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP = 1
    CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF = 2

OFFICIAL_RECORDS = (
    "isaac_ros_nova_interfaces/EncoderTicks", "isaac_ros_nova_interfaces/msg/EncoderTicks", "isaac_ros_nova_interfaces/msg/CorrelatedTimestamp", "isaac_ros_nova_interfaces/msg/NovaDiagnostics",
    "sensor_msgs/msg/JointState", "sensor_msgs/msg/Imu", "sensor_msgs/msg/BatteryState", "nav_msgs/msg/Odometry",
    "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "diagnostic_msgs/msg/DiagnosticArray", "std_srvs/srv/SetBool_Request",
    "std_srvs/srv/SetBool_Response", "isaac_ros_nova_interfaces/msg/NovaStatus", "isaac_ros_segway_rmp/msg/SegwayStatus", "isaac_ros_segway_rmp/srv/ResetIntegrator_Request",
    "isaac_ros_segway_rmp/srv/ResetIntegrator_Response", "sensor_msgs/msg/LaserScan", "nav_msgs/msg/Path"
)
ROUTES = (
    "/nvidia/read", "/nvidia/call", "/nvidia/publish"
)
FEEDBACK_ROUTES = (
    "/nvidia/read",
)
COMMAND_ROUTES = (
    "/nvidia/call", "/nvidia/publish"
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
_OBS_REQS = ((3, 0, _obs._S_left_ticks_LE, _obs._S_left_ticks_BE, False), (4, 0, _obs._S_right_ticks_LE, _obs._S_right_ticks_BE, False), (5, 0, _obs._S_encoder_timestamp_LE, _obs._S_encoder_timestamp_BE, False),)
_ENC_ST_0 = struct.Struct('<I')
_ENC_ST_1 = struct.Struct('<I')
_ENC_ST_2 = struct.Struct('<Q')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, left_ticks=305419896, right_ticks=7654321, encoder_timestamp=4294967301):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.left_ticks = left_ticks
        self.right_ticks = right_ticks
        self.encoder_timestamp = encoder_timestamp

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
        rec.left_ticks = vals[0]
        rec.right_ticks = vals[1]
        rec.encoder_timestamp = vals[2]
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
        pos, big = self._positions[0] if self._positions else (24, False)
        _ENC_ST_0.pack_into(buf, pos, self.left_ticks)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (28, False)
        _ENC_ST_1.pack_into(buf, pos, self.right_ticks)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (36, False)
        _ENC_ST_2.pack_into(buf, pos, self.encoder_timestamp)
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

_INDEXED_OPS = ('nvidia.wire.encode', 'nvidia.wire.decode', 'nvidia.feedback.submit', 'nvidia.feedback.take', 'nvidia.command.submit', 'nvidia.command.result')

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

    def version(self): return _raw("nvidia.version")
    def profile(self): return _raw("nvidia.profile")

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
        return self._call_io("nvidia.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("nvidia.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("nvidia.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("nvidia.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("nvidia.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("nvidia.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 4
DOMAIN_CONTROL_HZ = 100
class DomainEnums:
    NOVA_STATE_UNCONFIGURED = 1
    NOVA_STATE_ACTIVE = 3
    NOVA_NAV_TELEOP = 1
    NOVA_NAV_AUTONOMOUS = 2
    NOVA_HAWK_SYNC_ON = 1
    NOVA_LIDAR_XT32 = 2
    NOVA_CORRELATE_OK = 0
    NOVA_FAULT_NONE = 0

class NovaLifecycleModeCmd:
    MAGIC = 1464996865
    WIRE_BYTES = 24
    def __init__(self, lifecycle_req_code=3, nav_mode_code=2, rmp_drive_enable=1, sensor_rig_mask=15, watchdog_ms=200):
        self.lifecycle_req_code = lifecycle_req_code
        self.nav_mode_code = nav_mode_code
        self.rmp_drive_enable = rmp_drive_enable
        self.sensor_rig_mask = sensor_rig_mask
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.lifecycle_req_code, int) and not isinstance(self.lifecycle_req_code, bool) and 1 <= self.lifecycle_req_code <= 4 and isinstance(self.nav_mode_code, int) and not isinstance(self.nav_mode_code, bool) and 0 <= self.nav_mode_code <= 3 and isinstance(self.rmp_drive_enable, int) and not isinstance(self.rmp_drive_enable, bool) and 0 <= self.rmp_drive_enable <= 1 and isinstance(self.sensor_rig_mask, int) and not isinstance(self.sensor_rig_mask, bool) and 0 <= self.sensor_rig_mask <= 63 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 20 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.lifecycle_req_code, self.nav_mode_code, self.rmp_drive_enable, self.sensor_rig_mask, self.watchdog_ms)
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
        r = cls(lifecycle_req_code=v0, nav_mode_code=v1, rmp_drive_enable=v2, sensor_rig_mask=v3, watchdog_ms=v4)
        return r if r.validate() else None

class NovaChassisNavCmd:
    MAGIC = 1464996866
    WIRE_BYTES = 24
    def __init__(self, cmd_priority_code=2, vx_mm_s=1100, vy_mm_s=0, wz_mrad_s=350, wheel_limit_rpm=180):
        self.cmd_priority_code = cmd_priority_code
        self.vx_mm_s = vx_mm_s
        self.vy_mm_s = vy_mm_s
        self.wz_mrad_s = wz_mrad_s
        self.wheel_limit_rpm = wheel_limit_rpm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.cmd_priority_code, int) and not isinstance(self.cmd_priority_code, bool) and 0 <= self.cmd_priority_code <= 4 and isinstance(self.vx_mm_s, int) and not isinstance(self.vx_mm_s, bool) and -2000 <= self.vx_mm_s <= 2000 and isinstance(self.vy_mm_s, int) and not isinstance(self.vy_mm_s, bool) and -500 <= self.vy_mm_s <= 500 and isinstance(self.wz_mrad_s, int) and not isinstance(self.wz_mrad_s, bool) and -2500 <= self.wz_mrad_s <= 2500 and isinstance(self.wheel_limit_rpm, int) and not isinstance(self.wheel_limit_rpm, bool) and 10 <= self.wheel_limit_rpm <= 400)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.cmd_priority_code, self.vx_mm_s, self.vy_mm_s, self.wz_mrad_s, self.wheel_limit_rpm)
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
        r = cls(cmd_priority_code=v0, vx_mm_s=v1, vy_mm_s=v2, wz_mrad_s=v3, wheel_limit_rpm=v4)
        return r if r.validate() else None

class NovaSensorSyncCmd:
    MAGIC = 1464996867
    WIRE_BYTES = 24
    def __init__(self, sync_enable_bit=1, hawk_fps_hz=30, lidar_hz=10, ptp_offset_us=12, exposure_us=8500):
        self.sync_enable_bit = sync_enable_bit
        self.hawk_fps_hz = hawk_fps_hz
        self.lidar_hz = lidar_hz
        self.ptp_offset_us = ptp_offset_us
        self.exposure_us = exposure_us
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.sync_enable_bit, int) and not isinstance(self.sync_enable_bit, bool) and 0 <= self.sync_enable_bit <= 1 and isinstance(self.hawk_fps_hz, int) and not isinstance(self.hawk_fps_hz, bool) and 10 <= self.hawk_fps_hz <= 60 and isinstance(self.lidar_hz, int) and not isinstance(self.lidar_hz, bool) and 5 <= self.lidar_hz <= 20 and isinstance(self.ptp_offset_us, int) and not isinstance(self.ptp_offset_us, bool) and -1000 <= self.ptp_offset_us <= 1000 and isinstance(self.exposure_us, int) and not isinstance(self.exposure_us, bool) and 100 <= self.exposure_us <= 30000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.sync_enable_bit, self.hawk_fps_hz, self.lidar_hz, self.ptp_offset_us, self.exposure_us)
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
        r = cls(sync_enable_bit=v0, hawk_fps_hz=v1, lidar_hz=v2, ptp_offset_us=v3, exposure_us=v4)
        return r if r.validate() else None

class NovaHealthTelemetry:
    MAGIC = 1464996868
    WIRE_BYTES = 24
    def __init__(self, platform_state_code=3, left_ticks_delta=2048, right_ticks_delta=2052, correlate_err_us=45, orin_temp_mc=54200):
        self.platform_state_code = platform_state_code
        self.left_ticks_delta = left_ticks_delta
        self.right_ticks_delta = right_ticks_delta
        self.correlate_err_us = correlate_err_us
        self.orin_temp_mc = orin_temp_mc
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.platform_state_code, int) and not isinstance(self.platform_state_code, bool) and 1 <= self.platform_state_code <= 4 and isinstance(self.left_ticks_delta, int) and not isinstance(self.left_ticks_delta, bool) and -100000 <= self.left_ticks_delta <= 100000 and isinstance(self.right_ticks_delta, int) and not isinstance(self.right_ticks_delta, bool) and -100000 <= self.right_ticks_delta <= 100000 and isinstance(self.correlate_err_us, int) and not isinstance(self.correlate_err_us, bool) and 0 <= self.correlate_err_us <= 5000 and isinstance(self.orin_temp_mc, int) and not isinstance(self.orin_temp_mc, bool) and 0 <= self.orin_temp_mc <= 95000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.platform_state_code, self.left_ticks_delta, self.right_ticks_delta, self.correlate_err_us, self.orin_temp_mc)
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
        r = cls(platform_state_code=v0, left_ticks_delta=v1, right_ticks_delta=v2, correlate_err_us=v3, orin_temp_mc=v4)
        return r if r.validate() else None

class NovaSystemLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def activate_nova_manager(self, cmd, *, capacity=256):
        if not isinstance(cmd, NovaLifecycleModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class NovaOdometryNavClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_carter_twist_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, NovaChassisNavCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class NovaHawkSensorSyncClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def configure_hawk_ptp_sync(self, cmd, *, capacity=256):
        if not isinstance(cmd, NovaSensorSyncCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class NovaHealthTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_encoder_ticks(self, cmd, *, capacity=256):
        if not isinstance(cmd, NovaHealthTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 15
MUJOCO_NV = 14
MUJOCO_NU = 8
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",NovaNode::OnConfigure,NovaNode::OnActivate,CorrelatedTimestampDriver::Publish,EncoderTicksNode::PublishTicks,HawkDriverNode::StartStream,LidarDriverNode::StartScan,SegwayRmpNode::SendCmdVel,SegwayRmpNode::GetOdometry,SegwayRmpNode::GetBatteryState,NovaPreflightChecker::RunAll,NovaDiagAggregator::Collect,PtpClockSync::CheckOffset,NovaNode::OnDeactivate,SegwayRmpNode::ResetOdometry,CorrelatedTimestampDriver::Sync,PtpClockSync::GetClockState,",
]
_NATIVE_GROUP_CHUNKS = [
    ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,",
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
