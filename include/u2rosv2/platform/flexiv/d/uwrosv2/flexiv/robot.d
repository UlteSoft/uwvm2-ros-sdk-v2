module uwrosv2.flexiv.robot;
public import uwrosv2.flexiv.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1";
enum uint DEFAULT_VERSION = 131328u;
enum uint DEFAULT_PROFILE_ID = 4005340290u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 80;
enum size_t PROFILE_COUNT = 38;
enum size_t OFFICIAL_RECORD_COUNT = 80;
enum size_t OFFICIAL_CONSTANT_COUNT = 34;
enum size_t ROUTE_COUNT = 4915;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 977;
enum size_t COMMAND_ROUTE_COUNT = 3938;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 55;
enum uint PROFILE_FOXY_HEAD_0_9_0 = 1266375369u;
enum uint PROFILE_FOXY_0_6_0 = 1190304571u;
enum uint PROFILE_FOXY_0_6_1 = 1173526952u;
enum uint PROFILE_FOXY_0_7_0 = 1612016852u;
enum uint PROFILE_FOXY_0_8_0 = 3464912213u;
enum uint PROFILE_FOXY_0_9_0 = 3886624494u;
enum uint PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017u;
enum uint PROFILE_HUMBLE_0_10_0 = 2516920271u;
enum uint PROFILE_HUMBLE_0_8_0 = 1324895238u;
enum uint PROFILE_HUMBLE_0_9_1 = 3570721210u;
enum uint PROFILE_HUMBLE_1_4_0 = 1633839325u;
enum uint PROFILE_HUMBLE_1_5_0 = 1508325206u;
enum uint PROFILE_HUMBLE_1_5_1 = 1525102825u;
enum uint PROFILE_HUMBLE_1_6_0 = 3066256519u;
enum uint PROFILE_HUMBLE_1_7_0 = 2956307872u;
enum uint PROFILE_HUMBLE_1_8_0 = 353748297u;
enum uint PROFILE_HUMBLE_1_9_0 = 775460578u;
enum uint PROFILE_HUMBLE_1_9_1 = 792238197u;
enum uint PROFILE_HUMBLE_1_9_3 = 758682959u;
enum uint PROFILE_HUMBLE_1_9_4 = 708350102u;
enum uint PROFILE_HUMBLE_2_0_0 = 3154917560u;
enum uint PROFILE_HUMBLE_2_1_0 = 585670047u;
enum uint PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080u;
enum uint PROFILE_JAZZY_1_8_0 = 3577699592u;
enum uint PROFILE_JAZZY_1_9_0 = 998109487u;
enum uint PROFILE_JAZZY_1_9_1 = 981331868u;
enum uint PROFILE_JAZZY_1_9_3 = 1014887106u;
enum uint PROFILE_JAZZY_1_9_4 = 930999011u;
enum uint PROFILE_JAZZY_2_0_0 = 1436092777u;
enum uint PROFILE_JAZZY_2_1_0 = 4005340290u;
enum uint PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290u;
enum uint PROFILE_LYRICAL_1_9_4 = 373838385u;
enum uint PROFILE_MAIN_HEAD_0_10_0 = 284276998u;
enum uint PROFILE_NOETIC_0_10_0 = 3574946932u;
enum uint PROFILE_NOETIC_0_6_1 = 1762553342u;
enum uint PROFILE_NOETIC_0_7_0 = 53611178u;
enum uint PROFILE_NOETIC_0_8_0 = 2634148287u;
enum uint PROFILE_NOETIC_0_9_0 = 3055860568u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105u;
enum uint WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
enum uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893u;
enum uint WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517u;
enum uint WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1;
enum int CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1;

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
    static immutable string[2] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
        ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,"
    ];
    static immutable string[1] cmd = [
        ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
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
    uint uwrosv2_d_plat_flexiv_version();
    uint uwrosv2_d_plat_flexiv_profile();
    uint uwrosv2_d_plat_flexiv_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_flexiv_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_flexiv_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_flexiv_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_flexiv_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_flexiv_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[9] wire;
    private size_t[2] positions;
    private size_t wireSize;
    ubyte pin;
    bool state;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.pin = 6;
        rec.state = true;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_pin(data, rec.pin, &rec.positions[0])) return false;
        if (!read_state(data, rec.state, &rec.positions[1])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        outBuf[at0] = cast(ubyte)pin;
        size_t at1 = wireSize ? positions[1] : 5;
        outBuf[at1] = state ? cast(ubyte)1 : cast(ubyte)0;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_flexiv_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_flexiv_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_flexiv_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[9] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 7;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int FLEXIV_MODE_IDLE = 0;
enum int FLEXIV_MODE_RT_JOINT_POSITION = 1;
enum int FLEXIV_MODE_RT_JOINT_TORQUE = 2;
enum int FLEXIV_MODE_NRT_CARTESIAN = 4;
enum int FLEXIV_MODE_NRT_PLAN_EXEC = 5;
enum int FLEXIV_GRIPPER_MOVE = 1;
enum int FLEXIV_GRIPPER_GRASP = 2;
enum int FLEXIV_FAULT_NONE = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct FlexivOperationalModeCmd {
    enum int MAGIC = 1464994817;
    int rdkModeCode;
    int enableDriveBit;
    int clearFaultBit;
    int planIndexId;
    int watchdogMs;
    @nogc nothrow static FlexivOperationalModeCmd sample() {
        FlexivOperationalModeCmd r;
        r.rdkModeCode = 2;
        r.enableDriveBit = 1;
        r.clearFaultBit = 1;
        r.planIndexId = 0;
        r.watchdogMs = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (rdkModeCode < 0 || rdkModeCode > 7) return false;
        if (enableDriveBit < 0 || enableDriveBit > 1) return false;
        if (clearFaultBit < 0 || clearFaultBit > 1) return false;
        if (planIndexId < 0 || planIndexId > 255) return false;
        if (watchdogMs < 1 || watchdogMs > 2000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, rdkModeCode);
        wrosWriteI32Le(outBuf, 8, enableDriveBit);
        wrosWriteI32Le(outBuf, 12, clearFaultBit);
        wrosWriteI32Le(outBuf, 16, planIndexId);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FlexivOperationalModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.rdkModeCode = wrosReadI32Le(data, 4);
        outRec.enableDriveBit = wrosReadI32Le(data, 8);
        outRec.clearFaultBit = wrosReadI32Le(data, 12);
        outRec.planIndexId = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FlexivRtJointTorqueCmd {
    enum int MAGIC = 1464994818;
    int controlModeCode;
    int axisIndex;
    int posQMrad;
    int torqueMnm;
    int maxVelMradS;
    @nogc nothrow static FlexivRtJointTorqueCmd sample() {
        FlexivRtJointTorqueCmd r;
        r.controlModeCode = 2;
        r.axisIndex = 3;
        r.posQMrad = 400;
        r.torqueMnm = 6500;
        r.maxVelMradS = 1500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (controlModeCode < 1 || controlModeCode > 3) return false;
        if (axisIndex < 0 || axisIndex > 6) return false;
        if (posQMrad < -3142 || posQMrad > 3142) return false;
        if (torqueMnm < -120000 || torqueMnm > 120000) return false;
        if (maxVelMradS < 50 || maxVelMradS > 4000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, controlModeCode);
        wrosWriteI32Le(outBuf, 8, axisIndex);
        wrosWriteI32Le(outBuf, 12, posQMrad);
        wrosWriteI32Le(outBuf, 16, torqueMnm);
        wrosWriteI32Le(outBuf, 20, maxVelMradS);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FlexivRtJointTorqueCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.controlModeCode = wrosReadI32Le(data, 4);
        outRec.axisIndex = wrosReadI32Le(data, 8);
        outRec.posQMrad = wrosReadI32Le(data, 12);
        outRec.torqueMnm = wrosReadI32Le(data, 16);
        outRec.maxVelMradS = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FlexivCartesianImpedanceCmd {
    enum int MAGIC = 1464994819;
    int gripperOpCode;
    int widthUm;
    int forceLimitMn;
    int transStiffNM;
    int doPortMask;
    @nogc nothrow static FlexivCartesianImpedanceCmd sample() {
        FlexivCartesianImpedanceCmd r;
        r.gripperOpCode = 2;
        r.widthUm = 42000;
        r.forceLimitMn = 25000;
        r.transStiffNM = 2500;
        r.doPortMask = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gripperOpCode < 0 || gripperOpCode > 3) return false;
        if (widthUm < 0 || widthUm > 100000) return false;
        if (forceLimitMn < 1000 || forceLimitMn > 60000) return false;
        if (transStiffNM < 100 || transStiffNM > 10000) return false;
        if (doPortMask < 0 || doPortMask > 65535) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gripperOpCode);
        wrosWriteI32Le(outBuf, 8, widthUm);
        wrosWriteI32Le(outBuf, 12, forceLimitMn);
        wrosWriteI32Le(outBuf, 16, transStiffNM);
        wrosWriteI32Le(outBuf, 20, doPortMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FlexivCartesianImpedanceCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gripperOpCode = wrosReadI32Le(data, 4);
        outRec.widthUm = wrosReadI32Le(data, 8);
        outRec.forceLimitMn = wrosReadI32Le(data, 12);
        outRec.transStiffNM = wrosReadI32Le(data, 16);
        outRec.doPortMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FlexivRobotStatesTelemetry {
    enum int MAGIC = 1464994820;
    int rdkModeCode;
    int faultStateBit;
    int jointQMrad;
    int extForceMn;
    int digitalInMask;
    @nogc nothrow static FlexivRobotStatesTelemetry sample() {
        FlexivRobotStatesTelemetry r;
        r.rdkModeCode = 2;
        r.faultStateBit = 0;
        r.jointQMrad = 398;
        r.extForceMn = 1250;
        r.digitalInMask = 5;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (rdkModeCode < 0 || rdkModeCode > 7) return false;
        if (faultStateBit < 0 || faultStateBit > 1) return false;
        if (jointQMrad < -3142 || jointQMrad > 3142) return false;
        if (extForceMn < -200000 || extForceMn > 200000) return false;
        if (digitalInMask < 0 || digitalInMask > 65535) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, rdkModeCode);
        wrosWriteI32Le(outBuf, 8, faultStateBit);
        wrosWriteI32Le(outBuf, 12, jointQMrad);
        wrosWriteI32Le(outBuf, 16, extForceMn);
        wrosWriteI32Le(outBuf, 20, digitalInMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FlexivRobotStatesTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.rdkModeCode = wrosReadI32Le(data, 4);
        outRec.faultStateBit = wrosReadI32Le(data, 8);
        outRec.jointQMrad = wrosReadI32Le(data, 12);
        outRec.extForceMn = wrosReadI32Le(data, 16);
        outRec.digitalInMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FlexivModeLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint enableAndSetRdkMode(ref const FlexivOperationalModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FlexivRtTorqueMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint streamJointTorqueCommand(ref const FlexivRtJointTorqueCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FlexivCartesianGripperClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setCartesianStiffnessAndGripper(ref const FlexivCartesianImpedanceCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FlexivRobotStatesClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeRobotStatesAndDigitalIo(ref const FlexivRobotStatesTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "joint1";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 7;
enum size_t MUJOCO_NV = 7;
enum size_t MUJOCO_NU = 7;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",flexiv_rdk,"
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
