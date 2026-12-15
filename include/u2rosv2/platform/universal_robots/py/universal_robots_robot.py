"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for universal_robots."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import universal_robots_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1"
DEFAULT_VERSION = 459520
DEFAULT_PROFILE_ID = 3501097133
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 1
WIRE_TYPE_COUNT = 3
OFFICIAL_RECORD_COUNT = 96
OFFICIAL_CONSTANT_COUNT = 114
ROUTE_COUNT = 3
ROUTE_SAMPLE_COUNT = 3
FEEDBACK_ROUTE_COUNT = 1
COMMAND_ROUTE_COUNT = 2
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 16
SAMPLE_FRAME = bytes([0, 1, 0, 0, 3])

class Profiles:
    PROFILE_UR_ROS2_7_3_0 = 3501097133

class WireTypes:
    WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS = 1
    WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE = 2
    WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE = 3

class OfficialConstants:
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL = "MANUAL"
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC = "AUTOMATIC"
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT = "DRAFT"
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL = "FINAL"
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED = "STOPPED"
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING = "PLAYING"
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED = "PAUSED"
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER = -1
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED = 0
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY = 1
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING = 2
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF = 3
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON = 4
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE = 5
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE = 6
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING = 7
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE = 8
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL = 1
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED = 2
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP = 3
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY = 4
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP = 5
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP = 6
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP = 7
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION = 8
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT = 9
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID = 10
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE = 11
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP = 12
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP = 13
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL = 1
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED = 2
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP = 3
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY = 4
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP = 5
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP = 6
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP = 7
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION = 8
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT = 9
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID = 10
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE = 11
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP = 12
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP = 13
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP = 14
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP = 15
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP = 16
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS = 17
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP = 18
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP = 19
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP = 20
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP = 22
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP = 23
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER = "PROGRAMMER"
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR = "OPERATOR"
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE = "NONE"
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED = "LOCKED"
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED = "RESTRICTED"
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER = "controller"
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE = "software"
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM = "system"
    CONST_UR_MSGS_MSG_ANALOG_CURRENT = 0
    CONST_UR_MSGS_MSG_ANALOG_VOLTAGE = 1
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT = 0
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE = 1
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE = 249
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE = 253
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE = 255
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN = 1
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM = 2
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y = 3
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 = 0
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 = 1
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 = 0
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 = 1
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 = 2
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 = 3
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 = 4
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 = 5
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 = 6
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 = 7
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 = 8
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 = 9
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 = 10
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 = 11
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 = 12
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 = 13
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 = 14
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 = 15
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 = 16
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 = 17
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 = 18
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 = 19
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 = 20
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 = 21
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT = 1
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG = 2
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT = 3
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE = 4
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 = 5
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF = 0
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON = 1
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V = 0
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V = 12
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V = 24
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V = 48
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT = 0
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL = 0
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL = -1
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS = -2
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP = -3
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED = -4
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED = -5
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED = 0
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED = 1

