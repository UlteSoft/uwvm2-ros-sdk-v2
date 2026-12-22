package u2rosv2.platform.kinova;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for kinova. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kinova.v1";
    public static final int DEFAULT_VERSION = (int)(518L);
    public static final int DEFAULT_PROFILE_ID = (int)(1530776326L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 55;
    public static final int WIRE_TYPE_COUNT = 55;
    public static final int OFFICIAL_RECORD_COUNT = 55;
    public static final int OFFICIAL_CONSTANT_COUNT = 22;
    public static final int ROUTE_COUNT = 11489;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 1921;
    public static final int COMMAND_ROUTE_COUNT = 9568;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 601;
    public static final int PROFILE_JACO_1_0_0_1_0_0 = (int)(996754363L);
    public static final int PROFILE_JACO_1_0_1_1_0_1 = (int)(4252020531L);
    public static final int PROFILE_JACO_INDIGO_0_0_1 = (int)(2517841796L);
    public static final int PROFILE_JACO_JACO_0_0_1_0_0_1 = (int)(1537690239L);
    public static final int PROFILE_JACO_KINETIC_0_0_1 = (int)(1110659435L);
    public static final int PROFILE_JACO_MELODIC_0_0_1 = (int)(2070572997L);
    public static final int PROFILE_JACO_NOETIC_0_0_1 = (int)(1004187800L);
    public static final int PROFILE_JACO_V1_1_0_1_1_0 = (int)(2626538407L);
    public static final int PROFILE_JACO_V1_1_1_1_1_1 = (int)(3778592903L);
    public static final int PROFILE_JACO_V1_2_1_1_2_1 = (int)(237490063L);
    public static final int PROFILE_KORTEX_2_0_0 = (int)(1316056010L);
    public static final int PROFILE_KORTEX_2_1_0 = (int)(894343729L);
    public static final int PROFILE_KORTEX_2_2_0 = (int)(2764038676L);
    public static final int PROFILE_KORTEX_2_3_0 = (int)(2342326395L);
    public static final int PROFILE_KORTEX_2_5_0 = (int)(161479101L);
    public static final int PROFILE_KORTEX_2_6_0 = (int)(3631379712L);
    public static final int PROFILE_KORTEX_2_7_0 = (int)(3762116711L);
    public static final int PROFILE_KORTEX_2_8_0 = (int)(3618856002L);
    public static final int PROFILE_KORTEX_3_2_0 = (int)(654712647L);
    public static final int PROFILE_KORTEX_3_3_0 = (int)(544764000L);
    public static final int PROFILE_KORTEX_3_4_0 = (int)(4250127377L);
    public static final int PROFILE_LINK6_HUMBLE_1_0_0 = (int)(1324670092L);
    public static final int PROFILE_LINK6_JAZZY_1_0_0 = (int)(1330559455L);
    public static final int PROFILE_MOVO_KINETIC_1_0_0 = (int)(1002977135L);
    public static final int PROFILE_MOVO_MASTER_1_0_0 = (int)(551253184L);
    public static final int PROFILE_MOVO_V1_0_0_1_0_0 = (int)(395688067L);
    public static final int PROFILE_MOVO_V1_1_0_1_1_0 = (int)(1701847651L);
    public static final int PROFILE_ROS1_1_1_4_1_1_4 = (int)(2728073951L);
    public static final int PROFILE_ROS1_KINETIC_2_2_2 = (int)(233354514L);
    public static final int PROFILE_ROS1_MELODIC_2_2_2 = (int)(3908212288L);
    public static final int PROFILE_ROS1_NOETIC_2_2_2 = (int)(1737363909L);
    public static final int PROFILE_ROS1_V1_1_6_1_1_6 = (int)(1224086875L);
    public static final int PROFILE_ROS1_V2_0_0_2_0_0 = (int)(2412909835L);
    public static final int PROFILE_ROS1_V2_1_0_2_1_0 = (int)(3121615379L);
    public static final int PROFILE_ROS1_V2_1_1_2_1_1 = (int)(1120935907L);
    public static final int PROFILE_ROS1_V2_2_0_2_2_0 = (int)(523281883L);
    public static final int PROFILE_ROS1_V2_2_1_2_2_1 = (int)(1445346019L);
    public static final int PROFILE_ROS1_V2_2_2_2_2_2 = (int)(3150080011L);
    public static final int PROFILE_ROS1_V2_3_0_2_3_0 = (int)(3458421539L);
    public static final int PROFILE_ROS1_V2_5_2_2_5_2 = (int)(3913900867L);
    public static final int PROFILE_ROS2_0_1_0_0_1_0 = (int)(1953192282L);
    public static final int PROFILE_ROS2_0_2_0_0_2_0 = (int)(2493831218L);
    public static final int PROFILE_ROS2_0_2_1_0_2_1 = (int)(532909482L);
    public static final int PROFILE_ROS2_0_2_2_0_2_2 = (int)(1078484162L);
    public static final int PROFILE_ROS2_0_2_3_0_2_3 = (int)(3236675610L);
    public static final int PROFILE_ROS2_0_2_4_0_2_4 = (int)(3299391026L);
    public static final int PROFILE_ROS2_0_2_5_0_2_5 = (int)(462246282L);
    public static final int PROFILE_ROS2_0_2_6_0_2_6 = (int)(1379672706L);
    public static final int PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 = (int)(957899054L);
    public static final int PROFILE_ROS2_HUMBLE_0_2_3 = (int)(3128152166L);
    public static final int PROFILE_ROS2_JAZZY_0_2_6 = (int)(1530776326L);
    public static final int PROFILE_ROS2_MAIN_0_2_5 = (int)(826630046L);
    public static final int PROFILE_VISION1_1_1_4_1_1_4 = (int)(3432281237L);
    public static final int PROFILE_VISION1_MASTER_1_0_0 = (int)(2160365658L);
    public static final int PROFILE_VISION2_ROS2_1_0_0 = (int)(1004327165L);
    public static final int WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL = (int)(73513993L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = (int)(233314272L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST = (int)(384301588L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = (int)(386927652L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = (int)(406361709L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = (int)(429464344L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = (int)(444847766L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = (int)(504552599L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE = (int)(676667939L);
    public static final int WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST = (int)(828386813L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE = (int)(966192562L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = (int)(1303890382L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT = (int)(1954551322L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = (int)(2007778622L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = (int)(2159287147L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = (int)(2164356777L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = (int)(2443909577L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = (int)(2478991880L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = (int)(2481692989L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = (int)(2612483939L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = (int)(2793640100L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST = (int)(2795060334L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL = (int)(2875813468L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE = (int)(2989102479L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK = (int)(3026667480L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = (int)(3073711352L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE = (int)(3604609272L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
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

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/action/ParallelGripperCommand_Feedback,control_msgs/action/ParallelGripperCommand_FeedbackMessage,control_msgs/action/ParallelGripperCommand_GetResult_Request,control_msgs/action/ParallelGripperCommand_GetResult_Response,control_msgs/action/ParallelGripperCommand_Goal,control_msgs/action/ParallelGripperCommand_Result,control_msgs/action/ParallelGripperCommand_SendGoal_Request,control_msgs/action/ParallelGripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,example_interfaces/msg/Bool,";
            case 1: return ",example_interfaces/srv/Trigger_Request,example_interfaces/srv/Trigger_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,sensor_msgs/msg/JointState,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,";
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

    @Import(name = "wros_java_plat_kinova_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_kinova_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_kinova_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_kinova_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_kinova_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kinova_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kinova_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kinova_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0xd2, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x96, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3e, (byte)0x42, (byte)0x00, (byte)0x00, (byte)0x29, (byte)0x42, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public long feedback_id_identifier;
        public long jitter_comm;
        public float voltage;
        public float temperature_motor;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.feedback_id_identifier = 1234L;
            rec.jitter_comm = 150L;
            rec.voltage = 47.5f;
            rec.temperature_motor = 42.25f;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 7, 0, 8, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.feedback_id_identifier = (bits[0] & 0xffffffffL);
            rec.jitter_comm = (bits[1] & 0xffffffffL);
            rec.voltage = Float.intBitsToFloat((int)(bits[2] & 0xffffffffL));
            rec.temperature_motor = Float.intBitsToFloat((int)(bits[3] & 0xffffffffL));
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            { long bw = ((long)this.feedback_id_identifier);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at1 = wire == null ? 8 : positions[1];
            { long bw = ((long)this.jitter_comm);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at2 = wire == null ? 28 : positions[2];
            { long bw = (Float.floatToRawIntBits(this.voltage) & 0xffffffffL);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at3 = wire == null ? 32 : positions[3];
            { long bw = (Float.floatToRawIntBits(this.temperature_motor) & 0xffffffffL);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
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
    public static final int KORTEX_SERVO_SINGLE_LEVEL = 2;
    public static final int KORTEX_SERVO_LOW_LEVEL = 3;
    public static final int KORTEX_ARM_READY = 3;
    public static final int KORTEX_FAULT_CLEAR = 1;
    public static final int KORTEX_CTRL_POSITION = 1;
    public static final int KORTEX_CTRL_TORQUE = 3;
    public static final int KORTEX_GRIPPER_POSITION = 3;
    public static final int KORTEX_TOOL_TWIST = 2;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class KortexServoingModeCmd {
        public static final int MAGIC = 1464995841;
        public int servoingModeCode;
        public int ctrlModeCode;
        public int clearFaultsBit;
        public int brakeEngageBit;
        public int sessionId;
        public KortexServoingModeCmd() {
            this.servoingModeCode = 3;
            this.ctrlModeCode = 1;
            this.clearFaultsBit = 1;
            this.brakeEngageBit = 0;
            this.sessionId = 100;
        }
        public static KortexServoingModeCmd sample() { return new KortexServoingModeCmd(); }
        public boolean validate() {
            if (this.servoingModeCode < 0 || this.servoingModeCode > 4) return false;
            if (this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
            if (this.clearFaultsBit < 0 || this.clearFaultsBit > 1) return false;
            if (this.brakeEngageBit < 0 || this.brakeEngageBit > 1) return false;
            if (this.sessionId < 1 || this.sessionId > 99999) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.servoingModeCode);
            writeI32Le(out, 8, this.ctrlModeCode);
            writeI32Le(out, 12, this.clearFaultsBit);
            writeI32Le(out, 16, this.brakeEngageBit);
            writeI32Le(out, 20, this.sessionId);
            return 24;
        }
        public static KortexServoingModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KortexServoingModeCmd r = new KortexServoingModeCmd();
            r.servoingModeCode = readI32Le(data, 4);
            r.ctrlModeCode = readI32Le(data, 8);
            r.clearFaultsBit = readI32Le(data, 12);
            r.brakeEngageBit = readI32Le(data, 16);
            r.sessionId = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KortexCyclicActuatorCmd {
        public static final int MAGIC = 1464995842;
        public int actuatorIdx;
        public int cmdFlags;
        public int positionMdeg;
        public int velocityMdegS;
        public int torqueMnm;
        public KortexCyclicActuatorCmd() {
            this.actuatorIdx = 2;
            this.cmdFlags = 1;
            this.positionMdeg = 90000;
            this.velocityMdegS = 12000;
            this.torqueMnm = 4200;
        }
        public static KortexCyclicActuatorCmd sample() { return new KortexCyclicActuatorCmd(); }
        public boolean validate() {
            if (this.actuatorIdx < 0 || this.actuatorIdx > 6) return false;
            if (this.cmdFlags < 0 || this.cmdFlags > 15) return false;
            if (this.positionMdeg < 0 || this.positionMdeg > 360000) return false;
            if (this.velocityMdegS < -80000 || this.velocityMdegS > 80000) return false;
            if (this.torqueMnm < -50000 || this.torqueMnm > 50000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.actuatorIdx);
            writeI32Le(out, 8, this.cmdFlags);
            writeI32Le(out, 12, this.positionMdeg);
            writeI32Le(out, 16, this.velocityMdegS);
            writeI32Le(out, 20, this.torqueMnm);
            return 24;
        }
        public static KortexCyclicActuatorCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KortexCyclicActuatorCmd r = new KortexCyclicActuatorCmd();
            r.actuatorIdx = readI32Le(data, 4);
            r.cmdFlags = readI32Le(data, 8);
            r.positionMdeg = readI32Le(data, 12);
            r.velocityMdegS = readI32Le(data, 16);
            r.torqueMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KortexGripperFingerCmd {
        public static final int MAGIC = 1464995843;
        public int gripperModeCode;
        public int fingerId;
        public int positionPermille;
        public int speedPermille;
        public int forcePermille;
        public KortexGripperFingerCmd() {
            this.gripperModeCode = 3;
            this.fingerId = 0;
            this.positionPermille = 480;
            this.speedPermille = 500;
            this.forcePermille = 350;
        }
        public static KortexGripperFingerCmd sample() { return new KortexGripperFingerCmd(); }
        public boolean validate() {
            if (this.gripperModeCode < 1 || this.gripperModeCode > 3) return false;
            if (this.fingerId < 0 || this.fingerId > 1) return false;
            if (this.positionPermille < 0 || this.positionPermille > 1000) return false;
            if (this.speedPermille < 0 || this.speedPermille > 1000) return false;
            if (this.forcePermille < 0 || this.forcePermille > 1000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperModeCode);
            writeI32Le(out, 8, this.fingerId);
            writeI32Le(out, 12, this.positionPermille);
            writeI32Le(out, 16, this.speedPermille);
            writeI32Le(out, 20, this.forcePermille);
            return 24;
        }
        public static KortexGripperFingerCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KortexGripperFingerCmd r = new KortexGripperFingerCmd();
            r.gripperModeCode = readI32Le(data, 4);
            r.fingerId = readI32Le(data, 8);
            r.positionPermille = readI32Le(data, 12);
            r.speedPermille = readI32Le(data, 16);
            r.forcePermille = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KortexCyclicTelemetry {
        public static final int MAGIC = 1464995844;
        public int armStateCode;
        public int busVoltageMv;
        public int actuatorPosMdeg;
        public int motorCurrentMa;
        public int faultBankA;
        public KortexCyclicTelemetry() {
            this.armStateCode = 3;
            this.busVoltageMv = 24100;
            this.actuatorPosMdeg = 89980;
            this.motorCurrentMa = 1450;
            this.faultBankA = 0;
        }
        public static KortexCyclicTelemetry sample() { return new KortexCyclicTelemetry(); }
        public boolean validate() {
            if (this.armStateCode < 0 || this.armStateCode > 8) return false;
            if (this.busVoltageMv < 18000 || this.busVoltageMv > 29000) return false;
            if (this.actuatorPosMdeg < 0 || this.actuatorPosMdeg > 360000) return false;
            if (this.motorCurrentMa < -10000 || this.motorCurrentMa > 10000) return false;
            if (this.faultBankA < 0 || this.faultBankA > 65535) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.armStateCode);
            writeI32Le(out, 8, this.busVoltageMv);
            writeI32Le(out, 12, this.actuatorPosMdeg);
            writeI32Le(out, 16, this.motorCurrentMa);
            writeI32Le(out, 20, this.faultBankA);
            return 24;
        }
        public static KortexCyclicTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KortexCyclicTelemetry r = new KortexCyclicTelemetry();
            r.armStateCode = readI32Le(data, 4);
            r.busVoltageMv = readI32Le(data, 8);
            r.actuatorPosMdeg = readI32Le(data, 12);
            r.motorCurrentMa = readI32Le(data, 16);
            r.faultBankA = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KortexBaseConfigClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KortexBaseConfigClient(RobotClient client) { this.client = client; }
        public IoResult configureServoingAndFaultsIo(KortexServoingModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int configureServoingAndFaults(KortexServoingModeCmd cmd, byte[] dst) {
            IoResult r = configureServoingAndFaultsIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KortexBaseCyclicClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KortexBaseCyclicClient(RobotClient client) { this.client = client; }
        public IoResult refreshCyclicActuatorCmdIo(KortexCyclicActuatorCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int refreshCyclicActuatorCmd(KortexCyclicActuatorCmd cmd, byte[] dst) {
            IoResult r = refreshCyclicActuatorCmdIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KortexGripperClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KortexGripperClient(RobotClient client) { this.client = client; }
        public IoResult sendGripperCommandIo(KortexGripperFingerCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendGripperCommand(KortexGripperFingerCmd cmd, byte[] dst) {
            IoResult r = sendGripperCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KortexFeedbackTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KortexFeedbackTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeActuatorCyclicFeedbackIo(KortexCyclicTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeActuatorCyclicFeedback(KortexCyclicTelemetry cmd, byte[] dst) {
            IoResult r = decodeActuatorCyclicFeedbackIo(cmd, dst);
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
            case 0: return ",ethcomm.Ethernet_Communication_BroadcastSendPacket,ethcomm.Ethernet_Communication_CloseCommunication,ethcomm.Ethernet_Communication_GetActiveDevice,ethcomm.Ethernet_Communication_GetDeviceCount,ethcomm.Ethernet_Communication_GetDevices,ethcomm.Ethernet_Communication_InitCommunication,ethcomm.Ethernet_Communication_InitCommunicationEthernet,ethcomm.Ethernet_Communication_InitDataStructures,ethcomm.Ethernet_Communication_OpenRS485_Activate,ethcomm.Ethernet_Communication_OpenRS485_Read,ethcomm.Ethernet_Communication_OpenRS485_Write,ethcomm.Ethernet_Communication_ScanForNewDevice,ethcomm.Ethernet_Communication_SendPacket,ethcomm.Ethernet_Communication_SendPacketList,ethcomm.Ethernet_Communication_SetActiveDevice,ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance,ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist,ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance,ethcommand.Ethernet_ClearErrorLog,ethcommand.Ethernet_CloseAPI,ethcommand.Ethernet_EraseAllProtectionZones,ethcommand.Ethernet_EraseAllTrajectories,ethcommand.Ethernet_GetAPIVersion,ethcommand.Ethernet_GetActualTrajectoryInfo,ethcommand.Ethernet_GetActuatorAcceleration,ethcommand.Ethernet_GetActuatorsPosition,ethcommand.Ethernet_GetAllRobotIdentity,ethcommand.Ethernet_GetAngularCommand,ethcommand.Ethernet_GetAngularCurrent,ethcommand.Ethernet_GetAngularCurrentMotor,ethcommand.Ethernet_GetAngularForce,ethcommand.Ethernet_GetAngularForceGravityFree,ethcommand.Ethernet_GetAngularPosition,ethcommand.Ethernet_GetAngularTorqueCommand,ethcommand.Ethernet_GetAngularTorqueGravityEstimation,ethcommand.Ethernet_GetAngularVelocity,ethcommand.Ethernet_GetCartesianCommand,ethcommand.Ethernet_GetCartesianForce,ethcommand.Ethernet_GetCartesianPosition,ethcommand.Ethernet_GetClientConfigurations,";
            case 1: return ",ethcommand.Ethernet_GetCodeVersion,ethcommand.Ethernet_GetCommandVelocity,ethcommand.Ethernet_GetControlMapping,ethcommand.Ethernet_GetControlType,ethcommand.Ethernet_GetDevValue,ethcommand.Ethernet_GetDevices,ethcommand.Ethernet_GetEndEffectorOffset,ethcommand.Ethernet_GetEthernetConfiguration,ethcommand.Ethernet_GetForcesInfo,ethcommand.Ethernet_GetGeneralInformations,ethcommand.Ethernet_GetGlobalTrajectoryInfo,ethcommand.Ethernet_GetGripperStatus,ethcommand.Ethernet_GetJoystickValue,ethcommand.Ethernet_GetPeripheralInventory,ethcommand.Ethernet_GetPositionCurrentActuators,ethcommand.Ethernet_GetProtectionZone,ethcommand.Ethernet_GetQuickStatus,ethcommand.Ethernet_GetRobotIdentity,ethcommand.Ethernet_GetSensorsInfo,ethcommand.Ethernet_GetSingularityVector,ethcommand.Ethernet_GetSpasmFilterValues,ethcommand.Ethernet_GetSystemError,ethcommand.Ethernet_GetSystemErrorCount,ethcommand.Ethernet_GetTrajectoryTorqueMode,ethcommand.Ethernet_InitAPI,ethcommand.Ethernet_InitEthernetAPI,ethcommand.Ethernet_InitFingers,ethcommand.Ethernet_MoveHome,ethcommand.Ethernet_ProgramFlash,ethcommand.Ethernet_RefresDevicesList,ethcommand.Ethernet_RestoreFactoryDefault,ethcommand.Ethernet_RunGravityZEstimationSequence,ethcommand.Ethernet_RunGravityZEstimationSequence7DOF,ethcommand.Ethernet_SendAdvanceTrajectory,ethcommand.Ethernet_SendAngularTorqueCommand,ethcommand.Ethernet_SendBasicTrajectory,ethcommand.Ethernet_SendCartesianForceCommand,ethcommand.Ethernet_SendJoystickCommand,ethcommand.Ethernet_SetActiveDevice,ethcommand.Ethernet_SetActiveDeviceEthernet,ethcommand.Ethernet_SetActuatorAddress,ethcommand.Ethernet_SetActuatorMaxVelocity,ethcommand.Ethernet_SetActuatorPID,ethcommand.Ethernet_SetActuatorPIDFilter,ethcommand.Ethernet_SetAngularControl,";
            case 2: return ",ethcommand.Ethernet_SetAngularInertiaDamping,ethcommand.Ethernet_SetAngularTorqueMinMax,ethcommand.Ethernet_SetCartesianControl,ethcommand.Ethernet_SetCartesianForceMinMax,ethcommand.Ethernet_SetCartesianInertiaDamping,ethcommand.Ethernet_SetClientConfigurations,ethcommand.Ethernet_SetControlMapping,ethcommand.Ethernet_SetDefaultGravityParam,ethcommand.Ethernet_SetDevValue,ethcommand.Ethernet_SetEndEffectorOffset,ethcommand.Ethernet_SetEthernetConfiguration,ethcommand.Ethernet_SetFrameType,ethcommand.Ethernet_SetGravityManualInputParam,ethcommand.Ethernet_SetGravityOptimalZParam,ethcommand.Ethernet_SetGravityPayload,ethcommand.Ethernet_SetGravityType,ethcommand.Ethernet_SetGravityVector,ethcommand.Ethernet_SetJointZero,ethcommand.Ethernet_SetLocalMACAddress,ethcommand.Ethernet_SetModel,ethcommand.Ethernet_SetPositionLimitDistance,ethcommand.Ethernet_SetProtectionZone,ethcommand.Ethernet_SetRobotConfiguration,ethcommand.Ethernet_SetSerialNumber,ethcommand.Ethernet_SetSpasmFilterValues,ethcommand.Ethernet_SetSwitchThreshold,ethcommand.Ethernet_SetTorqueActuatorDamping,ethcommand.Ethernet_SetTorqueActuatorGain,ethcommand.Ethernet_SetTorqueBrake,ethcommand.Ethernet_SetTorqueCommandMax,ethcommand.Ethernet_SetTorqueControlType,ethcommand.Ethernet_SetTorqueDampingMax,ethcommand.Ethernet_SetTorqueErrorDeadband,ethcommand.Ethernet_SetTorqueErrorResend,ethcommand.Ethernet_SetTorqueFeedCurrent,ethcommand.Ethernet_SetTorqueFeedCurrentVoltage,ethcommand.Ethernet_SetTorqueFeedFilter,ethcommand.Ethernet_SetTorqueFeedVelocity,ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain,ethcommand.Ethernet_SetTorqueFilterControlEffort,ethcommand.Ethernet_SetTorqueFilterError,ethcommand.Ethernet_SetTorqueFilterMeasuredTorque,ethcommand.Ethernet_SetTorqueFilterVelocity,";
            case 3: return ",ethcommand.Ethernet_SetTorqueGain,ethcommand.Ethernet_SetTorqueGainMax,ethcommand.Ethernet_SetTorqueInactivityTimeActuator,ethcommand.Ethernet_SetTorqueInactivityTimeMainController,ethcommand.Ethernet_SetTorqueInactivityType,ethcommand.Ethernet_SetTorquePositionLimitDampingGain,ethcommand.Ethernet_SetTorquePositionLimitDampingMax,ethcommand.Ethernet_SetTorquePositionLimitRepulsGain,ethcommand.Ethernet_SetTorquePositionLimitRepulsMax,ethcommand.Ethernet_SetTorqueRateLimiter,ethcommand.Ethernet_SetTorqueRobotProtection,ethcommand.Ethernet_SetTorqueSafetyFactor,ethcommand.Ethernet_SetTorqueStaticFriction,ethcommand.Ethernet_SetTorqueStaticFrictionMax,ethcommand.Ethernet_SetTorqueVelocityLimitFilter,ethcommand.Ethernet_SetTorqueVibrationController,ethcommand.Ethernet_SetTorqueZero,ethcommand.Ethernet_StartControlAPI,ethcommand.Ethernet_StartCurrentLimitation,ethcommand.Ethernet_StartForceControl,ethcommand.Ethernet_StartRedundantJointNullSpaceMotion,ethcommand.Ethernet_StopControlAPI,ethcommand.Ethernet_StopCurrentLimitation,ethcommand.Ethernet_StopForceControl,ethcommand.Ethernet_StopRedundantJointNullSpaceMotion,ethcommand.Ethernet_SwitchTrajectoryTorque,usbcomm.BroadcastSendPacket,usbcomm.CloseCommunication,usbcomm.GetActiveDevice,usbcomm.GetDeviceCount,usbcomm.GetDevices,usbcomm.InitCommunication,usbcomm.InitCommunicationEthernet,usbcomm.InitDataStructures,usbcomm.OpenRS485_Activate,usbcomm.OpenRS485_Read,usbcomm.OpenRS485_Write,usbcomm.ScanForNewDevice,usbcomm.SendPacket,usbcomm.SendPacketList,usbcomm.SetActiveDevice,usbcommand.ActivateCollisionAutomaticAvoidance,usbcommand.ActivateExtraProtectionPinchingWrist,usbcommand.ActivateSingularityAutomaticAvoidance,usbcommand.ClearErrorLog,usbcommand.CloseAPI,usbcommand.EraseAllProtectionZones,";
            case 4: return ",usbcommand.EraseAllTrajectories,usbcommand.GetAPIVersion,usbcommand.GetActualTrajectoryInfo,usbcommand.GetActuatorAcceleration,usbcommand.GetActuatorsPosition,usbcommand.GetAllRobotIdentity,usbcommand.GetAngularCommand,usbcommand.GetAngularCurrent,usbcommand.GetAngularCurrentMotor,usbcommand.GetAngularForce,usbcommand.GetAngularForceGravityFree,usbcommand.GetAngularPosition,usbcommand.GetAngularTorqueCommand,usbcommand.GetAngularTorqueGravityEstimation,usbcommand.GetAngularVelocity,usbcommand.GetCartesianCommand,usbcommand.GetCartesianForce,usbcommand.GetCartesianPosition,usbcommand.GetClientConfigurations,usbcommand.GetCodeVersion,usbcommand.GetCommandVelocity,usbcommand.GetControlMapping,usbcommand.GetControlType,usbcommand.GetDevValue,usbcommand.GetDevices,usbcommand.GetEndEffectorOffset,usbcommand.GetEthernetConfiguration,usbcommand.GetForcesInfo,usbcommand.GetGeneralInformations,usbcommand.GetGlobalTrajectoryInfo,usbcommand.GetGripperStatus,usbcommand.GetJoystickValue,usbcommand.GetPeripheralInventory,usbcommand.GetPositionCurrentActuators,usbcommand.GetProtectionZone,usbcommand.GetQuickStatus,usbcommand.GetRobotIdentity,usbcommand.GetSensorsInfo,usbcommand.GetSingularityVector,usbcommand.GetSpasmFilterValues,usbcommand.GetSystemError,usbcommand.GetSystemErrorCount,usbcommand.GetTrajectoryTorqueMode,usbcommand.InitAPI,usbcommand.InitEthernetAPI,usbcommand.InitFingers,usbcommand.MoveHome,usbcommand.ProgramFlash,usbcommand.RefresDevicesList,usbcommand.RestoreFactoryDefault,usbcommand.RunGravityZEstimationSequence,usbcommand.RunGravityZEstimationSequence7DOF,usbcommand.SendAdvanceTrajectory,usbcommand.SendAngularTorqueCommand,usbcommand.SendBasicTrajectory,usbcommand.SendCartesianForceCommand,usbcommand.SendJoystickCommand,usbcommand.SetActiveDevice,";
            case 5: return ",usbcommand.SetActiveDeviceEthernet,usbcommand.SetActuatorAddress,usbcommand.SetActuatorMaxVelocity,usbcommand.SetActuatorPID,usbcommand.SetActuatorPIDFilter,usbcommand.SetAngularControl,usbcommand.SetAngularInertiaDamping,usbcommand.SetAngularTorqueMinMax,usbcommand.SetCartesianControl,usbcommand.SetCartesianForceMinMax,usbcommand.SetCartesianInertiaDamping,usbcommand.SetClientConfigurations,usbcommand.SetControlMapping,usbcommand.SetDefaultGravityParam,usbcommand.SetDevValue,usbcommand.SetEndEffectorOffset,usbcommand.SetEthernetConfiguration,usbcommand.SetFrameType,usbcommand.SetGravityManualInputParam,usbcommand.SetGravityOptimalZParam,usbcommand.SetGravityPayload,usbcommand.SetGravityType,usbcommand.SetGravityVector,usbcommand.SetJointZero,usbcommand.SetLocalMACAddress,usbcommand.SetModel,usbcommand.SetPositionLimitDistance,usbcommand.SetProtectionZone,usbcommand.SetRobotConfiguration,usbcommand.SetSerialNumber,usbcommand.SetSpasmFilterValues,usbcommand.SetSwitchThreshold,usbcommand.SetTorqueActuatorDamping,usbcommand.SetTorqueActuatorGain,usbcommand.SetTorqueBrake,usbcommand.SetTorqueCommandMax,usbcommand.SetTorqueControlType,usbcommand.SetTorqueDampingMax,usbcommand.SetTorqueErrorDeadband,usbcommand.SetTorqueErrorResend,usbcommand.SetTorqueFeedCurrent,usbcommand.SetTorqueFeedCurrentVoltage,usbcommand.SetTorqueFeedFilter,usbcommand.SetTorqueFeedVelocity,usbcommand.SetTorqueFeedVelocityUnderGain,usbcommand.SetTorqueFilterControlEffort,usbcommand.SetTorqueFilterError,usbcommand.SetTorqueFilterMeasuredTorque,usbcommand.SetTorqueFilterVelocity,usbcommand.SetTorqueGain,usbcommand.SetTorqueGainMax,usbcommand.SetTorqueInactivityTimeActuator,usbcommand.SetTorqueInactivityTimeMainController,usbcommand.SetTorqueInactivityType,usbcommand.SetTorquePositionLimitDampingGain,";
            case 6: return ",usbcommand.SetTorquePositionLimitDampingMax,usbcommand.SetTorquePositionLimitRepulsGain,usbcommand.SetTorquePositionLimitRepulsMax,usbcommand.SetTorqueRateLimiter,usbcommand.SetTorqueRobotProtection,usbcommand.SetTorqueSafetyFactor,usbcommand.SetTorqueStaticFriction,usbcommand.SetTorqueStaticFrictionMax,usbcommand.SetTorqueVelocityLimitFilter,usbcommand.SetTorqueVibrationController,usbcommand.SetTorqueZero,usbcommand.StartControlAPI,usbcommand.StartCurrentLimitation,usbcommand.StartForceControl,usbcommand.StartRedundantJointNullSpaceMotion,usbcommand.StopControlAPI,usbcommand.StopCurrentLimitation,usbcommand.StopForceControl,usbcommand.StopRedundantJointNullSpaceMotion,usbcommand.SwitchTrajectoryTorque,Base/ActivateRobot,Base/ApplyQuickStop,Base/ChangePassword,Base/ClearFaults,Base/ComputeForwardKinematics,Base/ComputeInverseKinematics,Base/CreateUserProfile,Base/DeactivateRobot,Base/DeleteUserProfile,Base/ExecuteAction,Base/ExecuteWaypointTrajectory,Base/ExitRecoveryState,Base/FileRead,Base/FileSystemList,Base/FileWrite,Base/GetActuatorCount,Base/GetArmState,Base/GetCurrentOperatingMode,Base/GetFirmwareBundleVersions,Base/GetHandGuidingMode,Base/GetIPv4Configuration,Base/GetIPv4Information,Base/GetLastRecordedJointAngles,Base/GetMeasuredCartesianPose,Base/GetMeasuredJointAngles,Base/GetProductConfiguration,Base/GetServoingMode,Base/GetStorageList,Base/GetTrajectoryErrorReport,Base/GetUpdatingMode,Base/OnNotificationAcknowledgeActionTopic,Base/OnNotificationActionTopic,Base/OnNotificationArmStateTopic,Base/OnNotificationConfigurationChangeTopic,Base/OnNotificationControllerTopic,Base/OnNotificationEnablingDeviceTopic,Base/OnNotificationHandGuidingModeTopic,Base/OnNotificationMotionTopic,Base/OnNotificationOperatingModeTopic,Base/OnNotificationProgramRequestTopic,";
            case 7: return ",Base/OnNotificationRobotEventTopic,Base/OnNotificationServoingModeTopic,Base/OnNotificationUpdatingModeTopic,Base/PauseAction,Base/ReadAllUserProfiles,Base/ReadAllUserRoles,Base/ReadAllUsers,Base/ReadUserProfile,Base/Reboot,Base/ResumeAction,Base/SelectOperatingMode,Base/SendJointSpeedsCommand,Base/SendJointSpeedsJoystickCommand,Base/SendSelectedJointSpeedCommand,Base/SendSelectedJointSpeedJoystickCommand,Base/SendTwistCommand,Base/SendTwistJoystickCommand,Base/SetHandGuidingMode,Base/SetServoingMode,Base/SetUpdatingMode,Base/Stop,Base/StopAction,Base/Unsubscribe,Base/UpdateUserProfile,Base/ValidateWaypointList,BaseCyclic/Refresh,BaseCyclic/RefreshFeedback,ControlConfig/GetAllCollisionDetectionLimits,ControlConfig/GetAllEnergyLimits,ControlConfig/GetArmSpeedFactor,ControlConfig/GetCartesianReferenceFrame,ControlConfig/GetCollisionDetectionRangesList,ControlConfig/GetControlMode,ControlConfig/GetDesiredSpeeds,ControlConfig/GetEnergyLimitsRangesList,ControlConfig/GetGravityVector,ControlConfig/GetKinematicHardLimits,ControlConfig/GetLockedCartesianAxes,ControlConfig/GetPayloadInformation,ControlConfig/GetTcpTranslationSpeedSaturation,ControlConfig/GetToolConfiguration,ControlConfig/OnNotificationArmSpeedFactorTopic,ControlConfig/OnNotificationControlConfigurationTopic,ControlConfig/OnNotificationControlModeTopic,ControlConfig/ResetExternalWrenchFromFTSensor,ControlConfig/ResetGravityVector,ControlConfig/ResetPayloadInformation,ControlConfig/SetAllCollisionDetectionLimits,ControlConfig/SetAllEnergyLimits,ControlConfig/SetArmSpeedFactor,ControlConfig/SetCartesianReferenceFrame,ControlConfig/SetDesiredAngularTwist,ControlConfig/SetDesiredJointSpeeds,ControlConfig/SetDesiredLinearTwist,ControlConfig/SetGravityVector,ControlConfig/SetLockedCartesianAxes,";
            case 8: return ",ControlConfig/SetPayloadInformation,ControlConfig/Unsubscribe,ControlConfig/ZeroExternalWrenchFromFTSensor,ControllerDevices/Unsubscribe,DeviceConfig/GetBootloaderVersion,DeviceConfig/GetDeviceType,DeviceConfig/GetFirmwareVersion,DeviceConfig/GetMACAddress,DeviceConfig/GetModelNumber,DeviceConfig/GetPartNumber,DeviceConfig/GetPartNumberRevision,DeviceConfig/GetSerialNumber,DeviceManager/ReadAllDevices,EditingContext/SetEditingContext,EditingContext/UnsetEditingContext,EventBroker/ClearAllEvents,EventBroker/ClearEvent,EventBroker/GetEvents,EventBroker/LogEvent,EventBroker/LogEvents,EventBroker/OnNotificationEventTopic,EventBroker/Unsubscribe,IndustrialIO/ClearFaults,IndustrialIO/GetAllAnalogIOInfo,IndustrialIO/GetAllDigitalInputInfo,IndustrialIO/GetAllDigitalOutputInfo,IndustrialIO/GetAnalogIOConfiguration,IndustrialIO/GetAnalogIOInfo,IndustrialIO/GetDigitalInputConfiguration,IndustrialIO/GetDigitalInputInfo,IndustrialIO/GetDigitalOutputConfiguration,IndustrialIO/GetDigitalOutputInfo,IndustrialIO/OnNotificationAnalogIOChangeTopic,IndustrialIO/OnNotificationDigitalInputChangeTopic,IndustrialIO/OnNotificationDigitalOutputChangeTopic,IndustrialIO/OnNotificationWristAnalogIOChangeTopic,IndustrialIO/SetAnalogIOConfiguration,IndustrialIO/SetAnalogValue,IndustrialIO/SetDigitalInputConfiguration,IndustrialIO/SetDigitalOutputConfiguration,IndustrialIO/SetDigitalOutputHighState,IndustrialIO/SetDigitalOutputLowState,IndustrialIO/Unsubscribe,Modbus/CloseConnection,Modbus/InitConnection,Modbus/ReadCoils,Modbus/ReadDiscreteInputs,Modbus/ReadHoldingRegisters,Modbus/ReadInputRegisters,Modbus/WriteMultipleCoils,Modbus/WriteMultipleHoldRegisters,Modbus/WriteSingleCoil,Modbus/WriteSingleHoldRegister,Plugin/GetActionTypes,Plugin/GetConfiguration,Plugin/GetConfigurationSchema,";
            case 9: return ",Plugin/GetFeedback,Plugin/GetFeedbackSchema,Plugin/GetMetaData,Plugin/GetStatus,Plugin/GetVisualizers,Plugin/OnNotificationActionTopic,Plugin/OnNotificationConfigurationChangeTopic,Plugin/OnNotificationInfoChangeTopic,Plugin/OnNotificationStateTopic,Plugin/PauseAction,Plugin/ResetConfiguration,Plugin/ResumeAction,Plugin/SetConfiguration,Plugin/StartAction,Plugin/StopAction,Plugin/Unsubscribe,PluginManager/GetPluginInfo,PluginManager/GetPluginsList,PluginManager/LaunchPlugin,PluginManager/OnNotificationPluginInstallationTopic,PluginManager/OnNotificationPluginUpdatedTopic,PluginManager/ShutDownAllPlugins,PluginManager/ShutDownPlugin,PluginManager/Unsubscribe,ProgramRunner/CreateProgram,ProgramRunner/DeleteProgram,ProgramRunner/ExportProgram,ProgramRunner/GetStatus,ProgramRunner/ImportProgram,ProgramRunner/MigrateAllPrograms,ProgramRunner/MigrateProgram,ProgramRunner/OnNotificationConfigurationChangeTopic,ProgramRunner/OnNotificationExecutionEventTopic,ProgramRunner/OnNotificationStateChangeTopic,ProgramRunner/OnNotificationStatusChangeTopic,ProgramRunner/Pause,ProgramRunner/ReadAllPrograms,ProgramRunner/ReadProgram,ProgramRunner/Resume,ProgramRunner/Start,ProgramRunner/StartActions,ProgramRunner/Stop,ProgramRunner/Unsubscribe,ProgramRunner/UpdateProgram,ProgramRunner/ValidateProgram,ProtectionZone/CreateProtectionZone,ProtectionZone/DeleteProtectionZone,ProtectionZone/GetToolSphere,ProtectionZone/OnNotificationProtectionZoneChangeTopic,ProtectionZone/OnNotificationToolSphereChangeTopic,ProtectionZone/ReadAllProtectionZones,ProtectionZone/ReadProtectionZone,ProtectionZone/SetToolSphere,ProtectionZone/Unsubscribe,ProtectionZone/UpdateProtectionZone,SafetyControlUnitConfig/Unsubscribe,SafetyFunctions/GetAllElbowSpeedLimit,SafetyFunctions/GetAllJointPositionLimits,";
            case 10: return ",SafetyFunctions/GetAllJointSpeedLimit,SafetyFunctions/GetAllTcpSpeedLimits,SafetyFunctions/GetElbowSpeedLimit,SafetyFunctions/GetJointPositionLimits,SafetyFunctions/GetJointSpeedLimit,SafetyFunctions/GetProtectiveStopStatus,SafetyFunctions/GetSafetyFunctionsLimits,SafetyFunctions/GetSafetyFunctionsLimitsRange,SafetyFunctions/GetSafetyFunctionsStatus,SafetyFunctions/GetSafetySystemMode,SafetyFunctions/GetTcpSpeedLimits,SafetyFunctions/OnNotificationProtectiveStopChangeTopic,SafetyFunctions/OnNotificationSafetyFunctionChangeTopic,SafetyFunctions/OnNotificationSafetyModeChangeTopic,SafetyFunctions/SetAllElbowSpeedLimit,SafetyFunctions/SetAllJointPositionLimits,SafetyFunctions/SetAllJointSpeedLimit,SafetyFunctions/SetAllTcpSpeedLimits,SafetyFunctions/SetElbowSpeedLimit,SafetyFunctions/SetJointPositionLimits,SafetyFunctions/SetJointSpeedLimit,SafetyFunctions/SetSafetySystemMode,SafetyFunctions/SetTcpSpeedLimits,SafetyFunctions/Unsubscribe,SafetyIO/GetAllSafetyIOConfiguration,SafetyIO/GetSafetyIOConfiguration,SafetyIO/GetSafetyIOStatus,SafetyIO/OnNotificationSafetyIOChangeTopic,SafetyIO/SetAllSafetyIOConfiguration,SafetyIO/SetSafetyIOConfiguration,SafetyIO/Unsubscribe,Session/AddTemporaryUserRole,Session/CloseSession,Session/CreateSession,Session/GetConnections,Session/KeepAlive,Session/RemoveTemporaryUserRole,ToolManager/CreateCustomTool,ToolManager/DeleteCustomTool,ToolManager/GetActiveToolInformationList,ToolManager/GetAllToolsInformation,ToolManager/GetToolInformation,ToolManager/OnNotificationActiveToolInformationChangedTopic,ToolManager/OnNotificationToolInformationTopic,ToolManager/SelectActiveToolList,ToolManager/Unsubscribe,ToolManager/UpdateToolInformation,ToolPlugin/GetToolFeedback,ToolPlugin/GetToolInformation,ToolPlugin/GetToolsInformation,ToolPlugin/Jog,";
            case 11: return ",ToolPlugin/MoveRelative,ToolPlugin/OnNotificationToolInformationTopic,ToolPlugin/Unsubscribe,VariableManager/CreateNamespace,VariableManager/DeleteNamespace,VariableManager/DeleteVariable,VariableManager/GetAllNamespaces,VariableManager/GetAllVariableJsonSchemas,VariableManager/GetAllVariables,VariableManager/GetVariable,VariableManager/Interpolate,VariableManager/OnNotificationVariableChangeTopic,VariableManager/OnNotificationVariableJsonSchemasChangedTopic,VariableManager/SetVariable,VariableManager/Unsubscribe,WristConfigC61/ClearFaults,WristConfigC61/GetAllAnalogIOInfo,WristConfigC61/GetAllDigitalIOInfo,WristConfigC61/GetAnalogIOConfiguration,WristConfigC61/GetAnalogIOInfo,WristConfigC61/GetArmSerialNumber,WristConfigC61/GetDigitalIOConfiguration,WristConfigC61/GetDigitalIOInfo,WristConfigC61/GetPowerSupply24VState,WristConfigC61/GetRS485Configuration,WristConfigC61/SetAnalogIOConfiguration,WristConfigC61/SetAnalogValue,WristConfigC61/SetDigitalIOConfiguration,WristConfigC61/SetDigitalOutputHighState,WristConfigC61/SetDigitalOutputLowState,WristConfigC61/SetPowerSupply24VState,WristConfigC61/SetRS485Configuration,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",kinova_classic,kinova_cyclic,vendor_native,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 12; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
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
