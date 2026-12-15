"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for unitree."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import unitree_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.unitree.v1"
DEFAULT_VERSION = 131072
DEFAULT_PROFILE_ID = 3146355910
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 3
OFFICIAL_RECORD_COUNT = 43
OFFICIAL_CONSTANT_COUNT = 12
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 85, 30, 251, 255, 255, 42, 0, 0, 0, 0, 0, 0, 0, 140, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

class Profiles:
    PROFILE_UNITREE_ROS2_2_0_0 = 3146355910

class WireTypes:
    WIRE_TYPE_UNITREE_GO_BMSSTATE = 1
    WIRE_TYPE_UNITREE_GO_IMUSTATE = 2
    WIRE_TYPE_UNITREE_GO_AUXFLOAT32 = 3

class OfficialConstants:
    CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES = 1054
    CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES = 44
    CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT = 20
    CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES = 1987
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP = 1001
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND = 1002
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP = 1004
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN = 1005
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE = 1008
    CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT = 1009
    CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT = 20
    CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT = 8

OFFICIAL_RECORDS = (
    "unitree_api/msg/Request", "unitree_api/msg/RequestHeader", "unitree_api/msg/RequestIdentity", "unitree_api/msg/RequestLease",
    "unitree_api/msg/RequestPolicy", "unitree_api/msg/Response", "unitree_api/msg/ResponseHeader", "unitree_api/msg/ResponseStatus",
    "unitree_go/msg/AudioData", "unitree_go/msg/BmsCmd", "unitree_go/msg/BmsState", "unitree_go/msg/Error",
    "unitree_go/msg/Go2FrontVideoData", "unitree_go/msg/HeightMap", "unitree_go/msg/IMUState", "unitree_go/msg/InterfaceConfig",
    "unitree_go/msg/LidarState", "unitree_go/msg/LowCmd", "unitree_go/msg/LowState", "unitree_go/msg/MotorCmd",
    "unitree_go/msg/MotorCmds", "unitree_go/msg/MotorState", "unitree_go/msg/MotorStates", "unitree_go/msg/PathPoint",
    "unitree_go/msg/Req", "unitree_go/msg/Res", "unitree_go/msg/SportModeCmd", "unitree_go/msg/SportModeState",
    "unitree_go/msg/TimeSpec", "unitree_go/msg/UwbState", "unitree_go/msg/UwbSwitch", "unitree_go/msg/WirelessController",
    "unitree_hg/msg/BmsCmd", "unitree_hg/msg/BmsState", "unitree_hg/msg/HandCmd", "unitree_hg/msg/HandState",
    "unitree_hg/msg/IMUState", "unitree_hg/msg/LowCmd", "unitree_hg/msg/LowState", "unitree_hg/msg/MainBoardState",
    "unitree_hg/msg/MotorCmd", "unitree_hg/msg/MotorState", "unitree_hg/msg/PressSensorState"
)
ROUTES = (
    "/unitree/read", "/unitree/call", "/unitree/publish"
)
FEEDBACK_ROUTES = (
    "/unitree/read",
)
COMMAND_ROUTES = (
    "/unitree/call", "/unitree/publish"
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
_OBS_REQS = ((3, 0, _obs._S_soc_LE, _obs._S_soc_BE, False), (4, 0, _obs._S_current_LE, _obs._S_current_BE, False), (5, 0, _obs._S_cycle_LE, _obs._S_cycle_BE, False), (8, 1, _obs._S_cell_vol_LE, _obs._S_cell_vol_BE, False),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<i')
_ENC_ST_2 = struct.Struct('<H')
_ENC_ST_3 = struct.Struct('<H')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, soc=85, current=-1250, cycle=42, cell_vol=3980):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.soc = soc
        self.current = current
        self.cycle = cycle
        self.cell_vol = cell_vol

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
        rec.soc = vals[0]
        rec.current = vals[1]
        rec.cycle = vals[2]
        rec.cell_vol = vals[3]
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
        pos, big = self._positions[0] if self._positions else (7, False)
        _ENC_ST_0.pack_into(buf, pos, self.soc)
        pos, big = self._positions[1] if self._positions else (8, False)
        _ENC_ST_1.pack_into(buf, pos, self.current)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (12, False)
        _ENC_ST_2.pack_into(buf, pos, self.cycle)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
        pos, big = self._positions[3] if self._positions else (20, False)
        _ENC_ST_3.pack_into(buf, pos, self.cell_vol)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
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

_INDEXED_OPS = ('unitree.wire.encode', 'unitree.wire.decode', 'unitree.feedback.submit', 'unitree.feedback.take', 'unitree.command.submit', 'unitree.command.result')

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

    def version(self): return _raw("unitree.version")
    def profile(self): return _raw("unitree.profile")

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
        return self._call_io("unitree.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("unitree.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("unitree.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("unitree.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("unitree.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("unitree.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 20
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    UNITREE_SPORT_DAMP = 1001
    UNITREE_SPORT_BALANCE_STAND = 1002
    UNITREE_SPORT_STAND_UP = 1004
    UNITREE_SPORT_SIT = 1009
    UNITREE_SPORT_SPEED_LEVEL = 1015
    UNITREE_MOTOR_POS_STOP = 21460000
    UNITREE_VUI_GREEN = 2
    UNITREE_BMS_ACTIVE = 1

class UnitreeSportModeCmd:
    MAGIC = 1465000193
    WIRE_BYTES = 24
    def __init__(self, sport_api_id=1004, speed_level=1, vx_mm_s=800, vy_mm_s=0, vyaw_mrad_s=500):
        self.sport_api_id = sport_api_id
        self.speed_level = speed_level
        self.vx_mm_s = vx_mm_s
        self.vy_mm_s = vy_mm_s
        self.vyaw_mrad_s = vyaw_mrad_s
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.sport_api_id, int) and not isinstance(self.sport_api_id, bool) and 1001 <= self.sport_api_id <= 1050 and isinstance(self.speed_level, int) and not isinstance(self.speed_level, bool) and -1 <= self.speed_level <= 1 and isinstance(self.vx_mm_s, int) and not isinstance(self.vx_mm_s, bool) and -2500 <= self.vx_mm_s <= 3500 and isinstance(self.vy_mm_s, int) and not isinstance(self.vy_mm_s, bool) and -1500 <= self.vy_mm_s <= 1500 and isinstance(self.vyaw_mrad_s, int) and not isinstance(self.vyaw_mrad_s, bool) and -4000 <= self.vyaw_mrad_s <= 4000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.sport_api_id, self.speed_level, self.vx_mm_s, self.vy_mm_s, self.vyaw_mrad_s)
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
        r = cls(sport_api_id=v0, speed_level=v1, vx_mm_s=v2, vy_mm_s=v3, vyaw_mrad_s=v4)
        return r if r.validate() else None

class UnitreeLowMotorCmd:
    MAGIC = 1465000194
    WIRE_BYTES = 24
    def __init__(self, motor_index=0, q_mrad=125, dq_mrad_s=600, tau_mnm=3200, kp_milli=20000):
        self.motor_index = motor_index
        self.q_mrad = q_mrad
        self.dq_mrad_s = dq_mrad_s
        self.tau_mnm = tau_mnm
        self.kp_milli = kp_milli
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motor_index, int) and not isinstance(self.motor_index, bool) and 0 <= self.motor_index <= 19 and isinstance(self.q_mrad, int) and not isinstance(self.q_mrad, bool) and -3142 <= self.q_mrad <= 3142 and isinstance(self.dq_mrad_s, int) and not isinstance(self.dq_mrad_s, bool) and -12000 <= self.dq_mrad_s <= 12000 and isinstance(self.tau_mnm, int) and not isinstance(self.tau_mnm, bool) and -45000 <= self.tau_mnm <= 45000 and isinstance(self.kp_milli, int) and not isinstance(self.kp_milli, bool) and 0 <= self.kp_milli <= 200000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motor_index, self.q_mrad, self.dq_mrad_s, self.tau_mnm, self.kp_milli)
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
        r = cls(motor_index=v0, q_mrad=v1, dq_mrad_s=v2, tau_mnm=v3, kp_milli=v4)
        return r if r.validate() else None

