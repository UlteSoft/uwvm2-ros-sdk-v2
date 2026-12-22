<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1";
    public const DEFAULT_VERSION = 1280;
    public const DEFAULT_PROFILE_ID = 66756009;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 2;
    public const WIRE_TYPE_COUNT = 3;
    public const OFFICIAL_RECORD_COUNT = 139;
    public const OFFICIAL_CONSTANT_COUNT = 127;
    public const ROUTE_COUNT = 6;
    public const ROUTE_SAMPLE_COUNT = 6;
    public const FEEDBACK_ROUTE_COUNT = 2;
    public const COMMAND_ROUTE_COUNT = 4;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 286;
    public const OPERATIONS = [
        "abb.version", "abb.profile", "abb.wire.decode", "abb.wire.encode",
        "abb.feedback.submit", "abb.feedback.take", "abb.command.submit", "abb.command.result"
    ];
    public const PROFILES = [
        "PROFILE_ABB_ROBOT_DRIVER_0_5_0" => 66756009, "PROFILE_ABB_ROS2_1_0_0" => 1147717684
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_ABB_RAPID_MSGS_POS" => 1, "WIRE_TYPE_ABB_RAPID_MSGS_ORIENT" => 2, "WIRE_TYPE_ABB_RAPID_MSGS_POSE" => 3
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED" => 1, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR" => 2, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED" => 3, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING" => 4,
        "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED" => 1, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON" => 2, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF" => 3, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED" => 1,
        "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED" => 2, "CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING" => 3, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN" => 1, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE" => 2,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE" => 3, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE" => 4, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE" => 5, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN" => 1,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE" => 2, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT" => 3, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE" => 4, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP" => 5,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM" => 6, "CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM" => 7, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN" => 1, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE" => 2,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE" => 3, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE" => 4, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO" => 5, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN" => 6,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT" => 7, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1" => 8, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2" => 9, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1" => 10,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2" => 11, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1" => 12, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2" => 13, "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1" => 14,
        "CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2" => 15, "CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN" => 1, "CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY" => 2, "CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED" => 3,
        "CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED" => 4, "CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED" => 5, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS" => "", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS" => 1,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED" => "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED" => 2, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY" => "Server is busy", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY" => 1001,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME" => "Filename is empty", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME" => 2001, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME" => "Signal name is empty", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME" => 2002,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME" => "RAPID task name is empty", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME" => 2003, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME" => "RAPID module name is empty", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME" => 2004,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME" => "RAPID symbol name is empty", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME" => 2005, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE" => "Robot controller is not in AUTO mode", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE" => 3001,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF" => "Motors are off", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF" => 3002, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON" => "Motors are on", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON" => 3003,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED" => "RAPID has not been stopped", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED" => 3004, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING" => "RAPID is not running", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING" => 3005,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING" => "No runtime states received for any StateMachine Add-In instance", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING" => 4001, "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK" => "RAPID task not found among known StateMachine Add-In instances", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK" => 4002,
        "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED" => "StateMachine Add-In instance has not been initialized", "CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED" => 4003, "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE" => 1,
        "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT" => 2, "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT" => 3, "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE" => 4, "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED" => 0,
        "CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED" => 1, "CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN" => 1, "CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY" => 2, "CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED" => 3,
        "CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED" => 4, "CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED" => 5, "CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND" => 1,
        "CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA" => 2, "CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION" => 3, "CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION" => 4, "CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED" => 0,
        "CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON" => 1, "CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF" => 2, "CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR" => 1,
        "CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED" => 2, "CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING" => 3, "CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED" => 1,
        "CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN" => 0,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02" => 3, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN" => 0,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR" => 1,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING" => 3, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON" => 1,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING" => 2,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN" => 2, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL" => 3,
        "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE" => 0, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING" => 1, "CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED" => 2
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
        "/abb/call", "/abb/publish"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/abb/read" => 'feedback',
        "/abb/publish" => 'command',
        "/abb/call" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "std_msgs/Header" => true, "abb_egm_msgs/EGMChannelState" => true, "abb_egm_msgs/EGMState" => true, "abb_rapid_msgs/ConfData" => true,
        "abb_rapid_msgs/ExtJoint" => true, "abb_rapid_msgs/RobJoint" => true, "abb_rapid_msgs/JointTarget" => true, "abb_rapid_msgs/Pos" => true,
        "abb_rapid_msgs/Orient" => true, "abb_rapid_msgs/LoadData" => true, "abb_rapid_msgs/Pose" => true, "abb_rapid_msgs/RobTarget" => true,
        "abb_rapid_msgs/ToolData" => true, "abb_rapid_msgs/WObjData" => true, "abb_rapid_sm_addin_msgs/EGMActivateSettings" => true, "abb_rapid_sm_addin_msgs/EGMRunSettings" => true,
        "abb_rapid_sm_addin_msgs/EGMSetupSettings" => true, "abb_rapid_sm_addin_msgs/EGMStopSettings" => true, "abb_rapid_sm_addin_msgs/EGMSettings" => true, "abb_rapid_sm_addin_msgs/StateMachineState" => true,
        "abb_rapid_sm_addin_msgs/RuntimeState" => true, "abb_rapid_sm_addin_msgs/GetEGMSettingsRequest" => true, "abb_rapid_sm_addin_msgs/GetEGMSettingsResponse" => true, "abb_rapid_sm_addin_msgs/SetEGMSettingsRequest" => true,
        "abb_rapid_sm_addin_msgs/SetEGMSettingsResponse" => true, "abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest" => true, "abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse" => true, "abb_rapid_sm_addin_msgs/SetSGCommandRequest" => true,
        "abb_rapid_sm_addin_msgs/SetSGCommandResponse" => true, "abb_robot_msgs/MechanicalUnitState" => true, "abb_robot_msgs/RAPIDSymbolPath" => true, "abb_robot_msgs/RAPIDTaskState" => true,
        "abb_robot_msgs/ServiceResponses" => true, "abb_robot_msgs/SystemState" => true, "abb_robot_msgs/GetFileContentsRequest" => true, "abb_robot_msgs/GetFileContentsResponse" => true,
        "abb_robot_msgs/GetIOSignalRequest" => true, "abb_robot_msgs/GetIOSignalResponse" => true, "abb_robot_msgs/GetRAPIDBoolRequest" => true, "abb_robot_msgs/GetRAPIDBoolResponse" => true,
        "abb_robot_msgs/GetRAPIDDnumRequest" => true, "abb_robot_msgs/GetRAPIDDnumResponse" => true, "abb_robot_msgs/GetRAPIDNumRequest" => true, "abb_robot_msgs/GetRAPIDNumResponse" => true,
        "abb_robot_msgs/GetRAPIDStringRequest" => true, "abb_robot_msgs/GetRAPIDStringResponse" => true, "abb_robot_msgs/GetRAPIDSymbolRequest" => true, "abb_robot_msgs/GetRAPIDSymbolResponse" => true,
        "abb_robot_msgs/GetRobotControllerDescriptionRequest" => true, "abb_robot_msgs/GetRobotControllerDescriptionResponse" => true, "abb_robot_msgs/GetSpeedRatioRequest" => true, "abb_robot_msgs/GetSpeedRatioResponse" => true,
        "abb_robot_msgs/SetFileContentsRequest" => true, "abb_robot_msgs/SetFileContentsResponse" => true, "abb_robot_msgs/SetIOSignalRequest" => true, "abb_robot_msgs/SetIOSignalResponse" => true,
        "abb_robot_msgs/SetRAPIDBoolRequest" => true, "abb_robot_msgs/SetRAPIDBoolResponse" => true, "abb_robot_msgs/SetRAPIDDnumRequest" => true, "abb_robot_msgs/SetRAPIDDnumResponse" => true,
        "abb_robot_msgs/SetRAPIDNumRequest" => true, "abb_robot_msgs/SetRAPIDNumResponse" => true, "abb_robot_msgs/SetRAPIDStringRequest" => true, "abb_robot_msgs/SetRAPIDStringResponse" => true,
        "abb_robot_msgs/SetRAPIDSymbolRequest" => true, "abb_robot_msgs/SetRAPIDSymbolResponse" => true, "abb_robot_msgs/SetSpeedRatioRequest" => true, "abb_robot_msgs/SetSpeedRatioResponse" => true,
        "abb_robot_msgs/TriggerWithResultCodeRequest" => true, "abb_robot_msgs/TriggerWithResultCodeResponse" => true, "abb_proto/abb.robot.Header" => true, "abb_proto/abb.robot.RobotControllerDescription" => true,
        "abb_proto/abb.robot.RobotWareVersion" => true, "abb_proto/abb.robot.Cartesian" => true, "abb_proto/abb.robot.Quaternion" => true, "abb_proto/abb.robot.Pose" => true,
        "abb_proto/abb.robot.RobotIndicators" => true, "abb_proto/abb.robot.OptionIndicators" => true, "abb_proto/abb.robot.AddInIndicators" => true, "abb_proto/abb.robot.SystemIndicators" => true,
        "abb_proto/abb.robot.Transmission" => true, "abb_proto/abb.robot.Arm" => true, "abb_proto/abb.robot.Joint" => true, "abb_proto/abb.robot.StandardizedJoint" => true,
        "abb_proto/abb.robot.Single" => true, "abb_proto/abb.robot.Robot" => true, "abb_proto/abb.robot.MechanicalUnit" => true, "abb_proto/abb.robot.MechanicalUnitGroup" => true,
        "abb_proto/abb.robot.RAPIDModule" => true, "abb_proto/abb.robot.RAPIDTask" => true, "abb_proto/abb.egm.EgmHeader" => true, "abb_proto/abb.egm.EgmCartesian" => true,
        "abb_proto/abb.egm.EgmQuaternion" => true, "abb_proto/abb.egm.EgmEuler" => true, "abb_proto/abb.egm.EgmClock" => true, "abb_proto/abb.egm.EgmPose" => true,
        "abb_proto/abb.egm.EgmCartesianSpeed" => true, "abb_proto/abb.egm.EgmJoints" => true, "abb_proto/abb.egm.EgmExternalJoints" => true, "abb_proto/abb.egm.EgmPlanned" => true,
        "abb_proto/abb.egm.EgmSpeedRef" => true, "abb_proto/abb.egm.EgmPathCorr" => true, "abb_proto/abb.egm.EgmFeedBack" => true, "abb_proto/abb.egm.EgmMotorState" => true,
        "abb_proto/abb.egm.EgmMCIState" => true, "abb_proto/abb.egm.EgmRapidCtrlExecState" => true, "abb_proto/abb.egm.EgmTestSignals" => true, "abb_proto/abb.egm.EgmMeasuredForce" => true,
        "abb_proto/abb.egm.EgmRobot" => true, "abb_proto/abb.egm.EgmSensor" => true, "abb_proto/abb.egm.EgmSensorPathCorr" => true, "abb_proto/abb.egm.wrapper.Header" => true,
        "abb_proto/abb.egm.wrapper.Status" => true, "abb_proto/abb.egm.wrapper.Clock" => true, "abb_proto/abb.egm.wrapper.Joints" => true, "abb_proto/abb.egm.wrapper.JointSpace" => true,
        "abb_proto/abb.egm.wrapper.Cartesian" => true, "abb_proto/abb.egm.wrapper.Euler" => true, "abb_proto/abb.egm.wrapper.Quaternion" => true, "abb_proto/abb.egm.wrapper.CartesianPose" => true,
        "abb_proto/abb.egm.wrapper.CartesianVelocity" => true, "abb_proto/abb.egm.wrapper.CartesianSpace" => true, "abb_proto/abb.egm.wrapper.Robot" => true, "abb_proto/abb.egm.wrapper.External" => true,
        "abb_proto/abb.egm.wrapper.Feedback" => true, "abb_proto/abb.egm.wrapper.Planned" => true, "abb_proto/abb.egm.wrapper.Input" => true, "abb_proto/abb.egm.wrapper.Output" => true,
        "abb_proto/abb.egm.wrapper.trajectory.JointGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.CartesianGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.RobotGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.ExternalGoal" => true,
        "abb_proto/abb.egm.wrapper.trajectory.PointGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal" => true,
        "abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal" => true, "abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress" => true
    ];
    private const ROUTE_SET = [
        "/abb/read" => true, "/abb/read" => true, "/abb/publish" => true, "/abb/call" => true,
        "/abb/call" => true, "/abb/publish" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 0, 72, 65, 0, 0, 48, 192, 0, 0, 0, 63];
    private const RECORD_FIELDS = [
        ["name" => "x", "num" => 0, "idx" => 0, "off" => 0, "w" => 4, "big" => false, "sample" => [0, 0, 72, 65]],
        ["name" => "y", "num" => 1, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [0, 0, 48, 192]],
        ["name" => "z", "num" => 2, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [0, 0, 0, 63]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 0, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("abb.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("abb.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("abb.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("abb.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("abb.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("abb.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("abb.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("abb.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 250;
    public const ABB_RWS_OPMODE_INIT = 0;
    public const ABB_RWS_OPMODE_AUTO = 1;
    public const ABB_RWS_OPMODE_MANUAL_REDUCED = 2;
    public const ABB_EGM_STATE_STOPPED = 0;
    public const ABB_EGM_STATE_RUNNING = 2;
    public const ABB_MOTORS_OFF = 0;
    public const ABB_MOTORS_ON = 1;
    public const ABB_RAPID_EXEC_RUNNING = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 0;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "Channel::getMechanicalUnitGroupName" => true,
        "Channel::read" => true,
        "Channel::write" => true,
        "Controller::calculate" => true,
        "Controller::update" => true,
        "ControllerMotion::initialize" => true,
        "ControllerMotion::readInputs" => true,
        "ControllerMotion::readOutputs" => true,
        "ControllerMotion::waitForMessage" => true,
        "ControllerMotion::writeInputs" => true,
        "ControllerMotion::writeOutputs" => true,
        "EGM::getCurrentAction" => true,
        "EGM::getSettings" => true,
        "EGM::setSettings" => true,
        "EGM::signalEGMStartJoint" => true,
        "EGM::signalEGMStartPose" => true,
        "EGM::signalEGMStartStream" => true,
        "EGM::signalEGMStop" => true,
        "EGM::signalEGMStopStream" => true,
        "EGMBaseInterface::getConfiguration" => true,
        "EGMBaseInterface::getStatus" => true,
        "EGMBaseInterface::isConnected" => true,
        "EGMBaseInterface::isInitialized" => true,
        "EGMBaseInterface::setConfiguration" => true,
        "EGMControllerInterface::read" => true,
        "EGMControllerInterface::waitForMessage" => true,
        "EGMControllerInterface::write" => true,
        "EGMInterpolator::evaluate" => true,
        "EGMInterpolator::getDuration" => true,
        "EGMInterpolator::update" => true,
        "EGMLogger::add" => true,
        "EGMLogger::calculateTimeLogged" => true,
        "EGMLogger::flush" => true,
        "EGMManager::read" => true,
        "EGMManager::waitForMessage" => true,
        "EGMManager::write" => true,
        "EGMStateController::init" => true,
        "EGMStateController::starting" => true,
        "EGMStateController::stopping" => true,
        "EGMStateController::update" => true,
        "EGMTrajectoryInterface::addTrajectory" => true,
        "EGMTrajectoryInterface::finishStaticGoal" => true,
        "EGMTrajectoryInterface::getConfiguration" => true,
        "EGMTrajectoryInterface::resumeTrajectory" => true,
        "EGMTrajectoryInterface::retrieveExecutionProgress" => true,
        "EGMTrajectoryInterface::setConfiguration" => true,
        "EGMTrajectoryInterface::setStaticGoal" => true,
        "EGMTrajectoryInterface::startStaticGoal" => true,
        "EGMTrajectoryInterface::stopTrajectory" => true,
        "EGMTrajectoryInterface::updateDurationFactor" => true,
        "InputContainer::current" => true,
        "InputContainer::estimatedSampleTime" => true,
        "InputContainer::extractParsedInformation" => true,
        "InputContainer::initial" => true,
        "InputContainer::isFirstMessage" => true,
        "InputContainer::parseFromArray" => true,
        "InputContainer::previous" => true,
        "InputContainer::statesOk" => true,
        "InputContainer::updatePrevious" => true,
        "Main::getCurrentState" => true,
        "Main::isStateIdle" => true,
        "Main::isStationary" => true,
        "MotionStep::conditionMet" => true,
        "MotionStep::evaluateInterpolator" => true,
        "MotionStep::interpolationDurationReached" => true,
        "MotionStep::prepareNormalGoal" => true,
        "MotionStep::prepareRampDownGoal" => true,
        "MotionStep::prepareStaticGoal" => true,
        "MotionStep::resetMotionStep" => true,
        "MotionStep::updateConfigurations" => true,
        "MotionStep::updateInterpolator" => true,
        "OutputContainer::clearReply" => true,
        "OutputContainer::constructReply" => true,
        "OutputContainer::generateDemoOutputs" => true,
        "OutputContainer::prepareOutputs" => true,
        "OutputContainer::previous" => true,
        "OutputContainer::reply" => true,
        "OutputContainer::sequenceNumber" => true,
        "OutputContainer::updatePrevious" => true,
        "POCOClient::findSubstringContent" => true,
        "POCOClient::httpDelete" => true,
        "POCOClient::httpGet" => true,
        "POCOClient::httpPost" => true,
        "POCOClient::httpPut" => true,
        "POCOClient::setHTTPTimeout" => true,
        "POCOClient::webSocketConnect" => true,
        "POCOClient::webSocketExist" => true,
        "POCOClient::webSocketReceiveFrame" => true,
        "POCOClient::webSocketShutdown" => true,
        "RAPID::runCallByVar" => true,
        "RAPID::runModuleLoad" => true,
        "RAPID::runModuleUnload" => true,
        "RAPID::runMoveAbsJ" => true,
        "RAPID::runMoveJ" => true,
        "RAPID::runMoveToCalibrationPosition" => true,
        "RAPID::setMoveSpeed" => true,
        "RAPID::setRoutineName" => true,
        "RAPID::signalRunRAPIDRoutine" => true,
        "RWSInterface::collectRuntimeInfo" => true,
        "RWSInterface::collectStaticInfo" => true,
        "RWSInterface::deleteFile" => true,
        "RWSInterface::endSubscription" => true,
        "RWSInterface::forceCloseSubscription" => true,
        "RWSInterface::getCFGArms" => true,
        "RWSInterface::getCFGJoints" => true,
        "RWSInterface::getCFGMechanicalUnitGroups" => true,
        "RWSInterface::getCFGMechanicalUnits" => true,
        "RWSInterface::getCFGPresentOptions" => true,
        "RWSInterface::getCFGRobots" => true,
        "RWSInterface::getCFGSingles" => true,
        "RWSInterface::getCFGTransmission" => true,
        "RWSInterface::getFile" => true,
        "RWSInterface::getIOSignal" => true,
        "RWSInterface::getLogText" => true,
        "RWSInterface::getLogTextLatestEvent" => true,
        "RWSInterface::getMechanicalUnitDynamicInfo" => true,
        "RWSInterface::getMechanicalUnitJointTarget" => true,
        "RWSInterface::getMechanicalUnitRobTarget" => true,
        "RWSInterface::getMechanicalUnitStaticInfo" => true,
        "RWSInterface::getPresentRobotWareOptions" => true,
        "RWSInterface::getRAPIDModulesInfo" => true,
        "RWSInterface::getRAPIDSymbolData" => true,
        "RWSInterface::getRAPIDTasks" => true,
        "RWSInterface::getSpeedRatio" => true,
        "RWSInterface::getSystemInfo" => true,
        "RWSInterface::isAutoMode" => true,
        "RWSInterface::isMotorsOn" => true,
        "RWSInterface::isRAPIDRunning" => true,
        "RWSInterface::registerLocalUser" => true,
        "RWSInterface::registerRemoteUser" => true,
        "RWSInterface::resetRAPIDProgramPointer" => true,
        "RWSInterface::setHTTPTimeout" => true,
        "RWSInterface::setIOSignal" => true,
        "RWSInterface::setMotorsOff" => true,
        "RWSInterface::setMotorsOn" => true,
        "RWSInterface::setRAPIDSymbolData" => true,
        "RWSInterface::setSpeedRatio" => true,
        "RWSInterface::startRAPIDExecution" => true,
        "RWSInterface::startSubscription" => true,
        "RWSInterface::stopRAPIDExecution" => true,
        "RWSInterface::uploadFile" => true,
        "RWSInterface::waitForSubscriptionEvent" => true,
        "RWSManager::collectAndParseSystemData" => true,
        "RWSManager::collectAndUpdateRuntimeData" => true,
        "RWSManager::debugText" => true,
        "RWSManager::isInterfaceReady" => true,
        "RWSManager::runPriorityService" => true,
        "RWSManager::runService" => true,
        "RWSStateMachineInterface::services" => true,
        "SG::dualBlow1Off" => true,
        "SG::dualBlow1On" => true,
        "SG::dualBlow2Off" => true,
        "SG::dualBlow2On" => true,
        "SG::dualCalibrate" => true,
        "SG::dualGetSettings" => true,
        "SG::dualGripIn" => true,
        "SG::dualGripOut" => true,
        "SG::dualInitialize" => true,
        "SG::dualMoveTo" => true,
        "SG::dualSetSettings" => true,
        "SG::dualVacuum1Off" => true,
        "SG::dualVacuum1On" => true,
        "SG::dualVacuum2Off" => true,
        "SG::dualVacuum2On" => true,
        "SG::leftBlow1Off" => true,
        "SG::leftBlow1On" => true,
        "SG::leftBlow2Off" => true,
        "SG::leftBlow2On" => true,
        "SG::leftCalibrate" => true,
        "SG::leftGetSettings" => true,
        "SG::leftGripIn" => true,
        "SG::leftGripOut" => true,
        "SG::leftInitialize" => true,
        "SG::leftMoveTo" => true,
        "SG::leftSetSettings" => true,
        "SG::leftVacuum1Off" => true,
        "SG::leftVacuum1On" => true,
        "SG::leftVacuum2Off" => true,
        "SG::leftVacuum2On" => true,
        "SG::rightBlow1Off" => true,
        "SG::rightBlow1On" => true,
        "SG::rightBlow2Off" => true,
        "SG::rightBlow2On" => true,
        "SG::rightCalibrate" => true,
        "SG::rightGetSettings" => true,
        "SG::rightGripIn" => true,
        "SG::rightGripOut" => true,
        "SG::rightInitialize" => true,
        "SG::rightMoveTo" => true,
        "SG::rightSetSettings" => true,
        "SG::rightVacuum1Off" => true,
        "SG::rightVacuum1On" => true,
        "SG::rightVacuum2Off" => true,
        "SG::rightVacuum2On" => true,
        "SG::signalRunSGRoutine" => true,
        "Services::egm" => true,
        "Services::main" => true,
        "Services::rapid" => true,
        "Services::sg" => true,
        "Services::utility" => true,
        "Services::watchdog" => true,
        "Slerp::evaluate" => true,
        "Slerp::update" => true,
        "SoftRamp::evaluate" => true,
        "SoftRamp::update" => true,
        "SplineConditions::setConditions" => true,
        "SplinePolynomial::evaluate" => true,
        "SplinePolynomial::update" => true,
        "StateManager::activateStateManager" => true,
        "StateManager::getState" => true,
        "StateManager::getSubState" => true,
        "StateManager::mapState" => true,
        "StateManager::mapSubState" => true,
        "StateManager::resetStateManager" => true,
        "StateManager::setPendingState" => true,
        "StateManager::updateState" => true,
        "StateManager::verifyState" => true,
        "SubscriptionResources::add" => true,
        "SubscriptionResources::addIOSignal" => true,
        "SubscriptionResources::addRAPIDPersistantVariable" => true,
        "SubscriptionResources::getResources" => true,
        "SystemDataParser::description" => true,
        "Trajectory::addTrajectoryPointBack" => true,
        "Trajectory::addTrajectoryPointFront" => true,
        "Trajectory::copyTo" => true,
        "Trajectory::retriveNextTrajectoryPoint" => true,
        "Trajectory::size" => true,
        "TrajectoryMotion::addTrajectory" => true,
        "TrajectoryMotion::finishStaticGoal" => true,
        "TrajectoryMotion::generateOutputs" => true,
        "TrajectoryMotion::resumeTrajectory" => true,
        "TrajectoryMotion::retrieveExecutionProgress" => true,
        "TrajectoryMotion::setStaticGoal" => true,
        "TrajectoryMotion::startStaticGoal" => true,
        "TrajectoryMotion::stopTrajectory" => true,
        "TrajectoryMotion::updateConfigurations" => true,
        "TrajectoryMotion::updateDurationFactor" => true,
        "TriBool::isFalse" => true,
        "TriBool::isTrue" => true,
        "TriBool::isUnknown" => true,
        "TriBool::toString" => true,
        "UDPServer::isInitialized" => true,
        "Utility::getBaseFrame" => true,
        "Utility::getCalibrationTarget" => true,
        "Watchdog::isActive" => true,
        "Watchdog::isCheckingExternalStatus" => true,
        "Watchdog::setExternalStatusSignal" => true,
        "Watchdog::signalStopRequest" => true,
        "RWSClient::deleteFile" => true,
        "RWSClient::endSubscription" => true,
        "RWSClient::forceCloseSubscription" => true,
        "RWSClient::getConfigurationInstances" => true,
        "RWSClient::getContollerService" => true,
        "RWSClient::getFile" => true,
        "RWSClient::getIOSignal" => true,
        "RWSClient::getIOSignals" => true,
        "RWSClient::getLogText" => true,
        "RWSClient::getLogTextLatestEvent" => true,
        "RWSClient::getMechanicalUnitDynamicInfo" => true,
        "RWSClient::getMechanicalUnitJointTarget" => true,
        "RWSClient::getMechanicalUnitRobTarget" => true,
        "RWSClient::getMechanicalUnitStaticInfo" => true,
        "RWSClient::getPanelControllerState" => true,
        "RWSClient::getPanelOperationMode" => true,
        "RWSClient::getRAPIDExecution" => true,
        "RWSClient::getRAPIDModulesInfo" => true,
        "RWSClient::getRAPIDSymbolData" => true,
        "RWSClient::getRAPIDSymbolProperties" => true,
        "RWSClient::getRAPIDTasks" => true,
        "RWSClient::getRobotWareSystem" => true,
        "RWSClient::getSpeedRatio" => true,
        "RWSClient::logout" => true,
        "RWSClient::parseMessage" => true,
        "RWSClient::registerLocalUser" => true,
        "RWSClient::registerRemoteUser" => true,
        "RWSClient::resetRAPIDProgramPointer" => true,
        "RWSClient::setIOSignal" => true,
        "RWSClient::setMotorsOff" => true,
        "RWSClient::setMotorsOn" => true,
        "RWSClient::setRAPIDSymbolData" => true,
        "RWSClient::setSpeedRatio" => true,
        "RWSClient::startRAPIDExecution" => true,
        "RWSClient::startSubscription" => true,
        "RWSClient::stopRAPIDExecution" => true,
        "RWSClient::uploadFile" => true,
        "RWSClient::waitForSubscriptionEvent" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "std_msgs" => true,
        "abb_egm_msgs" => true,
        "abb_rapid_msgs" => true,
        "abb_rapid_sm_addin_msgs" => true,
        "abb_robot_msgs" => true,
        "abb_libegm" => true,
        "abb_librws" => true,
        "abb_egm_rws_managers" => true,
        "abb_robot_driver" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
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
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class AbbRwsStateCmd {
    public const MAGIC = 1464992001;
    public int $opModeCode;
    public int $motorsState;
    public int $rapidExecFlag;
    public int $smAddinState;
    public int $mechUnitIdx;
    public function __construct(int $opModeCode = 1, int $motorsState = 1, int $rapidExecFlag = 1, int $smAddinState = 2, int $mechUnitIdx = 0) {
        $this->opModeCode = $opModeCode; $this->motorsState = $motorsState; $this->rapidExecFlag = $rapidExecFlag; $this->smAddinState = $smAddinState; $this->mechUnitIdx = $mechUnitIdx;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->opModeCode >= 0 && $this->opModeCode <= 4 && $this->motorsState >= 0 && $this->motorsState <= 2 && $this->rapidExecFlag >= 0 && $this->rapidExecFlag <= 1 && $this->smAddinState >= 0 && $this->smAddinState <= 8 && $this->mechUnitIdx >= 0 && $this->mechUnitIdx <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->opModeCode), Robot::writeI32Le($this->motorsState), Robot::writeI32Le($this->rapidExecFlag), Robot::writeI32Le($this->smAddinState), Robot::writeI32Le($this->mechUnitIdx));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AbbEgmJointCmd {
    public const MAGIC = 1464992002;
    public int $egmChannelIdx;
    public int $axisIndex;
    public int $jointTargetMdeg;
    public int $speedRefMdegS;
    public int $condMinMs;
    public function __construct(int $egmChannelIdx = 0, int $axisIndex = 2, int $jointTargetMdeg = 45000, int $speedRefMdegS = 25000, int $condMinMs = 200) {
        $this->egmChannelIdx = $egmChannelIdx; $this->axisIndex = $axisIndex; $this->jointTargetMdeg = $jointTargetMdeg; $this->speedRefMdegS = $speedRefMdegS; $this->condMinMs = $condMinMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->egmChannelIdx >= 0 && $this->egmChannelIdx <= 3 && $this->axisIndex >= 0 && $this->axisIndex <= 5 && $this->jointTargetMdeg >= -180000 && $this->jointTargetMdeg <= 180000 && $this->speedRefMdegS >= -120000 && $this->speedRefMdegS <= 120000 && $this->condMinMs >= 1 && $this->condMinMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->egmChannelIdx), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->jointTargetMdeg), Robot::writeI32Le($this->speedRefMdegS), Robot::writeI32Le($this->condMinMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AbbRapidIoCmd {
    public const MAGIC = 1464992003;
    public int $signalPortIdx;
    public int $digitalOutVal;
    public int $analogMvOut;
    public int $rapidTaskIdx;
    public int $symbolTagId;
    public function __construct(int $signalPortIdx = 4, int $digitalOutVal = 1, int $analogMvOut = 5000, int $rapidTaskIdx = 0, int $symbolTagId = 101) {
        $this->signalPortIdx = $signalPortIdx; $this->digitalOutVal = $digitalOutVal; $this->analogMvOut = $analogMvOut; $this->rapidTaskIdx = $rapidTaskIdx; $this->symbolTagId = $symbolTagId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->signalPortIdx >= 0 && $this->signalPortIdx <= 63 && $this->digitalOutVal >= 0 && $this->digitalOutVal <= 1 && $this->analogMvOut >= -10000 && $this->analogMvOut <= 10000 && $this->rapidTaskIdx >= 0 && $this->rapidTaskIdx <= 7 && $this->symbolTagId >= 1 && $this->symbolTagId <= 99999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->signalPortIdx), Robot::writeI32Le($this->digitalOutVal), Robot::writeI32Le($this->analogMvOut), Robot::writeI32Le($this->rapidTaskIdx), Robot::writeI32Le($this->symbolTagId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AbbEgmControllerTelemetry {
    public const MAGIC = 1464992004;
    public int $ctrlModeCode;
    public int $egmUtilPct;
    public int $axisPosMdeg;
    public int $axisVelMdegS;
    public int $motorsOnBit;
    public function __construct(int $ctrlModeCode = 1, int $egmUtilPct = 73, int $axisPosMdeg = 44950, int $axisVelMdegS = 12000, int $motorsOnBit = 1) {
        $this->ctrlModeCode = $ctrlModeCode; $this->egmUtilPct = $egmUtilPct; $this->axisPosMdeg = $axisPosMdeg; $this->axisVelMdegS = $axisVelMdegS; $this->motorsOnBit = $motorsOnBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 4 && $this->egmUtilPct >= 0 && $this->egmUtilPct <= 100 && $this->axisPosMdeg >= -180000 && $this->axisPosMdeg <= 180000 && $this->axisVelMdegS >= -120000 && $this->axisVelMdegS <= 120000 && $this->motorsOnBit >= 0 && $this->motorsOnBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->egmUtilPct), Robot::writeI32Le($this->axisPosMdeg), Robot::writeI32Le($this->axisVelMdegS), Robot::writeI32Le($this->motorsOnBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AbbRwsStateMachineClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setAutoMotorsAndRapid(AbbRwsStateCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AbbEgmGuidanceClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendEgmJointReference(AbbEgmJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AbbRapidIoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function writeSignalAndSymbol(AbbRapidIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AbbControllerMonitorClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function monitorControllerState(AbbEgmControllerTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
