package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.abb.v1"
DEFAULT_VERSION :: u32(1280)
DEFAULT_PROFILE_ID :: u32(66756009)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 3
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 139
OFFICIAL_CONSTANT_COUNT :: 127
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 286

PROFILE_ABB_ROBOT_DRIVER_0_5_0 :: u32(66756009)
PROFILE_ABB_ROS2_1_0_0 :: u32(1147717684)
WIRE_TYPE_ABB_RAPID_MSGS_POS :: u32(1)
WIRE_TYPE_ABB_RAPID_MSGS_ORIENT :: u32(2)
WIRE_TYPE_ABB_RAPID_MSGS_POSE :: u32(3)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED :: i32(1)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR :: i32(2)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED :: i32(3)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING :: i32(4)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED :: i32(1)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON :: i32(2)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF :: i32(3)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED :: i32(1)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED :: i32(2)
CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING :: i32(3)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN :: i32(1)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE :: i32(2)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE :: i32(3)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE :: i32(4)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE :: i32(5)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN :: i32(1)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE :: i32(2)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT :: i32(3)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE :: i32(4)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP :: i32(5)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM :: i32(6)
CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM :: i32(7)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN :: i32(1)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE :: i32(2)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE :: i32(3)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE :: i32(4)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO :: i32(5)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN :: i32(6)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT :: i32(7)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 :: i32(8)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 :: i32(9)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 :: i32(10)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 :: i32(11)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 :: i32(12)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 :: i32(13)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 :: i32(14)
CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 :: i32(15)
CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN :: i32(1)
CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY :: i32(2)
CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED :: i32(3)
CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED :: i32(4)
CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED :: i32(5)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS :: ""
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS :: i32(1)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED :: "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED :: i32(2)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY :: "Server is busy"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY :: i32(1001)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME :: "Filename is empty"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME :: i32(2001)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME :: "Signal name is empty"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME :: i32(2002)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME :: "RAPID task name is empty"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME :: i32(2003)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME :: "RAPID module name is empty"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME :: i32(2004)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME :: "RAPID symbol name is empty"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME :: i32(2005)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE :: "Robot controller is not in AUTO mode"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE :: i32(3001)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF :: "Motors are off"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF :: i32(3002)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON :: "Motors are on"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON :: i32(3003)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED :: "RAPID has not been stopped"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED :: i32(3004)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING :: "RAPID is not running"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING :: i32(3005)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING :: "No runtime states received for any StateMachine Add-In instance"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING :: i32(4001)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK :: "RAPID task not found among known StateMachine Add-In instances"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK :: i32(4002)
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED :: "StateMachine Add-In instance has not been initialized"
CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED :: i32(4003)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE :: i32(1)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT :: i32(2)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT :: i32(3)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE :: i32(4)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED :: i32(0)
CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED :: i32(1)
CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN :: i32(1)
CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY :: i32(2)
CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED :: i32(3)
CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED :: i32(4)
CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED :: i32(5)
CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND :: i32(1)
CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA :: i32(2)
CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION :: i32(3)
CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION :: i32(4)
CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON :: i32(1)
CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF :: i32(2)
CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR :: i32(1)
CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED :: i32(2)
CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING :: i32(3)
CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED :: i32(1)
CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 :: i32(3)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING :: i32(3)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN :: i32(2)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL :: i32(3)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE :: i32(0)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING :: i32(1)
CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED :: i32(2)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,"
    case 1: return ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,"
    case 2: return ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/abb/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/abb/publish,/abb/call,"
    }
    return ""
}
RECORD_CHUNK_COUNT :: 3
ROUTE_CHUNK_COUNT :: 1
FEEDBACK_ROUTE_CHUNK_COUNT :: 1
COMMAND_ROUTE_CHUNK_COUNT :: 1

chunk_contains :: proc(nchunks: int, getter: proc(int) -> string, name: string) -> bool {
    nlen := len(name)
    if nlen == 0 do return false
    for k := 0; k < nlen; k += 1 { if name[k] == ',' do return false }
    for c := 0; c < nchunks; c += 1 {
        ch := getter(c)
        if len(ch) < nlen + 2 do continue
        limit := len(ch) - nlen - 1
        for pos := 0; pos < limit; pos += 1 {
            if ch[pos] == ',' && ch[pos + 1 + nlen] == ',' && ch[pos + 1 : pos + 1 + nlen] == name { return true }
        }
    }
    return false
}