OFFICIAL_RECORDS = (
    "ur_dashboard_msgs/msg/OperationalMode", "ur_dashboard_msgs/msg/ProgramInformation", "ur_dashboard_msgs/msg/ProgramState", "ur_dashboard_msgs/msg/RobotMode",
    "ur_dashboard_msgs/msg/SafetyMode", "ur_dashboard_msgs/msg/SafetyStatus", "ur_dashboard_msgs/msg/UserRole", "ur_dashboard_msgs/msg/VersionInformation",
    "ur_dashboard_msgs/srv/AddToLog_Request", "ur_dashboard_msgs/srv/AddToLog_Response", "ur_dashboard_msgs/srv/DownloadProgram_Request", "ur_dashboard_msgs/srv/DownloadProgram_Response",
    "ur_dashboard_msgs/srv/DownloadSupportFile_Request", "ur_dashboard_msgs/srv/DownloadSupportFile_Response", "ur_dashboard_msgs/srv/GenerateFlightReport_Request", "ur_dashboard_msgs/srv/GenerateFlightReport_Response",
    "ur_dashboard_msgs/srv/GenerateSupportFile_Request", "ur_dashboard_msgs/srv/GenerateSupportFile_Response", "ur_dashboard_msgs/srv/GetLoadedProgram_Request", "ur_dashboard_msgs/srv/GetLoadedProgram_Response",
    "ur_dashboard_msgs/srv/GetOperationalMode_Request", "ur_dashboard_msgs/srv/GetOperationalMode_Response", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response",
    "ur_dashboard_msgs/srv/GetProgramState_Request", "ur_dashboard_msgs/srv/GetProgramState_Response", "ur_dashboard_msgs/srv/GetPrograms_Request", "ur_dashboard_msgs/srv/GetPrograms_Response",
    "ur_dashboard_msgs/srv/GetRobotMode_Request", "ur_dashboard_msgs/srv/GetRobotMode_Response", "ur_dashboard_msgs/srv/GetRobotModel_Request", "ur_dashboard_msgs/srv/GetRobotModel_Response",
    "ur_dashboard_msgs/srv/GetSafetyMode_Request", "ur_dashboard_msgs/srv/GetSafetyMode_Response", "ur_dashboard_msgs/srv/GetSafetyStatus_Request", "ur_dashboard_msgs/srv/GetSafetyStatus_Response",
    "ur_dashboard_msgs/srv/GetSerialNumber_Request", "ur_dashboard_msgs/srv/GetSerialNumber_Response", "ur_dashboard_msgs/srv/GetUserRole_Request", "ur_dashboard_msgs/srv/GetUserRole_Response",
    "ur_dashboard_msgs/srv/IsInRemoteControl_Request", "ur_dashboard_msgs/srv/IsInRemoteControl_Response", "ur_dashboard_msgs/srv/IsProgramRunning_Request", "ur_dashboard_msgs/srv/IsProgramRunning_Response",
    "ur_dashboard_msgs/srv/IsProgramSaved_Request", "ur_dashboard_msgs/srv/IsProgramSaved_Response", "ur_dashboard_msgs/srv/Load_Request", "ur_dashboard_msgs/srv/Load_Response",
    "ur_dashboard_msgs/srv/Popup_Request", "ur_dashboard_msgs/srv/Popup_Response", "ur_dashboard_msgs/srv/RawRequest_Request", "ur_dashboard_msgs/srv/RawRequest_Response",
    "ur_dashboard_msgs/srv/SetOperationalMode_Request", "ur_dashboard_msgs/srv/SetOperationalMode_Response", "ur_dashboard_msgs/srv/SetUserRole_Request", "ur_dashboard_msgs/srv/SetUserRole_Response",
    "ur_dashboard_msgs/srv/UploadProgram_Request", "ur_dashboard_msgs/srv/UploadProgram_Response", "ur_dashboard_msgs/action/SetMode_Goal", "ur_dashboard_msgs/action/SetMode_Result",
    "ur_dashboard_msgs/action/SetMode_Feedback", "ur_msgs/msg/Analog", "ur_msgs/msg/Digital", "ur_msgs/msg/FrictionModelParameters",
    "ur_msgs/msg/IOStates", "ur_msgs/msg/MasterboardDataMsg", "ur_msgs/msg/RobotModeDataMsg", "ur_msgs/msg/RobotStateRTMsg",
    "ur_msgs/msg/ToolDataMsg", "ur_msgs/msg/ToolDataT1Msg", "ur_msgs/msg/ToolDataT2Msg", "ur_msgs/srv/GetRobotSoftwareVersion_Request",
    "ur_msgs/srv/GetRobotSoftwareVersion_Response", "ur_msgs/srv/SetAnalogOutput_Request", "ur_msgs/srv/SetAnalogOutput_Response", "ur_msgs/srv/SetForceMode_Request",
    "ur_msgs/srv/SetForceMode_Response", "ur_msgs/srv/SetFrictionModelParameters_Request", "ur_msgs/srv/SetFrictionModelParameters_Response", "ur_msgs/srv/SetGravity_Request",
    "ur_msgs/srv/SetGravity_Response", "ur_msgs/srv/SetIO_Request", "ur_msgs/srv/SetIO_Response", "ur_msgs/srv/SetPayload_Request",
    "ur_msgs/srv/SetPayload_Response", "ur_msgs/srv/SetSpeedSliderFraction_Request", "ur_msgs/srv/SetSpeedSliderFraction_Response", "ur_msgs/action/FollowJointTrajectoryUntil_Goal",
    "ur_msgs/action/FollowJointTrajectoryUntil_Result", "ur_msgs/action/FollowJointTrajectoryUntil_Feedback", "ur_msgs/action/SendScript_Goal", "ur_msgs/action/SendScript_Result",
    "ur_msgs/action/SendScript_Feedback", "ur_msgs/action/ToolContact_Goal", "ur_msgs/action/ToolContact_Result", "ur_msgs/action/ToolContact_Feedback"
)
ROUTES = (
    "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
)
FEEDBACK_ROUTES = (
    "/universal_robots/read",
)
COMMAND_ROUTES = (
    "/universal_robots/call", "/universal_robots/publish"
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
_OBS_REQS = ((0, 0, _obs._S_status_LE, _obs._S_status_BE, False),)
_ENC_ST_0 = struct.Struct('<b')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, status=3):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.status = status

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
        rec.status = vals[0]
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
        _ENC_ST_0.pack_into(buf, pos, self.status)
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