class UnitreeVuiAvoidCmd:
    MAGIC = 1465000195
    WIRE_BYTES = 24
    def __init__(self, vui_volume_lvl=6, led_brightness=8, led_color_code=2, avoid_enable_bit=1, radar_freq_hz=15):
        self.vui_volume_lvl = vui_volume_lvl
        self.led_brightness = led_brightness
        self.led_color_code = led_color_code
        self.avoid_enable_bit = avoid_enable_bit
        self.radar_freq_hz = radar_freq_hz
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.vui_volume_lvl, int) and not isinstance(self.vui_volume_lvl, bool) and 0 <= self.vui_volume_lvl <= 10 and isinstance(self.led_brightness, int) and not isinstance(self.led_brightness, bool) and 0 <= self.led_brightness <= 10 and isinstance(self.led_color_code, int) and not isinstance(self.led_color_code, bool) and 0 <= self.led_color_code <= 6 and isinstance(self.avoid_enable_bit, int) and not isinstance(self.avoid_enable_bit, bool) and 0 <= self.avoid_enable_bit <= 1 and isinstance(self.radar_freq_hz, int) and not isinstance(self.radar_freq_hz, bool) and 5 <= self.radar_freq_hz <= 30)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.vui_volume_lvl, self.led_brightness, self.led_color_code, self.avoid_enable_bit, self.radar_freq_hz)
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
        r = cls(vui_volume_lvl=v0, led_brightness=v1, led_color_code=v2, avoid_enable_bit=v3, radar_freq_hz=v4)
        return r if r.validate() else None

