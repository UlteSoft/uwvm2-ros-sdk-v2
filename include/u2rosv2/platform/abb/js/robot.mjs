/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for abb. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1";
export const DEFAULT_VERSION = 1280;
export const DEFAULT_PROFILE_ID = 66756009;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 2;
export const WIRE_TYPE_COUNT = 3;
export const OFFICIAL_RECORD_COUNT = 139;
export const OFFICIAL_CONSTANT_COUNT = 127;
export const ROUTE_COUNT = 6;
export const ROUTE_SAMPLE_COUNT = 6;
export const FEEDBACK_ROUTE_COUNT = 2;
export const COMMAND_ROUTE_COUNT = 4;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 286;

export const Profiles = Object.freeze({
    PROFILE_ABB_ROBOT_DRIVER_0_5_0: 66756009,
    PROFILE_ABB_ROS2_1_0_0: 1147717684,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_ABB_RAPID_MSGS_POS: 1,
    WIRE_TYPE_ABB_RAPID_MSGS_ORIENT: 2,
    WIRE_TYPE_ABB_RAPID_MSGS_POSE: 3,
});

export const OfficialConstants = Object.freeze({
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED: 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR: 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED: 3,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING: 4,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED: 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON: 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF: 3,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED: 1,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED: 2,
    CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING: 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN: 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE: 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE: 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE: 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE: 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN: 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE: 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT: 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE: 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP: 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM: 6,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM: 7,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN: 1,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE: 2,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE: 3,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE: 4,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO: 5,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN: 6,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT: 7,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1: 8,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2: 9,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1: 10,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2: 11,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1: 12,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2: 13,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1: 14,
    CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2: 15,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN: 1,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY: 2,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED: 3,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED: 4,
    CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED: 5,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS: "",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS: 1,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED: "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED: 2,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY: "Server is busy",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY: 1001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME: "Filename is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME: 2001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME: "Signal name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME: 2002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME: "RAPID task name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME: 2003,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME: "RAPID module name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME: 2004,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME: "RAPID symbol name is empty",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME: 2005,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE: "Robot controller is not in AUTO mode",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE: 3001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF: "Motors are off",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF: 3002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON: "Motors are on",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON: 3003,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED: "RAPID has not been stopped",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED: 3004,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING: "RAPID is not running",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING: 3005,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING: "No runtime states received for any StateMachine Add-In instance",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING: 4001,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK: "RAPID task not found among known StateMachine Add-In instances",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK: 4002,
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED: "StateMachine Add-In instance has not been initialized",
    CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED: 4003,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE: 1,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT: 2,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT: 3,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE: 4,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED: 0,
    CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED: 1,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN: 1,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY: 2,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED: 3,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED: 4,
    CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED: 5,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND: 1,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA: 2,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION: 3,
    CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION: 4,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON: 1,
    CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF: 2,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR: 1,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED: 2,
    CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING: 3,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED: 1,
    CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02: 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING: 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN: 2,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL: 3,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE: 0,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING: 1,
    CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED: 2,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
    "/abb/call", "/abb/publish"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/abb/read"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/abb/publish", "/abb/call"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f]);
