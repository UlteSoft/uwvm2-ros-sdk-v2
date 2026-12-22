package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/abb/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1";
our $DEFAULT_VERSION = 1280;
our $DEFAULT_PROFILE_ID = 66756009;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 2;
our $WIRE_TYPE_COUNT = 3;
our $OFFICIAL_RECORD_COUNT = 139;
our $OFFICIAL_CONSTANT_COUNT = 127;
our $ROUTE_COUNT = 6;
our $ROUTE_SAMPLE_COUNT = 6;
our $FEEDBACK_ROUTE_COUNT = 2;
our $COMMAND_ROUTE_COUNT = 4;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 286;
our @OPERATIONS = (
    "abb.version", "abb.profile", "abb.wire.decode", "abb.wire.encode",
    "abb.feedback.submit", "abb.feedback.take", "abb.command.submit", "abb.command.result"
);
our %PROFILES = (
    "PROFILE_ABB_ROBOT_DRIVER_0_5_0" => 66756009, "PROFILE_ABB_ROS2_1_0_0" => 1147717684
);
our %WIRE_TYPES = (
    "WIRE_TYPE_ABB_RAPID_MSGS_POS" => 1, "WIRE_TYPE_ABB_RAPID_MSGS_ORIENT" => 2, "WIRE_TYPE_ABB_RAPID_MSGS_POSE" => 3
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
    "/abb/call", "/abb/publish"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/abb/read" => 'feedback',
    "/abb/publish" => 'command',
    "/abb/call" => 'command',
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 0, 72, 65, 0, 0, 48, 192, 0, 0, 0, 63);
my @RECORD_FIELDS = (
    { name => "x", num => 0, idx => 0, off => 0, w => 4, big => 0, sample => [0, 0, 72, 65] },
    { name => "y", num => 1, idx => 0, off => 4, w => 4, big => 0, sample => [0, 0, 48, 192] },
    { name => "z", num => 2, idx => 0, off => 8, w => 4, big => 0, sample => [0, 0, 0, 63] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 0, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('abb.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('abb.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('abb.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('abb.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('abb.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('abb.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('abb.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('abb.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 250;
our $ABB_RWS_OPMODE_INIT = 0;
our $ABB_RWS_OPMODE_AUTO = 1;
our $ABB_RWS_OPMODE_MANUAL_REDUCED = 2;
our $ABB_EGM_STATE_STOPPED = 0;
our $ABB_EGM_STATE_RUNNING = 2;
our $ABB_MOTORS_OFF = 0;
our $ABB_MOTORS_ON = 1;
our $ABB_RAPID_EXEC_RUNNING = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub abb_rws_state_cmd_sample { return { op_mode_code => 1, motors_state => 1, rapid_exec_flag => 1, sm_addin_state => 2, mech_unit_idx => 0 }; }
sub abb_rws_state_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{op_mode_code}, 0, 4); return 0 unless _wros_is_int_in($r->{motors_state}, 0, 2); return 0 unless _wros_is_int_in($r->{rapid_exec_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{sm_addin_state}, 0, 8); return 0 unless _wros_is_int_in($r->{mech_unit_idx}, 0, 7); return 1; }
sub abb_rws_state_cmd_encode { my ($r) = @_; return undef unless abb_rws_state_cmd_validate($r); return [_wros_i32_le_bytes(1464992001), _wros_i32_le_bytes($r->{op_mode_code}), _wros_i32_le_bytes($r->{motors_state}), _wros_i32_le_bytes($r->{rapid_exec_flag}), _wros_i32_le_bytes($r->{sm_addin_state}), _wros_i32_le_bytes($r->{mech_unit_idx})]; }
sub abb_rws_state_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992001; my $r = { op_mode_code => _wros_read_i32_le($b, 4), motors_state => _wros_read_i32_le($b, 8), rapid_exec_flag => _wros_read_i32_le($b, 12), sm_addin_state => _wros_read_i32_le($b, 16), mech_unit_idx => _wros_read_i32_le($b, 20) }; return abb_rws_state_cmd_validate($r) ? $r : undef; }
sub AbbRwsStateCmd { return abb_rws_state_cmd_sample(); }
sub abb_egm_joint_cmd_sample { return { egm_channel_idx => 0, axis_index => 2, joint_target_mdeg => 45000, speed_ref_mdeg_s => 25000, cond_min_ms => 200 }; }
sub abb_egm_joint_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{egm_channel_idx}, 0, 3); return 0 unless _wros_is_int_in($r->{axis_index}, 0, 5); return 0 unless _wros_is_int_in($r->{joint_target_mdeg}, -180000, 180000); return 0 unless _wros_is_int_in($r->{speed_ref_mdeg_s}, -120000, 120000); return 0 unless _wros_is_int_in($r->{cond_min_ms}, 1, 5000); return 1; }
sub abb_egm_joint_cmd_encode { my ($r) = @_; return undef unless abb_egm_joint_cmd_validate($r); return [_wros_i32_le_bytes(1464992002), _wros_i32_le_bytes($r->{egm_channel_idx}), _wros_i32_le_bytes($r->{axis_index}), _wros_i32_le_bytes($r->{joint_target_mdeg}), _wros_i32_le_bytes($r->{speed_ref_mdeg_s}), _wros_i32_le_bytes($r->{cond_min_ms})]; }
sub abb_egm_joint_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992002; my $r = { egm_channel_idx => _wros_read_i32_le($b, 4), axis_index => _wros_read_i32_le($b, 8), joint_target_mdeg => _wros_read_i32_le($b, 12), speed_ref_mdeg_s => _wros_read_i32_le($b, 16), cond_min_ms => _wros_read_i32_le($b, 20) }; return abb_egm_joint_cmd_validate($r) ? $r : undef; }
sub AbbEgmJointCmd { return abb_egm_joint_cmd_sample(); }
sub abb_rapid_io_cmd_sample { return { signal_port_idx => 4, digital_out_val => 1, analog_mv_out => 5000, rapid_task_idx => 0, symbol_tag_id => 101 }; }
sub abb_rapid_io_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{signal_port_idx}, 0, 63); return 0 unless _wros_is_int_in($r->{digital_out_val}, 0, 1); return 0 unless _wros_is_int_in($r->{analog_mv_out}, -10000, 10000); return 0 unless _wros_is_int_in($r->{rapid_task_idx}, 0, 7); return 0 unless _wros_is_int_in($r->{symbol_tag_id}, 1, 99999); return 1; }
sub abb_rapid_io_cmd_encode { my ($r) = @_; return undef unless abb_rapid_io_cmd_validate($r); return [_wros_i32_le_bytes(1464992003), _wros_i32_le_bytes($r->{signal_port_idx}), _wros_i32_le_bytes($r->{digital_out_val}), _wros_i32_le_bytes($r->{analog_mv_out}), _wros_i32_le_bytes($r->{rapid_task_idx}), _wros_i32_le_bytes($r->{symbol_tag_id})]; }
sub abb_rapid_io_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992003; my $r = { signal_port_idx => _wros_read_i32_le($b, 4), digital_out_val => _wros_read_i32_le($b, 8), analog_mv_out => _wros_read_i32_le($b, 12), rapid_task_idx => _wros_read_i32_le($b, 16), symbol_tag_id => _wros_read_i32_le($b, 20) }; return abb_rapid_io_cmd_validate($r) ? $r : undef; }
sub AbbRapidIoCmd { return abb_rapid_io_cmd_sample(); }
sub abb_egm_controller_telemetry_sample { return { ctrl_mode_code => 1, egm_util_pct => 73, axis_pos_mdeg => 44950, axis_vel_mdeg_s => 12000, motors_on_bit => 1 }; }
sub abb_egm_controller_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{ctrl_mode_code}, 0, 4); return 0 unless _wros_is_int_in($r->{egm_util_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{axis_pos_mdeg}, -180000, 180000); return 0 unless _wros_is_int_in($r->{axis_vel_mdeg_s}, -120000, 120000); return 0 unless _wros_is_int_in($r->{motors_on_bit}, 0, 1); return 1; }
sub abb_egm_controller_telemetry_encode { my ($r) = @_; return undef unless abb_egm_controller_telemetry_validate($r); return [_wros_i32_le_bytes(1464992004), _wros_i32_le_bytes($r->{ctrl_mode_code}), _wros_i32_le_bytes($r->{egm_util_pct}), _wros_i32_le_bytes($r->{axis_pos_mdeg}), _wros_i32_le_bytes($r->{axis_vel_mdeg_s}), _wros_i32_le_bytes($r->{motors_on_bit})]; }
sub abb_egm_controller_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992004; my $r = { ctrl_mode_code => _wros_read_i32_le($b, 4), egm_util_pct => _wros_read_i32_le($b, 8), axis_pos_mdeg => _wros_read_i32_le($b, 12), axis_vel_mdeg_s => _wros_read_i32_le($b, 16), motors_on_bit => _wros_read_i32_le($b, 20) }; return abb_egm_controller_telemetry_validate($r) ? $r : undef; }
sub AbbEgmControllerTelemetry { return abb_egm_controller_telemetry_sample(); }
sub new_abb_rws_state_machine_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AbbRwsStateMachineClient'; }
package UwRosV2::PlatformRobot::AbbRwsStateMachineClient;
sub set_auto_motors_and_rapid { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::abb_rws_state_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_abb_egm_guidance_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AbbEgmGuidanceClient'; }
package UwRosV2::PlatformRobot::AbbEgmGuidanceClient;
sub send_egm_joint_reference { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::abb_egm_joint_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_abb_rapid_io_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AbbRapidIoClient'; }
package UwRosV2::PlatformRobot::AbbRapidIoClient;
sub write_signal_and_symbol { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::abb_rapid_io_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_abb_controller_monitor_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AbbControllerMonitorClient'; }
package UwRosV2::PlatformRobot::AbbControllerMonitorClient;
sub monitor_controller_state { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::abb_egm_controller_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 6;
our $MUJOCO_NV = 6;
our $MUJOCO_NU = 0;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,',
    ',MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,',
    ',RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,',
    ',SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,',
    ',RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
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
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