has_official_record :: proc(name: string) -> bool { return chunk_contains(RECORD_CHUNK_COUNT, record_chunk, name) }
has_route :: proc(endpoint: string) -> bool { return chunk_contains(ROUTE_CHUNK_COUNT, route_chunk, endpoint) }
route_role :: proc(endpoint: string) -> string { if chunk_contains(FEEDBACK_ROUTE_CHUNK_COUNT, feedback_route_chunk, endpoint) do return "feedback"; if chunk_contains(COMMAND_ROUTE_CHUNK_COUNT, command_route_chunk, endpoint) do return "command"; return "" }
agp_page_count :: proc(total_len: u64, page_cap: u32) -> u64 { if total_len == 0 || page_cap == 0 do return 0; c := u64(page_cap); return (total_len - 1) / c + 1 }

rt_op_name :: proc(type_id: u32) -> (string, bool) {
    return "", false
}

AgpPage :: struct {
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []u8,
}

agp_encode_page :: proc(flags: u32, total_len: u64, page_offset: u32, payload: []u8, out: []u8) -> (int, bool) {
    if u64(len(payload)) > 0xffffffff do return 0, false
    if u64(page_offset) + u64(len(payload)) > total_len do return 0, false
    if u64(len(out)) < 24 + u64(len(payload)) do return 0, false
    out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01
    for i := 0; i < 4; i += 1 do out[4 + i] = u8((flags >> uint(8 * i)) & 0xff)
    for i := 0; i < 8; i += 1 do out[8 + i] = u8((total_len >> uint(8 * i)) & 0xff)
    for i := 0; i < 4; i += 1 do out[16 + i] = u8((page_offset >> uint(8 * i)) & 0xff)
    plen := u32(len(payload))
    for i := 0; i < 4; i += 1 do out[20 + i] = u8((plen >> uint(8 * i)) & 0xff)
    for i := 0; i < len(payload); i += 1 do out[24 + i] = payload[i]
    return 24 + len(payload), true
}

agp_decode_page :: proc(frame: []u8) -> (AgpPage, bool) {
    res: AgpPage
    if len(frame) < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 do return res, false
    flags: u32 = 0; total_len: u64 = 0; off: u32 = 0; plen: u32 = 0
    for i := 0; i < 4; i += 1 do flags |= u32(frame[4 + i]) << uint(8 * i)
    for i := 0; i < 8; i += 1 do total_len |= u64(frame[8 + i]) << uint(8 * i)
    for i := 0; i < 4; i += 1 do off |= u32(frame[16 + i]) << uint(8 * i)
    for i := 0; i < 4; i += 1 do plen |= u32(frame[20 + i]) << uint(8 * i)
    if 24 + u64(plen) != u64(len(frame)) do return res, false
    if u64(off) + u64(plen) > total_len do return res, false
    res = AgpPage{ flags = flags, total_len = total_len, page_offset = off, page_len = plen, payload = frame[24:] }
    return res, true
}

foreign import plat_ext "uwvm_ros_v2.platform_extension.abb.v1"
foreign plat_ext {
    @(link_name="version")
    host_version :: proc "c" () -> u32 ---
    @(link_name="profile")
    host_profile :: proc "c" () -> u32 ---
    @(link_name="wire.encode")
    host_encode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="wire.decode")
    host_decode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="feedback.submit")
    host_feedback_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="feedback.take")
    host_feedback_take :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="command.submit")
    host_command_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="command.result")
    host_command_result :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
}

