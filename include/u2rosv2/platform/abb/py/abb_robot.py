"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for abb."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import abb_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1"
DEFAULT_VERSION = 1280
DEFAULT_PROFILE_ID = 66756009
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 2
WIRE_TYPE_COUNT = 3
OFFICIAL_RECORD_COUNT = 139
OFFICIAL_CONSTANT_COUNT = 127
ROUTE_COUNT = 6
ROUTE_SAMPLE_COUNT = 6
FEEDBACK_ROUTE_COUNT = 2
COMMAND_ROUTE_COUNT = 4
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 286
SAMPLE_FRAME = bytes([0, 0, 72, 65, 0, 0, 48, 192, 0, 0, 0, 63])

class Profiles:
    PROFILE_ABB_ROBOT_DRIVER_0_5_0 = 66756009
    PROFILE_ABB_ROS2_1_0_0 = 1147717684

class WireTypes:
    WIRE_TYPE_ABB_RAPID_MSGS_POS = 1
    WIRE_TYPE_ABB_RAPID_MSGS_ORIENT = 2
    WIRE_TYPE_ABB_RAPID_MSGS_POSE = 3

class OfficialConstants:
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED = 1
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR = 2
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED = 3
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING = 4
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED = 1
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON = 2
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF = 3
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED = 1
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED = 2
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING = 3
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN = 1
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE = 2
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE = 3
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE = 4
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE = 5
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN = 1
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE = 2
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT = 3
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE = 4
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP = 5
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM = 6
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM = 7
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN = 1
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE = 2
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE = 3
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE = 4
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO = 5
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN = 6
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT = 7
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 = 8
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 = 9
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 = 10
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 = 11
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 = 12
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 = 13
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 = 14
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 = 15
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN = 1
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY = 2
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED = 3
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED = 4
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED = 5
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS = ""
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS = 1
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED = 2
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY = "Server is busy"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY = 1001
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME = "Filename is empty"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME = 2001
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME = "Signal name is empty"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME = 2002
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME = "RAPID task name is empty"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME = 2003
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME = "RAPID module name is empty"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME = 2004
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME = "RAPID symbol name is empty"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME = 2005
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE = "Robot controller is not in AUTO mode"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE = 3001
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF = "Motors are off"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF = 3002
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON = "Motors are on"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON = 3003
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED = "RAPID has not been stopped"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED = 3004
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING = "RAPID is not running"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING = 3005
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING = "No runtime states received for any StateMachine Add-In instance"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING = 4001
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK = "RAPID task not found among known StateMachine Add-In instances"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK = 4002
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED = "StateMachine Add-In instance has not been initialized"
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED = 4003
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE = 1
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT = 2
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT = 3
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE = 4
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED = 0
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED = 1
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN = 1
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY = 2
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED = 3
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED = 4
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED = 5
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND = 1
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA = 2
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION = 3
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION = 4
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON = 1
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF = 2
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR = 1
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED = 2
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING = 3
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED = 1
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 = 3
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING = 3
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN = 2
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL = 3
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE = 0
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING = 1
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED = 2

