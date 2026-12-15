using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public byte Pin;
        public bool State;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Pin = (byte)(6);
            rec.State = true;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Pin = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 0, out bits, out rec.positions[1])) return null;
            rec.State = bits != 0UL;
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            dst[at0] = unchecked((byte)this.Pin);
            int at1 = wire == null ? 5 : positions[1];
            dst[at1] = this.State ? (byte)1 : (byte)0;
            return baseFrame.Length;
        }
    }

    public static class DriverEnvelope {
        public static int EncodeCommand(ulong seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if (dst == null || dst.Length < 8 + plen) return -1;
            for (int i = 0; i < 8; ++i) dst[i] = (byte)((seq >> (i * 8)) & 0xffUL);
            if (plen > 0) Array.Copy(payload, 0, dst, 8, plen);
            return 8 + plen;
        }

        public static bool DecodeFeedback(byte[] frame, out ulong seq, out byte[] payload) {
            seq = 0UL; payload = null;
            if (frame == null || frame.Length < 8) return false;
            for (int i = 0; i < 8; ++i) seq |= ((ulong)frame[i]) << (i * 8);
            payload = new byte[frame.Length - 8];
            if (payload.Length > 0) Array.Copy(frame, 8, payload, 0, payload.Length);
            return true;
        }
    }

    public sealed class RobotClient {
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.flexiv.v1";
        public const uint DefaultVersion = 131328u;
        public const uint DefaultProfileId = 4005340290u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 38;
        public const int WireTypeCount = 80;
        public const int OfficialRecordCount = 80;
        public const int OfficialConstantCount = 34;
        public const int RouteCount = 4915;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 977;
        public const int CommandRouteCount = 3938;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 55;
        public const uint PROFILE_FOXY_HEAD_0_9_0 = 1266375369u;
        public const uint PROFILE_FOXY_0_6_0 = 1190304571u;
        public const uint PROFILE_FOXY_0_6_1 = 1173526952u;
        public const uint PROFILE_FOXY_0_7_0 = 1612016852u;
        public const uint PROFILE_FOXY_0_8_0 = 3464912213u;
        public const uint PROFILE_FOXY_0_9_0 = 3886624494u;
        public const uint PROFILE_HUMBLE_V1_HEAD_1_9_4 = 1920793017u;
        public const uint PROFILE_HUMBLE_0_10_0 = 2516920271u;
        public const uint PROFILE_HUMBLE_0_8_0 = 1324895238u;
        public const uint PROFILE_HUMBLE_0_9_1 = 3570721210u;
        public const uint PROFILE_HUMBLE_1_4_0 = 1633839325u;
        public const uint PROFILE_HUMBLE_1_5_0 = 1508325206u;
        public const uint PROFILE_HUMBLE_1_5_1 = 1525102825u;
        public const uint PROFILE_HUMBLE_1_6_0 = 3066256519u;
        public const uint PROFILE_HUMBLE_1_7_0 = 2956307872u;
        public const uint PROFILE_HUMBLE_1_8_0 = 353748297u;
        public const uint PROFILE_HUMBLE_1_9_0 = 775460578u;
        public const uint PROFILE_HUMBLE_1_9_1 = 792238197u;
        public const uint PROFILE_HUMBLE_1_9_3 = 758682959u;
        public const uint PROFILE_HUMBLE_1_9_4 = 708350102u;
        public const uint PROFILE_HUMBLE_2_0_0 = 3154917560u;
        public const uint PROFILE_HUMBLE_2_1_0 = 585670047u;
        public const uint PROFILE_JAZZY_V1_HEAD_1_9_4 = 2661580080u;
        public const uint PROFILE_JAZZY_1_8_0 = 3577699592u;
        public const uint PROFILE_JAZZY_1_9_0 = 998109487u;
        public const uint PROFILE_JAZZY_1_9_1 = 981331868u;
        public const uint PROFILE_JAZZY_1_9_3 = 1014887106u;
        public const uint PROFILE_JAZZY_1_9_4 = 930999011u;
        public const uint PROFILE_JAZZY_2_0_0 = 1436092777u;
        public const uint PROFILE_JAZZY_2_1_0 = 4005340290u;
        public const uint PROFILE_LYRICAL_V1_HEAD_1_9_4 = 84290u;
        public const uint PROFILE_LYRICAL_1_9_4 = 373838385u;
        public const uint PROFILE_MAIN_HEAD_0_10_0 = 284276998u;
        public const uint PROFILE_NOETIC_0_10_0 = 3574946932u;
        public const uint PROFILE_NOETIC_0_6_1 = 1762553342u;
        public const uint PROFILE_NOETIC_0_7_0 = 53611178u;
        public const uint PROFILE_NOETIC_0_8_0 = 2634148287u;
        public const uint PROFILE_NOETIC_0_9_0 = 3055860568u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 197772519u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 278190254u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 584285883u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 619031929u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT = 946705105u;
        public const uint WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST = 953873090u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND = 962767339u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE = 1358283133u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES = 1457557399u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND = 1733319775u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 1788634425u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1797818901u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS = 1860562381u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT = 1896446479u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES = 2162092298u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_MSG_MODE = 2190926896u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 2338475580u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND = 2454548332u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2710083051u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 2792403301u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL = 2814043129u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK = 2896592893u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL = 2917857312u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL = 3018271517u;
        public const uint WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE = 3423280686u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS = 3481344324u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL = 3495628699u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES = 3644633318u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS = 3998284360u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK = 4103074159u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 4120596831u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
        public const int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
        public const int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
        public const int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
        public const int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
        public const int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
        public const int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE = 0;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE = 9;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE = 3;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION = 5;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION = 6;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION = 7;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE = 10;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE = 8;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE = 2;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION = 4;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE = 1;
        public const int CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN = -1;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,";
                case 1: return ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 2; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasRoute(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return false;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (RouteChunk(i).Contains(needle)) return true;
            return false;
        }
        public static string RouteRole(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return null;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (FeedbackRouteChunk(i).Contains(needle)) return "feedback";
            for (int i = 0; i < 1; ++i) if (CommandRouteChunk(i).Contains(needle)) return "command";
            return null;
        }
        public static ulong AgpPageCount(ulong totalLen, uint pageCap) {
            if (totalLen == 0UL || pageCap == 0u) return 0UL;
            ulong c = pageCap;
            return (totalLen - 1UL) / c + 1UL;
        }
        public static string RtOpName(uint typeId) {
            return null;
        }

        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_flexiv_command_result")]
        public static extern uint RawCommandResult(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);

        public readonly uint MemoryIndex;
        public readonly ulong Capability;

        public RobotClient(uint memoryIndex = 0u, ulong capability = 0UL) {
            this.MemoryIndex = memoryIndex;
            this.Capability = capability;
        }

        public uint Version() => RawVersion();
        public uint Profile() => RawProfile();

        private delegate uint NativeCall(ulong arg0, uint mem, ulong s, ulong sl, ulong d, ulong dl, ulong w);

        private uint InvokeIo(ulong arg0, byte[] src, byte[] dst, out int writtenOut, NativeCall fn) {
            writtenOut = 0;
            if (this.MemoryIndex != 0) return 22u;
            int sLen = src == null ? 0 : src.Length;
            int dLen = dst == null ? 0 : dst.Length;
            IntPtr sPtr = Marshal.AllocHGlobal(Math.Max(1, sLen));
            IntPtr dPtr = Marshal.AllocHGlobal(Math.Max(1, dLen));
            IntPtr wPtr = Marshal.AllocHGlobal(8);
            try {
                if (sLen > 0) Marshal.Copy(src, 0, sPtr, sLen);
                Marshal.WriteInt64(wPtr, 0L);
                ulong sAddr = unchecked((ulong)sPtr.ToInt64());
                ulong dAddr = unchecked((ulong)dPtr.ToInt64());
                ulong wAddr = unchecked((ulong)wPtr.ToInt64());
                uint st = fn(arg0, this.MemoryIndex, sAddr, (ulong)sLen, dAddr, (ulong)dLen, wAddr);
                int got = (int)Marshal.ReadInt64(wPtr);
                writtenOut = got;
                if (got > 0 && dst != null) Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen));
                return st;
            } finally {
                Marshal.FreeHGlobal(wPtr);
                Marshal.FreeHGlobal(dPtr);
                Marshal.FreeHGlobal(sPtr);
            }
        }

        public uint EncodeWire(uint typeId, bool bigEndian, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (bigEndian ? BigEndianCdrFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawEncode);
        }

        public uint DecodeWire(uint typeId, bool rmwBuffer, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (rmwBuffer ? RmwBufferFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawDecode);
        }
        public uint FeedbackSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackSubmit);
        public uint FeedbackTake(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackTake);
        public uint CommandSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandSubmit);
        public uint CommandResult(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandResult);
        public uint SubmitCommandSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return CommandSubmit(env, dst, out written);
        }
        public uint SubmitFeedbackSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return FeedbackSubmit(env, dst, out written);
        }
        public uint EncodeObservationWire(ObservationRecord rec, uint typeId, bool bigEndian, byte[] dst, out int written) {
            written = 0;
            if (rec == null) return 22u;
            byte[] raw = new byte[rec.EncodedSize];
            int n = rec.Encode(raw);
            if (n <= 0) return 22u;
            return EncodeWire(typeId, bigEndian, raw, dst, out written);
        }
    }

    public sealed class AgpPage {
        public uint Flags; public ulong TotalLen; public uint PageOffset; public uint PageLen; public byte[] Payload;
        public static int Encode(uint flags, ulong totalLen, uint pageOffset, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if ((ulong)pageOffset + (ulong)plen > totalLen || dst == null || dst.Length < 24 + plen) return -1;
            dst[0] = 0x41; dst[1] = 0x47; dst[2] = 0x50; dst[3] = 0x01;
            for (int i = 0; i < 4; ++i) dst[4 + i] = (byte)((flags >> (i * 8)) & 0xffu);
            for (int i = 0; i < 8; ++i) dst[8 + i] = (byte)((totalLen >> (i * 8)) & 0xffUL);
            for (int i = 0; i < 4; ++i) dst[16 + i] = (byte)((pageOffset >> (i * 8)) & 0xffu);
            uint plU = unchecked((uint)plen);
            for (int i = 0; i < 4; ++i) dst[20 + i] = (byte)((plU >> (i * 8)) & 0xffu);
            if (plen > 0) Array.Copy(payload, 0, dst, 24, plen);
            return 24 + plen;
        }
        public static AgpPage Decode(byte[] frame) {
            if (frame == null || frame.Length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
            uint fl = 0u, off = 0u, pl = 0u; ulong tl = 0UL;
            for (int i = 0; i < 4; ++i) fl |= ((uint)frame[4 + i]) << (i * 8);
            for (int i = 0; i < 8; ++i) tl |= ((ulong)frame[8 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) off |= ((uint)frame[16 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) pl |= ((uint)frame[20 + i]) << (i * 8);
            if (24UL + (ulong)pl != (ulong)frame.Length || (ulong)off + (ulong)pl > tl) return null;
            byte[] pay = new byte[frame.Length - 24];
            if (pay.Length > 0) Array.Copy(frame, 24, pay, 0, pay.Length);
            return new AgpPage { Flags = fl, TotalLen = tl, PageOffset = off, PageLen = pl, Payload = pay };
        }
    }
    public static class DomainSpec {
        public const int DomainDof = 7;
        public const int DomainControlHz = 1000;
        public const int FLEXIV_MODE_IDLE = 0;
        public const int FLEXIV_MODE_RT_JOINT_POSITION = 1;
        public const int FLEXIV_MODE_RT_JOINT_TORQUE = 2;
        public const int FLEXIV_MODE_NRT_CARTESIAN = 4;
        public const int FLEXIV_MODE_NRT_PLAN_EXEC = 5;
        public const int FLEXIV_GRIPPER_MOVE = 1;
        public const int FLEXIV_GRIPPER_GRASP = 2;
        public const int FLEXIV_FAULT_NONE = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class FlexivOperationalModeCmd {
        public const int Magic = 1464994817;
        public int RdkModeCode;
        public int EnableDriveBit;
        public int ClearFaultBit;
        public int PlanIndexId;
        public int WatchdogMs;
        public static FlexivOperationalModeCmd Sample() {
            FlexivOperationalModeCmd r = new FlexivOperationalModeCmd();
            r.RdkModeCode = 2;
            r.EnableDriveBit = 1;
            r.ClearFaultBit = 1;
            r.PlanIndexId = 0;
            r.WatchdogMs = 100;
            return r;
        }
        public bool Validate() {
            if (RdkModeCode < 0 || RdkModeCode > 7) return false;
            if (EnableDriveBit < 0 || EnableDriveBit > 1) return false;
            if (ClearFaultBit < 0 || ClearFaultBit > 1) return false;
            if (PlanIndexId < 0 || PlanIndexId > 255) return false;
            if (WatchdogMs < 1 || WatchdogMs > 2000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RdkModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, EnableDriveBit);
            DomainSpec.WriteI32Le(outBuf, 12, ClearFaultBit);
            DomainSpec.WriteI32Le(outBuf, 16, PlanIndexId);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static FlexivOperationalModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FlexivOperationalModeCmd r = new FlexivOperationalModeCmd();
            r.RdkModeCode = DomainSpec.ReadI32Le(data, 4);
            r.EnableDriveBit = DomainSpec.ReadI32Le(data, 8);
            r.ClearFaultBit = DomainSpec.ReadI32Le(data, 12);
            r.PlanIndexId = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FlexivRtJointTorqueCmd {
        public const int Magic = 1464994818;
        public int ControlModeCode;
        public int AxisIndex;
        public int PosQMrad;
        public int TorqueMnm;
        public int MaxVelMradS;
        public static FlexivRtJointTorqueCmd Sample() {
            FlexivRtJointTorqueCmd r = new FlexivRtJointTorqueCmd();
            r.ControlModeCode = 2;
            r.AxisIndex = 3;
            r.PosQMrad = 400;
            r.TorqueMnm = 6500;
            r.MaxVelMradS = 1500;
            return r;
        }
        public bool Validate() {
            if (ControlModeCode < 1 || ControlModeCode > 3) return false;
            if (AxisIndex < 0 || AxisIndex > 6) return false;
            if (PosQMrad < -3142 || PosQMrad > 3142) return false;
            if (TorqueMnm < -120000 || TorqueMnm > 120000) return false;
            if (MaxVelMradS < 50 || MaxVelMradS > 4000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ControlModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 12, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, TorqueMnm);
            DomainSpec.WriteI32Le(outBuf, 20, MaxVelMradS);
            return 24;
        }
        public static FlexivRtJointTorqueCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FlexivRtJointTorqueCmd r = new FlexivRtJointTorqueCmd();
            r.ControlModeCode = DomainSpec.ReadI32Le(data, 4);
            r.AxisIndex = DomainSpec.ReadI32Le(data, 8);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 12);
            r.TorqueMnm = DomainSpec.ReadI32Le(data, 16);
            r.MaxVelMradS = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FlexivCartesianImpedanceCmd {
        public const int Magic = 1464994819;
        public int GripperOpCode;
        public int WidthUm;
        public int ForceLimitMn;
        public int TransStiffNM;
        public int DoPortMask;
        public static FlexivCartesianImpedanceCmd Sample() {
            FlexivCartesianImpedanceCmd r = new FlexivCartesianImpedanceCmd();
            r.GripperOpCode = 2;
            r.WidthUm = 42000;
            r.ForceLimitMn = 25000;
            r.TransStiffNM = 2500;
            r.DoPortMask = 1;
            return r;
        }
        public bool Validate() {
            if (GripperOpCode < 0 || GripperOpCode > 3) return false;
            if (WidthUm < 0 || WidthUm > 100000) return false;
            if (ForceLimitMn < 1000 || ForceLimitMn > 60000) return false;
            if (TransStiffNM < 100 || TransStiffNM > 10000) return false;
            if (DoPortMask < 0 || DoPortMask > 65535) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, WidthUm);
            DomainSpec.WriteI32Le(outBuf, 12, ForceLimitMn);
            DomainSpec.WriteI32Le(outBuf, 16, TransStiffNM);
            DomainSpec.WriteI32Le(outBuf, 20, DoPortMask);
            return 24;
        }
        public static FlexivCartesianImpedanceCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FlexivCartesianImpedanceCmd r = new FlexivCartesianImpedanceCmd();
            r.GripperOpCode = DomainSpec.ReadI32Le(data, 4);
            r.WidthUm = DomainSpec.ReadI32Le(data, 8);
            r.ForceLimitMn = DomainSpec.ReadI32Le(data, 12);
            r.TransStiffNM = DomainSpec.ReadI32Le(data, 16);
            r.DoPortMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FlexivRobotStatesTelemetry {
        public const int Magic = 1464994820;
        public int RdkModeCode;
        public int FaultStateBit;
        public int JointQMrad;
        public int ExtForceMn;
        public int DigitalInMask;
        public static FlexivRobotStatesTelemetry Sample() {
            FlexivRobotStatesTelemetry r = new FlexivRobotStatesTelemetry();
            r.RdkModeCode = 2;
            r.FaultStateBit = 0;
            r.JointQMrad = 398;
            r.ExtForceMn = 1250;
            r.DigitalInMask = 5;
            return r;
        }
        public bool Validate() {
            if (RdkModeCode < 0 || RdkModeCode > 7) return false;
            if (FaultStateBit < 0 || FaultStateBit > 1) return false;
            if (JointQMrad < -3142 || JointQMrad > 3142) return false;
            if (ExtForceMn < -200000 || ExtForceMn > 200000) return false;
            if (DigitalInMask < 0 || DigitalInMask > 65535) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RdkModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, FaultStateBit);
            DomainSpec.WriteI32Le(outBuf, 12, JointQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, ExtForceMn);
            DomainSpec.WriteI32Le(outBuf, 20, DigitalInMask);
            return 24;
        }
        public static FlexivRobotStatesTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FlexivRobotStatesTelemetry r = new FlexivRobotStatesTelemetry();
            r.RdkModeCode = DomainSpec.ReadI32Le(data, 4);
            r.FaultStateBit = DomainSpec.ReadI32Le(data, 8);
            r.JointQMrad = DomainSpec.ReadI32Le(data, 12);
            r.ExtForceMn = DomainSpec.ReadI32Le(data, 16);
            r.DigitalInMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FlexivModeLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FlexivModeLifecycleClient(RobotClient client) { Client = client; }
        public uint EnableAndSetRdkMode(FlexivOperationalModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FlexivRtTorqueMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FlexivRtTorqueMotionClient(RobotClient client) { Client = client; }
        public uint StreamJointTorqueCommand(FlexivRtJointTorqueCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FlexivCartesianGripperClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FlexivCartesianGripperClient(RobotClient client) { Client = client; }
        public uint SetCartesianStiffnessAndGripper(FlexivCartesianImpedanceCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FlexivRobotStatesClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FlexivRobotStatesClient(RobotClient client) { Client = client; }
        public uint DecodeRobotStatesAndDigitalIo(FlexivRobotStatesTelemetry cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitFeedbackSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MujocoDriverResult {
        public ulong RemoteStatus;
        public ulong BodyLen;
        public ulong EchoedSeq;
    }
    public static class MujocoProtocol {
        public const int SubmitBytes = 288;
        public const int ResultBytes = 40;
        public const ulong StatusOutOfRange = 13UL;
        public const int Nq = 7;
        public const int Nv = 7;
        public const int Nu = 7;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",flexiv_rdk,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasNativeGroup(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeGroupChunk(i).Contains(needle)) return true;
            return false;
        }
        private static readonly byte[] SubmitTemplate288 = new byte[]{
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
        };
        private static void WriteU64Le(byte[] b, int off, ulong v) {
            for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >> (i * 8)) & 0xffUL);
        }
        private static ulong ReadU64Le(byte[] b, int off) {
            ulong r = 0UL;
            for (int i = 0; i < 8; ++i) r |= ((ulong)b[off + i]) << (i * 8);
            return r;
        }
        public static bool AdmitTargetMrad(int angleMrad) {
            return angleMrad >= -1000 && angleMrad <= 1000;
        }
        public static int ComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
            long diff = (long)targetMrad - (long)qposMrad;
            long num = 2000L * diff - 100L * (long)qvelMradS;
            long q = num / 1000L;
            if (q > 1000L) return 1000;
            if (q < -1000L) return -1000;
            return (int)q;
        }
        public static int EncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 288 || !AdmitTargetMrad(angleMrad)) return -1;
            Array.Copy(SubmitTemplate288, 0, outBuf, 0, 288);
            WriteU64Le(outBuf, 0, seq);
            WriteU64Le(outBuf, 8, deadlineNs);
            WriteU64Le(outBuf, 32, seq);
            byte[] fb = BitConverter.GetBytes(((double)angleMrad) / 1000.0);
            if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
            Array.Copy(fb, 0, outBuf, 256, 8);
            WriteU64Le(outBuf, 280, deadlineNs);
            return 288;
        }
        public static MujocoDriverResult DecodeDriverResult(byte[] frame) {
            if (frame == null || frame.Length < 24) return null;
            return new MujocoDriverResult {
                RemoteStatus = ReadU64Le(frame, 0),
                BodyLen = ReadU64Le(frame, 8),
                EchoedSeq = ReadU64Le(frame, 16),
            };
        }
    }
}
