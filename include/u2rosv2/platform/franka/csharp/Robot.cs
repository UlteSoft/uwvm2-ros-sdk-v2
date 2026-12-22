using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[5];
        public double Position;
        public double DesiredPosition;
        public double CommandedPosition;
        public double CommandedVelocity;
        public double CommandedAcceleration;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Position = -1.0;
            rec.DesiredPosition = 1.0;
            rec.CommandedPosition = -1.0;
            rec.CommandedVelocity = -0.0625;
            rec.CommandedAcceleration = -0.25;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 1, out bits, out rec.positions[0])) return null;
            rec.Position = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 1, out bits, out rec.positions[1])) return null;
            rec.DesiredPosition = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 1, out bits, out rec.positions[2])) return null;
            rec.CommandedPosition = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 3, 1, out bits, out rec.positions[3])) return null;
            rec.CommandedVelocity = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 4, 1, out bits, out rec.positions[4])) return null;
            rec.CommandedAcceleration = BitConverter.ToDouble(BitConverter.GetBytes(bits), 0);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 12 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Position);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 8);
            int at1 = wire == null ? 28 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.DesiredPosition);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 8);
            int at2 = wire == null ? 44 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.CommandedPosition);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 8);
            int at3 = wire == null ? 60 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.CommandedVelocity);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at3, 8);
            int at4 = wire == null ? 76 : positions[4];
            { byte[] fb = BitConverter.GetBytes(this.CommandedAcceleration);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at4, 8); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at4, 8);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.franka.v1";
        public const uint DefaultVersion = 198145u;
        public const uint DefaultProfileId = 2696821091u;
        public const bool HasProfile = true;
        public const bool HasRt = true;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 121;
        public const int WireTypeCount = 172;
        public const int OfficialRecordCount = 200;
        public const int OfficialConstantCount = 89;
        public const int RouteCount = 13431;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 2039;
        public const int CommandRouteCount = 11392;
        public const int RtOpCount = 14;
        public const int NativeMethodCount = 122;
        public const uint PROFILE_LIBFRANKA_0_1_0 = 3150428748u;
        public const uint PROFILE_LIBFRANKA_0_10_0 = 2160523800u;
        public const uint PROFILE_LIBFRANKA_0_11_0 = 1738811519u;
        public const uint PROFILE_LIBFRANKA_0_12_0 = 2860076366u;
        public const uint PROFILE_LIBFRANKA_0_12_1 = 2876853985u;
        public const uint PROFILE_LIBFRANKA_0_13_0 = 290828853u;
        public const uint PROFILE_LIBFRANKA_0_13_1 = 274051234u;
        public const uint PROFILE_LIBFRANKA_0_13_2 = 257273615u;
        public const uint PROFILE_LIBFRANKA_0_13_3 = 240495996u;
        public const uint PROFILE_LIBFRANKA_0_13_4 = 223718377u;
        public const uint PROFILE_LIBFRANKA_0_13_5 = 206940758u;
        public const uint PROFILE_LIBFRANKA_0_13_6 = 190163139u;
        public const uint PROFILE_LIBFRANKA_0_14_0 = 2893388428u;
        public const uint PROFILE_LIBFRANKA_0_14_1 = 2910166047u;
        public const uint PROFILE_LIBFRANKA_0_14_2 = 2926943666u;
        public const uint PROFILE_LIBFRANKA_0_15_0 = 313798323u;
        public const uint PROFILE_LIBFRANKA_0_15_1 = 297020704u;
        public const uint PROFILE_LIBFRANKA_0_15_2 = 347353561u;
        public const uint PROFILE_LIBFRANKA_0_15_3 = 330575942u;
        public const uint PROFILE_LIBFRANKA_0_16_0 = 3587718114u;
        public const uint PROFILE_LIBFRANKA_0_16_1 = 3604495733u;
        public const uint PROFILE_LIBFRANKA_0_17_0 = 3166005833u;
        public const uint PROFILE_LIBFRANKA_0_18_0 = 1473598112u;
        public const uint PROFILE_LIBFRANKA_0_18_1 = 1490375731u;
        public const uint PROFILE_LIBFRANKA_0_18_2 = 1507153350u;
        public const uint PROFILE_LIBFRANKA_0_19_0 = 1583546759u;
        public const uint PROFILE_LIBFRANKA_0_2_0 = 3423046153u;
        public const uint PROFILE_LIBFRANKA_0_20_0 = 248562299u;
        public const uint PROFILE_LIBFRANKA_0_20_1 = 231784680u;
        public const uint PROFILE_LIBFRANKA_0_20_2 = 282117537u;
        public const uint PROFILE_LIBFRANKA_0_20_3 = 265339918u;
        public const uint PROFILE_LIBFRANKA_0_20_4 = 315672775u;
        public const uint PROFILE_LIBFRANKA_0_20_5 = 298895156u;
        public const uint PROFILE_LIBFRANKA_0_21_0 = 670274580u;
        public const uint PROFILE_LIBFRANKA_0_21_1 = 687052199u;
        public const uint PROFILE_LIBFRANKA_0_21_2 = 703829818u;
        public const uint PROFILE_LIBFRANKA_0_21_3 = 720607437u;
        public const uint PROFILE_LIBFRANKA_0_3_0 = 3844758434u;
        public const uint PROFILE_LIBFRANKA_0_4_0 = 1995851839u;
        public const uint PROFILE_LIBFRANKA_0_5_0 = 2417564120u;
        public const uint PROFILE_LIBFRANKA_0_6_0 = 547869173u;
        public const uint PROFILE_LIBFRANKA_0_7_0 = 3117116686u;
        public const uint PROFILE_LIBFRANKA_0_7_1 = 3133894305u;
        public const uint PROFILE_LIBFRANKA_0_8_0 = 2568228827u;
        public const uint PROFILE_LIBFRANKA_0_9_0 = 842509044u;
        public const uint PROFILE_LIBFRANKA_0_9_1 = 859286663u;
        public const uint PROFILE_LIBFRANKA_0_9_2 = 876064282u;
        public const uint PROFILE_PYLIBFRANKA_0_20_2 = 338020798u;
        public const uint PROFILE_PYLIBFRANKA_0_20_3 = 354798417u;
        public const uint PROFILE_PYLIBFRANKA_0_20_4 = 371576036u;
        public const uint PROFILE_PYLIBFRANKA_0_20_5 = 388353655u;
        public const uint PROFILE_PYLIBFRANKA_0_21_1 = 4160942956u;
        public const uint PROFILE_PYLIBFRANKA_0_21_2 = 4211275813u;
        public const uint PROFILE_PYLIBFRANKA_0_21_3 = 4194498194u;
        public const uint PROFILE_ROS1_0_1_0 = 207590073u;
        public const uint PROFILE_ROS1_0_1_1 = 190812454u;
        public const uint PROFILE_ROS1_0_1_2 = 174034835u;
        public const uint PROFILE_ROS1_0_10_0 = 1183551211u;
        public const uint PROFILE_ROS1_0_10_1 = 1166773592u;
        public const uint PROFILE_ROS1_0_10_2 = 1217106449u;
        public const uint PROFILE_ROS1_0_2_0 = 2061719548u;
        public const uint PROFILE_ROS1_0_2_1 = 2078497167u;
        public const uint PROFILE_ROS1_0_2_2 = 2095274786u;
        public const uint PROFILE_ROS1_0_3_0 = 1640007267u;
        public const uint PROFILE_ROS1_0_4_0 = 2038750078u;
        public const uint PROFILE_ROS1_0_4_1 = 2055527697u;
        public const uint PROFILE_ROS1_0_5_0 = 3774915621u;
        public const uint PROFILE_ROS1_0_6_0 = 3486732744u;
        public const uint PROFILE_ROS1_0_7_0 = 907142639u;
        public const uint PROFILE_ROS1_0_7_1 = 890365020u;
        public const uint PROFILE_ROS1_0_8_0 = 484483354u;
        public const uint PROFILE_ROS1_0_8_1 = 501260973u;
        public const uint PROFILE_ROS1_0_8_2 = 450928116u;
        public const uint PROFILE_ROS1_0_9_0 = 52325313u;
        public const uint PROFILE_ROS1_0_9_1 = 35547694u;
        public const uint PROFILE_ROS2_0_1_0 = 1271179488u;
        public const uint PROFILE_ROS2_0_1_10 = 479725433u;
        public const uint PROFILE_ROS2_0_1_11 = 462947814u;
        public const uint PROFILE_ROS2_0_1_12 = 446170195u;
        public const uint PROFILE_ROS2_0_1_13 = 429392576u;
        public const uint PROFILE_ROS2_0_1_15 = 530058290u;
        public const uint PROFILE_ROS2_0_1_3 = 1321512345u;
        public const uint PROFILE_ROS2_0_1_4 = 1338289964u;
        public const uint PROFILE_ROS2_0_1_5 = 1355067583u;
        public const uint PROFILE_ROS2_0_1_6 = 1371845202u;
        public const uint PROFILE_ROS2_0_1_7 = 1388622821u;
        public const uint PROFILE_ROS2_0_1_8 = 1405400440u;
        public const uint PROFILE_ROS2_0_1_9 = 1422178059u;
        public const uint PROFILE_ROS2_1_0_0 = 3676036820u;
        public const uint PROFILE_ROS2_1_0_1 = 3692814439u;
        public const uint PROFILE_ROS2_1_0_2 = 3709592058u;
        public const uint PROFILE_ROS2_1_1_0 = 3254324539u;
        public const uint PROFILE_ROS2_2_0_0 = 222466029u;
        public const uint PROFILE_ROS2_2_0_1 = 205688410u;
        public const uint PROFILE_ROS2_2_0_2 = 188910791u;
        public const uint PROFILE_ROS2_2_0_3 = 172133172u;
        public const uint PROFILE_ROS2_2_0_4 = 155355553u;
        public const uint PROFILE_ROS2_2_1_0 = 107294502u;
        public const uint PROFILE_ROS2_2_2_0 = 1665225815u;
        public const uint PROFILE_ROS2_2_3_0 = 1555277168u;
        public const uint PROFILE_ROS2_2_4_0 = 3113208481u;
        public const uint PROFILE_ROS2_2_5_0 = 1377042938u;
        public const uint PROFILE_ROS2_2_5_1 = 1393820557u;
        public const uint PROFILE_ROS2_2_6_0 = 2392867563u;
        public const uint PROFILE_ROS2_2_7_0 = 2825025604u;
        public const uint PROFILE_ROS2_2_7_1 = 2841803223u;
        public const uint PROFILE_ROS2_3_0_0 = 2522597594u;
        public const uint PROFILE_ROS2_3_1_0 = 2090439553u;
        public const uint PROFILE_ROS2_3_1_1 = 2073661934u;
        public const uint PROFILE_ROS2_3_2_0 = 1802256676u;
        public const uint PROFILE_ROS2_3_2_1 = 1819034295u;
        public const uint PROFILE_ROS2_3_2_2 = 1835811914u;
        public const uint PROFILE_ROS2_3_3_0 = 3538422219u;
        public const uint PROFILE_ROS2_3_4_0 = 1252849158u;
        public const uint PROFILE_ROS2_3_4_1 = 1269626777u;
        public const uint PROFILE_ROS2_3_5_0 = 3515452749u;
        public const uint PROFILE_ROS2_3_5_1 = 3498675130u;
        public const uint PROFILE_ROS2_3_5_2 = 3481897511u;
        public const uint PROFILE_ROS2_3_5_3 = 3465119892u;
        public const uint PROFILE_ROS2_3_6_0 = 2680043472u;
        public const uint PROFILE_ROS2_3_6_1 = 2696821091u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225u;
        public const uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903u;
        public const uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635u;
        public const uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938u;
        public const uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343u;
        public const uint WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505u;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
        public const int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
        public const int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0;
        public const int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1;
        public const int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2;
        public const int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
        public const int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
        public const int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0;
        public const int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1;
        public const int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2;
        public const int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5;
        public const int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6;
        public const int CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1;
        public const int CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0;
        public const int CONST_FRANKA_FRAME_KENDEFFECTOR = 8;
        public const int CONST_FRANKA_FRAME_KFLANGE = 7;
        public const int CONST_FRANKA_FRAME_KJOINT1 = 0;
        public const int CONST_FRANKA_FRAME_KJOINT2 = 1;
        public const int CONST_FRANKA_FRAME_KJOINT3 = 2;
        public const int CONST_FRANKA_FRAME_KJOINT4 = 3;
        public const int CONST_FRANKA_FRAME_KJOINT5 = 4;
        public const int CONST_FRANKA_FRAME_KJOINT6 = 5;
        public const int CONST_FRANKA_FRAME_KJOINT7 = 6;
        public const int CONST_FRANKA_FRAME_KSTIFFNESS = 9;
        public const int CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0;
        public const int CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1;
        public const int CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6;
        public const int CONST_FRANKA_ROBOTMODE_KGUIDING = 3;
        public const int CONST_FRANKA_ROBOTMODE_KIDLE = 1;
        public const int CONST_FRANKA_ROBOTMODE_KMOVE = 2;
        public const int CONST_FRANKA_ROBOTMODE_KOTHER = 0;
        public const int CONST_FRANKA_ROBOTMODE_KREFLEX = 4;
        public const int CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5;
        public const int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0;
        public const int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1;
        public const int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2;
        public const int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3;
        public const int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0;
        public const int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2;
        public const int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3;
        public const int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1;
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
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0;
        public const int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,";
                case 1: return ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,";
                case 2: return ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,";
                case 3: return ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,";
                case 4: return ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,";
                case 5: return ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 6; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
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
            switch (typeId) {
                case 1232880649u: return "gripper_motion_latch";
                case 2109818221u: return "gripper_motion_latch";
                case 3009754277u: return "gripper_motion_latch";
                case 4260184489u: return "gripper_motion_latch";
                case 2718100971u: return "gripper_motion_latch";
                case 1522955617u: return "gripper_motion_latch";
                case 3072569626u: return "gripper_motion_latch";
                case 3217916999u: return "gripper_motion_latch";
                case 888183795u: return "gripper_motion_latch";
                case 1540695730u: return "gripper_motion_latch";
                case 1348431311u: return "homogeneous_pose_validate";
                case 3155763269u: return "elbow_sign_validate";
                case 2641506101u: return "rate_limit_7dof";
                case 1874912192u: return "lowpass_filter";
                default: return null;
            }
        }

        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_rt_compute")]
        public static extern uint RawRtCompute(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_rt_validate")]
        public static extern uint RawRtValidate(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_franka_command_result")]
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
        public uint RtCompute(ulong selector, byte[] src, byte[] dst, out int written) => InvokeIo(selector, src, dst, out written, RawRtCompute);
        public uint RtValidate(ulong selector, byte[] src, byte[] dst, out int written) => InvokeIo(selector, src, dst, out written, RawRtValidate);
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
        public const int FRANKA_MODE_OTHER = 0;
        public const int FRANKA_MODE_IDLE = 1;
        public const int FRANKA_MODE_MOVE = 2;
        public const int FRANKA_MODE_GUIDING = 3;
        public const int FRANKA_MODE_REFLEX = 4;
        public const int FRANKA_MODE_RECOVERY = 6;
        public const int FRANKA_CTRL_JOINT_IMPEDANCE = 0;
        public const int FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class FrankaModeCmd {
        public const int Magic = 1464995329;
        public int RobotModeReq;
        public int ControllerMode;
        public int ErrorRecoveryFlag;
        public int RtEnforceFlag;
        public int CollisionTorqueMnm;
        public static FrankaModeCmd Sample() {
            FrankaModeCmd r = new FrankaModeCmd();
            r.RobotModeReq = 2;
            r.ControllerMode = 0;
            r.ErrorRecoveryFlag = 1;
            r.RtEnforceFlag = 1;
            r.CollisionTorqueMnm = 20000;
            return r;
        }
        public bool Validate() {
            if (RobotModeReq < 0 || RobotModeReq > 6) return false;
            if (ControllerMode < 0 || ControllerMode > 3) return false;
            if (ErrorRecoveryFlag < 0 || ErrorRecoveryFlag > 1) return false;
            if (RtEnforceFlag < 0 || RtEnforceFlag > 1) return false;
            if (CollisionTorqueMnm < 1000 || CollisionTorqueMnm > 100000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeReq);
            DomainSpec.WriteI32Le(outBuf, 8, ControllerMode);
            DomainSpec.WriteI32Le(outBuf, 12, ErrorRecoveryFlag);
            DomainSpec.WriteI32Le(outBuf, 16, RtEnforceFlag);
            DomainSpec.WriteI32Le(outBuf, 20, CollisionTorqueMnm);
            return 24;
        }
        public static FrankaModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FrankaModeCmd r = new FrankaModeCmd();
            r.RobotModeReq = DomainSpec.ReadI32Le(data, 4);
            r.ControllerMode = DomainSpec.ReadI32Le(data, 8);
            r.ErrorRecoveryFlag = DomainSpec.ReadI32Le(data, 12);
            r.RtEnforceFlag = DomainSpec.ReadI32Le(data, 16);
            r.CollisionTorqueMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FrankaJointMotionCmd {
        public const int Magic = 1464995330;
        public int MotionTypeCode;
        public int JointIndex;
        public int PosQMrad;
        public int VelDqMradS;
        public int TorqueTauMnm;
        public static FrankaJointMotionCmd Sample() {
            FrankaJointMotionCmd r = new FrankaJointMotionCmd();
            r.MotionTypeCode = 1;
            r.JointIndex = 2;
            r.PosQMrad = 450;
            r.VelDqMradS = 600;
            r.TorqueTauMnm = 12000;
            return r;
        }
        public bool Validate() {
            if (MotionTypeCode < 0 || MotionTypeCode > 3) return false;
            if (JointIndex < 0 || JointIndex > 6) return false;
            if (PosQMrad < -2897 || PosQMrad > 2897) return false;
            if (VelDqMradS < -2175 || VelDqMradS > 2175) return false;
            if (TorqueTauMnm < -87000 || TorqueTauMnm > 87000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotionTypeCode);
            DomainSpec.WriteI32Le(outBuf, 8, JointIndex);
            DomainSpec.WriteI32Le(outBuf, 12, PosQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, VelDqMradS);
            DomainSpec.WriteI32Le(outBuf, 20, TorqueTauMnm);
            return 24;
        }
        public static FrankaJointMotionCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FrankaJointMotionCmd r = new FrankaJointMotionCmd();
            r.MotionTypeCode = DomainSpec.ReadI32Le(data, 4);
            r.JointIndex = DomainSpec.ReadI32Le(data, 8);
            r.PosQMrad = DomainSpec.ReadI32Le(data, 12);
            r.VelDqMradS = DomainSpec.ReadI32Le(data, 16);
            r.TorqueTauMnm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FrankaGripperGraspCmd {
        public const int Magic = 1464995331;
        public int GripperOpCode;
        public int TargetWidthUm;
        public int SpeedUmS;
        public int GraspForceMn;
        public int EpsOuterUm;
        public static FrankaGripperGraspCmd Sample() {
            FrankaGripperGraspCmd r = new FrankaGripperGraspCmd();
            r.GripperOpCode = 2;
            r.TargetWidthUm = 40000;
            r.SpeedUmS = 35000;
            r.GraspForceMn = 25000;
            r.EpsOuterUm = 2000;
            return r;
        }
        public bool Validate() {
            if (GripperOpCode < 0 || GripperOpCode > 3) return false;
            if (TargetWidthUm < 0 || TargetWidthUm > 80000) return false;
            if (SpeedUmS < 1000 || SpeedUmS > 100000) return false;
            if (GraspForceMn < 1000 || GraspForceMn > 140000) return false;
            if (EpsOuterUm < 0 || EpsOuterUm > 10000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, TargetWidthUm);
            DomainSpec.WriteI32Le(outBuf, 12, SpeedUmS);
            DomainSpec.WriteI32Le(outBuf, 16, GraspForceMn);
            DomainSpec.WriteI32Le(outBuf, 20, EpsOuterUm);
            return 24;
        }
        public static FrankaGripperGraspCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FrankaGripperGraspCmd r = new FrankaGripperGraspCmd();
            r.GripperOpCode = DomainSpec.ReadI32Le(data, 4);
            r.TargetWidthUm = DomainSpec.ReadI32Le(data, 8);
            r.SpeedUmS = DomainSpec.ReadI32Le(data, 12);
            r.GraspForceMn = DomainSpec.ReadI32Le(data, 16);
            r.EpsOuterUm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FrankaModelTelemetry {
        public const int Magic = 1464995332;
        public int RobotModeState;
        public int ControlRatePct;
        public int MeasQMrad;
        public int ExtTauMnm;
        public int ContactFlagMask;
        public static FrankaModelTelemetry Sample() {
            FrankaModelTelemetry r = new FrankaModelTelemetry();
            r.RobotModeState = 2;
            r.ControlRatePct = 99;
            r.MeasQMrad = 448;
            r.ExtTauMnm = 850;
            r.ContactFlagMask = 0;
            return r;
        }
        public bool Validate() {
            if (RobotModeState < 0 || RobotModeState > 6) return false;
            if (ControlRatePct < 0 || ControlRatePct > 100) return false;
            if (MeasQMrad < -2897 || MeasQMrad > 2897) return false;
            if (ExtTauMnm < -87000 || ExtTauMnm > 87000) return false;
            if (ContactFlagMask < 0 || ContactFlagMask > 127) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeState);
            DomainSpec.WriteI32Le(outBuf, 8, ControlRatePct);
            DomainSpec.WriteI32Le(outBuf, 12, MeasQMrad);
            DomainSpec.WriteI32Le(outBuf, 16, ExtTauMnm);
            DomainSpec.WriteI32Le(outBuf, 20, ContactFlagMask);
            return 24;
        }
        public static FrankaModelTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FrankaModelTelemetry r = new FrankaModelTelemetry();
            r.RobotModeState = DomainSpec.ReadI32Le(data, 4);
            r.ControlRatePct = DomainSpec.ReadI32Le(data, 8);
            r.MeasQMrad = DomainSpec.ReadI32Le(data, 12);
            r.ExtTauMnm = DomainSpec.ReadI32Le(data, 16);
            r.ContactFlagMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FrankaModeRecoveryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FrankaModeRecoveryClient(RobotClient client) { Client = client; }
        public uint RecoverAndSetCollision(FrankaModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FrankaArmMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FrankaArmMotionClient(RobotClient client) { Client = client; }
        public uint SendRtJointCommand(FrankaJointMotionCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FrankaGripperClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FrankaGripperClient(RobotClient client) { Client = client; }
        public uint ExecuteGraspAction(FrankaGripperGraspCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FrankaModelTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FrankaModelTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeRobotStateAndElbow(FrankaModelTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 9;
        public const int Nv = 9;
        public const int Nu = 8;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,";
                case 1: return ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,";
                case 2: return ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 3; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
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
