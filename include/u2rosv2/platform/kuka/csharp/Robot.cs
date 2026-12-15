using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public byte CycleTime;
        public bool DrivesPowered;
        public bool GuardStop;
        public byte OperationMode;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.CycleTime = (byte)(2);
            rec.DrivesPowered = true;
            rec.GuardStop = false;
            rec.OperationMode = (byte)(3);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 0, out bits, out rec.positions[0])) return null;
            rec.CycleTime = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 0, out bits, out rec.positions[1])) return null;
            rec.DrivesPowered = bits != 0UL;
            if (!Observation.ProjectAt(data, data.Length, 1, 4, 0, out bits, out rec.positions[2])) return null;
            rec.GuardStop = bits != 0UL;
            if (!Observation.ProjectAt(data, data.Length, 1, 7, 0, out bits, out rec.positions[3])) return null;
            rec.OperationMode = unchecked((byte)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 5 : positions[0];
            dst[at0] = unchecked((byte)this.CycleTime);
            int at1 = wire == null ? 6 : positions[1];
            dst[at1] = this.DrivesPowered ? (byte)1 : (byte)0;
            int at2 = wire == null ? 8 : positions[2];
            dst[at2] = this.GuardStop ? (byte)1 : (byte)0;
            int at3 = wire == null ? 11 : positions[3];
            dst[at3] = unchecked((byte)this.OperationMode);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.kuka.v1";
        public const uint DefaultVersion = 131072u;
        public const uint DefaultProfileId = 1645821729u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 104;
        public const int WireTypeCount = 67;
        public const int OfficialRecordCount = 67;
        public const int OfficialConstantCount = 76;
        public const int RouteCount = 3575;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 1850;
        public const int CommandRouteCount = 1725;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 24;
        public const uint PROFILE_EAC_HEAD_2_0_0 = 1769215551u;
        public const uint PROFILE_EAC_1_3_0 = 2434008114u;
        public const uint PROFILE_EAC_1_3_1 = 2450785733u;
        public const uint PROFILE_EAC_1_4_0 = 2722190991u;
        public const uint PROFILE_EAC_1_4_1 = 2705413372u;
        public const uint PROFILE_EAC_2_0_0 = 4204571414u;
        public const uint PROFILE_FRI_1_11_0 = 2677494039u;
        public const uint PROFILE_FRI_1_13_0 = 1234734253u;
        public const uint PROFILE_FRI_1_14_0 = 3837293828u;
        public const uint PROFILE_FRI_1_15_0 = 3405135787u;
        public const uint PROFILE_FRI_1_16_0 = 2389311162u;
        public const uint PROFILE_FRI_1_17_0 = 4125476705u;
        public const uint PROFILE_FRI_2_5_0 = 513508745u;
        public const uint PROFILE_FRI_2_6_0 = 240891340u;
        public const uint PROFILE_FRI_2_7_0 = 1956268531u;
        public const uint PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201u;
        public const uint PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452u;
        public const uint PROFILE_IIQKA_OS2_2_0_0 = 1645821729u;
        public const uint PROFILE_IIWA_MOVEIT_1_4_0 = 260836321u;
        public const uint PROFILE_IIWA_1_1_0 = 2635446719u;
        public const uint PROFILE_IIWA_1_2_0 = 3756711566u;
        public const uint PROFILE_IIWA_1_2_5 = 3840599661u;
        public const uint PROFILE_IIWA_1_3_0 = 1187464053u;
        public const uint PROFILE_IIWA_2_3_1 = 51942631u;
        public const uint PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860u;
        public const uint PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567u;
        public const uint PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338u;
        public const uint PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448u;
        public const uint PROFILE_KROSHU_0_0_1 = 2108413734u;
        public const uint PROFILE_KROSHU_0_0_2 = 2091636115u;
        public const uint PROFILE_KROSHU_0_0_3 = 2074858496u;
        public const uint PROFILE_KROSHU_0_0_4 = 2192301829u;
        public const uint PROFILE_KROSHU_0_0_5 = 2175524210u;
        public const uint PROFILE_KROSHU_0_0_6 = 2158746591u;
        public const uint PROFILE_KROSHU_0_0_7 = 2141968972u;
        public const uint PROFILE_KROSHU_0_9_0 = 2402084634u;
        public const uint PROFILE_KROSHU_0_9_1 = 2418862253u;
        public const uint PROFILE_KROSHU_0_9_2 = 2368529396u;
        public const uint PROFILE_KROSHU_1_0_0 = 1859239526u;
        public const uint PROFILE_KROSHU_1_1_0 = 1974411053u;
        public const uint PROFILE_KROSHU_2_0_0 = 3283853459u;
        public const uint PROFILE_KSS_EKI_2_0_0 = 3967730588u;
        public const uint PROFILE_KSS_MXA_2_0_0 = 573768899u;
        public const uint PROFILE_KSS_RSI_2_0_0 = 589044077u;
        public const uint PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930u;
        public const uint PROFILE_LBR_FOXY_1_1_3 = 2059532327u;
        public const uint PROFILE_LBR_FOXY_1_1_5 = 2025977089u;
        public const uint PROFILE_LBR_GALACTIC_1_0_0 = 1249361429u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059u;
        public const uint PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854u;
        public const uint PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473u;
        public const uint PROFILE_LBR_HUMBLE_1_2_0 = 2269821660u;
        public const uint PROFILE_LBR_HUMBLE_1_2_1 = 2286599279u;
        public const uint PROFILE_LBR_HUMBLE_1_2_2 = 2303376898u;
        public const uint PROFILE_LBR_HUMBLE_1_2_3 = 2320154517u;
        public const uint PROFILE_LBR_HUMBLE_1_2_4 = 2202711184u;
        public const uint PROFILE_LBR_HUMBLE_1_2_5 = 2219488803u;
        public const uint PROFILE_LBR_HUMBLE_1_3_0 = 3995541443u;
        public const uint PROFILE_LBR_HUMBLE_1_3_1 = 3978763824u;
        public const uint PROFILE_LBR_HUMBLE_1_4_0 = 2246852190u;
        public const uint PROFILE_LBR_HUMBLE_1_4_1 = 2263629809u;
        public const uint PROFILE_LBR_HUMBLE_1_4_2 = 2213296952u;
        public const uint PROFILE_LBR_HUMBLE_1_4_3 = 2230074571u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621u;
        public const uint PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428u;
        public const uint PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270u;
        public const uint PROFILE_LBR_MELODIC_0_0_0 = 3308160899u;
        public const uint PROFILE_LBR_NOETIC_0_0_0 = 2698457472u;
        public const uint PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497u;
        public const uint PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589u;
        public const uint PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702u;
        public const uint PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798u;
        public const uint PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664u;
        public const uint PROFILE_YOUBOT_1_0_0 = 3468441526u;
        public const uint PROFILE_YOUBOT_1_1_0 = 3573167293u;
        public const uint PROFILE_YOUBOT_1_1_1 = 3556389674u;
        public const uint PROFILE_YOUBOT_1_1_2 = 3539612055u;
        public const uint PROFILE_YOUBOT_1_1_3 = 3522834436u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
        public const uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070u;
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
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3;
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4;
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2;
        public const int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15;
        public const int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50;
        public const int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,";
                case 1: return ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/eac/MotionStateExternal,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_kuka_command_result")]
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
        public const int KUKA_FRI_SESSION_IDLE = 1;
        public const int KUKA_FRI_MONITORING_READY = 2;
        public const int KUKA_FRI_COMMANDING_WAIT = 3;
        public const int KUKA_FRI_COMMANDING_ACTIVE = 4;
        public const int KUKA_CTRL_POSITION = 10;
        public const int KUKA_CTRL_JOINT_IMPEDANCE = 20;
        public const int KUKA_SAFETY_NORMAL = 0;
        public const int KUKA_DRIVES_ENABLE = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class KukaFriSessionModeCmd {
        public const int Magic = 1464996097;
        public int SessionStateReq;
        public int CtrlModeCode;
        public int DrivesEnableBit;
        public int SafetyAckBit;
        public int SampleRateMs;
        public static KukaFriSessionModeCmd Sample() {
            KukaFriSessionModeCmd r = new KukaFriSessionModeCmd();
            r.SessionStateReq = 4;
            r.CtrlModeCode = 20;
            r.DrivesEnableBit = 1;
            r.SafetyAckBit = 1;
            r.SampleRateMs = 1;
            return r;
        }
        public bool Validate() {
            if (SessionStateReq < 1 || SessionStateReq > 5) return false;
            if (CtrlModeCode < 10 || CtrlModeCode > 30) return false;
            if (DrivesEnableBit < 0 || DrivesEnableBit > 1) return false;
            if (SafetyAckBit < 0 || SafetyAckBit > 1) return false;
            if (SampleRateMs < 1 || SampleRateMs > 20) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SessionStateReq);
            DomainSpec.WriteI32Le(outBuf, 8, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, DrivesEnableBit);
            DomainSpec.WriteI32Le(outBuf, 16, SafetyAckBit);
            DomainSpec.WriteI32Le(outBuf, 20, SampleRateMs);
            return 24;
        }
        public static KukaFriSessionModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KukaFriSessionModeCmd r = new KukaFriSessionModeCmd();
            r.SessionStateReq = DomainSpec.ReadI32Le(data, 4);
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 8);
            r.DrivesEnableBit = DomainSpec.ReadI32Le(data, 12);
            r.SafetyAckBit = DomainSpec.ReadI32Le(data, 16);
            r.SampleRateMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KukaFriJointTorqueCmd {
        public const int Magic = 1464996098;
        public int AxisIndex;
        public int PosQMrad;
        public int StiffnessNmRad;
        public int DampingPermille;
        public int TorqueOverlayMnm;
        public static KukaFriJointTorqueCmd Sample() {
            KukaFriJointTorqueCmd r = new KukaFriJointTorqueCmd();
            r.AxisIndex = 3;
            r.PosQMrad = 500;
            r.StiffnessNmRad = 450;
            r.DampingPermille = 700;
            r.TorqueOverlayMnm = 8000;
            return r;
        }
        public bool Validate() {
            if (AxisIndex < 0 || AxisIndex > 6) return false;
            if (PosQMrad < -2967 || PosQMrad > 2967) return false;
            if (StiffnessNmRad < 0 || StiffnessNmRad > 3000) return false;
            if (DampingPermille < 0 || DampingPermille > 1000) return false;
            if (TorqueOverlayMnm < -176000 || TorqueOverlayMnm > 176000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 8, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 12, StiffnessNmRad);
            DomainSpec.WriteI32Le(outBuf, 16, DampingPermille);
            DomainSpec.WriteI32Le(outBuf, 20, TorqueOverlayMnm);
            return 24;
        }
        public static KukaFriJointTorqueCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KukaFriJointTorqueCmd r = new KukaFriJointTorqueCmd();
            r.AxisIndex = DomainSpec.ReadI32Le(data, 4);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 8);
            r.StiffnessNmRad = DomainSpec.ReadI32Le(data, 12);
            r.DampingPermille = DomainSpec.ReadI32Le(data, 16);
            r.TorqueOverlayMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KukaRsiCartesianCmd {
        public const int Magic = 1464996099;
        public int RsiFrameId;
        public int DxUm;
        public int DyUm;
        public int DzUm;
        public int KrcDoutMask;
        public static KukaRsiCartesianCmd Sample() {
            KukaRsiCartesianCmd r = new KukaRsiCartesianCmd();
            r.RsiFrameId = 42;
            r.DxUm = 1200;
            r.DyUm = -500;
            r.DzUm = 800;
            r.KrcDoutMask = 1;
            return r;
        }
        public bool Validate() {
            if (RsiFrameId < 1 || RsiFrameId > 99999) return false;
            if (DxUm < -50000 || DxUm > 50000) return false;
            if (DyUm < -50000 || DyUm > 50000) return false;
            if (DzUm < -50000 || DzUm > 50000) return false;
            if (KrcDoutMask < 0 || KrcDoutMask > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RsiFrameId);
            DomainSpec.WriteI32Le(outBuf, 8, DxUm);
            DomainSpec.WriteI32Le(outBuf, 12, DyUm);
            DomainSpec.WriteI32Le(outBuf, 16, DzUm);
            DomainSpec.WriteI32Le(outBuf, 20, KrcDoutMask);
            return 24;
        }
        public static KukaRsiCartesianCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KukaRsiCartesianCmd r = new KukaRsiCartesianCmd();
            r.RsiFrameId = DomainSpec.ReadI32Le(data, 4);
            r.DxUm = DomainSpec.ReadI32Le(data, 8);
            r.DyUm = DomainSpec.ReadI32Le(data, 12);
            r.DzUm = DomainSpec.ReadI32Le(data, 16);
            r.KrcDoutMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KukaFriMonitorTelemetry {
        public const int Magic = 1464996100;
        public int SessionStateCode;
        public int TrackingPerfPct;
        public int MeasQMrad;
        public int ExtTauMnm;
        public int KssDrivesOnBit;
        public static KukaFriMonitorTelemetry Sample() {
            KukaFriMonitorTelemetry r = new KukaFriMonitorTelemetry();
            r.SessionStateCode = 4;
            r.TrackingPerfPct = 98;
            r.MeasQMrad = 499;
            r.ExtTauMnm = 650;
            r.KssDrivesOnBit = 1;
            return r;
        }
        public bool Validate() {
            if (SessionStateCode < 1 || SessionStateCode > 5) return false;
            if (TrackingPerfPct < 0 || TrackingPerfPct > 100) return false;
            if (MeasQMrad < -2967 || MeasQMrad > 2967) return false;
            if (ExtTauMnm < -176000 || ExtTauMnm > 176000) return false;
            if (KssDrivesOnBit < 0 || KssDrivesOnBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, SessionStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, TrackingPerfPct);
            DomainSpec.WriteI32Le(outBuf, 12, MeasQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, ExtTauMnm);
            DomainSpec.WriteI32Le(outBuf, 20, KssDrivesOnBit);
            return 24;
        }
        public static KukaFriMonitorTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            KukaFriMonitorTelemetry r = new KukaFriMonitorTelemetry();
            r.SessionStateCode = DomainSpec.ReadI32Le(data, 4);
            r.TrackingPerfPct = DomainSpec.ReadI32Le(data, 8);
            r.MeasQMrad = DomainSpec.ReadI32Le(data, 12);
            r.ExtTauMnm = DomainSpec.ReadI32Le(data, 16);
            r.KssDrivesOnBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class KukaFriSessionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KukaFriSessionClient(RobotClient client) { Client = client; }
        public uint ConfigureFriSessionMode(KukaFriSessionModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KukaFriJointOverlayClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KukaFriJointOverlayClient(RobotClient client) { Client = client; }
        public uint SendFriJointImpedanceCmd(KukaFriJointTorqueCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KukaRsiCartesianIoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KukaRsiCartesianIoClient(RobotClient client) { Client = client; }
        public uint SendRsiCartesianCorr(KukaRsiCartesianCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class KukaFriMonitorClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public KukaFriMonitorClient(RobotClient client) { Client = client; }
        public uint ReadKssAndFriTelemetry(KukaFriMonitorTelemetry cmd, byte[] dst, out int written) {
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
                case 0: return ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",vendor_native,";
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
