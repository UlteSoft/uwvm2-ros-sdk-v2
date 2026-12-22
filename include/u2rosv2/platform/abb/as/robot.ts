/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for abb. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.abb.v1";
export const DEFAULT_VERSION: u32 = 1280;
export const DEFAULT_PROFILE_ID: u32 = 66756009;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 2;
export const WIRE_TYPE_COUNT: i32 = 3;
export const OFFICIAL_RECORD_COUNT: i32 = 139;
export const OFFICIAL_CONSTANT_COUNT: i32 = 127;
export const ROUTE_COUNT: i32 = 6;
export const ROUTE_SAMPLE_COUNT: i32 = 6;
export const FEEDBACK_ROUTE_COUNT: i32 = 2;
export const COMMAND_ROUTE_COUNT: i32 = 4;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 286;
export const PROFILE_ABB_ROBOT_DRIVER_0_5_0: u32 = 66756009;
export const PROFILE_ABB_ROS2_1_0_0: u32 = 1147717684;
export const WIRE_TYPE_ABB_RAPID_MSGS_POS: u32 = 1;
export const WIRE_TYPE_ABB_RAPID_MSGS_ORIENT: u32 = 2;
export const WIRE_TYPE_ABB_RAPID_MSGS_POSE: u32 = 3;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED: i32 = 1;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR: i32 = 2;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED: i32 = 3;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING: i32 = 4;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED: i32 = 1;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON: i32 = 2;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF: i32 = 3;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED: i32 = 1;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED: i32 = 2;
export const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING: i32 = 3;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN: i32 = 1;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE: i32 = 2;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE: i32 = 3;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE: i32 = 4;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE: i32 = 5;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN: i32 = 1;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE: i32 = 2;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT: i32 = 3;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE: i32 = 4;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP: i32 = 5;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM: i32 = 6;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM: i32 = 7;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN: i32 = 1;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE: i32 = 2;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE: i32 = 3;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE: i32 = 4;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO: i32 = 5;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN: i32 = 6;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT: i32 = 7;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1: i32 = 8;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2: i32 = 9;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1: i32 = 10;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2: i32 = 11;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1: i32 = 12;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2: i32 = 13;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1: i32 = 14;
export const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2: i32 = 15;
export const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN: i32 = 1;
export const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY: i32 = 2;
export const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED: i32 = 3;
export const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED: i32 = 4;
export const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED: i32 = 5;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS: string = "";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS: i32 = 1;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED: string = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED: i32 = 2;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY: string = "Server is busy";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY: i32 = 1001;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME: string = "Filename is empty";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME: i32 = 2001;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME: string = "Signal name is empty";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME: i32 = 2002;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME: string = "RAPID task name is empty";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME: i32 = 2003;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME: string = "RAPID module name is empty";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME: i32 = 2004;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME: string = "RAPID symbol name is empty";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME: i32 = 2005;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE: string = "Robot controller is not in AUTO mode";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE: i32 = 3001;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF: string = "Motors are off";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF: i32 = 3002;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON: string = "Motors are on";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON: i32 = 3003;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED: string = "RAPID has not been stopped";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED: i32 = 3004;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING: string = "RAPID is not running";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING: i32 = 3005;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING: string = "No runtime states received for any StateMachine Add-In instance";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING: i32 = 4001;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK: string = "RAPID task not found among known StateMachine Add-In instances";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK: i32 = 4002;
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED: string = "StateMachine Add-In instance has not been initialized";
export const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED: i32 = 4003;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE: i32 = 1;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT: i32 = 2;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT: i32 = 3;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE: i32 = 4;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED: i32 = 0;
export const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED: i32 = 1;
export const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN: i32 = 1;
export const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY: i32 = 2;
export const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED: i32 = 3;
export const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED: i32 = 4;
export const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED: i32 = 5;
export const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION: i32 = 3;
export const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION: i32 = 4;
export const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING: i32 = 3;
export const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02: i32 = 3;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING: i32 = 3;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN: i32 = 2;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL: i32 = 3;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE: i32 = 0;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING: i32 = 1;
export const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED: i32 = 2;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,";
        case 1: return ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,";
        case 2: return ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/abb/read,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/abb/publish,/abb/call,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.abb.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.abb.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(3);
    x: f32 = <f32>0.0;
    y: f32 = <f32>0.0;
    z: f32 = <f32>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.x = <f32>(12.5);
        rec.y = <f32>(-2.75);
        rec.z = <f32>(0.5);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 0, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.x = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 1, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.y = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 2, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.z = reinterpret<f32>(<u32>lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 0;
        { const bw: u64 = <u64>reinterpret<u32>(this.x);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at1 = frame ? this.positions[1] : 4;
        { const bw: u64 = <u64>reinterpret<u32>(this.y);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at2 = frame ? this.positions[2] : 8;
        { const bw: u64 = <u64>reinterpret<u32>(this.z);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
        }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 6;
export const DOMAIN_CONTROL_HZ: i32 = 250;
export const ABB_RWS_OPMODE_INIT: i32 = 0;
export const ABB_RWS_OPMODE_AUTO: i32 = 1;
export const ABB_RWS_OPMODE_MANUAL_REDUCED: i32 = 2;
export const ABB_EGM_STATE_STOPPED: i32 = 0;
export const ABB_EGM_STATE_RUNNING: i32 = 2;
export const ABB_MOTORS_OFF: i32 = 0;
export const ABB_MOTORS_ON: i32 = 1;
export const ABB_RAPID_EXEC_RUNNING: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class AbbRwsStateCmd {
    static readonly MAGIC: i32 = 1464992001;
    opModeCode: i32 = 1;
    motorsState: i32 = 1;
    rapidExecFlag: i32 = 1;
    smAddinState: i32 = 2;
    mechUnitIdx: i32 = 0;
    static sample(): AbbRwsStateCmd { return new AbbRwsStateCmd(); }
    validate(): bool {
        if (this.opModeCode < 0 || this.opModeCode > 4) return false;
        if (this.motorsState < 0 || this.motorsState > 2) return false;
        if (this.rapidExecFlag < 0 || this.rapidExecFlag > 1) return false;
        if (this.smAddinState < 0 || this.smAddinState > 8) return false;
        if (this.mechUnitIdx < 0 || this.mechUnitIdx > 7) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AbbRwsStateCmd.MAGIC);
        writeI32Le(out, 4, this.opModeCode);
        writeI32Le(out, 8, this.motorsState);
        writeI32Le(out, 12, this.rapidExecFlag);
        writeI32Le(out, 16, this.smAddinState);
        writeI32Le(out, 20, this.mechUnitIdx);
        return 24;
    }
    static decode(data: Uint8Array): AbbRwsStateCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AbbRwsStateCmd.MAGIC) return null;
        const r = new AbbRwsStateCmd();
        r.opModeCode = readI32Le(data, 4);
        r.motorsState = readI32Le(data, 8);
        r.rapidExecFlag = readI32Le(data, 12);
        r.smAddinState = readI32Le(data, 16);
        r.mechUnitIdx = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AbbEgmJointCmd {
    static readonly MAGIC: i32 = 1464992002;
    egmChannelIdx: i32 = 0;
    axisIndex: i32 = 2;
    jointTargetMdeg: i32 = 45000;
    speedRefMdegS: i32 = 25000;
    condMinMs: i32 = 200;
    static sample(): AbbEgmJointCmd { return new AbbEgmJointCmd(); }
    validate(): bool {
        if (this.egmChannelIdx < 0 || this.egmChannelIdx > 3) return false;
        if (this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (this.jointTargetMdeg < -180000 || this.jointTargetMdeg > 180000) return false;
        if (this.speedRefMdegS < -120000 || this.speedRefMdegS > 120000) return false;
        if (this.condMinMs < 1 || this.condMinMs > 5000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AbbEgmJointCmd.MAGIC);
        writeI32Le(out, 4, this.egmChannelIdx);
        writeI32Le(out, 8, this.axisIndex);
        writeI32Le(out, 12, this.jointTargetMdeg);
        writeI32Le(out, 16, this.speedRefMdegS);
        writeI32Le(out, 20, this.condMinMs);
        return 24;
    }
    static decode(data: Uint8Array): AbbEgmJointCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AbbEgmJointCmd.MAGIC) return null;
        const r = new AbbEgmJointCmd();
        r.egmChannelIdx = readI32Le(data, 4);
        r.axisIndex = readI32Le(data, 8);
        r.jointTargetMdeg = readI32Le(data, 12);
        r.speedRefMdegS = readI32Le(data, 16);
        r.condMinMs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AbbRapidIoCmd {
    static readonly MAGIC: i32 = 1464992003;
    signalPortIdx: i32 = 4;
    digitalOutVal: i32 = 1;
    analogMvOut: i32 = 5000;
    rapidTaskIdx: i32 = 0;
    symbolTagId: i32 = 101;
    static sample(): AbbRapidIoCmd { return new AbbRapidIoCmd(); }
    validate(): bool {
        if (this.signalPortIdx < 0 || this.signalPortIdx > 63) return false;
        if (this.digitalOutVal < 0 || this.digitalOutVal > 1) return false;
        if (this.analogMvOut < -10000 || this.analogMvOut > 10000) return false;
        if (this.rapidTaskIdx < 0 || this.rapidTaskIdx > 7) return false;
        if (this.symbolTagId < 1 || this.symbolTagId > 99999) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AbbRapidIoCmd.MAGIC);
        writeI32Le(out, 4, this.signalPortIdx);
        writeI32Le(out, 8, this.digitalOutVal);
        writeI32Le(out, 12, this.analogMvOut);
        writeI32Le(out, 16, this.rapidTaskIdx);
        writeI32Le(out, 20, this.symbolTagId);
        return 24;
    }
    static decode(data: Uint8Array): AbbRapidIoCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AbbRapidIoCmd.MAGIC) return null;
        const r = new AbbRapidIoCmd();
        r.signalPortIdx = readI32Le(data, 4);
        r.digitalOutVal = readI32Le(data, 8);
        r.analogMvOut = readI32Le(data, 12);
        r.rapidTaskIdx = readI32Le(data, 16);
        r.symbolTagId = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AbbEgmControllerTelemetry {
    static readonly MAGIC: i32 = 1464992004;
    ctrlModeCode: i32 = 1;
    egmUtilPct: i32 = 73;
    axisPosMdeg: i32 = 44950;
    axisVelMdegS: i32 = 12000;
    motorsOnBit: i32 = 1;
    static sample(): AbbEgmControllerTelemetry { return new AbbEgmControllerTelemetry(); }
    validate(): bool {
        if (this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
        if (this.egmUtilPct < 0 || this.egmUtilPct > 100) return false;
        if (this.axisPosMdeg < -180000 || this.axisPosMdeg > 180000) return false;
        if (this.axisVelMdegS < -120000 || this.axisVelMdegS > 120000) return false;
        if (this.motorsOnBit < 0 || this.motorsOnBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AbbEgmControllerTelemetry.MAGIC);
        writeI32Le(out, 4, this.ctrlModeCode);
        writeI32Le(out, 8, this.egmUtilPct);
        writeI32Le(out, 12, this.axisPosMdeg);
        writeI32Le(out, 16, this.axisVelMdegS);
        writeI32Le(out, 20, this.motorsOnBit);
        return 24;
    }
    static decode(data: Uint8Array): AbbEgmControllerTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != AbbEgmControllerTelemetry.MAGIC) return null;
        const r = new AbbEgmControllerTelemetry();
        r.ctrlModeCode = readI32Le(data, 4);
        r.egmUtilPct = readI32Le(data, 8);
        r.axisPosMdeg = readI32Le(data, 12);
        r.axisVelMdegS = readI32Le(data, 16);
        r.motorsOnBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AbbRwsStateMachineClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setAutoMotorsAndRapidIo(cmd: AbbRwsStateCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setAutoMotorsAndRapid(cmd: AbbRwsStateCmd, dst: Uint8Array): i32 {
        const r = this.setAutoMotorsAndRapidIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AbbEgmGuidanceClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendEgmJointReferenceIo(cmd: AbbEgmJointCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendEgmJointReference(cmd: AbbEgmJointCmd, dst: Uint8Array): i32 {
        const r = this.sendEgmJointReferenceIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AbbRapidIoClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    writeSignalAndSymbolIo(cmd: AbbRapidIoCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    writeSignalAndSymbol(cmd: AbbRapidIoCmd, dst: Uint8Array): i32 {
        const r = this.writeSignalAndSymbolIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AbbControllerMonitorClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    monitorControllerStateIo(cmd: AbbEgmControllerTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    monitorControllerState(cmd: AbbEgmControllerTelemetry, dst: Uint8Array): i32 {
        const r = this.monitorControllerStateIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 6;
export const MUJOCO_NV: i32 = 6;
export const MUJOCO_NU: i32 = 0;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,";
    if (idx == 1) return ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,";
    if (idx == 2) return ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,";
    if (idx == 3) return ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,";
    if (idx == 4) return ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 5; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
];
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
