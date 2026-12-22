-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for abb.
local obs = require("uwrosv2/platform/abb/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1"
M.DEFAULT_VERSION = 1280
M.DEFAULT_PROFILE_ID = 66756009
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 2
M.WIRE_TYPE_COUNT = 3
M.OFFICIAL_RECORD_COUNT = 139
M.OFFICIAL_CONSTANT_COUNT = 127
M.ROUTE_COUNT = 6
M.ROUTE_SAMPLE_COUNT = 6
M.FEEDBACK_ROUTE_COUNT = 2
M.COMMAND_ROUTE_COUNT = 4
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 286
M.OPERATIONS = {
    "abb.version", "abb.profile", "abb.wire.decode", "abb.wire.encode",
    "abb.feedback.submit", "abb.feedback.take", "abb.command.submit", "abb.command.result"
}
M.PROFILES = {
    PROFILE_ABB_ROBOT_DRIVER_0_5_0 = 66756009,
    PROFILE_ABB_ROS2_1_0_0 = 1147717684,
}
M.WIRE_TYPES = {
    WIRE_TYPE_ABB_RAPID_MSGS_POS = 1,
    WIRE_TYPE_ABB_RAPID_MSGS_ORIENT = 2,
    WIRE_TYPE_ABB_RAPID_MSGS_POSE = 3,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED = 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR = 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED = 3,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING = 4,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED = 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON = 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF = 3,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED = 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED = 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING = 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN = 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE = 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE = 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE = 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE = 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN = 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE = 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT = 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE = 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP = 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM = 6,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM = 7,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN = 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE = 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE = 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE = 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO = 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN = 6,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT = 7,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 = 8,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 = 9,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 = 10,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 = 11,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 = 12,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 = 13,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 = 14,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 = 15,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN = 1,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY = 2,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED = 3,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED = 4,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED = 5,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS = "",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS = 1,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED = 2,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY = "Server is busy",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY = 1001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME = "Filename is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME = 2001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME = "Signal name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME = 2002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME = "RAPID task name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME = 2003,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME = "RAPID module name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME = 2004,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME = "RAPID symbol name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME = 2005,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE = "Robot controller is not in AUTO mode",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE = 3001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF = "Motors are off",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF = 3002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON = "Motors are on",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON = 3003,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED = "RAPID has not been stopped",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED = 3004,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING = "RAPID is not running",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING = 3005,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING = "No runtime states received for any StateMachine Add-In instance",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING = 4001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK = "RAPID task not found among known StateMachine Add-In instances",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK = 4002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED = "StateMachine Add-In instance has not been initialized",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED = 4003,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE = 1,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT = 2,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT = 3,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE = 4,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED = 0,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED = 1,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN = 1,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY = 2,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED = 3,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED = 4,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED = 5,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND = 1,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA = 2,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION = 3,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION = 4,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON = 1,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF = 2,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR = 1,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED = 2,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING = 3,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED = 1,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 = 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING = 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN = 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL = 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE = 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING = 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED = 2,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
    "/abb/call", "/abb/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/abb/read"] = 'feedback',
    ["/abb/publish"] = 'command',
    ["/abb/call"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 0, 72, 65, 0, 0, 48, 192, 0, 0, 0, 63 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "x", num = 0, idx = 0, off = 1, w = 4, big = false, sample = { 0, 0, 72, 65 } },
    { name = "y", num = 1, idx = 0, off = 5, w = 4, big = false, sample = { 0, 0, 48, 192 } },
    { name = "z", num = 2, idx = 0, off = 9, w = 4, big = false, sample = { 0, 0, 0, 63 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 0, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("abb.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("abb.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("abb.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("abb.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("abb.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("abb.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("abb.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("abb.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 6
M.DOMAIN_CONTROL_HZ = 250
M.DOMAIN_ENUMS = {
    ABB_RWS_OPMODE_INIT = 0,
    ABB_RWS_OPMODE_AUTO = 1,
    ABB_RWS_OPMODE_MANUAL_REDUCED = 2,
    ABB_EGM_STATE_STOPPED = 0,
    ABB_EGM_STATE_RUNNING = 2,
    ABB_MOTORS_OFF = 0,
    ABB_MOTORS_ON = 1,
    ABB_RAPID_EXEC_RUNNING = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.abb_rws_state_cmd_sample()
    return { op_mode_code = 1, motors_state = 1, rapid_exec_flag = 1, sm_addin_state = 2, mech_unit_idx = 0 }
end
function M.abb_rws_state_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.op_mode_code, 0, 4) then return false end
    if not is_int_in(r.motors_state, 0, 2) then return false end
    if not is_int_in(r.rapid_exec_flag, 0, 1) then return false end
    if not is_int_in(r.sm_addin_state, 0, 8) then return false end
    if not is_int_in(r.mech_unit_idx, 0, 7) then return false end
    return true
end
function M.abb_rws_state_cmd_encode(r)
    if not M.abb_rws_state_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992001)
    push_i32_le(out, r.op_mode_code)
    push_i32_le(out, r.motors_state)
    push_i32_le(out, r.rapid_exec_flag)
    push_i32_le(out, r.sm_addin_state)
    push_i32_le(out, r.mech_unit_idx)
    return out
end
function M.abb_rws_state_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992001 then return nil end
    local r = { op_mode_code = read_i32_le(b, 5), motors_state = read_i32_le(b, 9), rapid_exec_flag = read_i32_le(b, 13), sm_addin_state = read_i32_le(b, 17), mech_unit_idx = read_i32_le(b, 21) }
    if M.abb_rws_state_cmd_validate(r) then return r end
    return nil
end
M.AbbRwsStateCmd = { sample = M.abb_rws_state_cmd_sample, validate = M.abb_rws_state_cmd_validate, encode = M.abb_rws_state_cmd_encode, decode = M.abb_rws_state_cmd_decode }
function M.abb_egm_joint_cmd_sample()
    return { egm_channel_idx = 0, axis_index = 2, joint_target_mdeg = 45000, speed_ref_mdeg_s = 25000, cond_min_ms = 200 }
end
function M.abb_egm_joint_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.egm_channel_idx, 0, 3) then return false end
    if not is_int_in(r.axis_index, 0, 5) then return false end
    if not is_int_in(r.joint_target_mdeg, -180000, 180000) then return false end
    if not is_int_in(r.speed_ref_mdeg_s, -120000, 120000) then return false end
    if not is_int_in(r.cond_min_ms, 1, 5000) then return false end
    return true
end
function M.abb_egm_joint_cmd_encode(r)
    if not M.abb_egm_joint_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992002)
    push_i32_le(out, r.egm_channel_idx)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.joint_target_mdeg)
    push_i32_le(out, r.speed_ref_mdeg_s)
    push_i32_le(out, r.cond_min_ms)
    return out
end
function M.abb_egm_joint_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992002 then return nil end
    local r = { egm_channel_idx = read_i32_le(b, 5), axis_index = read_i32_le(b, 9), joint_target_mdeg = read_i32_le(b, 13), speed_ref_mdeg_s = read_i32_le(b, 17), cond_min_ms = read_i32_le(b, 21) }
    if M.abb_egm_joint_cmd_validate(r) then return r end
    return nil
end
M.AbbEgmJointCmd = { sample = M.abb_egm_joint_cmd_sample, validate = M.abb_egm_joint_cmd_validate, encode = M.abb_egm_joint_cmd_encode, decode = M.abb_egm_joint_cmd_decode }
function M.abb_rapid_io_cmd_sample()
    return { signal_port_idx = 4, digital_out_val = 1, analog_mv_out = 5000, rapid_task_idx = 0, symbol_tag_id = 101 }
end
function M.abb_rapid_io_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.signal_port_idx, 0, 63) then return false end
    if not is_int_in(r.digital_out_val, 0, 1) then return false end
    if not is_int_in(r.analog_mv_out, -10000, 10000) then return false end
    if not is_int_in(r.rapid_task_idx, 0, 7) then return false end
    if not is_int_in(r.symbol_tag_id, 1, 99999) then return false end
    return true
end
function M.abb_rapid_io_cmd_encode(r)
    if not M.abb_rapid_io_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992003)
    push_i32_le(out, r.signal_port_idx)
    push_i32_le(out, r.digital_out_val)
    push_i32_le(out, r.analog_mv_out)
    push_i32_le(out, r.rapid_task_idx)
    push_i32_le(out, r.symbol_tag_id)
    return out
end
function M.abb_rapid_io_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992003 then return nil end
    local r = { signal_port_idx = read_i32_le(b, 5), digital_out_val = read_i32_le(b, 9), analog_mv_out = read_i32_le(b, 13), rapid_task_idx = read_i32_le(b, 17), symbol_tag_id = read_i32_le(b, 21) }
    if M.abb_rapid_io_cmd_validate(r) then return r end
    return nil
end
M.AbbRapidIoCmd = { sample = M.abb_rapid_io_cmd_sample, validate = M.abb_rapid_io_cmd_validate, encode = M.abb_rapid_io_cmd_encode, decode = M.abb_rapid_io_cmd_decode }
function M.abb_egm_controller_telemetry_sample()
    return { ctrl_mode_code = 1, egm_util_pct = 73, axis_pos_mdeg = 44950, axis_vel_mdeg_s = 12000, motors_on_bit = 1 }
end
function M.abb_egm_controller_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.ctrl_mode_code, 0, 4) then return false end
    if not is_int_in(r.egm_util_pct, 0, 100) then return false end
    if not is_int_in(r.axis_pos_mdeg, -180000, 180000) then return false end
    if not is_int_in(r.axis_vel_mdeg_s, -120000, 120000) then return false end
    if not is_int_in(r.motors_on_bit, 0, 1) then return false end
    return true
