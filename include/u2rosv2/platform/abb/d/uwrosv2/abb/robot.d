module uwrosv2.abb.robot;
public import uwrosv2.abb.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.abb.v1";
enum uint DEFAULT_VERSION = 1280u;
enum uint DEFAULT_PROFILE_ID = 66756009u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 3;
enum size_t PROFILE_COUNT = 2;
enum size_t OFFICIAL_RECORD_COUNT = 139;
enum size_t OFFICIAL_CONSTANT_COUNT = 127;
enum size_t ROUTE_COUNT = 6;
enum size_t ROUTE_SAMPLE_COUNT = 6;
enum size_t FEEDBACK_ROUTE_COUNT = 2;
enum size_t COMMAND_ROUTE_COUNT = 4;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 286;
enum uint PROFILE_ABB_ROBOT_DRIVER_0_5_0 = 66756009u;
enum uint PROFILE_ABB_ROS2_1_0_0 = 1147717684u;
enum uint WIRE_TYPE_ABB_RAPID_MSGS_POS = 1u;
enum uint WIRE_TYPE_ABB_RAPID_MSGS_ORIENT = 2u;
enum uint WIRE_TYPE_ABB_RAPID_MSGS_POSE = 3u;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED = 1;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR = 2;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED = 3;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING = 4;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED = 1;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON = 2;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF = 3;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED = 1;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED = 2;
enum int CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING = 3;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN = 1;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE = 2;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE = 3;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE = 4;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE = 5;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN = 1;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE = 2;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT = 3;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE = 4;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP = 5;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM = 6;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM = 7;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN = 1;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE = 2;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE = 3;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE = 4;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO = 5;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN = 6;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT = 7;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 = 8;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 = 9;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 = 10;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 = 11;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 = 12;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 = 13;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 = 14;
enum int CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 = 15;
enum int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN = 1;
enum int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY = 2;
enum int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED = 3;
enum int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED = 4;
enum int CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED = 5;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS = "";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS = 1;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED = 2;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY = "Server is busy";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY = 1001;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME = "Filename is empty";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME = 2001;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME = "Signal name is empty";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME = 2002;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME = "RAPID task name is empty";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME = 2003;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME = "RAPID module name is empty";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME = 2004;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME = "RAPID symbol name is empty";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME = 2005;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE = "Robot controller is not in AUTO mode";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE = 3001;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF = "Motors are off";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF = 3002;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON = "Motors are on";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON = 3003;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED = "RAPID has not been stopped";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED = 3004;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING = "RAPID is not running";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING = 3005;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING = "No runtime states received for any StateMachine Add-In instance";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING = 4001;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK = "RAPID task not found among known StateMachine Add-In instances";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK = 4002;
enum string CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED = "StateMachine Add-In instance has not been initialized";
enum int CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED = 4003;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE = 1;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT = 2;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT = 3;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE = 4;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED = 0;
enum int CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED = 1;
enum int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN = 1;
enum int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY = 2;
enum int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED = 3;
enum int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED = 4;
enum int CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED = 5;
enum int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND = 1;
enum int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA = 2;
enum int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION = 3;
enum int CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION = 4;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON = 1;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF = 2;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR = 1;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED = 2;
enum int CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING = 3;
enum int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED = 1;
enum int CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 = 3;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING = 3;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN = 2;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL = 3;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE = 0;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING = 1;
enum int CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED = 2;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,",
        ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,",
        ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/abb/read,"
    ];
    static immutable string[1] cmd = [
        ",/abb/publish,/abb/call,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_abb_version();
    uint uwrosv2_d_plat_abb_profile();
    uint uwrosv2_d_plat_abb_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_abb_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_abb_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_abb_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_abb_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_abb_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[12] wire;
    private size_t[3] positions;
    private size_t wireSize;
    float x;
    float y;
    float z;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.x = 12.5f;
        rec.y = -2.75f;
        rec.z = 0.5f;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_x(data, rec.x, &rec.positions[0])) return false;
        if (!read_y(data, rec.y, &rec.positions[1])) return false;
        if (!read_z(data, rec.z, &rec.positions[2])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 0;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = x; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at1 = wireSize ? positions[1] : 4;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = y; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 8;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = z; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_abb_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_abb_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_abb_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[12] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 250u;
enum int ABB_RWS_OPMODE_INIT = 0;
enum int ABB_RWS_OPMODE_AUTO = 1;
enum int ABB_RWS_OPMODE_MANUAL_REDUCED = 2;
enum int ABB_EGM_STATE_STOPPED = 0;
enum int ABB_EGM_STATE_RUNNING = 2;
enum int ABB_MOTORS_OFF = 0;
enum int ABB_MOTORS_ON = 1;
enum int ABB_RAPID_EXEC_RUNNING = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct AbbRwsStateCmd {
    enum int MAGIC = 1464992001;
    int opModeCode;
    int motorsState;
    int rapidExecFlag;
    int smAddinState;
    int mechUnitIdx;
    @nogc nothrow static AbbRwsStateCmd sample() {
        AbbRwsStateCmd r;
        r.opModeCode = 1;
        r.motorsState = 1;
        r.rapidExecFlag = 1;
        r.smAddinState = 2;
        r.mechUnitIdx = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (opModeCode < 0 || opModeCode > 4) return false;
        if (motorsState < 0 || motorsState > 2) return false;
        if (rapidExecFlag < 0 || rapidExecFlag > 1) return false;
        if (smAddinState < 0 || smAddinState > 8) return false;
        if (mechUnitIdx < 0 || mechUnitIdx > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, opModeCode);
        wrosWriteI32Le(outBuf, 8, motorsState);
        wrosWriteI32Le(outBuf, 12, rapidExecFlag);
        wrosWriteI32Le(outBuf, 16, smAddinState);
        wrosWriteI32Le(outBuf, 20, mechUnitIdx);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AbbRwsStateCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.opModeCode = wrosReadI32Le(data, 4);
        outRec.motorsState = wrosReadI32Le(data, 8);
        outRec.rapidExecFlag = wrosReadI32Le(data, 12);
        outRec.smAddinState = wrosReadI32Le(data, 16);
        outRec.mechUnitIdx = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AbbEgmJointCmd {
    enum int MAGIC = 1464992002;
    int egmChannelIdx;
    int axisIndex;
    int jointTargetMdeg;
    int speedRefMdegS;
    int condMinMs;
    @nogc nothrow static AbbEgmJointCmd sample() {
        AbbEgmJointCmd r;
        r.egmChannelIdx = 0;
        r.axisIndex = 2;
        r.jointTargetMdeg = 45000;
        r.speedRefMdegS = 25000;
        r.condMinMs = 200;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (egmChannelIdx < 0 || egmChannelIdx > 3) return false;
        if (axisIndex < 0 || axisIndex > 5) return false;
        if (jointTargetMdeg < -180000 || jointTargetMdeg > 180000) return false;
        if (speedRefMdegS < -120000 || speedRefMdegS > 120000) return false;
        if (condMinMs < 1 || condMinMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, egmChannelIdx);
        wrosWriteI32Le(outBuf, 8, axisIndex);
        wrosWriteI32Le(outBuf, 12, jointTargetMdeg);
        wrosWriteI32Le(outBuf, 16, speedRefMdegS);
        wrosWriteI32Le(outBuf, 20, condMinMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AbbEgmJointCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.egmChannelIdx = wrosReadI32Le(data, 4);
        outRec.axisIndex = wrosReadI32Le(data, 8);
        outRec.jointTargetMdeg = wrosReadI32Le(data, 12);
        outRec.speedRefMdegS = wrosReadI32Le(data, 16);
        outRec.condMinMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AbbRapidIoCmd {
    enum int MAGIC = 1464992003;
    int signalPortIdx;
    int digitalOutVal;
    int analogMvOut;
    int rapidTaskIdx;
    int symbolTagId;
    @nogc nothrow static AbbRapidIoCmd sample() {
        AbbRapidIoCmd r;
        r.signalPortIdx = 4;
        r.digitalOutVal = 1;
        r.analogMvOut = 5000;
        r.rapidTaskIdx = 0;
        r.symbolTagId = 101;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (signalPortIdx < 0 || signalPortIdx > 63) return false;
        if (digitalOutVal < 0 || digitalOutVal > 1) return false;
        if (analogMvOut < -10000 || analogMvOut > 10000) return false;
        if (rapidTaskIdx < 0 || rapidTaskIdx > 7) return false;
        if (symbolTagId < 1 || symbolTagId > 99999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, signalPortIdx);
        wrosWriteI32Le(outBuf, 8, digitalOutVal);
        wrosWriteI32Le(outBuf, 12, analogMvOut);
        wrosWriteI32Le(outBuf, 16, rapidTaskIdx);
        wrosWriteI32Le(outBuf, 20, symbolTagId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AbbRapidIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.signalPortIdx = wrosReadI32Le(data, 4);
        outRec.digitalOutVal = wrosReadI32Le(data, 8);
        outRec.analogMvOut = wrosReadI32Le(data, 12);
        outRec.rapidTaskIdx = wrosReadI32Le(data, 16);
        outRec.symbolTagId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AbbEgmControllerTelemetry {
    enum int MAGIC = 1464992004;
    int ctrlModeCode;
    int egmUtilPct;
    int axisPosMdeg;
    int axisVelMdegS;
    int motorsOnBit;
    @nogc nothrow static AbbEgmControllerTelemetry sample() {
        AbbEgmControllerTelemetry r;
        r.ctrlModeCode = 1;
        r.egmUtilPct = 73;
        r.axisPosMdeg = 44950;
        r.axisVelMdegS = 12000;
        r.motorsOnBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (ctrlModeCode < 0 || ctrlModeCode > 4) return false;
        if (egmUtilPct < 0 || egmUtilPct > 100) return false;
        if (axisPosMdeg < -180000 || axisPosMdeg > 180000) return false;
        if (axisVelMdegS < -120000 || axisVelMdegS > 120000) return false;
        if (motorsOnBit < 0 || motorsOnBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, ctrlModeCode);
        wrosWriteI32Le(outBuf, 8, egmUtilPct);
        wrosWriteI32Le(outBuf, 12, axisPosMdeg);
        wrosWriteI32Le(outBuf, 16, axisVelMdegS);
        wrosWriteI32Le(outBuf, 20, motorsOnBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AbbEgmControllerTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.ctrlModeCode = wrosReadI32Le(data, 4);
        outRec.egmUtilPct = wrosReadI32Le(data, 8);
        outRec.axisPosMdeg = wrosReadI32Le(data, 12);
        outRec.axisVelMdegS = wrosReadI32Le(data, 16);
        outRec.motorsOnBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AbbRwsStateMachineClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setAutoMotorsAndRapid(ref const AbbRwsStateCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AbbEgmGuidanceClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendEgmJointReference(ref const AbbEgmJointCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AbbRapidIoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint writeSignalAndSymbol(ref const AbbRapidIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AbbControllerMonitorClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint monitorControllerState(ref const AbbEgmControllerTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "abb_irb1200_support/urdf/irb1200_5_90.xacro";
enum string MUJOCO_JOINT = "joint_3";
enum string MUJOCO_ACTUATOR = "";
enum string MUJOCO_ACTUATION = "urdf-joint-effort";
enum size_t MUJOCO_NQ = 6;
enum size_t MUJOCO_NV = 6;
enum size_t MUJOCO_NU = 0;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[5] chunks = [
        ",Channel::getMechanicalUnitGroupName,Channel::read,Channel::write,Controller::calculate,Controller::update,ControllerMotion::initialize,ControllerMotion::readInputs,ControllerMotion::readOutputs,ControllerMotion::waitForMessage,ControllerMotion::writeInputs,ControllerMotion::writeOutputs,EGM::getCurrentAction,EGM::getSettings,EGM::setSettings,EGM::signalEGMStartJoint,EGM::signalEGMStartPose,EGM::signalEGMStartStream,EGM::signalEGMStop,EGM::signalEGMStopStream,EGMBaseInterface::getConfiguration,EGMBaseInterface::getStatus,EGMBaseInterface::isConnected,EGMBaseInterface::isInitialized,EGMBaseInterface::setConfiguration,EGMControllerInterface::read,EGMControllerInterface::waitForMessage,EGMControllerInterface::write,EGMInterpolator::evaluate,EGMInterpolator::getDuration,EGMInterpolator::update,EGMLogger::add,EGMLogger::calculateTimeLogged,EGMLogger::flush,EGMManager::read,EGMManager::waitForMessage,EGMManager::write,EGMStateController::init,EGMStateController::starting,EGMStateController::stopping,EGMStateController::update,EGMTrajectoryInterface::addTrajectory,EGMTrajectoryInterface::finishStaticGoal,EGMTrajectoryInterface::getConfiguration,EGMTrajectoryInterface::resumeTrajectory,EGMTrajectoryInterface::retrieveExecutionProgress,EGMTrajectoryInterface::setConfiguration,EGMTrajectoryInterface::setStaticGoal,EGMTrajectoryInterface::startStaticGoal,EGMTrajectoryInterface::stopTrajectory,EGMTrajectoryInterface::updateDurationFactor,InputContainer::current,InputContainer::estimatedSampleTime,InputContainer::extractParsedInformation,InputContainer::initial,InputContainer::isFirstMessage,InputContainer::parseFromArray,InputContainer::previous,InputContainer::statesOk,InputContainer::updatePrevious,Main::getCurrentState,Main::isStateIdle,Main::isStationary,",
        ",MotionStep::conditionMet,MotionStep::evaluateInterpolator,MotionStep::interpolationDurationReached,MotionStep::prepareNormalGoal,MotionStep::prepareRampDownGoal,MotionStep::prepareStaticGoal,MotionStep::resetMotionStep,MotionStep::updateConfigurations,MotionStep::updateInterpolator,OutputContainer::clearReply,OutputContainer::constructReply,OutputContainer::generateDemoOutputs,OutputContainer::prepareOutputs,OutputContainer::previous,OutputContainer::reply,OutputContainer::sequenceNumber,OutputContainer::updatePrevious,POCOClient::findSubstringContent,POCOClient::httpDelete,POCOClient::httpGet,POCOClient::httpPost,POCOClient::httpPut,POCOClient::setHTTPTimeout,POCOClient::webSocketConnect,POCOClient::webSocketExist,POCOClient::webSocketReceiveFrame,POCOClient::webSocketShutdown,RAPID::runCallByVar,RAPID::runModuleLoad,RAPID::runModuleUnload,RAPID::runMoveAbsJ,RAPID::runMoveJ,RAPID::runMoveToCalibrationPosition,RAPID::setMoveSpeed,RAPID::setRoutineName,RAPID::signalRunRAPIDRoutine,RWSInterface::collectRuntimeInfo,RWSInterface::collectStaticInfo,RWSInterface::deleteFile,RWSInterface::endSubscription,RWSInterface::forceCloseSubscription,RWSInterface::getCFGArms,RWSInterface::getCFGJoints,RWSInterface::getCFGMechanicalUnitGroups,RWSInterface::getCFGMechanicalUnits,RWSInterface::getCFGPresentOptions,RWSInterface::getCFGRobots,RWSInterface::getCFGSingles,RWSInterface::getCFGTransmission,RWSInterface::getFile,RWSInterface::getIOSignal,RWSInterface::getLogText,RWSInterface::getLogTextLatestEvent,RWSInterface::getMechanicalUnitDynamicInfo,RWSInterface::getMechanicalUnitJointTarget,RWSInterface::getMechanicalUnitRobTarget,RWSInterface::getMechanicalUnitStaticInfo,RWSInterface::getPresentRobotWareOptions,RWSInterface::getRAPIDModulesInfo,RWSInterface::getRAPIDSymbolData,",
        ",RWSInterface::getRAPIDTasks,RWSInterface::getSpeedRatio,RWSInterface::getSystemInfo,RWSInterface::isAutoMode,RWSInterface::isMotorsOn,RWSInterface::isRAPIDRunning,RWSInterface::registerLocalUser,RWSInterface::registerRemoteUser,RWSInterface::resetRAPIDProgramPointer,RWSInterface::setHTTPTimeout,RWSInterface::setIOSignal,RWSInterface::setMotorsOff,RWSInterface::setMotorsOn,RWSInterface::setRAPIDSymbolData,RWSInterface::setSpeedRatio,RWSInterface::startRAPIDExecution,RWSInterface::startSubscription,RWSInterface::stopRAPIDExecution,RWSInterface::uploadFile,RWSInterface::waitForSubscriptionEvent,RWSManager::collectAndParseSystemData,RWSManager::collectAndUpdateRuntimeData,RWSManager::debugText,RWSManager::isInterfaceReady,RWSManager::runPriorityService,RWSManager::runService,RWSStateMachineInterface::services,SG::dualBlow1Off,SG::dualBlow1On,SG::dualBlow2Off,SG::dualBlow2On,SG::dualCalibrate,SG::dualGetSettings,SG::dualGripIn,SG::dualGripOut,SG::dualInitialize,SG::dualMoveTo,SG::dualSetSettings,SG::dualVacuum1Off,SG::dualVacuum1On,SG::dualVacuum2Off,SG::dualVacuum2On,SG::leftBlow1Off,SG::leftBlow1On,SG::leftBlow2Off,SG::leftBlow2On,SG::leftCalibrate,SG::leftGetSettings,SG::leftGripIn,SG::leftGripOut,SG::leftInitialize,SG::leftMoveTo,SG::leftSetSettings,SG::leftVacuum1Off,SG::leftVacuum1On,SG::leftVacuum2Off,SG::leftVacuum2On,SG::rightBlow1Off,SG::rightBlow1On,SG::rightBlow2Off,SG::rightBlow2On,SG::rightCalibrate,SG::rightGetSettings,SG::rightGripIn,SG::rightGripOut,SG::rightInitialize,SG::rightMoveTo,SG::rightSetSettings,SG::rightVacuum1Off,SG::rightVacuum1On,SG::rightVacuum2Off,SG::rightVacuum2On,SG::signalRunSGRoutine,Services::egm,Services::main,Services::rapid,Services::sg,Services::utility,Services::watchdog,Slerp::evaluate,Slerp::update,SoftRamp::evaluate,",
        ",SoftRamp::update,SplineConditions::setConditions,SplinePolynomial::evaluate,SplinePolynomial::update,StateManager::activateStateManager,StateManager::getState,StateManager::getSubState,StateManager::mapState,StateManager::mapSubState,StateManager::resetStateManager,StateManager::setPendingState,StateManager::updateState,StateManager::verifyState,SubscriptionResources::add,SubscriptionResources::addIOSignal,SubscriptionResources::addRAPIDPersistantVariable,SubscriptionResources::getResources,SystemDataParser::description,Trajectory::addTrajectoryPointBack,Trajectory::addTrajectoryPointFront,Trajectory::copyTo,Trajectory::retriveNextTrajectoryPoint,Trajectory::size,TrajectoryMotion::addTrajectory,TrajectoryMotion::finishStaticGoal,TrajectoryMotion::generateOutputs,TrajectoryMotion::resumeTrajectory,TrajectoryMotion::retrieveExecutionProgress,TrajectoryMotion::setStaticGoal,TrajectoryMotion::startStaticGoal,TrajectoryMotion::stopTrajectory,TrajectoryMotion::updateConfigurations,TrajectoryMotion::updateDurationFactor,TriBool::isFalse,TriBool::isTrue,TriBool::isUnknown,TriBool::toString,UDPServer::isInitialized,Utility::getBaseFrame,Utility::getCalibrationTarget,Watchdog::isActive,Watchdog::isCheckingExternalStatus,Watchdog::setExternalStatusSignal,Watchdog::signalStopRequest,RWSClient::deleteFile,RWSClient::endSubscription,RWSClient::forceCloseSubscription,RWSClient::getConfigurationInstances,RWSClient::getContollerService,RWSClient::getFile,RWSClient::getIOSignal,RWSClient::getIOSignals,RWSClient::getLogText,RWSClient::getLogTextLatestEvent,RWSClient::getMechanicalUnitDynamicInfo,RWSClient::getMechanicalUnitJointTarget,RWSClient::getMechanicalUnitRobTarget,RWSClient::getMechanicalUnitStaticInfo,RWSClient::getPanelControllerState,RWSClient::getPanelOperationMode,",
        ",RWSClient::getRAPIDExecution,RWSClient::getRAPIDModulesInfo,RWSClient::getRAPIDSymbolData,RWSClient::getRAPIDSymbolProperties,RWSClient::getRAPIDTasks,RWSClient::getRobotWareSystem,RWSClient::getSpeedRatio,RWSClient::logout,RWSClient::parseMessage,RWSClient::registerLocalUser,RWSClient::registerRemoteUser,RWSClient::resetRAPIDProgramPointer,RWSClient::setIOSignal,RWSClient::setMotorsOff,RWSClient::setMotorsOn,RWSClient::setRAPIDSymbolData,RWSClient::setSpeedRatio,RWSClient::startRAPIDExecution,RWSClient::startSubscription,RWSClient::stopRAPIDExecution,RWSClient::uploadFile,RWSClient::waitForSubscriptionEvent,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