const _OBS_REQS = [[0, 0], [1, 0], [2, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.x = init.x !== undefined ? init.x : Math.fround(12.5);
        this.y = init.y !== undefined ? init.y : Math.fround(-2.75);
        this.z = init.z !== undefined ? init.z : Math.fround(0.5);
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.x = res[0];
        rec.y = res[1];
        rec.z = res[2];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [0, true];
        view.setFloat32(pos0, this.x, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [4, true];
        view.setFloat32(pos1, this.y, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [8, true];
        view.setFloat32(pos2, this.z, le2);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["abb.wire.encode", "abb.wire.decode", "abb.feedback.submit", "abb.feedback.take", "abb.command.submit", "abb.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["abb.version"](); }
    profile() { return globalThis.wros.raw["abb.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("abb.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("abb.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("abb.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("abb.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("abb.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("abb.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 6;
export const DOMAIN_CONTROL_HZ = 250;
export const DomainEnums = Object.freeze({
    ABB_RWS_OPMODE_INIT: 0,
    ABB_RWS_OPMODE_AUTO: 1,
    ABB_RWS_OPMODE_MANUAL_REDUCED: 2,
    ABB_EGM_STATE_STOPPED: 0,
    ABB_EGM_STATE_RUNNING: 2,
    ABB_MOTORS_OFF: 0,
    ABB_MOTORS_ON: 1,
    ABB_RAPID_EXEC_RUNNING: 1,
});

export class AbbRwsStateCmd {
    constructor(init = {}) {
        this.opModeCode = init.opModeCode !== undefined ? init.opModeCode : 1;
        this.motorsState = init.motorsState !== undefined ? init.motorsState : 1;
        this.rapidExecFlag = init.rapidExecFlag !== undefined ? init.rapidExecFlag : 1;
        this.smAddinState = init.smAddinState !== undefined ? init.smAddinState : 2;
        this.mechUnitIdx = init.mechUnitIdx !== undefined ? init.mechUnitIdx : 0;
    }
    static sample() { return new AbbRwsStateCmd(); }
    validate() {
        if (!Number.isInteger(this.opModeCode) || this.opModeCode < 0 || this.opModeCode > 4) return false;
        if (!Number.isInteger(this.motorsState) || this.motorsState < 0 || this.motorsState > 2) return false;
        if (!Number.isInteger(this.rapidExecFlag) || this.rapidExecFlag < 0 || this.rapidExecFlag > 1) return false;
        if (!Number.isInteger(this.smAddinState) || this.smAddinState < 0 || this.smAddinState > 8) return false;
        if (!Number.isInteger(this.mechUnitIdx) || this.mechUnitIdx < 0 || this.mechUnitIdx > 7) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 1; out[2] = 82; out[3] = 87;
        const v0 = this.opModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.motorsState | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.rapidExecFlag | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.smAddinState | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.mechUnitIdx | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992001) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 4) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 2) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 8) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 7) return null;
        const r = Object.create(AbbRwsStateCmd.prototype);
        r.opModeCode = v0;
        r.motorsState = v1;
        r.rapidExecFlag = v2;
        r.smAddinState = v3;
        r.mechUnitIdx = v4;
        return r;
    }
}

export class AbbEgmJointCmd {
    constructor(init = {}) {
        this.egmChannelIdx = init.egmChannelIdx !== undefined ? init.egmChannelIdx : 0;
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 2;
        this.jointTargetMdeg = init.jointTargetMdeg !== undefined ? init.jointTargetMdeg : 45000;
        this.speedRefMdegS = init.speedRefMdegS !== undefined ? init.speedRefMdegS : 25000;
        this.condMinMs = init.condMinMs !== undefined ? init.condMinMs : 200;
    }
    static sample() { return new AbbEgmJointCmd(); }
    validate() {
        if (!Number.isInteger(this.egmChannelIdx) || this.egmChannelIdx < 0 || this.egmChannelIdx > 3) return false;
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (!Number.isInteger(this.jointTargetMdeg) || this.jointTargetMdeg < -180000 || this.jointTargetMdeg > 180000) return false;
        if (!Number.isInteger(this.speedRefMdegS) || this.speedRefMdegS < -120000 || this.speedRefMdegS > 120000) return false;
        if (!Number.isInteger(this.condMinMs) || this.condMinMs < 1 || this.condMinMs > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 1; out[2] = 82; out[3] = 87;
        const v0 = this.egmChannelIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.axisIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.jointTargetMdeg | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.speedRefMdegS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.condMinMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992002) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -180000 || v2 > 180000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -120000 || v3 > 120000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 5000) return null;
        const r = Object.create(AbbEgmJointCmd.prototype);
        r.egmChannelIdx = v0;
        r.axisIndex = v1;
        r.jointTargetMdeg = v2;
        r.speedRefMdegS = v3;
        r.condMinMs = v4;
        return r;
    }
}

export class AbbRapidIoCmd {
    constructor(init = {}) {
        this.signalPortIdx = init.signalPortIdx !== undefined ? init.signalPortIdx : 4;
        this.digitalOutVal = init.digitalOutVal !== undefined ? init.digitalOutVal : 1;
        this.analogMvOut = init.analogMvOut !== undefined ? init.analogMvOut : 5000;
        this.rapidTaskIdx = init.rapidTaskIdx !== undefined ? init.rapidTaskIdx : 0;
        this.symbolTagId = init.symbolTagId !== undefined ? init.symbolTagId : 101;
    }
    static sample() { return new AbbRapidIoCmd(); }
    validate() {
        if (!Number.isInteger(this.signalPortIdx) || this.signalPortIdx < 0 || this.signalPortIdx > 63) return false;
        if (!Number.isInteger(this.digitalOutVal) || this.digitalOutVal < 0 || this.digitalOutVal > 1) return false;
        if (!Number.isInteger(this.analogMvOut) || this.analogMvOut < -10000 || this.analogMvOut > 10000) return false;
        if (!Number.isInteger(this.rapidTaskIdx) || this.rapidTaskIdx < 0 || this.rapidTaskIdx > 7) return false;
        if (!Number.isInteger(this.symbolTagId) || this.symbolTagId < 1 || this.symbolTagId > 99999) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 1; out[2] = 82; out[3] = 87;
        const v0 = this.signalPortIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.digitalOutVal | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.analogMvOut | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.rapidTaskIdx | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.symbolTagId | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992003) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 63) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -10000 || v2 > 10000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 7) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 99999) return null;
        const r = Object.create(AbbRapidIoCmd.prototype);
        r.signalPortIdx = v0;
        r.digitalOutVal = v1;
        r.analogMvOut = v2;
        r.rapidTaskIdx = v3;
        r.symbolTagId = v4;
        return r;
    }
}

