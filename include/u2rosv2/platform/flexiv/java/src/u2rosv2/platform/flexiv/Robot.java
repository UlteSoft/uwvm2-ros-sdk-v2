package u2rosv2.platform.flexiv;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for flexiv. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1";
    public static final int DEFAULT_VERSION = (int)(131328L);
    public static final int DEFAULT_PROFILE_ID = (int)(4005340290L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 38;
    public static final int WIRE_TYPE_COUNT = 80;
    public static final int OFFICIAL_RECORD_COUNT = 80;
    public static final int OFFICIAL_CONSTANT_COUNT = 34;
    public static final int ROUTE_COUNT = 4915;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 977;
    public static final int COMMAND_ROUTE_COUNT = 3938;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 55;
    public static final int PROFILE_FOXY_HEAD_0_9_0 = (int)(1266375369L);
    public static final int PROFILE_FOXY_0_6_0 = (int)(1190304571L);
    public static final int PROFILE_FOXY_0_6_1 = (int)(1173526952L);
    public static final int PROFILE_FOXY_0_7_0 = (int)(1612016852L);
    public static final int PROFILE_FOXY_0_8_0 = (int)(3464912213L);
    public static final int PROFILE_FOXY_0_9_0 = (int)(3886624494L);
    public static final int PROFILE_HUMBLE_V1_HEAD_1_9_4 = (int)(1920793017L);
    public static final int PROFILE_HUMBLE_0_10_0 = (int)(2516920271L);
    public static final int PROFILE_HUMBLE_0_8_0 = (int)(1324895238L);
    public static final int PROFILE_HUMBLE_0_9_1 = (int)(3570721210L);
    public static final int PROFILE_HUMBLE_1_4_0 = (int)(1633839325L);
    public static final int PROFILE_HUMBLE_1_5_0 = (int)(1508325206L);
    public static final int PROFILE_HUMBLE_1_5_1 = (int)(1525102825L);
    public static final int PROFILE_HUMBLE_1_6_0 = (int)(3066256519L);
    public static final int PROFILE_HUMBLE_1_7_0 = (int)(2956307872L);
    public static final int PROFILE_HUMBLE_1_8_0 = (int)(353748297L);
    public static final int PROFILE_HUMBLE_1_9_0 = (int)(775460578L);
    public static final int PROFILE_HUMBLE_1_9_1 = (int)(792238197L);
    public static final int PROFILE_HUMBLE_1_9_3 = (int)(758682959L);
    public static final int PROFILE_HUMBLE_1_9_4 = (int)(708350102L);
    public static final int PROFILE_HUMBLE_2_0_0 = (int)(3154917560L);
    public static final int PROFILE_HUMBLE_2_1_0 = (int)(585670047L);
    public static final int PROFILE_JAZZY_V1_HEAD_1_9_4 = (int)(2661580080L);
    public static final int PROFILE_JAZZY_1_8_0 = (int)(3577699592L);
    public static final int PROFILE_JAZZY_1_9_0 = (int)(998109487L);
    public static final int PROFILE_JAZZY_1_9_1 = (int)(981331868L);
    public static final int PROFILE_JAZZY_1_9_3 = (int)(1014887106L);
    public static final int PROFILE_JAZZY_1_9_4 = (int)(930999011L);
    public static final int PROFILE_JAZZY_2_0_0 = (int)(1436092777L);
    public static final int PROFILE_JAZZY_2_1_0 = (int)(4005340290L);
    public static final int PROFILE_LYRICAL_V1_HEAD_1_9_4 = (int)(84290L);
    public static final int PROFILE_LYRICAL_1_9_4 = (int)(373838385L);
    public static final int PROFILE_MAIN_HEAD_0_10_0 = (int)(284276998L);
    public static final int PROFILE_NOETIC_0_10_0 = (int)(3574946932L);
    public static final int PROFILE_NOETIC_0_6_1 = (int)(1762553342L);
    public static final int PROFILE_NOETIC_0_7_0 = (int)(53611178L);
    public static final int PROFILE_NOETIC_0_8_0 = (int)(2634148287L);
    public static final int PROFILE_NOETIC_0_9_0 = (int)(3055860568L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = (int)(197772519L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = (int)(233314272L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = (int)(278190254L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = (int)(386927652L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = (int)(400168000L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = (int)(406361709L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = (int)(444847766L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = (int)(504552599L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = (int)(584285883L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = (int)(619031929L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = (int)(946705105L);
    public static final int WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = (int)(953873090L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = (int)(962767339L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = (int)(1358283133L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = (int)(1457557399L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = (int)(1733319775L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = (int)(1788634425L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = (int)(1797818901L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = (int)(1860562381L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = (int)(1896446479L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = (int)(2159287147L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = (int)(2162092298L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = (int)(2164356777L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = (int)(2190926896L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = (int)(2294980202L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = (int)(2338475580L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = (int)(2443909577L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = (int)(2454548332L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = (int)(2478991880L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = (int)(2481692989L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = (int)(2612483939L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = (int)(2710083051L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = (int)(2792403301L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = (int)(2793640100L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = (int)(2814043129L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = (int)(2848275800L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = (int)(2868157576L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_BOOL = (int)(2889004680L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = (int)(2896592893L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = (int)(2917857312L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = (int)(3018271517L);
    public static final int WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = (int)(3423280686L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = (int)(3481344324L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = (int)(3495628699L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = (int)(3505427558L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = (int)(3644633318L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = (int)(3998284360L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = (int)(4103074159L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = (int)(4120596831L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = (int)(4123542794L);
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1;
    public static final int CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,";
            case 1: return ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 2; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_flexiv_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_flexiv_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_flexiv_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_flexiv_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_flexiv_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_flexiv_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_flexiv_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_flexiv_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x01};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int pin;
        public boolean state;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.pin = 6;
            rec.state = true;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 1, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[2];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.pin = (int)(bits[0] & 0xffL);
            rec.state = (bits[1] != 0L);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            out[at0] = (byte)(this.pin & 0xff);
            int at1 = wire == null ? 5 : positions[1];
            out[at1] = (byte)(this.state ? 1 : 0);
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 7;
    public static final int DOMAIN_CONTROL_HZ = 1000;
    public static final int FLEXIV_MODE_IDLE = 0;
    public static final int FLEXIV_MODE_RT_JOINT_POSITION = 1;
    public static final int FLEXIV_MODE_RT_JOINT_TORQUE = 2;
    public static final int FLEXIV_MODE_NRT_CARTESIAN = 4;
    public static final int FLEXIV_MODE_NRT_PLAN_EXEC = 5;
    public static final int FLEXIV_GRIPPER_MOVE = 1;
    public static final int FLEXIV_GRIPPER_GRASP = 2;
    public static final int FLEXIV_FAULT_NONE = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class FlexivOperationalModeCmd {
        public static final int MAGIC = 1464994817;
        public int rdkModeCode;
        public int enableDriveBit;
        public int clearFaultBit;
        public int planIndexId;
        public int watchdogMs;
        public FlexivOperationalModeCmd() {
            this.rdkModeCode = 2;
            this.enableDriveBit = 1;
            this.clearFaultBit = 1;
            this.planIndexId = 0;
            this.watchdogMs = 100;
        }
        public static FlexivOperationalModeCmd sample() { return new FlexivOperationalModeCmd(); }
        public boolean validate() {
            if (this.rdkModeCode < 0 || this.rdkModeCode > 7) return false;
            if (this.enableDriveBit < 0 || this.enableDriveBit > 1) return false;
            if (this.clearFaultBit < 0 || this.clearFaultBit > 1) return false;
            if (this.planIndexId < 0 || this.planIndexId > 255) return false;
            if (this.watchdogMs < 1 || this.watchdogMs > 2000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.rdkModeCode);
            writeI32Le(out, 8, this.enableDriveBit);
            writeI32Le(out, 12, this.clearFaultBit);
            writeI32Le(out, 16, this.planIndexId);
            writeI32Le(out, 20, this.watchdogMs);
            return 24;
        }
        public static FlexivOperationalModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FlexivOperationalModeCmd r = new FlexivOperationalModeCmd();
            r.rdkModeCode = readI32Le(data, 4);
            r.enableDriveBit = readI32Le(data, 8);
            r.clearFaultBit = readI32Le(data, 12);
            r.planIndexId = readI32Le(data, 16);
            r.watchdogMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FlexivRtJointTorqueCmd {
        public static final int MAGIC = 1464994818;
        public int controlModeCode;
        public int axisIndex;
        public int posQMrad;
        public int torqueMnm;
        public int maxVelMradS;
        public FlexivRtJointTorqueCmd() {
            this.controlModeCode = 2;
            this.axisIndex = 3;
            this.posQMrad = 400;
            this.torqueMnm = 6500;
            this.maxVelMradS = 1500;
        }
        public static FlexivRtJointTorqueCmd sample() { return new FlexivRtJointTorqueCmd(); }
        public boolean validate() {
            if (this.controlModeCode < 1 || this.controlModeCode > 3) return false;
            if (this.axisIndex < 0 || this.axisIndex > 6) return false;
            if (this.posQMrad < -3142 || this.posQMrad > 3142) return false;
            if (this.torqueMnm < -120000 || this.torqueMnm > 120000) return false;
            if (this.maxVelMradS < 50 || this.maxVelMradS > 4000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.controlModeCode);
            writeI32Le(out, 8, this.axisIndex);
            writeI32Le(out, 12, this.posQMrad);
            writeI32Le(out, 16, this.torqueMnm);
            writeI32Le(out, 20, this.maxVelMradS);
            return 24;
        }
        public static FlexivRtJointTorqueCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FlexivRtJointTorqueCmd r = new FlexivRtJointTorqueCmd();
            r.controlModeCode = readI32Le(data, 4);
            r.axisIndex = readI32Le(data, 8);
            r.posQMrad = readI32Le(data, 12);
            r.torqueMnm = readI32Le(data, 16);
            r.maxVelMradS = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FlexivCartesianImpedanceCmd {
        public static final int MAGIC = 1464994819;
        public int gripperOpCode;
        public int widthUm;
        public int forceLimitMn;
        public int transStiffNM;
        public int doPortMask;
        public FlexivCartesianImpedanceCmd() {
            this.gripperOpCode = 2;
            this.widthUm = 42000;
            this.forceLimitMn = 25000;
            this.transStiffNM = 2500;
            this.doPortMask = 1;
        }
        public static FlexivCartesianImpedanceCmd sample() { return new FlexivCartesianImpedanceCmd(); }
        public boolean validate() {
            if (this.gripperOpCode < 0 || this.gripperOpCode > 3) return false;
            if (this.widthUm < 0 || this.widthUm > 100000) return false;
            if (this.forceLimitMn < 1000 || this.forceLimitMn > 60000) return false;
            if (this.transStiffNM < 100 || this.transStiffNM > 10000) return false;
            if (this.doPortMask < 0 || this.doPortMask > 65535) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperOpCode);
            writeI32Le(out, 8, this.widthUm);
            writeI32Le(out, 12, this.forceLimitMn);
            writeI32Le(out, 16, this.transStiffNM);
            writeI32Le(out, 20, this.doPortMask);
            return 24;
        }
        public static FlexivCartesianImpedanceCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FlexivCartesianImpedanceCmd r = new FlexivCartesianImpedanceCmd();
            r.gripperOpCode = readI32Le(data, 4);
            r.widthUm = readI32Le(data, 8);
            r.forceLimitMn = readI32Le(data, 12);
            r.transStiffNM = readI32Le(data, 16);
            r.doPortMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FlexivRobotStatesTelemetry {
        public static final int MAGIC = 1464994820;
        public int rdkModeCode;
        public int faultStateBit;
        public int jointQMrad;
        public int extForceMn;
        public int digitalInMask;
        public FlexivRobotStatesTelemetry() {
            this.rdkModeCode = 2;
            this.faultStateBit = 0;
            this.jointQMrad = 398;
            this.extForceMn = 1250;
            this.digitalInMask = 5;
        }
        public static FlexivRobotStatesTelemetry sample() { return new FlexivRobotStatesTelemetry(); }
        public boolean validate() {
            if (this.rdkModeCode < 0 || this.rdkModeCode > 7) return false;
            if (this.faultStateBit < 0 || this.faultStateBit > 1) return false;
            if (this.jointQMrad < -3142 || this.jointQMrad > 3142) return false;
            if (this.extForceMn < -200000 || this.extForceMn > 200000) return false;
            if (this.digitalInMask < 0 || this.digitalInMask > 65535) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.rdkModeCode);
            writeI32Le(out, 8, this.faultStateBit);
            writeI32Le(out, 12, this.jointQMrad);
            writeI32Le(out, 16, this.extForceMn);
            writeI32Le(out, 20, this.digitalInMask);
            return 24;
        }
        public static FlexivRobotStatesTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FlexivRobotStatesTelemetry r = new FlexivRobotStatesTelemetry();
            r.rdkModeCode = readI32Le(data, 4);
            r.faultStateBit = readI32Le(data, 8);
            r.jointQMrad = readI32Le(data, 12);
            r.extForceMn = readI32Le(data, 16);
            r.digitalInMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FlexivModeLifecycleClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FlexivModeLifecycleClient(RobotClient client) { this.client = client; }
        public IoResult enableAndSetRdkModeIo(FlexivOperationalModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int enableAndSetRdkMode(FlexivOperationalModeCmd cmd, byte[] dst) {
            IoResult r = enableAndSetRdkModeIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FlexivRtTorqueMotionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FlexivRtTorqueMotionClient(RobotClient client) { this.client = client; }
        public IoResult streamJointTorqueCommandIo(FlexivRtJointTorqueCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int streamJointTorqueCommand(FlexivRtJointTorqueCmd cmd, byte[] dst) {
            IoResult r = streamJointTorqueCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FlexivCartesianGripperClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FlexivCartesianGripperClient(RobotClient client) { this.client = client; }
        public IoResult setCartesianStiffnessAndGripperIo(FlexivCartesianImpedanceCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setCartesianStiffnessAndGripper(FlexivCartesianImpedanceCmd cmd, byte[] dst) {
            IoResult r = setCartesianStiffnessAndGripperIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FlexivRobotStatesClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FlexivRobotStatesClient(RobotClient client) { this.client = client; }
        public IoResult decodeRobotStatesAndDigitalIoIo(FlexivRobotStatesTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeRobotStatesAndDigitalIo(FlexivRobotStatesTelemetry cmd, byte[] dst) {
            IoResult r = decodeRobotStatesAndDigitalIoIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 7;
    public static final int MUJOCO_NV = 7;
    public static final int MUJOCO_NU = 7;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",flexiv_rdk,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
