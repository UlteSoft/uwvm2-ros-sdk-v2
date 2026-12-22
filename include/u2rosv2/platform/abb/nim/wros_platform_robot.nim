# Complete abb Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.abb.v1"
const DefaultVersion* = 1280'u32
const DefaultProfileId* = 66756009'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 3
const ProfileCount* = 2
const OfficialRecordCount* = 139
const OfficialConstantCount* = 127
const RouteCount* = 6
const RouteSampleCount* = 6
const FeedbackRouteCount* = 2
const CommandRouteCount* = 4
const RtOpCount* = 0
const NativeMethodCount* = 286

const PROFILE_ABB_ROBOT_DRIVER_0_5_0* = 66756009'u32
const PROFILE_ABB_ROS2_1_0_0* = 1147717684'u32
const WIRE_TYPE_ABB_RAPID_MSGS_POS* = 1'u32
const WIRE_TYPE_ABB_RAPID_MSGS_ORIENT* = 2'u32
const WIRE_TYPE_ABB_RAPID_MSGS_POSE* = 3'u32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED* = 1'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR* = 2'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED* = 3'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING* = 4'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED* = 1'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON* = 2'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF* = 3'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED* = 1'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED* = 2'i32
const CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING* = 3'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN* = 1'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE* = 2'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE* = 3'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE* = 4'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE* = 5'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN* = 1'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE* = 2'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT* = 3'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE* = 4'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP* = 5'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM* = 6'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM* = 7'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN* = 1'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE* = 2'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE* = 3'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE* = 4'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO* = 5'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN* = 6'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT* = 7'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1* = 8'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2* = 9'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1* = 10'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2* = 11'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1* = 12'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2* = 13'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1* = 14'i32
const CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2* = 15'i32
const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN* = 1'i32
const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY* = 2'i32
const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED* = 3'i32
const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED* = 4'i32
const CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED* = 5'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS* = ""
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS* = 1'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED* = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED* = 2'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY* = "Server is busy"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY* = 1001'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME* = "Filename is empty"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME* = 2001'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME* = "Signal name is empty"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME* = 2002'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME* = "RAPID task name is empty"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME* = 2003'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME* = "RAPID module name is empty"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME* = 2004'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME* = "RAPID symbol name is empty"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME* = 2005'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE* = "Robot controller is not in AUTO mode"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE* = 3001'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF* = "Motors are off"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF* = 3002'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON* = "Motors are on"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON* = 3003'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED* = "RAPID has not been stopped"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED* = 3004'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING* = "RAPID is not running"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING* = 3005'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING* = "No runtime states received for any StateMachine Add-In instance"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING* = 4001'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK* = "RAPID task not found among known StateMachine Add-In instances"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK* = 4002'i32
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED* = "StateMachine Add-In instance has not been initialized"
const CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED* = 4003'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE* = 1'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT* = 2'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT* = 3'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE* = 4'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED* = 0'i32
const CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED* = 1'i32
const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN* = 1'i32
const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY* = 2'i32
const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED* = 3'i32
const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED* = 4'i32
const CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED* = 5'i32
const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION* = 3'i32
const CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION* = 4'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING* = 3'i32
const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02* = 3'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING* = 3'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN* = 2'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL* = 3'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE* = 0'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING* = 1'i32
const CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED* = 2'i32