export class AbbEgmControllerTelemetry {
    constructor(init = {}) {
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 1;
        this.egmUtilPct = init.egmUtilPct !== undefined ? init.egmUtilPct : 73;
        this.axisPosMdeg = init.axisPosMdeg !== undefined ? init.axisPosMdeg : 44950;
        this.axisVelMdegS = init.axisVelMdegS !== undefined ? init.axisVelMdegS : 12000;
        this.motorsOnBit = init.motorsOnBit !== undefined ? init.motorsOnBit : 1;
    }
    static sample() { return new AbbEgmControllerTelemetry(); }
    validate() {
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
        if (!Number.isInteger(this.egmUtilPct) || this.egmUtilPct < 0 || this.egmUtilPct > 100) return false;
        if (!Number.isInteger(this.axisPosMdeg) || this.axisPosMdeg < -180000 || this.axisPosMdeg > 180000) return false;
        if (!Number.isInteger(this.axisVelMdegS) || this.axisVelMdegS < -120000 || this.axisVelMdegS > 120000) return false;
        if (!Number.isInteger(this.motorsOnBit) || this.motorsOnBit < 0 || this.motorsOnBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 1; out[2] = 82; out[3] = 87;
        const v0 = this.ctrlModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.egmUtilPct | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.axisPosMdeg | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.axisVelMdegS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.motorsOnBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992004) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 4) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 100) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -180000 || v2 > 180000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -120000 || v3 > 120000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(AbbEgmControllerTelemetry.prototype);
        r.ctrlModeCode = v0;
        r.egmUtilPct = v1;
        r.axisPosMdeg = v2;
        r.axisVelMdegS = v3;
        r.motorsOnBit = v4;
        return r;
    }
}

export class AbbRwsStateMachineClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setAutoMotorsAndRapid(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AbbEgmGuidanceClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendEgmJointReference(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AbbRapidIoClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    writeSignalAndSymbol(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AbbControllerMonitorClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    monitorControllerState(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 6;
export const MUJOCO_NV = 6;
export const MUJOCO_NU = 0;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,",
    ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,",
    ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,",
    ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,",
    ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,",
];
const NATIVE_GROUP_CHUNKS = [
    ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,",
];
const NATIVE_METHOD_SET = new Set();
for (const chunk of NATIVE_METHOD_CHUNKS) for (const key of chunk.split(',')) if (key) NATIVE_METHOD_SET.add(key);
export function hasNativeMethod(name) { return typeof name === 'string' && NATIVE_METHOD_SET.has(name); }
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