OFFICIAL_RECORDS = (
    "std_msgs/Header", "abb_egm_msgs/EGMChannelState", "abb_egm_msgs/EGMState", "abb_rapid_msgs/ConfData",
    "abb_rapid_msgs/ExtJoint", "abb_rapid_msgs/RobJoint", "abb_rapid_msgs/JointTarget", "abb_rapid_msgs/Pos",
    "abb_rapid_msgs/Orient", "abb_rapid_msgs/LoadData", "abb_rapid_msgs/Pose", "abb_rapid_msgs/RobTarget",
    "abb_rapid_msgs/ToolData", "abb_rapid_msgs/WObjData", "abb_rapid_sm_addin_msgs/EGMActivateSettings", "abb_rapid_sm_addin_msgs/EGMRunSettings",
    "abb_rapid_sm_addin_msgs/EGMSetupSettings", "abb_rapid_sm_addin_msgs/EGMStopSettings", "abb_rapid_sm_addin_msgs/EGMSettings", "abb_rapid_sm_addin_msgs/StateMachineState",
    "abb_rapid_sm_addin_msgs/RuntimeState", "abb_rapid_sm_addin_msgs/GetEGMSettingsRequest", "abb_rapid_sm_addin_msgs/GetEGMSettingsResponse", "abb_rapid_sm_addin_msgs/SetEGMSettingsRequest",
    "abb_rapid_sm_addin_msgs/SetEGMSettingsResponse", "abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest", "abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse", "abb_rapid_sm_addin_msgs/SetSGCommandRequest",
    "abb_rapid_sm_addin_msgs/SetSGCommandResponse", "abb_robot_msgs/MechanicalUnitState", "abb_robot_msgs/RAPIDSymbolPath", "abb_robot_msgs/RAPIDTaskState",
    "abb_robot_msgs/ServiceResponses", "abb_robot_msgs/SystemState", "abb_robot_msgs/GetFileContentsRequest", "abb_robot_msgs/GetFileContentsResponse",
    "abb_robot_msgs/GetIOSignalRequest", "abb_robot_msgs/GetIOSignalResponse", "abb_robot_msgs/GetRAPIDBoolRequest", "abb_robot_msgs/GetRAPIDBoolResponse",
    "abb_robot_msgs/GetRAPIDDnumRequest", "abb_robot_msgs/GetRAPIDDnumResponse", "abb_robot_msgs/GetRAPIDNumRequest", "abb_robot_msgs/GetRAPIDNumResponse",
    "abb_robot_msgs/GetRAPIDStringRequest", "abb_robot_msgs/GetRAPIDStringResponse", "abb_robot_msgs/GetRAPIDSymbolRequest", "abb_robot_msgs/GetRAPIDSymbolResponse",
    "abb_robot_msgs/GetRobotControllerDescriptionRequest", "abb_robot_msgs/GetRobotControllerDescriptionResponse", "abb_robot_msgs/GetSpeedRatioRequest", "abb_robot_msgs/GetSpeedRatioResponse",
    "abb_robot_msgs/SetFileContentsRequest", "abb_robot_msgs/SetFileContentsResponse", "abb_robot_msgs/SetIOSignalRequest", "abb_robot_msgs/SetIOSignalResponse",
    "abb_robot_msgs/SetRAPIDBoolRequest", "abb_robot_msgs/SetRAPIDBoolResponse", "abb_robot_msgs/SetRAPIDDnumRequest", "abb_robot_msgs/SetRAPIDDnumResponse",
    "abb_robot_msgs/SetRAPIDNumRequest", "abb_robot_msgs/SetRAPIDNumResponse", "abb_robot_msgs/SetRAPIDStringRequest", "abb_robot_msgs/SetRAPIDStringResponse",
    "abb_robot_msgs/SetRAPIDSymbolRequest", "abb_robot_msgs/SetRAPIDSymbolResponse", "abb_robot_msgs/SetSpeedRatioRequest", "abb_robot_msgs/SetSpeedRatioResponse",
    "abb_robot_msgs/TriggerWithResultCodeRequest", "abb_robot_msgs/TriggerWithResultCodeResponse", "abb_proto/abb.robot.Header", "abb_proto/abb.robot.RobotControllerDescription",
    "abb_proto/abb.robot.RobotWareVersion", "abb_proto/abb.robot.Cartesian", "abb_proto/abb.robot.Quaternion", "abb_proto/abb.robot.Pose",
    "abb_proto/abb.robot.RobotIndicators", "abb_proto/abb.robot.OptionIndicators", "abb_proto/abb.robot.AddInIndicators", "abb_proto/abb.robot.SystemIndicators",
    "abb_proto/abb.robot.Transmission", "abb_proto/abb.robot.Arm", "abb_proto/abb.robot.Joint", "abb_proto/abb.robot.StandardizedJoint",
    "abb_proto/abb.robot.Single", "abb_proto/abb.robot.Robot", "abb_proto/abb.robot.MechanicalUnit", "abb_proto/abb.robot.MechanicalUnitGroup",
    "abb_proto/abb.robot.RAPIDModule", "abb_proto/abb.robot.RAPIDTask", "abb_proto/abb.egm.EgmHeader", "abb_proto/abb.egm.EgmCartesian",
    "abb_proto/abb.egm.EgmQuaternion", "abb_proto/abb.egm.EgmEuler", "abb_proto/abb.egm.EgmClock", "abb_proto/abb.egm.EgmPose",
    "abb_proto/abb.egm.EgmCartesianSpeed", "abb_proto/abb.egm.EgmJoints", "abb_proto/abb.egm.EgmExternalJoints", "abb_proto/abb.egm.EgmPlanned",
    "abb_proto/abb.egm.EgmSpeedRef", "abb_proto/abb.egm.EgmPathCorr", "abb_proto/abb.egm.EgmFeedBack", "abb_proto/abb.egm.EgmMotorState",
    "abb_proto/abb.egm.EgmMCIState", "abb_proto/abb.egm.EgmRapidCtrlExecState", "abb_proto/abb.egm.EgmTestSignals", "abb_proto/abb.egm.EgmMeasuredForce",
    "abb_proto/abb.egm.EgmRobot", "abb_proto/abb.egm.EgmSensor", "abb_proto/abb.egm.EgmSensorPathCorr", "abb_proto/abb.egm.wrapper.Header",
    "abb_proto/abb.egm.wrapper.Status", "abb_proto/abb.egm.wrapper.Clock", "abb_proto/abb.egm.wrapper.Joints", "abb_proto/abb.egm.wrapper.JointSpace",
    "abb_proto/abb.egm.wrapper.Cartesian", "abb_proto/abb.egm.wrapper.Euler", "abb_proto/abb.egm.wrapper.Quaternion", "abb_proto/abb.egm.wrapper.CartesianPose",
    "abb_proto/abb.egm.wrapper.CartesianVelocity", "abb_proto/abb.egm.wrapper.CartesianSpace", "abb_proto/abb.egm.wrapper.Robot", "abb_proto/abb.egm.wrapper.External",
    "abb_proto/abb.egm.wrapper.Feedback", "abb_proto/abb.egm.wrapper.Planned", "abb_proto/abb.egm.wrapper.Input", "abb_proto/abb.egm.wrapper.Output",
    "abb_proto/abb.egm.wrapper.trajectory.JointGoal", "abb_proto/abb.egm.wrapper.trajectory.CartesianGoal", "abb_proto/abb.egm.wrapper.trajectory.RobotGoal", "abb_proto/abb.egm.wrapper.trajectory.ExternalGoal",
    "abb_proto/abb.egm.wrapper.trajectory.PointGoal", "abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal", "abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal", "abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal",
    "abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal", "abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal", "abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress"
)
ROUTES = (
    "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
    "/abb/call", "/abb/publish"
)
FEEDBACK_ROUTES = (
    "/abb/read",
)
COMMAND_ROUTES = (
    "/abb/publish", "/abb/call"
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
_OBS_REQS = ((0, 0, _obs._S_x_LE, _obs._S_x_BE, False), (1, 0, _obs._S_y_LE, _obs._S_y_BE, False), (2, 0, _obs._S_z_LE, _obs._S_z_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<f')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, x=12.5, y=-2.75, z=0.5):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.x = x
        self.y = y
        self.z = z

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
        rec.x = vals[0]
        rec.y = vals[1]
        rec.z = vals[2]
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
        _ENC_ST_0.pack_into(buf, pos, self.x)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (4, False)
        _ENC_ST_1.pack_into(buf, pos, self.y)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (8, False)
        _ENC_ST_2.pack_into(buf, pos, self.z)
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

_INDEXED_OPS = ('abb.wire.encode', 'abb.wire.decode', 'abb.feedback.submit', 'abb.feedback.take', 'abb.command.submit', 'abb.command.result')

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

    def version(self): return _raw("abb.version")
    def profile(self): return _raw("abb.profile")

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
        return self._call_io("abb.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("abb.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("abb.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("abb.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("abb.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("abb.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 6
DOMAIN_CONTROL_HZ = 250
class DomainEnums:
    ABB_RWS_OPMODE_INIT = 0
    ABB_RWS_OPMODE_AUTO = 1
    ABB_RWS_OPMODE_MANUAL_REDUCED = 2
    ABB_EGM_STATE_STOPPED = 0
    ABB_EGM_STATE_RUNNING = 2
    ABB_MOTORS_OFF = 0
    ABB_MOTORS_ON = 1
    ABB_RAPID_EXEC_RUNNING = 1

class AbbRwsStateCmd:
    MAGIC = 1464992001
    WIRE_BYTES = 24
    def __init__(self, op_mode_code=1, motors_state=1, rapid_exec_flag=1, sm_addin_state=2, mech_unit_idx=0):
        self.op_mode_code = op_mode_code
        self.motors_state = motors_state
        self.rapid_exec_flag = rapid_exec_flag
        self.sm_addin_state = sm_addin_state
        self.mech_unit_idx = mech_unit_idx
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.op_mode_code, int) and not isinstance(self.op_mode_code, bool) and 0 <= self.op_mode_code <= 4 and isinstance(self.motors_state, int) and not isinstance(self.motors_state, bool) and 0 <= self.motors_state <= 2 and isinstance(self.rapid_exec_flag, int) and not isinstance(self.rapid_exec_flag, bool) and 0 <= self.rapid_exec_flag <= 1 and isinstance(self.sm_addin_state, int) and not isinstance(self.sm_addin_state, bool) and 0 <= self.sm_addin_state <= 8 and isinstance(self.mech_unit_idx, int) and not isinstance(self.mech_unit_idx, bool) and 0 <= self.mech_unit_idx <= 7)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.op_mode_code, self.motors_state, self.rapid_exec_flag, self.sm_addin_state, self.mech_unit_idx)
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
        r = cls(op_mode_code=v0, motors_state=v1, rapid_exec_flag=v2, sm_addin_state=v3, mech_unit_idx=v4)
        return r if r.validate() else None

class AbbEgmJointCmd:
    MAGIC = 1464992002
    WIRE_BYTES = 24
    def __init__(self, egm_channel_idx=0, axis_index=2, joint_target_mdeg=45000, speed_ref_mdeg_s=25000, cond_min_ms=200):
        self.egm_channel_idx = egm_channel_idx
        self.axis_index = axis_index
        self.joint_target_mdeg = joint_target_mdeg
        self.speed_ref_mdeg_s = speed_ref_mdeg_s
        self.cond_min_ms = cond_min_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.egm_channel_idx, int) and not isinstance(self.egm_channel_idx, bool) and 0 <= self.egm_channel_idx <= 3 and isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 5 and isinstance(self.joint_target_mdeg, int) and not isinstance(self.joint_target_mdeg, bool) and -180000 <= self.joint_target_mdeg <= 180000 and isinstance(self.speed_ref_mdeg_s, int) and not isinstance(self.speed_ref_mdeg_s, bool) and -120000 <= self.speed_ref_mdeg_s <= 120000 and isinstance(self.cond_min_ms, int) and not isinstance(self.cond_min_ms, bool) and 1 <= self.cond_min_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.egm_channel_idx, self.axis_index, self.joint_target_mdeg, self.speed_ref_mdeg_s, self.cond_min_ms)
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
        r = cls(egm_channel_idx=v0, axis_index=v1, joint_target_mdeg=v2, speed_ref_mdeg_s=v3, cond_min_ms=v4)
        return r if r.validate() else None

class AbbRapidIoCmd:
    MAGIC = 1464992003
    WIRE_BYTES = 24
    def __init__(self, signal_port_idx=4, digital_out_val=1, analog_mv_out=5000, rapid_task_idx=0, symbol_tag_id=101):
        self.signal_port_idx = signal_port_idx
        self.digital_out_val = digital_out_val
        self.analog_mv_out = analog_mv_out
        self.rapid_task_idx = rapid_task_idx
        self.symbol_tag_id = symbol_tag_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.signal_port_idx, int) and not isinstance(self.signal_port_idx, bool) and 0 <= self.signal_port_idx <= 63 and isinstance(self.digital_out_val, int) and not isinstance(self.digital_out_val, bool) and 0 <= self.digital_out_val <= 1 and isinstance(self.analog_mv_out, int) and not isinstance(self.analog_mv_out, bool) and -10000 <= self.analog_mv_out <= 10000 and isinstance(self.rapid_task_idx, int) and not isinstance(self.rapid_task_idx, bool) and 0 <= self.rapid_task_idx <= 7 and isinstance(self.symbol_tag_id, int) and not isinstance(self.symbol_tag_id, bool) and 1 <= self.symbol_tag_id <= 99999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.signal_port_idx, self.digital_out_val, self.analog_mv_out, self.rapid_task_idx, self.symbol_tag_id)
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
        r = cls(signal_port_idx=v0, digital_out_val=v1, analog_mv_out=v2, rapid_task_idx=v3, symbol_tag_id=v4)
        return r if r.validate() else None