end
function M.abb_egm_controller_telemetry_encode(r)
    if not M.abb_egm_controller_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992004)
    push_i32_le(out, r.ctrl_mode_code)
    push_i32_le(out, r.egm_util_pct)
    push_i32_le(out, r.axis_pos_mdeg)
    push_i32_le(out, r.axis_vel_mdeg_s)
    push_i32_le(out, r.motors_on_bit)
    return out
end
function M.abb_egm_controller_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992004 then return nil end
    local r = { ctrl_mode_code = read_i32_le(b, 5), egm_util_pct = read_i32_le(b, 9), axis_pos_mdeg = read_i32_le(b, 13), axis_vel_mdeg_s = read_i32_le(b, 17), motors_on_bit = read_i32_le(b, 21) }
    if M.abb_egm_controller_telemetry_validate(r) then return r end
    return nil
end
M.AbbEgmControllerTelemetry = { sample = M.abb_egm_controller_telemetry_sample, validate = M.abb_egm_controller_telemetry_validate, encode = M.abb_egm_controller_telemetry_encode, decode = M.abb_egm_controller_telemetry_decode }
function M.new_abb_rws_state_machine_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_auto_motors_and_rapid(cmd)
        local wire = M.abb_rws_state_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AbbRwsStateMachineClient = M.new_abb_rws_state_machine_client
function M.new_abb_egm_guidance_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_egm_joint_reference(cmd)
        local wire = M.abb_egm_joint_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AbbEgmGuidanceClient = M.new_abb_egm_guidance_client
function M.new_abb_rapid_io_client(client)
    local s = { client = client, next_seq = 1 }
    function s:write_signal_and_symbol(cmd)
        local wire = M.abb_rapid_io_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AbbRapidIoClient = M.new_abb_rapid_io_client
function M.new_abb_controller_monitor_client(client)
    local s = { client = client, next_seq = 1 }
    function s:monitor_controller_state(cmd)
        local wire = M.abb_egm_controller_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.AbbControllerMonitorClient = M.new_abb_controller_monitor_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 6
M.MUJOCO_NV = 6
M.MUJOCO_NU = 0
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,',
    ',MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,',
    ',RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,',
    ',SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,',
    ',RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,',
}
local _NATIVE_METHOD_SET = {}
for _, chunk in ipairs(_NATIVE_METHOD_CHUNKS) do
    for k in string.gmatch(chunk, '[^,]+') do _NATIVE_METHOD_SET[k] = true end
end
function M.has_native_method(name)
    return type(name) == 'string' and _NATIVE_METHOD_SET[name] == true
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