ObservationRecord :: struct {
    wire: [12]u8,
    positions: [3]int,
    wire_len: int,
    x: f32,
    y: f32,
    z: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        x = 12.5,
        y = -2.75,
        z = 0.5,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_x, ok_x := read_x(data, &rec.positions[0])
    if !ok_x do return rec, false
    rec.x = v_x
    v_y, ok_y := read_y(data, &rec.positions[1])
    if !ok_y do return rec, false
    rec.y = v_y
    v_z, ok_z := read_z(data, &rec.positions[2])
    if !ok_z do return rec, false
    rec.z = v_z
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 0
    if at0 < 0 || at0 > size - 4 do return 0, false
    b_x := transmute(u32)rec.x
    out[at0 + 0] = u8((u64(b_x) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(b_x) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(b_x) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(b_x) >> uint(24)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 4
    if at1 < 0 || at1 > size - 4 do return 0, false
    b_y := transmute(u32)rec.y
    out[at1 + 0] = u8((u64(b_y) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(b_y) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(b_y) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(b_y) >> uint(24)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 8
    if at2 < 0 || at2 > size - 4 do return 0, false
    b_z := transmute(u32)rec.z
    out[at2 + 0] = u8((u64(b_z) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(b_z) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(b_z) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(b_z) >> uint(24)) & 0xff)
    return size, true
}

driver_encode_command :: proc(sequence: u64, payload: []u8, out: []u8) -> (int, bool) {
    if len(out) < 8 || len(payload) > len(out) - 8 do return 0, false
    for i := 0; i < 8; i += 1 do out[i] = u8((sequence >> uint(8 * i)) & 0xff)
    for i := 0; i < len(payload); i += 1 do out[8 + i] = payload[i]
    return 8 + len(payload), true
}

driver_decode_feedback :: proc(frame: []u8) -> (u64, []u8, bool) {
    if len(frame) < 8 do return 0, frame[:0], false
    seq: u64 = 0
    for i := 0; i < 8; i += 1 do seq |= u64(frame[i]) << uint(8 * i)
    return seq, frame[8:], true
}

RobotClient :: struct {
    memory_index: u32,
    capability: u64,
}

client_init :: proc(memory_index: u32 = 0, capability: u64 = 0) -> RobotClient {
    return RobotClient{ memory_index = memory_index, capability = capability }
}

client_version :: proc(c: RobotClient) -> u32 {
    return host_version()
}

client_profile :: proc(c: RobotClient) -> u32 {
    return host_profile()
}

client_encode_wire :: proc(c: RobotClient, type_id: u32, big_endian: bool, src: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    sel := u64(type_id) | (BIG_ENDIAN_CDR_FLAG if big_endian else u64(0))
    if c.memory_index != 0 do return 0, 22
    st := host_encode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_decode_wire :: proc(c: RobotClient, type_id: u32, rmw_buffer: bool, src: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    sel := u64(type_id) | (RMW_BUFFER_FLAG if rmw_buffer else u64(0))
    if c.memory_index != 0 do return 0, 22
    st := host_decode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_feedback_submit :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_feedback_submit(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_feedback_take :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_feedback_take(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_command_submit :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_command_submit(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_command_result :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_command_result(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_submit_command_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {
    env: [520]u8
    n, ok := driver_encode_command(seq, payload, env[:])
    if !ok do return 0, 22
    return client_command_submit(c, env[:n], dst)
}

client_submit_feedback_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {
    env: [520]u8
    n, ok := driver_encode_command(seq, payload, env[:])
    if !ok do return 0, 22
    return client_feedback_submit(c, env[:n], dst)
}

client_encode_observation_wire :: proc(c: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) -> (int, u32) {
    raw: [12]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 6
DOMAIN_CONTROL_HZ :: 250
ABB_RWS_OPMODE_INIT :: i32(0)
ABB_RWS_OPMODE_AUTO :: i32(1)
ABB_RWS_OPMODE_MANUAL_REDUCED :: i32(2)
ABB_EGM_STATE_STOPPED :: i32(0)
ABB_EGM_STATE_RUNNING :: i32(2)
ABB_MOTORS_OFF :: i32(0)
ABB_MOTORS_ON :: i32(1)
ABB_RAPID_EXEC_RUNNING :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

AbbRwsStateCmd_MAGIC :: i32(1464992001)
AbbRwsStateCmd :: struct {
    op_mode_code: i32,
    motors_state: i32,
    rapid_exec_flag: i32,
    sm_addin_state: i32,
    mech_unit_idx: i32,
}
abb_rws_state_cmd_sample :: proc() -> AbbRwsStateCmd {
    return AbbRwsStateCmd{ op_mode_code = 1, motors_state = 1, rapid_exec_flag = 1, sm_addin_state = 2, mech_unit_idx = 0 }
}
abb_rws_state_cmd_validate :: proc(r: AbbRwsStateCmd) -> bool {
    if r.op_mode_code < 0 || r.op_mode_code > 4 do return false
    if r.motors_state < 0 || r.motors_state > 2 do return false
    if r.rapid_exec_flag < 0 || r.rapid_exec_flag > 1 do return false
    if r.sm_addin_state < 0 || r.sm_addin_state > 8 do return false
    if r.mech_unit_idx < 0 || r.mech_unit_idx > 7 do return false
    return true
}
abb_rws_state_cmd_encode :: proc(r: AbbRwsStateCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !abb_rws_state_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AbbRwsStateCmd_MAGIC)
    wros_write_i32_le(out, 4, r.op_mode_code)
    wros_write_i32_le(out, 8, r.motors_state)
    wros_write_i32_le(out, 12, r.rapid_exec_flag)
    wros_write_i32_le(out, 16, r.sm_addin_state)
    wros_write_i32_le(out, 20, r.mech_unit_idx)
    return 24, true
}
abb_rws_state_cmd_decode :: proc(data: []u8) -> (AbbRwsStateCmd, bool) {
    r: AbbRwsStateCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AbbRwsStateCmd_MAGIC do return r, false
    r.op_mode_code = wros_read_i32_le(data, 4)
    r.motors_state = wros_read_i32_le(data, 8)
    r.rapid_exec_flag = wros_read_i32_le(data, 12)
    r.sm_addin_state = wros_read_i32_le(data, 16)
    r.mech_unit_idx = wros_read_i32_le(data, 20)
    return r, abb_rws_state_cmd_validate(r)
}

AbbEgmJointCmd_MAGIC :: i32(1464992002)
AbbEgmJointCmd :: struct {
    egm_channel_idx: i32,
    axis_index: i32,
    joint_target_mdeg: i32,
    speed_ref_mdeg_s: i32,
    cond_min_ms: i32,
}
abb_egm_joint_cmd_sample :: proc() -> AbbEgmJointCmd {
    return AbbEgmJointCmd{ egm_channel_idx = 0, axis_index = 2, joint_target_mdeg = 45000, speed_ref_mdeg_s = 25000, cond_min_ms = 200 }
}
abb_egm_joint_cmd_validate :: proc(r: AbbEgmJointCmd) -> bool {
    if r.egm_channel_idx < 0 || r.egm_channel_idx > 3 do return false
    if r.axis_index < 0 || r.axis_index > 5 do return false
    if r.joint_target_mdeg < -180000 || r.joint_target_mdeg > 180000 do return false
    if r.speed_ref_mdeg_s < -120000 || r.speed_ref_mdeg_s > 120000 do return false
    if r.cond_min_ms < 1 || r.cond_min_ms > 5000 do return false
    return true
}
abb_egm_joint_cmd_encode :: proc(r: AbbEgmJointCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !abb_egm_joint_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AbbEgmJointCmd_MAGIC)
    wros_write_i32_le(out, 4, r.egm_channel_idx)
    wros_write_i32_le(out, 8, r.axis_index)
    wros_write_i32_le(out, 12, r.joint_target_mdeg)
    wros_write_i32_le(out, 16, r.speed_ref_mdeg_s)
    wros_write_i32_le(out, 20, r.cond_min_ms)
    return 24, true
}
abb_egm_joint_cmd_decode :: proc(data: []u8) -> (AbbEgmJointCmd, bool) {
    r: AbbEgmJointCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AbbEgmJointCmd_MAGIC do return r, false
    r.egm_channel_idx = wros_read_i32_le(data, 4)
    r.axis_index = wros_read_i32_le(data, 8)
    r.joint_target_mdeg = wros_read_i32_le(data, 12)
    r.speed_ref_mdeg_s = wros_read_i32_le(data, 16)
    r.cond_min_ms = wros_read_i32_le(data, 20)
    return r, abb_egm_joint_cmd_validate(r)
}

AbbRapidIoCmd_MAGIC :: i32(1464992003)
AbbRapidIoCmd :: struct {
    signal_port_idx: i32,
    digital_out_val: i32,
    analog_mv_out: i32,
    rapid_task_idx: i32,
    symbol_tag_id: i32,
}
abb_rapid_io_cmd_sample :: proc() -> AbbRapidIoCmd {
    return AbbRapidIoCmd{ signal_port_idx = 4, digital_out_val = 1, analog_mv_out = 5000, rapid_task_idx = 0, symbol_tag_id = 101 }
}
abb_rapid_io_cmd_validate :: proc(r: AbbRapidIoCmd) -> bool {
    if r.signal_port_idx < 0 || r.signal_port_idx > 63 do return false
    if r.digital_out_val < 0 || r.digital_out_val > 1 do return false
    if r.analog_mv_out < -10000 || r.analog_mv_out > 10000 do return false
    if r.rapid_task_idx < 0 || r.rapid_task_idx > 7 do return false
    if r.symbol_tag_id < 1 || r.symbol_tag_id > 99999 do return false
    return true
}
abb_rapid_io_cmd_encode :: proc(r: AbbRapidIoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !abb_rapid_io_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AbbRapidIoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.signal_port_idx)
    wros_write_i32_le(out, 8, r.digital_out_val)
    wros_write_i32_le(out, 12, r.analog_mv_out)
    wros_write_i32_le(out, 16, r.rapid_task_idx)
    wros_write_i32_le(out, 20, r.symbol_tag_id)
    return 24, true
}
abb_rapid_io_cmd_decode :: proc(data: []u8) -> (AbbRapidIoCmd, bool) {
    r: AbbRapidIoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AbbRapidIoCmd_MAGIC do return r, false
    r.signal_port_idx = wros_read_i32_le(data, 4)
    r.digital_out_val = wros_read_i32_le(data, 8)
    r.analog_mv_out = wros_read_i32_le(data, 12)
    r.rapid_task_idx = wros_read_i32_le(data, 16)
    r.symbol_tag_id = wros_read_i32_le(data, 20)
    return r, abb_rapid_io_cmd_validate(r)
}

AbbEgmControllerTelemetry_MAGIC :: i32(1464992004)
AbbEgmControllerTelemetry :: struct {
    ctrl_mode_code: i32,
    egm_util_pct: i32,
    axis_pos_mdeg: i32,
    axis_vel_mdeg_s: i32,
    motors_on_bit: i32,
}
abb_egm_controller_telemetry_sample :: proc() -> AbbEgmControllerTelemetry {
    return AbbEgmControllerTelemetry{ ctrl_mode_code = 1, egm_util_pct = 73, axis_pos_mdeg = 44950, axis_vel_mdeg_s = 12000, motors_on_bit = 1 }
}
abb_egm_controller_telemetry_validate :: proc(r: AbbEgmControllerTelemetry) -> bool {
    if r.ctrl_mode_code < 0 || r.ctrl_mode_code > 4 do return false
    if r.egm_util_pct < 0 || r.egm_util_pct > 100 do return false
    if r.axis_pos_mdeg < -180000 || r.axis_pos_mdeg > 180000 do return false
    if r.axis_vel_mdeg_s < -120000 || r.axis_vel_mdeg_s > 120000 do return false
    if r.motors_on_bit < 0 || r.motors_on_bit > 1 do return false
    return true
}
abb_egm_controller_telemetry_encode :: proc(r: AbbEgmControllerTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !abb_egm_controller_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AbbEgmControllerTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.ctrl_mode_code)
    wros_write_i32_le(out, 8, r.egm_util_pct)
    wros_write_i32_le(out, 12, r.axis_pos_mdeg)
    wros_write_i32_le(out, 16, r.axis_vel_mdeg_s)
    wros_write_i32_le(out, 20, r.motors_on_bit)
    return 24, true
}
abb_egm_controller_telemetry_decode :: proc(data: []u8) -> (AbbEgmControllerTelemetry, bool) {
    r: AbbEgmControllerTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != AbbEgmControllerTelemetry_MAGIC do return r, false
    r.ctrl_mode_code = wros_read_i32_le(data, 4)
    r.egm_util_pct = wros_read_i32_le(data, 8)
    r.axis_pos_mdeg = wros_read_i32_le(data, 12)
    r.axis_vel_mdeg_s = wros_read_i32_le(data, 16)
    r.motors_on_bit = wros_read_i32_le(data, 20)
    return r, abb_egm_controller_telemetry_validate(r)
}

AbbRwsStateMachineClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
abb_rws_state_machine_client_init :: proc(client: RobotClient) -> AbbRwsStateMachineClient {
    return AbbRwsStateMachineClient{ client = client, next_seq = 1 }
}
abb_rws_state_machine_client_set_auto_motors_and_rapid :: proc(s: ^AbbRwsStateMachineClient, cmd: AbbRwsStateCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := abb_rws_state_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AbbEgmGuidanceClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
abb_egm_guidance_client_init :: proc(client: RobotClient) -> AbbEgmGuidanceClient {
    return AbbEgmGuidanceClient{ client = client, next_seq = 1 }
}
abb_egm_guidance_client_send_egm_joint_reference :: proc(s: ^AbbEgmGuidanceClient, cmd: AbbEgmJointCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := abb_egm_joint_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AbbRapidIoClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
abb_rapid_io_client_init :: proc(client: RobotClient) -> AbbRapidIoClient {
    return AbbRapidIoClient{ client = client, next_seq = 1 }
}
abb_rapid_io_client_write_signal_and_symbol :: proc(s: ^AbbRapidIoClient, cmd: AbbRapidIoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := abb_rapid_io_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AbbControllerMonitorClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
abb_controller_monitor_client_init :: proc(client: RobotClient) -> AbbControllerMonitorClient {
    return AbbControllerMonitorClient{ client = client, next_seq = 1 }
}
abb_controller_monitor_client_monitor_controller_state :: proc(s: ^AbbControllerMonitorClient, cmd: AbbEgmControllerTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := abb_egm_controller_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,"
    case 1: return ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,"
    case 2: return ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,"
    case 3: return ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,"
    case 4: return ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,"
    }
    return ""
}
NATIVE_METHOD_CHUNK_COUNT :: 5
NATIVE_GROUP_CHUNK_COUNT :: 1
has_native_method :: proc(name: string) -> bool { return chunk_contains(NATIVE_METHOD_CHUNK_COUNT, native_method_chunk, name) }
has_native_group :: proc(name: string) -> bool { return chunk_contains(NATIVE_GROUP_CHUNK_COUNT, native_group_chunk, name) }
MUJOCO_SUBMIT_BYTES :: 288
MUJOCO_RESULT_BYTES :: 40
MUJOCO_STATUS_OUT_OF_RANGE :: u64(13)
MUJOCO_MODEL :: "abb_irb1200_support/urdf/irb1200_5_90.xacro"
MUJOCO_JOINT :: "joint_3"
MUJOCO_ACTUATOR :: ""
MUJOCO_ACTUATION :: "urdf-joint-effort"
MUJOCO_NQ :: 6
MUJOCO_NV :: 6
MUJOCO_NU :: 0
MUJOCO_DIRECT_STEPS :: 128

wros_write_u64_le :: proc(b: []u8, off: int, v: u64) {
    for i := 0; i < 8; i += 1 { b[off + i] = u8((v >> uint(8 * i)) & 0xff) }
}
wros_read_u64_le :: proc(b: []u8, off: int) -> u64 {
    r: u64 = 0
    for i := 0; i < 8; i += 1 { r |= (u64(b[off + i]) << uint(8 * i)) }
    return r
}
mujoco_admit_target_mrad :: proc(angle_mrad: i32) -> bool {
    return angle_mrad >= -1000 && angle_mrad <= 1000
}
mujoco_compute_pd_milli :: proc(target_mrad, qpos_mrad, qvel_mrad_s: i32) -> i32 {
    diff := i64(target_mrad) - i64(qpos_mrad)
    num := i64(2000) * diff - i64(100) * i64(qvel_mrad_s)
    q := num / i64(1000)
    if q > 1000 do return 1000
    if q < -1000 do return -1000
    return i32(q)
}
mujoco_encode_driver_submit :: proc(seq, deadline_ns: u64, angle_mrad: i32, out: []u8) -> (int, bool) {
    if len(out) < 288 || !mujoco_admit_target_mrad(angle_mrad) do return 0, false
    tmpl := [288]u8{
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
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    }
    for i := 0; i < 288; i += 1 { out[i] = tmpl[i] }
    wros_write_u64_le(out, 0, seq)
    wros_write_u64_le(out, 8, deadline_ns)
    wros_write_u64_le(out, 32, seq)
    abits := transmute(u64)(f64(angle_mrad) / 1000.0)
    wros_write_u64_le(out, 256, abits)
    wros_write_u64_le(out, 280, deadline_ns)
    return 288, true
}
MujocoDriverResult :: struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
}
mujoco_decode_driver_result :: proc(frame: []u8) -> (MujocoDriverResult, bool) {
    var_res: MujocoDriverResult
    if len(frame) < 24 do return var_res, false
    var_res.remote_status = wros_read_u64_le(frame, 0)
    var_res.body_len = wros_read_u64_le(frame, 8)
    var_res.echoed_seq = wros_read_u64_le(frame, 16)
    return var_res, true
}