class AbbEgmControllerTelemetry:
    MAGIC = 1464992004
    WIRE_BYTES = 24
    def __init__(self, ctrl_mode_code=1, egm_util_pct=73, axis_pos_mdeg=44950, axis_vel_mdeg_s=12000, motors_on_bit=1):
        self.ctrl_mode_code = ctrl_mode_code
        self.egm_util_pct = egm_util_pct
        self.axis_pos_mdeg = axis_pos_mdeg
        self.axis_vel_mdeg_s = axis_vel_mdeg_s
        self.motors_on_bit = motors_on_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 0 <= self.ctrl_mode_code <= 4 and isinstance(self.egm_util_pct, int) and not isinstance(self.egm_util_pct, bool) and 0 <= self.egm_util_pct <= 100 and isinstance(self.axis_pos_mdeg, int) and not isinstance(self.axis_pos_mdeg, bool) and -180000 <= self.axis_pos_mdeg <= 180000 and isinstance(self.axis_vel_mdeg_s, int) and not isinstance(self.axis_vel_mdeg_s, bool) and -120000 <= self.axis_vel_mdeg_s <= 120000 and isinstance(self.motors_on_bit, int) and not isinstance(self.motors_on_bit, bool) and 0 <= self.motors_on_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.ctrl_mode_code, self.egm_util_pct, self.axis_pos_mdeg, self.axis_vel_mdeg_s, self.motors_on_bit)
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
        r = cls(ctrl_mode_code=v0, egm_util_pct=v1, axis_pos_mdeg=v2, axis_vel_mdeg_s=v3, motors_on_bit=v4)
        return r if r.validate() else None

class AbbRwsStateMachineClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_auto_motors_and_rapid(self, cmd, *, capacity=256):
        if not isinstance(cmd, AbbRwsStateCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AbbEgmGuidanceClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_egm_joint_reference(self, cmd, *, capacity=256):
        if not isinstance(cmd, AbbEgmJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AbbRapidIoClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def write_signal_and_symbol(self, cmd, *, capacity=256):
        if not isinstance(cmd, AbbRapidIoCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AbbControllerMonitorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def monitor_controller_state(self, cmd, *, capacity=256):
        if not isinstance(cmd, AbbEgmControllerTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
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
    ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,",
    ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,",
    ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,",
    ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,",
    ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,",
]
_NATIVE_GROUP_CHUNKS = [
    ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,",
]
_NATIVE_METHOD_SET = frozenset(k for ch in _NATIVE_METHOD_CHUNKS for k in ch.split(',') if k)
def has_native_method(name):
    return isinstance(name, str) and name in _NATIVE_METHOD_SET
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