class UnitreeBmsSportTelemetry:
    MAGIC = 1465000196
    WIRE_BYTES = 24
    def __init__(self, bms_soc_pct=92, bms_current_ma=-4200, bms_cycle_cnt=38, cell_temp_c=29, tick_ms=41347):
        self.bms_soc_pct = bms_soc_pct
        self.bms_current_ma = bms_current_ma
        self.bms_cycle_cnt = bms_cycle_cnt
        self.cell_temp_c = cell_temp_c
        self.tick_ms = tick_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.bms_soc_pct, int) and not isinstance(self.bms_soc_pct, bool) and 0 <= self.bms_soc_pct <= 100 and isinstance(self.bms_current_ma, int) and not isinstance(self.bms_current_ma, bool) and -60000 <= self.bms_current_ma <= 60000 and isinstance(self.bms_cycle_cnt, int) and not isinstance(self.bms_cycle_cnt, bool) and 0 <= self.bms_cycle_cnt <= 5000 and isinstance(self.cell_temp_c, int) and not isinstance(self.cell_temp_c, bool) and -20 <= self.cell_temp_c <= 80 and isinstance(self.tick_ms, int) and not isinstance(self.tick_ms, bool) and 0 <= self.tick_ms <= 10000000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.bms_soc_pct, self.bms_current_ma, self.bms_cycle_cnt, self.cell_temp_c, self.tick_ms)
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
        r = cls(bms_soc_pct=v0, bms_current_ma=v1, bms_cycle_cnt=v2, cell_temp_c=v3, tick_ms=v4)
        return r if r.validate() else None

class UnitreeSportClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def call_sport_api_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, UnitreeSportModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UnitreeLowLevelMotorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_low_cmd_motor(self, cmd, *, capacity=256):
        if not isinstance(cmd, UnitreeLowMotorCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UnitreeVuiObstacleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def configure_vui_and_avoidance(self, cmd, *, capacity=256):
        if not isinstance(cmd, UnitreeVuiAvoidCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UnitreeBmsTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_bms_and_sport_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, UnitreeBmsSportTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 19
MUJOCO_NV = 18
MUJOCO_NU = 12
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,",
]
_NATIVE_GROUP_CHUNKS = [
    ",unitree_api,unitree_go,unitree_hg,",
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