const OfficialRecordChunks = [
  ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,",
  ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,",
  ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,",
]
const RouteChunks = [
  ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,",
]
const FeedbackRouteChunks = [
  ",/abb/read,",
]
const CommandRouteChunks = [
  ",/abb/publish,/abb/call,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_abb_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_abb_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_abb_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_abb_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_abb_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_abb_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_abb_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_abb_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_abb_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_abb_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_abb_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[12, byte]
    positions: array[3, int]
    wireSize: int
    x*: float32
    y*: float32
    z*: float32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.x = 12.5'f32
  result.y = -2.75'f32
  result.z = 0.5'f32

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_x: float32
  if not read_x(data, v_x, addr recOut.positions[0]): return false
  recOut.x = v_x
  var v_y: float32
  if not read_y(data, v_y, addr recOut.positions[1]): return false
  recOut.y = v_y
  var v_z: float32
  if not read_z(data, v_z, addr recOut.positions[2]): return false
  recOut.z = v_z
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  let u_x = uint64(cast[uint32](rec.x))
  outBuf[at0 + 0] = uint8((u_x shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_x shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_x shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_x shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 4 else: rec.positions[1]
  let u_y = uint64(cast[uint32](rec.y))
  outBuf[at1 + 0] = uint8((u_y shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_y shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_y shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_y shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 8 else: rec.positions[2]
  let u_z = uint64(cast[uint32](rec.z))
  outBuf[at2 + 0] = uint8((u_z shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_z shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_z shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_z shr 24) and 0xff'u64)
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[12, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 6
const DomainControlHz* = 250'u32
const ABB_RWS_OPMODE_INIT* = 0'i32
const ABB_RWS_OPMODE_AUTO* = 1'i32
const ABB_RWS_OPMODE_MANUAL_REDUCED* = 2'i32
const ABB_EGM_STATE_STOPPED* = 0'i32
const ABB_EGM_STATE_RUNNING* = 2'i32
const ABB_MOTORS_OFF* = 0'i32
const ABB_MOTORS_ON* = 1'i32
const ABB_RAPID_EXEC_RUNNING* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  AbbRwsStateCmd* = object
    opModeCode*: int32
    motorsState*: int32
    rapidExecFlag*: int32
    smAddinState*: int32
    mechUnitIdx*: int32
  AbbEgmJointCmd* = object
    egmChannelIdx*: int32
    axisIndex*: int32
    jointTargetMdeg*: int32
    speedRefMdegS*: int32
    condMinMs*: int32
  AbbRapidIoCmd* = object
    signalPortIdx*: int32
    digitalOutVal*: int32
    analogMvOut*: int32
    rapidTaskIdx*: int32
    symbolTagId*: int32
  AbbEgmControllerTelemetry* = object
    ctrlModeCode*: int32
    egmUtilPct*: int32
    axisPosMdeg*: int32
    axisVelMdegS*: int32
    motorsOnBit*: int32
  AbbRwsStateMachineClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AbbEgmGuidanceClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AbbRapidIoClient* = object
    client*: RobotClient
    nextSeq*: uint64
  AbbControllerMonitorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleAbbRwsStateCmd*(): AbbRwsStateCmd =
  result.opModeCode = 1'i32
  result.motorsState = 1'i32
  result.rapidExecFlag = 1'i32
  result.smAddinState = 2'i32
  result.mechUnitIdx = 0'i32

proc validate*(r: AbbRwsStateCmd): bool =
  if r.opModeCode < 0'i32 or r.opModeCode > 4'i32: return false
  if r.motorsState < 0'i32 or r.motorsState > 2'i32: return false
  if r.rapidExecFlag < 0'i32 or r.rapidExecFlag > 1'i32: return false
  if r.smAddinState < 0'i32 or r.smAddinState > 8'i32: return false
  if r.mechUnitIdx < 0'i32 or r.mechUnitIdx > 7'i32: return false
  true

proc encode*(r: AbbRwsStateCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992001'i32)
  wrosWriteI32Le(outBuf, 4, r.opModeCode)
  wrosWriteI32Le(outBuf, 8, r.motorsState)
  wrosWriteI32Le(outBuf, 12, r.rapidExecFlag)
  wrosWriteI32Le(outBuf, 16, r.smAddinState)
  wrosWriteI32Le(outBuf, 20, r.mechUnitIdx)
  24

proc decodeAbbRwsStateCmd*(data: openArray[byte], recOut: var AbbRwsStateCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992001'i32: return false
  recOut.opModeCode = wrosReadI32Le(data, 4)
  recOut.motorsState = wrosReadI32Le(data, 8)
  recOut.rapidExecFlag = wrosReadI32Le(data, 12)
  recOut.smAddinState = wrosReadI32Le(data, 16)
  recOut.mechUnitIdx = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAbbEgmJointCmd*(): AbbEgmJointCmd =
  result.egmChannelIdx = 0'i32
  result.axisIndex = 2'i32
  result.jointTargetMdeg = 45000'i32
  result.speedRefMdegS = 25000'i32
  result.condMinMs = 200'i32

proc validate*(r: AbbEgmJointCmd): bool =
  if r.egmChannelIdx < 0'i32 or r.egmChannelIdx > 3'i32: return false
  if r.axisIndex < 0'i32 or r.axisIndex > 5'i32: return false
  if r.jointTargetMdeg < -180000'i32 or r.jointTargetMdeg > 180000'i32: return false
  if r.speedRefMdegS < -120000'i32 or r.speedRefMdegS > 120000'i32: return false
  if r.condMinMs < 1'i32 or r.condMinMs > 5000'i32: return false
  true

proc encode*(r: AbbEgmJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992002'i32)
  wrosWriteI32Le(outBuf, 4, r.egmChannelIdx)
  wrosWriteI32Le(outBuf, 8, r.axisIndex)
  wrosWriteI32Le(outBuf, 12, r.jointTargetMdeg)
  wrosWriteI32Le(outBuf, 16, r.speedRefMdegS)
  wrosWriteI32Le(outBuf, 20, r.condMinMs)
  24

proc decodeAbbEgmJointCmd*(data: openArray[byte], recOut: var AbbEgmJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992002'i32: return false
  recOut.egmChannelIdx = wrosReadI32Le(data, 4)
  recOut.axisIndex = wrosReadI32Le(data, 8)
  recOut.jointTargetMdeg = wrosReadI32Le(data, 12)
  recOut.speedRefMdegS = wrosReadI32Le(data, 16)
  recOut.condMinMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAbbRapidIoCmd*(): AbbRapidIoCmd =
  result.signalPortIdx = 4'i32
  result.digitalOutVal = 1'i32
  result.analogMvOut = 5000'i32
  result.rapidTaskIdx = 0'i32
  result.symbolTagId = 101'i32

proc validate*(r: AbbRapidIoCmd): bool =
  if r.signalPortIdx < 0'i32 or r.signalPortIdx > 63'i32: return false
  if r.digitalOutVal < 0'i32 or r.digitalOutVal > 1'i32: return false
  if r.analogMvOut < -10000'i32 or r.analogMvOut > 10000'i32: return false
  if r.rapidTaskIdx < 0'i32 or r.rapidTaskIdx > 7'i32: return false
  if r.symbolTagId < 1'i32 or r.symbolTagId > 99999'i32: return false
  true

proc encode*(r: AbbRapidIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992003'i32)
  wrosWriteI32Le(outBuf, 4, r.signalPortIdx)
  wrosWriteI32Le(outBuf, 8, r.digitalOutVal)
  wrosWriteI32Le(outBuf, 12, r.analogMvOut)
  wrosWriteI32Le(outBuf, 16, r.rapidTaskIdx)
  wrosWriteI32Le(outBuf, 20, r.symbolTagId)
  24

proc decodeAbbRapidIoCmd*(data: openArray[byte], recOut: var AbbRapidIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992003'i32: return false
  recOut.signalPortIdx = wrosReadI32Le(data, 4)
  recOut.digitalOutVal = wrosReadI32Le(data, 8)
  recOut.analogMvOut = wrosReadI32Le(data, 12)
  recOut.rapidTaskIdx = wrosReadI32Le(data, 16)
  recOut.symbolTagId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleAbbEgmControllerTelemetry*(): AbbEgmControllerTelemetry =
  result.ctrlModeCode = 1'i32
  result.egmUtilPct = 73'i32
  result.axisPosMdeg = 44950'i32
  result.axisVelMdegS = 12000'i32
  result.motorsOnBit = 1'i32

proc validate*(r: AbbEgmControllerTelemetry): bool =
  if r.ctrlModeCode < 0'i32 or r.ctrlModeCode > 4'i32: return false
  if r.egmUtilPct < 0'i32 or r.egmUtilPct > 100'i32: return false
  if r.axisPosMdeg < -180000'i32 or r.axisPosMdeg > 180000'i32: return false
  if r.axisVelMdegS < -120000'i32 or r.axisVelMdegS > 120000'i32: return false
  if r.motorsOnBit < 0'i32 or r.motorsOnBit > 1'i32: return false
  true

proc encode*(r: AbbEgmControllerTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464992004'i32)
  wrosWriteI32Le(outBuf, 4, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 8, r.egmUtilPct)
  wrosWriteI32Le(outBuf, 12, r.axisPosMdeg)
  wrosWriteI32Le(outBuf, 16, r.axisVelMdegS)
  wrosWriteI32Le(outBuf, 20, r.motorsOnBit)
  24

proc decodeAbbEgmControllerTelemetry*(data: openArray[byte], recOut: var AbbEgmControllerTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464992004'i32: return false
  recOut.ctrlModeCode = wrosReadI32Le(data, 4)
  recOut.egmUtilPct = wrosReadI32Le(data, 8)
  recOut.axisPosMdeg = wrosReadI32Le(data, 12)
  recOut.axisVelMdegS = wrosReadI32Le(data, 16)
  recOut.motorsOnBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initAbbRwsStateMachineClient*(client: RobotClient): AbbRwsStateMachineClient =
  AbbRwsStateMachineClient(client: client, nextSeq: 1'u64)

proc setAutoMotorsAndRapid*(s: var AbbRwsStateMachineClient, cmd: AbbRwsStateCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAbbEgmGuidanceClient*(client: RobotClient): AbbEgmGuidanceClient =
  AbbEgmGuidanceClient(client: client, nextSeq: 1'u64)

proc sendEgmJointReference*(s: var AbbEgmGuidanceClient, cmd: AbbEgmJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAbbRapidIoClient*(client: RobotClient): AbbRapidIoClient =
  AbbRapidIoClient(client: client, nextSeq: 1'u64)

proc writeSignalAndSymbol*(s: var AbbRapidIoClient, cmd: AbbRapidIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initAbbControllerMonitorClient*(client: RobotClient): AbbControllerMonitorClient =
  AbbControllerMonitorClient(client: client, nextSeq: 1'u64)

proc monitorControllerState*(s: var AbbControllerMonitorClient, cmd: AbbEgmControllerTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,",
  ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,",
  ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,",
  ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,",
  ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,",
]
const NativeGroupChunks = [
  ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
const MujocoNu* = 0
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