_INDEXED_OPS = ('universal_robots.wire.encode', 'universal_robots.wire.decode', 'universal_robots.feedback.submit', 'universal_robots.feedback.take', 'universal_robots.command.submit', 'universal_robots.command.result')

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

    def version(self): return _raw("universal_robots.version")
    def profile(self): return _raw("universal_robots.profile")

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
        return self._call_io("universal_robots.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("universal_robots.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("universal_robots.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("universal_robots.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("universal_robots.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("universal_robots.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 6
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    UR_MODE_POWER_OFF = 3
    UR_MODE_IDLE = 5
    UR_MODE_RUNNING = 7
    UR_SAFETY_NORMAL = 1
    UR_SAFETY_PROTECTIVE_STOP = 3
    UR_PROG_STOPPED = 0
    UR_PROG_PLAYING = 1
    UR_TOOL_VOLTAGE_24V = 24

class UrDashboardModeCmd:
    MAGIC = 1465000449
    WIRE_BYTES = 24
    def __init__(self, dashboard_op_code=1, robot_mode_target=7, safety_reset_bit=1, program_slot_id=12, speed_slider_pct=80):
        self.dashboard_op_code = dashboard_op_code
        self.robot_mode_target = robot_mode_target
        self.safety_reset_bit = safety_reset_bit
        self.program_slot_id = program_slot_id
        self.speed_slider_pct = speed_slider_pct
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.dashboard_op_code, int) and not isinstance(self.dashboard_op_code, bool) and 0 <= self.dashboard_op_code <= 8 and isinstance(self.robot_mode_target, int) and not isinstance(self.robot_mode_target, bool) and 0 <= self.robot_mode_target <= 8 and isinstance(self.safety_reset_bit, int) and not isinstance(self.safety_reset_bit, bool) and 0 <= self.safety_reset_bit <= 1 and isinstance(self.program_slot_id, int) and not isinstance(self.program_slot_id, bool) and 0 <= self.program_slot_id <= 1024 and isinstance(self.speed_slider_pct, int) and not isinstance(self.speed_slider_pct, bool) and 1 <= self.speed_slider_pct <= 100)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.dashboard_op_code, self.robot_mode_target, self.safety_reset_bit, self.program_slot_id, self.speed_slider_pct)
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
        r = cls(dashboard_op_code=v0, robot_mode_target=v1, safety_reset_bit=v2, program_slot_id=v3, speed_slider_pct=v4)
        return r if r.validate() else None

class UrRtdeServoJCmd:
    MAGIC = 1465000450
    WIRE_BYTES = 24
    def __init__(self, axis_index=2, q_des_mrad=1570, dq_des_mrad_s=900, lookahead_ms=100, gain_p=300):
        self.axis_index = axis_index
        self.q_des_mrad = q_des_mrad
        self.dq_des_mrad_s = dq_des_mrad_s
        self.lookahead_ms = lookahead_ms
        self.gain_p = gain_p
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 5 and isinstance(self.q_des_mrad, int) and not isinstance(self.q_des_mrad, bool) and -6283 <= self.q_des_mrad <= 6283 and isinstance(self.dq_des_mrad_s, int) and not isinstance(self.dq_des_mrad_s, bool) and -3300 <= self.dq_des_mrad_s <= 3300 and isinstance(self.lookahead_ms, int) and not isinstance(self.lookahead_ms, bool) and 30 <= self.lookahead_ms <= 200 and isinstance(self.gain_p, int) and not isinstance(self.gain_p, bool) and 100 <= self.gain_p <= 2000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.axis_index, self.q_des_mrad, self.dq_des_mrad_s, self.lookahead_ms, self.gain_p)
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
        r = cls(axis_index=v0, q_des_mrad=v1, dq_des_mrad_s=v2, lookahead_ms=v3, gain_p=v4)
        return r if r.validate() else None

