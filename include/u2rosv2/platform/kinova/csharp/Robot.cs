using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public uint FeedbackIdIdentifier;
        public uint JitterComm;
        public float Voltage;
        public float TemperatureMotor;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.FeedbackIdIdentifier = 1234u;
            rec.JitterComm = 150u;
            rec.Voltage = 47.5f;
            rec.TemperatureMotor = 42.25f;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.FeedbackIdIdentifier = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[1])) return null;
            rec.JitterComm = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 7, 0, out bits, out rec.positions[2])) return null;
            rec.Voltage = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 8, 0, out bits, out rec.positions[3])) return null;
            rec.TemperatureMotor = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.FeedbackIdIdentifier);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 8 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.JitterComm);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 28 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.Voltage);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            int at3 = wire == null ? 32 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.TemperatureMotor);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 4); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.kinova.v1";
        public const uint DefaultVersion = 518u;
        public const uint DefaultProfileId = 1530776326u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 55;
        public const int WireTypeCount = 55;
        public const int OfficialRecordCount = 55;
        public const int OfficialConstantCount = 22;
        public const int RouteCount = 11489;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 1921;
        public const int CommandRouteCount = 9568;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 601;
        public const uint PROFILE_JACO_1_0_0_1_0_0 = 996754363u;
        public const uint PROFILE_JACO_1_0_1_1_0_1 = 4252020531u;
        public const uint PROFILE_JACO_INDIGO_0_0_1 = 2517841796u;
        public const uint PROFILE_JACO_JACO_0_0_1_0_0_1 = 1537690239u;
        public const uint PROFILE_JACO_KINETIC_0_0_1 = 1110659435u;
        public const uint PROFILE_JACO_MELODIC_0_0_1 = 2070572997u;
        public const uint PROFILE_JACO_NOETIC_0_0_1 = 1004187800u;
        public const uint PROFILE_JACO_V1_1_0_1_1_0 = 2626538407u;
        public const uint PROFILE_JACO_V1_1_1_1_1_1 = 3778592903u;
        public const uint PROFILE_JACO_V1_2_1_1_2_1 = 237490063u;
        public const uint PROFILE_KORTEX_2_0_0 = 1316056010u;
        public const uint PROFILE_KORTEX_2_1_0 = 894343729u;
        public const uint PROFILE_KORTEX_2_2_0 = 2764038676u;
        public const uint PROFILE_KORTEX_2_3_0 = 2342326395u;
        public const uint PROFILE_KORTEX_2_5_0 = 161479101u;
        public const uint PROFILE_KORTEX_2_6_0 = 3631379712u;
        public const uint PROFILE_KORTEX_2_7_0 = 3762116711u;
        public const uint PROFILE_KORTEX_2_8_0 = 3618856002u;
        public const uint PROFILE_KORTEX_3_2_0 = 654712647u;
        public const uint PROFILE_KORTEX_3_3_0 = 544764000u;
        public const uint PROFILE_KORTEX_3_4_0 = 4250127377u;
        public const uint PROFILE_LINK6_HUMBLE_1_0_0 = 1324670092u;
        public const uint PROFILE_LINK6_JAZZY_1_0_0 = 1330559455u;
        public const uint PROFILE_MOVO_KINETIC_1_0_0 = 1002977135u;
        public const uint PROFILE_MOVO_MASTER_1_0_0 = 551253184u;
        public const uint PROFILE_MOVO_V1_0_0_1_0_0 = 395688067u;
        public const uint PROFILE_MOVO_V1_1_0_1_1_0 = 1701847651u;
        public const uint PROFILE_ROS1_1_1_4_1_1_4 = 2728073951u;
        public const uint PROFILE_ROS1_KINETIC_2_2_2 = 233354514u;
        public const uint PROFILE_ROS1_MELODIC_2_2_2 = 3908212288u;
        public const uint PROFILE_ROS1_NOETIC_2_2_2 = 1737363909u;
        public const uint PROFILE_ROS1_V1_1_6_1_1_6 = 1224086875u;
        public const uint PROFILE_ROS1_V2_0_0_2_0_0 = 2412909835u;
        public const uint PROFILE_ROS1_V2_1_0_2_1_0 = 3121615379u;
        public const uint PROFILE_ROS1_V2_1_1_2_1_1 = 1120935907u;
        public const uint PROFILE_ROS1_V2_2_0_2_2_0 = 523281883u;
        public const uint PROFILE_ROS1_V2_2_1_2_2_1 = 1445346019u;
        public const uint PROFILE_ROS1_V2_2_2_2_2_2 = 3150080011u;
        public const uint PROFILE_ROS1_V2_3_0_2_3_0 = 3458421539u;
        public const uint PROFILE_ROS1_V2_5_2_2_5_2 = 3913900867u;
        public const uint PROFILE_ROS2_0_1_0_0_1_0 = 1953192282u;
        public const uint PROFILE_ROS2_0_2_0_0_2_0 = 2493831218u;
        public const uint PROFILE_ROS2_0_2_1_0_2_1 = 532909482u;
        public const uint PROFILE_ROS2_0_2_2_0_2_2 = 1078484162u;
        public const uint PROFILE_ROS2_0_2_3_0_2_3 = 3236675610u;
        public const uint PROFILE_ROS2_0_2_4_0_2_4 = 3299391026u;
        public const uint PROFILE_ROS2_0_2_5_0_2_5 = 462246282u;
        public const uint PROFILE_ROS2_0_2_6_0_2_6 = 1379672706u;
        public const uint PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 = 957899054u;
        public const uint PROFILE_ROS2_HUMBLE_0_2_3 = 3128152166u;
        public const uint PROFILE_ROS2_JAZZY_0_2_6 = 1530776326u;
        public const uint PROFILE_ROS2_MAIN_0_2_5 = 826630046u;
        public const uint PROFILE_VISION1_1_1_4_1_1_4 = 3432281237u;
        public const uint PROFILE_VISION1_MASTER_1_0_0 = 2160365658u;
        public const uint PROFILE_VISION2_ROS2_1_0_0 = 1004327165u;
        public const uint WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL = 73513993u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST = 384301588u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE = 676667939u;
        public const uint WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST = 828386813u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE = 966192562u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT = 1954551322u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST = 2795060334u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL = 2875813468u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE = 2989102479u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK = 3026667480u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE = 3604609272u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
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

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/action/ParallelGripperCommand_Feedback,control_msgs/action/ParallelGripperCommand_FeedbackMessage,control_msgs/action/ParallelGripperCommand_GetResult_Request,control_msgs/action/ParallelGripperCommand_GetResult_Response,control_msgs/action/ParallelGripperCommand_Goal,control_msgs/action/ParallelGripperCommand_Result,control_msgs/action/ParallelGripperCommand_SendGoal_Request,control_msgs/action/ParallelGripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,example_interfaces/msg/Bool,";
                case 1: return ",example_interfaces/srv/Trigger_Request,example_interfaces/srv/Trigger_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,sensor_msgs/msg/JointState,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kinova_command_result")]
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
        public const int KORTEX_SERVO_SINGLE_LEVEL = 2;
        public const int KORTEX_SERVO_LOW_LEVEL = 3;
        public const int KORTEX_ARM_READY = 3;
        public const int KORTEX_FAULT_CLEAR = 1;
        public const int KORTEX_CTRL_POSITION = 1;
        public const int KORTEX_CTRL_TORQUE = 3;
        public const int KORTEX_GRIPPER_POSITION = 3;
        public const int KORTEX_TOOL_TWIST = 2;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class KortexServoingModeCmd {
        public const int Magic = 1464995841;
        public int ServoingModeCode;
        public int CtrlModeCode;
        public int ClearFaultsBit;
        public int BrakeEngageBit;
        public int SessionId;
        public static KortexServoingModeCmd Sample() {
            KortexServoingModeCmd r = new KortexServoingModeCmd();
            r.ServoingModeCode = 3;
            r.CtrlModeCode = 1;
            r.ClearFaultsBit = 1;
            r.BrakeEngageBit = 0;
            r.SessionId = 100;
            return r;
        }
        public bool Validate() {
            if (ServoingModeCode < 0 || ServoingModeCode > 4) return false;
            if (CtrlModeCode < 0 || CtrlModeCode > 4) return false;
            if (ClearFaultsBit < 0 || ClearFaultsBit > 1) return false;
            if (BrakeEngageBit < 0 || BrakeEngageBit > 1) return false;
            if (SessionId < 1 || SessionId > 99999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ServoingModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, ClearFaultsBit);
            DomainSpec.WriteI32Le(outBuf, 16, BrakeEngageBit);
            DomainSpec.WriteI32Le(outBuf, 20, SessionId);
            return 24;
        }
        public static KortexServoingModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KortexServoingModeCmd r = new KortexServoingModeCmd();
            r.ServoingModeCode = DomainSpec.ReadI32Le(data, 4);
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 8);
            r.ClearFaultsBit = DomainSpec.ReadI32Le(data, 12);
            r.BrakeEngageBit = DomainSpec.ReadI32Le(data, 16);
            r.SessionId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KortexCyclicActuatorCmd {
        public const int Magic = 1464995842;
        public int ActuatorIdx;
        public int CmdFlags;
        public int PositionMdeg;
        public int VelocityMdegS;
        public int TorqueMnm;
        public static KortexCyclicActuatorCmd Sample() {
            KortexCyclicActuatorCmd r = new KortexCyclicActuatorCmd();
            r.ActuatorIdx = 2;
            r.CmdFlags = 1;
            r.PositionMdeg = 90000;
            r.VelocityMdegS = 12000;
            r.TorqueMnm = 4200;
            return r;
        }
        public bool Validate() {
            if (ActuatorIdx < 0 || ActuatorIdx > 6) return false;
            if (CmdFlags < 0 || CmdFlags > 15) return false;
            if (PositionMdeg < 0 || PositionMdeg > 360000) return false;
            if (VelocityMdegS < -80000 || VelocityMdegS > 80000) return false;
            if (TorqueMnm < -50000 || TorqueMnm > 50000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ActuatorIdx);
            DomainSpec.WriteI32Le(outBuf, 8, CmdFlags);
            DomainSpec.WriteI32Le(outBuf, 12, PositionMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, VelocityMdegS);
            DomainSpec.WriteI32Le(outBuf, 20, TorqueMnm);
            return 24;
        }
        public static KortexCyclicActuatorCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KortexCyclicActuatorCmd r = new KortexCyclicActuatorCmd();
            r.ActuatorIdx = DomainSpec.ReadI32Le(data, 4);
            r.CmdFlags = DomainSpec.ReadI32Le(data, 8);
            r.PositionMdeg = DomainSpec.ReadI32Le(data, 12);
            r.VelocityMdegS = DomainSpec.ReadI32Le(data, 16);
            r.TorqueMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KortexGripperFingerCmd {
        public const int Magic = 1464995843;
        public int GripperModeCode;
        public int FingerId;
        public int PositionPermille;
        public int SpeedPermille;
        public int ForcePermille;
        public static KortexGripperFingerCmd Sample() {
            KortexGripperFingerCmd r = new KortexGripperFingerCmd();
            r.GripperModeCode = 3;
            r.FingerId = 0;
            r.PositionPermille = 480;
            r.SpeedPermille = 500;
            r.ForcePermille = 350;
            return r;
        }
        public bool Validate() {
            if (GripperModeCode < 1 || GripperModeCode > 3) return false;
            if (FingerId < 0 || FingerId > 1) return false;
            if (PositionPermille < 0 || PositionPermille > 1000) return false;
            if (SpeedPermille < 0 || SpeedPermille > 1000) return false;
            if (ForcePermille < 0 || ForcePermille > 1000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, FingerId);
            DomainSpec.WriteI32Le(outBuf, 12, PositionPermille);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedPermille);
            DomainSpec.WriteI32Le(outBuf, 20, ForcePermille);
            return 24;
        }
        public static KortexGripperFingerCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KortexGripperFingerCmd r = new KortexGripperFingerCmd();
            r.GripperModeCode = DomainSpec.ReadI32Le(data, 4);
            r.FingerId = DomainSpec.ReadI32Le(data, 8);
            r.PositionPermille = DomainSpec.ReadI32Le(data, 12);
            r.SpeedPermille = DomainSpec.ReadI32Le(data, 16);
            r.ForcePermille = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KortexCyclicTelemetry {
        public const int Magic = 1464995844;
        public int ArmStateCode;
        public int BusVoltageMv;
        public int ActuatorPosMdeg;
        public int MotorCurrentMa;
        public int FaultBankA;
        public static KortexCyclicTelemetry Sample() {
            KortexCyclicTelemetry r = new KortexCyclicTelemetry();
            r.ArmStateCode = 3;
            r.BusVoltageMv = 24100;
            r.ActuatorPosMdeg = 89980;
            r.MotorCurrentMa = 1450;
            r.FaultBankA = 0;
            return r;
        }
        public bool Validate() {
            if (ArmStateCode < 0 || ArmStateCode > 8) return false;
            if (BusVoltageMv < 18000 || BusVoltageMv > 29000) return false;
            if (ActuatorPosMdeg < 0 || ActuatorPosMdeg > 360000) return false;
            if (MotorCurrentMa < -10000 || MotorCurrentMa > 10000) return false;
            if (FaultBankA < 0 || FaultBankA > 65535) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ArmStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, BusVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 12, ActuatorPosMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, MotorCurrentMa);
            DomainSpec.WriteI32Le(outBuf, 20, FaultBankA);
            return 24;
        }
        public static KortexCyclicTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KortexCyclicTelemetry r = new KortexCyclicTelemetry();
            r.ArmStateCode = DomainSpec.ReadI32Le(data, 4);
            r.BusVoltageMv = DomainSpec.ReadI32Le(data, 8);
            r.ActuatorPosMdeg = DomainSpec.ReadI32Le(data, 12);
            r.MotorCurrentMa = DomainSpec.ReadI32Le(data, 16);
            r.FaultBankA = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KortexBaseConfigClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KortexBaseConfigClient(RobotClient client) { Client = client; }
        public uint ConfigureServoingAndFaults(KortexServoingModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KortexBaseCyclicClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KortexBaseCyclicClient(RobotClient client) { Client = client; }
        public uint RefreshCyclicActuatorCmd(KortexCyclicActuatorCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KortexGripperClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KortexGripperClient(RobotClient client) { Client = client; }
        public uint SendGripperCommand(KortexGripperFingerCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KortexFeedbackTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KortexFeedbackTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeActuatorCyclicFeedback(KortexCyclicTelemetry cmd, byte[] dst, out int written) {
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
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",kinova_classic,kinova_cyclic,vendor_native,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 12; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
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
