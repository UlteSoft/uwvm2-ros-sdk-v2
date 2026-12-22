require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1".freeze
  DEFAULT_VERSION = 1280
  DEFAULT_PROFILE_ID = 66756009
  HAS_PROFILE = true
  HAS_RT = false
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
  OPERATIONS = [
    "abb.version", "abb.profile", "abb.wire.decode", "abb.wire.encode",
    "abb.feedback.submit", "abb.feedback.take", "abb.command.submit", "abb.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_ABB_ROBOT_DRIVER_0_5_0" => 66756009, "PROFILE_ABB_ROS2_1_0_0" => 1147717684
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ABB_RAPID_MSGS_POS" => 1, "WIRE_TYPE_ABB_RAPID_MSGS_ORIENT" => 2, "WIRE_TYPE_ABB_RAPID_MSGS_POSE" => 3
  }.freeze
  OFFICIAL_CONSTANTS = {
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
  }.freeze
  OFFICIAL_RECORDS = [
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
  ].freeze
  ROUTES = [
    "/abb/read", "/abb/read", "/abb/publish", "/abb/call",
    "/abb/call", "/abb/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/abb/read" => 'feedback',
    "/abb/publish" => 'command',
    "/abb/call" => 'command',
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [0, 0, 72, 65, 0, 0, 48, 192, 0, 0, 0, 63].freeze
  RECORD_FIELDS = [
    { name: :x, num: 0, idx: 0, off: 0, w: 4, big: false, sample: [0, 0, 72, 65] },
    { name: :y, num: 1, idx: 0, off: 4, w: 4, big: false, sample: [0, 0, 48, 192] },
    { name: :z, num: 2, idx: 0, off: 8, w: 4, big: false, sample: [0, 0, 0, 63] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 0, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("abb.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("abb.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("abb.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("abb.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("abb.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("abb.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("abb.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("abb.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 250
  ABB_RWS_OPMODE_INIT = 0
  ABB_RWS_OPMODE_AUTO = 1
  ABB_RWS_OPMODE_MANUAL_REDUCED = 2
  ABB_EGM_STATE_STOPPED = 0
  ABB_EGM_STATE_RUNNING = 2
  ABB_MOTORS_OFF = 0
  ABB_MOTORS_ON = 1
  ABB_RAPID_EXEC_RUNNING = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class AbbRwsStateCmd
    MAGIC = 1464992001
    attr_accessor :op_mode_code, :motors_state, :rapid_exec_flag, :sm_addin_state, :mech_unit_idx
    def initialize(op_mode_code = 1, motors_state = 1, rapid_exec_flag = 1, sm_addin_state = 2, mech_unit_idx = 0)
      @op_mode_code = op_mode_code; @motors_state = motors_state; @rapid_exec_flag = rapid_exec_flag; @sm_addin_state = sm_addin_state; @mech_unit_idx = mech_unit_idx
    end
    def self.sample; new; end
    def validate?
      @op_mode_code.is_a?(Integer) && @op_mode_code >= 0 && @op_mode_code <= 4 && @motors_state.is_a?(Integer) && @motors_state >= 0 && @motors_state <= 2 && @rapid_exec_flag.is_a?(Integer) && @rapid_exec_flag >= 0 && @rapid_exec_flag <= 1 && @sm_addin_state.is_a?(Integer) && @sm_addin_state >= 0 && @sm_addin_state <= 8 && @mech_unit_idx.is_a?(Integer) && @mech_unit_idx >= 0 && @mech_unit_idx <= 7
    end
    def encode
      return nil unless validate?
      [1, 1, 82, 87, (@op_mode_code & 0xff), ((@op_mode_code >> 8) & 0xff), ((@op_mode_code >> 16) & 0xff), ((@op_mode_code >> 24) & 0xff), (@motors_state & 0xff), ((@motors_state >> 8) & 0xff), ((@motors_state >> 16) & 0xff), ((@motors_state >> 24) & 0xff), (@rapid_exec_flag & 0xff), ((@rapid_exec_flag >> 8) & 0xff), ((@rapid_exec_flag >> 16) & 0xff), ((@rapid_exec_flag >> 24) & 0xff), (@sm_addin_state & 0xff), ((@sm_addin_state >> 8) & 0xff), ((@sm_addin_state >> 16) & 0xff), ((@sm_addin_state >> 24) & 0xff), (@mech_unit_idx & 0xff), ((@mech_unit_idx >> 8) & 0xff), ((@mech_unit_idx >> 16) & 0xff), ((@mech_unit_idx >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AbbEgmJointCmd
    MAGIC = 1464992002
    attr_accessor :egm_channel_idx, :axis_index, :joint_target_mdeg, :speed_ref_mdeg_s, :cond_min_ms
    def initialize(egm_channel_idx = 0, axis_index = 2, joint_target_mdeg = 45000, speed_ref_mdeg_s = 25000, cond_min_ms = 200)
      @egm_channel_idx = egm_channel_idx; @axis_index = axis_index; @joint_target_mdeg = joint_target_mdeg; @speed_ref_mdeg_s = speed_ref_mdeg_s; @cond_min_ms = cond_min_ms
    end
    def self.sample; new; end
    def validate?
      @egm_channel_idx.is_a?(Integer) && @egm_channel_idx >= 0 && @egm_channel_idx <= 3 && @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 5 && @joint_target_mdeg.is_a?(Integer) && @joint_target_mdeg >= -180000 && @joint_target_mdeg <= 180000 && @speed_ref_mdeg_s.is_a?(Integer) && @speed_ref_mdeg_s >= -120000 && @speed_ref_mdeg_s <= 120000 && @cond_min_ms.is_a?(Integer) && @cond_min_ms >= 1 && @cond_min_ms <= 5000
    end
    def encode
      return nil unless validate?
      [2, 1, 82, 87, (@egm_channel_idx & 0xff), ((@egm_channel_idx >> 8) & 0xff), ((@egm_channel_idx >> 16) & 0xff), ((@egm_channel_idx >> 24) & 0xff), (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@joint_target_mdeg & 0xff), ((@joint_target_mdeg >> 8) & 0xff), ((@joint_target_mdeg >> 16) & 0xff), ((@joint_target_mdeg >> 24) & 0xff), (@speed_ref_mdeg_s & 0xff), ((@speed_ref_mdeg_s >> 8) & 0xff), ((@speed_ref_mdeg_s >> 16) & 0xff), ((@speed_ref_mdeg_s >> 24) & 0xff), (@cond_min_ms & 0xff), ((@cond_min_ms >> 8) & 0xff), ((@cond_min_ms >> 16) & 0xff), ((@cond_min_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AbbRapidIoCmd
    MAGIC = 1464992003
    attr_accessor :signal_port_idx, :digital_out_val, :analog_mv_out, :rapid_task_idx, :symbol_tag_id
    def initialize(signal_port_idx = 4, digital_out_val = 1, analog_mv_out = 5000, rapid_task_idx = 0, symbol_tag_id = 101)
      @signal_port_idx = signal_port_idx; @digital_out_val = digital_out_val; @analog_mv_out = analog_mv_out; @rapid_task_idx = rapid_task_idx; @symbol_tag_id = symbol_tag_id
    end
    def self.sample; new; end
    def validate?
      @signal_port_idx.is_a?(Integer) && @signal_port_idx >= 0 && @signal_port_idx <= 63 && @digital_out_val.is_a?(Integer) && @digital_out_val >= 0 && @digital_out_val <= 1 && @analog_mv_out.is_a?(Integer) && @analog_mv_out >= -10000 && @analog_mv_out <= 10000 && @rapid_task_idx.is_a?(Integer) && @rapid_task_idx >= 0 && @rapid_task_idx <= 7 && @symbol_tag_id.is_a?(Integer) && @symbol_tag_id >= 1 && @symbol_tag_id <= 99999
    end
    def encode
      return nil unless validate?
      [3, 1, 82, 87, (@signal_port_idx & 0xff), ((@signal_port_idx >> 8) & 0xff), ((@signal_port_idx >> 16) & 0xff), ((@signal_port_idx >> 24) & 0xff), (@digital_out_val & 0xff), ((@digital_out_val >> 8) & 0xff), ((@digital_out_val >> 16) & 0xff), ((@digital_out_val >> 24) & 0xff), (@analog_mv_out & 0xff), ((@analog_mv_out >> 8) & 0xff), ((@analog_mv_out >> 16) & 0xff), ((@analog_mv_out >> 24) & 0xff), (@rapid_task_idx & 0xff), ((@rapid_task_idx >> 8) & 0xff), ((@rapid_task_idx >> 16) & 0xff), ((@rapid_task_idx >> 24) & 0xff), (@symbol_tag_id & 0xff), ((@symbol_tag_id >> 8) & 0xff), ((@symbol_tag_id >> 16) & 0xff), ((@symbol_tag_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AbbEgmControllerTelemetry
    MAGIC = 1464992004
    attr_accessor :ctrl_mode_code, :egm_util_pct, :axis_pos_mdeg, :axis_vel_mdeg_s, :motors_on_bit
    def initialize(ctrl_mode_code = 1, egm_util_pct = 73, axis_pos_mdeg = 44950, axis_vel_mdeg_s = 12000, motors_on_bit = 1)
      @ctrl_mode_code = ctrl_mode_code; @egm_util_pct = egm_util_pct; @axis_pos_mdeg = axis_pos_mdeg; @axis_vel_mdeg_s = axis_vel_mdeg_s; @motors_on_bit = motors_on_bit
    end
    def self.sample; new; end
    def validate?
      @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 0 && @ctrl_mode_code <= 4 && @egm_util_pct.is_a?(Integer) && @egm_util_pct >= 0 && @egm_util_pct <= 100 && @axis_pos_mdeg.is_a?(Integer) && @axis_pos_mdeg >= -180000 && @axis_pos_mdeg <= 180000 && @axis_vel_mdeg_s.is_a?(Integer) && @axis_vel_mdeg_s >= -120000 && @axis_vel_mdeg_s <= 120000 && @motors_on_bit.is_a?(Integer) && @motors_on_bit >= 0 && @motors_on_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 1, 82, 87, (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@egm_util_pct & 0xff), ((@egm_util_pct >> 8) & 0xff), ((@egm_util_pct >> 16) & 0xff), ((@egm_util_pct >> 24) & 0xff), (@axis_pos_mdeg & 0xff), ((@axis_pos_mdeg >> 8) & 0xff), ((@axis_pos_mdeg >> 16) & 0xff), ((@axis_pos_mdeg >> 24) & 0xff), (@axis_vel_mdeg_s & 0xff), ((@axis_vel_mdeg_s >> 8) & 0xff), ((@axis_vel_mdeg_s >> 16) & 0xff), ((@axis_vel_mdeg_s >> 24) & 0xff), (@motors_on_bit & 0xff), ((@motors_on_bit >> 8) & 0xff), ((@motors_on_bit >> 16) & 0xff), ((@motors_on_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AbbRwsStateMachineClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_auto_motors_and_rapid(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AbbEgmGuidanceClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_egm_joint_reference(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AbbRapidIoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def write_signal_and_symbol(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AbbControllerMonitorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def monitor_controller_state(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 6
  MUJOCO_NV = 6
  MUJOCO_NU = 0
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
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
  }.freeze
  NATIVE_GROUP_SET = {
    "std_msgs" => true,
    "abb_egm_msgs" => true,
    "abb_rapid_msgs" => true,
    "abb_rapid_sm_addin_msgs" => true,
    "abb_robot_msgs" => true,
    "abb_libegm" => true,
    "abb_librws" => true,
    "abb_egm_rws_managers" => true,
    "abb_robot_driver" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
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
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