class UrToolIoPayloadCmd:
    MAGIC = 1465000451
    WIRE_BYTES = 24
    def __init__(self, tool_voltage_v=24, dout_pin_idx=2, dout_level_bit=1, payload_mass_g=1250, aout_permille=500):
        self.tool_voltage_v = tool_voltage_v
        self.dout_pin_idx = dout_pin_idx
        self.dout_level_bit = dout_level_bit
        self.payload_mass_g = payload_mass_g
        self.aout_permille = aout_permille
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.tool_voltage_v, int) and not isinstance(self.tool_voltage_v, bool) and 0 <= self.tool_voltage_v <= 24 and isinstance(self.dout_pin_idx, int) and not isinstance(self.dout_pin_idx, bool) and 0 <= self.dout_pin_idx <= 17 and isinstance(self.dout_level_bit, int) and not isinstance(self.dout_level_bit, bool) and 0 <= self.dout_level_bit <= 1 and isinstance(self.payload_mass_g, int) and not isinstance(self.payload_mass_g, bool) and 0 <= self.payload_mass_g <= 20000 and isinstance(self.aout_permille, int) and not isinstance(self.aout_permille, bool) and 0 <= self.aout_permille <= 1000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.tool_voltage_v, self.dout_pin_idx, self.dout_level_bit, self.payload_mass_g, self.aout_permille)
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
        r = cls(tool_voltage_v=v0, dout_pin_idx=v1, dout_level_bit=v2, payload_mass_g=v3, aout_permille=v4)
        return r if r.validate() else None

class UrRtdeReceiveTelemetry:
    MAGIC = 1465000452
    WIRE_BYTES = 24
    def __init__(self, robot_mode_code=7, safety_mode_code=1, program_running=1, actual_q_mrad=1569, speed_scaling_pct=80):
        self.robot_mode_code = robot_mode_code
        self.safety_mode_code = safety_mode_code
        self.program_running = program_running
        self.actual_q_mrad = actual_q_mrad
        self.speed_scaling_pct = speed_scaling_pct
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.robot_mode_code, int) and not isinstance(self.robot_mode_code, bool) and 0 <= self.robot_mode_code <= 8 and isinstance(self.safety_mode_code, int) and not isinstance(self.safety_mode_code, bool) and 1 <= self.safety_mode_code <= 11 and isinstance(self.program_running, int) and not isinstance(self.program_running, bool) and 0 <= self.program_running <= 1 and isinstance(self.actual_q_mrad, int) and not isinstance(self.actual_q_mrad, bool) and -6283 <= self.actual_q_mrad <= 6283 and isinstance(self.speed_scaling_pct, int) and not isinstance(self.speed_scaling_pct, bool) and 0 <= self.speed_scaling_pct <= 100)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.robot_mode_code, self.safety_mode_code, self.program_running, self.actual_q_mrad, self.speed_scaling_pct)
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
        r = cls(robot_mode_code=v0, safety_mode_code=v1, program_running=v2, actual_q_mrad=v3, speed_scaling_pct=v4)
        return r if r.validate() else None

class UrDashboardClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def power_on_and_release_brakes(self, cmd, *, capacity=256):
        if not isinstance(cmd, UrDashboardModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UrRtdeControlClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_rtde_servo_j(self, cmd, *, capacity=256):
        if not isinstance(cmd, UrRtdeServoJCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UrToolIoClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_tool_voltage_and_payload(self, cmd, *, capacity=256):
        if not isinstance(cmd, UrToolIoPayloadCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class UrRtdeReceiveClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_rtde_and_safety_status(self, cmd, *, capacity=256):
        if not isinstance(cmd, UrRtdeReceiveTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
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
    ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,",
]
_NATIVE_GROUP_CHUNKS = [
    ",ur_dashboard_msgs,ur_msgs,",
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
