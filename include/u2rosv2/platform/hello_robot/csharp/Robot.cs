using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[5];
        public float Ax;
        public float Az;
        public short A0;
        public uint SingleTapCount;
        public uint Timestamp;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Ax = 0.5f;
            rec.Az = 9.5f;
            rec.A0 = (short)(-120);
            rec.SingleTapCount = 513u;
            rec.Timestamp = 305419896u;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Ax = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[1])) return null;
            rec.Az = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 0, 3, 0, out bits, out rec.positions[2])) return null;
            rec.A0 = unchecked((short)(ushort)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 8, 0, out bits, out rec.positions[3])) return null;
            rec.SingleTapCount = unchecked((uint)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 10, 0, out bits, out rec.positions[4])) return null;
            rec.Timestamp = unchecked((uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.Ax);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            int at1 = wire == null ? 8 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Az);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            int at2 = wire == null ? 12 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.A0);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 2); }
            int at3 = wire == null ? 18 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.SingleTapCount);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 4); }
            int at4 = wire == null ? 26 : positions[4];
            { byte[] fb = BitConverter.GetBytes(this.Timestamp);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at4, 4); }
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.hello_robot.v1";
        public const uint DefaultVersion = 512u;
        public const uint DefaultProfileId = 2260725097u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 175;
        public const int WireTypeCount = 120;
        public const int OfficialRecordCount = 120;
        public const int OfficialConstantCount = 103;
        public const int RouteCount = 9280;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 416;
        public const int CommandRouteCount = 8864;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 168;
        public const uint PROFILE_AI_CLIENT_0_3_3 = 2405034601u;
        public const uint PROFILE_BODY4_2026_10_21 = 2835648073u;
        public const uint PROFILE_BODY4_2026_10_21_2 = 3616106549u;
        public const uint PROFILE_BODY4_2026_11_2 = 3286626025u;
        public const uint PROFILE_BODY4_2026_5_12 = 3379923799u;
        public const uint PROFILE_BODY4_2026_5_14 = 3346368561u;
        public const uint PROFILE_BODY4_2026_5_27 = 3027740895u;
        public const uint PROFILE_BODY4_2026_6_25 = 2380396578u;
        public const uint PROFILE_BODY4_2026_7_2 = 1167398460u;
        public const uint PROFILE_BODY4_2026_7_3 = 1184176079u;
        public const uint PROFILE_BODY4_2026_7_31 = 448054490u;
        public const uint PROFILE_BODY4_2026_7_31_2 = 3991481450u;
        public const uint PROFILE_BODY4_2026_7_6 = 1100287984u;
        public const uint PROFILE_BODY4_2026_7_8 = 1335174650u;
        public const uint PROFILE_BODY4_2026_8_21 = 3828412948u;
        public const uint PROFILE_BODY4_2026_9_11 = 1713631142u;
        public const uint PROFILE_BODY4_2026_9_4 = 3448911468u;
        public const uint PROFILE_BODY_0_0_10 = 1124504142u;
        public const uint PROFILE_BODY_0_0_11 = 1141281761u;
        public const uint PROFILE_BODY_0_0_12 = 1090948904u;
        public const uint PROFILE_BODY_0_0_13 = 1107726523u;
        public const uint PROFILE_BODY_0_0_14 = 1191614618u;
        public const uint PROFILE_BODY_0_0_15 = 1208392237u;
        public const uint PROFILE_BODY_0_0_16 = 1158059380u;
        public const uint PROFILE_BODY_0_0_17 = 1174836999u;
        public const uint PROFILE_BODY_0_0_18 = 990283190u;
        public const uint PROFILE_BODY_0_0_19 = 1007060809u;
        public const uint PROFILE_BODY_0_0_20 = 3171123397u;
        public const uint PROFILE_BODY_0_0_21 = 3154345778u;
        public const uint PROFILE_BODY_0_0_22 = 3137568159u;
        public const uint PROFILE_BODY_0_0_23 = 3120790540u;
        public const uint PROFILE_BODY_0_0_24 = 3104012921u;
        public const uint PROFILE_BODY_0_0_25 = 3087235302u;
        public const uint PROFILE_BODY_0_0_26 = 3070457683u;
        public const uint PROFILE_BODY_0_0_4 = 2657044561u;
        public const uint PROFILE_BODY_0_0_5 = 2640266942u;
        public const uint PROFILE_BODY_0_0_7 = 2606711704u;
        public const uint PROFILE_BODY_0_0_8 = 2589934085u;
        public const uint PROFILE_BODY_0_0_9 = 2573156466u;
        public const uint PROFILE_BODY_0_1_0 = 2598640918u;
        public const uint PROFILE_BODY_0_1_1 = 2615418537u;
        public const uint PROFILE_BODY_0_1_10 = 18623195u;
        public const uint PROFILE_BODY_0_1_11 = 1845576u;
        public const uint PROFILE_BODY_0_1_11_DEV0 = 1017200027u;
        public const uint PROFILE_BODY_0_1_12 = 52178433u;
        public const uint PROFILE_BODY_0_1_12_DEV0 = 357549532u;
        public const uint PROFILE_BODY_0_1_12_DEV1 = 374327151u;
        public const uint PROFILE_BODY_0_1_12_DEV2 = 391104770u;
        public const uint PROFILE_BODY_0_1_12_DEV3 = 407882389u;
        public const uint PROFILE_BODY_0_1_12_DEV4 = 290439056u;
        public const uint PROFILE_BODY_0_1_12_DEV5 = 307216675u;
        public const uint PROFILE_BODY_0_1_12_DEV6 = 323994294u;
        public const uint PROFILE_BODY_0_1_13 = 35400814u;
        public const uint PROFILE_BODY_0_1_13_DEV0 = 2147842357u;
        public const uint PROFILE_BODY_0_1_14 = 85733671u;
        public const uint PROFILE_BODY_0_1_15 = 68956052u;
        public const uint PROFILE_BODY_0_1_16 = 119288909u;
        public const uint PROFILE_BODY_0_1_17 = 102511290u;
        public const uint PROFILE_BODY_0_1_18 = 4179369539u;
        public const uint PROFILE_BODY_0_1_19 = 4162591920u;
        public const uint PROFILE_BODY_0_1_2 = 2565085680u;
        public const uint PROFILE_BODY_0_1_20 = 1863616832u;
        public const uint PROFILE_BODY_0_1_21 = 1880394451u;
        public const uint PROFILE_BODY_0_1_22 = 1897172070u;
        public const uint PROFILE_BODY_0_1_3 = 2581863299u;
        public const uint PROFILE_BODY_0_1_4 = 2665751394u;
        public const uint PROFILE_BODY_0_1_4_DEV0 = 2864685761u;
        public const uint PROFILE_BODY_0_1_5_DEV0 = 1204040616u;
        public const uint PROFILE_BODY_0_1_5_DEV1 = 1220818235u;
        public const uint PROFILE_BODY_0_1_6 = 2632196156u;
        public const uint PROFILE_BODY_0_1_7 = 2648973775u;
        public const uint PROFILE_BODY_0_1_8 = 2732861870u;
        public const uint PROFILE_BODY_0_1_9 = 2749639489u;
        public const uint PROFILE_BODY_0_2_0 = 4156572231u;
        public const uint PROFILE_BODY_0_2_1 = 4139794612u;
        public const uint PROFILE_BODY_0_2_2 = 4190127469u;
        public const uint PROFILE_BODY_0_3_0 = 4046623584u;
        public const uint PROFILE_BODY_0_3_1 = 4063401203u;
        public const uint PROFILE_BODY_0_3_2 = 4080178822u;
        public const uint PROFILE_BODY_0_3_3 = 4096956441u;
        public const uint PROFILE_BODY_0_3_4 = 4113734060u;
        public const uint PROFILE_BODY_0_3_5_DEV0 = 2129521270u;
        public const uint PROFILE_BODY_0_3_5_DEV1 = 2146298889u;
        public const uint PROFILE_BODY_0_3_5_DEV2 = 2095966032u;
        public const uint PROFILE_BODY_0_4_0_DEV0 = 3325210828u;
        public const uint PROFILE_BODY_0_4_1_DEV0 = 3591179813u;
        public const uint PROFILE_BODY_0_4_10 = 451711434u;
        public const uint PROFILE_BODY_0_4_11 = 468489053u;
        public const uint PROFILE_BODY_0_4_12 = 418156196u;
        public const uint PROFILE_BODY_0_4_13 = 434933815u;
        public const uint PROFILE_BODY_0_4_14 = 384600958u;
        public const uint PROFILE_BODY_0_4_15 = 401378577u;
        public const uint PROFILE_BODY_0_4_16 = 351045720u;
        public const uint PROFILE_BODY_0_4_17 = 367823339u;
        public const uint PROFILE_BODY_0_4_18 = 317490482u;
        public const uint PROFILE_BODY_0_4_19 = 334268101u;
        public const uint PROFILE_BODY_0_4_2_DEV0 = 3842198554u;
        public const uint PROFILE_BODY_0_4_20 = 350898625u;
        public const uint PROFILE_BODY_0_4_21 = 334121006u;
        public const uint PROFILE_BODY_0_4_22 = 317343387u;
        public const uint PROFILE_BODY_0_4_23 = 300565768u;
        public const uint PROFILE_BODY_0_4_24 = 418009101u;
        public const uint PROFILE_BODY_0_4_25 = 401231482u;
        public const uint PROFILE_BODY_0_4_26 = 384453863u;
        public const uint PROFILE_BODY_0_4_27 = 367676244u;
        public const uint PROFILE_BODY_0_4_28 = 216677673u;
        public const uint PROFILE_BODY_0_4_29 = 199900054u;
        public const uint PROFILE_BODY_0_4_3_DEV0 = 4230998091u;
        public const uint PROFILE_BODY_0_4_30 = 250085816u;
        public const uint PROFILE_BODY_0_4_31 = 266863435u;
        public const uint PROFILE_BODY_0_4_32 = 283641054u;
        public const uint PROFILE_BODY_0_4_33 = 300418673u;
        public const uint PROFILE_BODY_0_4_4_DEV0 = 3353352464u;
        public const uint PROFILE_BODY_0_4_5_DEV0 = 3112599145u;
        public const uint PROFILE_BODY_0_4_6_DEV0 = 2921933998u;
        public const uint PROFILE_BODY_0_4_7_DEV0 = 3576216207u;
        public const uint PROFILE_BODY_0_4_8 = 3322798713u;
        public const uint PROFILE_BODY_0_4_9 = 3306021094u;
        public const uint PROFILE_BODY_0_5_0_DEV0 = 1120732105u;
        public const uint PROFILE_BODY_0_5_1 = 1748077501u;
        public const uint PROFILE_BODY_0_5_1_DEV0 = 2766586864u;
        public const uint PROFILE_BODY_0_5_2 = 1697744644u;
        public const uint PROFILE_BODY_0_5_3 = 1714522263u;
        public const uint PROFILE_BODY_0_5_4 = 1664189406u;
        public const uint PROFILE_BODY_0_5_5 = 1680967025u;
        public const uint PROFILE_BODY_0_5_6 = 1630634168u;
        public const uint PROFILE_BODY_0_5_7 = 1647411787u;
        public const uint PROFILE_BODY_0_6_0 = 589246683u;
        public const uint PROFILE_BODY_0_6_1 = 572469064u;
        public const uint PROFILE_BODY_0_6_2 = 622801921u;
        public const uint PROFILE_BODY_0_6_3 = 606024302u;
        public const uint PROFILE_BODY_0_6_4 = 656357159u;
        public const uint PROFILE_BODY_0_6_5 = 639579540u;
        public const uint PROFILE_BODY_0_6_6 = 689912397u;
        public const uint PROFILE_BODY_0_6_7 = 673134778u;
        public const uint PROFILE_BODY_0_6_8 = 455025731u;
        public const uint PROFILE_BODY_0_7_0 = 3158494196u;
        public const uint PROFILE_BODY_0_7_1 = 3175271815u;
        public const uint PROFILE_BODY_0_7_10 = 2804537109u;
        public const uint PROFILE_BODY_0_7_11 = 2787759490u;
        public const uint PROFILE_BODY_0_7_12 = 2770981871u;
        public const uint PROFILE_BODY_0_7_13 = 2754204252u;
        public const uint PROFILE_BODY_0_7_14 = 2737426633u;
        public const uint PROFILE_BODY_0_7_15 = 2720649014u;
        public const uint PROFILE_BODY_0_7_16 = 2703871395u;
        public const uint PROFILE_BODY_0_7_17 = 2687093776u;
        public const uint PROFILE_BODY_0_7_18 = 2938758061u;
        public const uint PROFILE_BODY_0_7_19 = 2921980442u;
        public const uint PROFILE_BODY_0_7_2 = 3192049434u;
        public const uint PROFILE_BODY_0_7_20 = 2905349918u;
        public const uint PROFILE_BODY_0_7_21 = 2922127537u;
        public const uint PROFILE_BODY_0_7_22 = 2871794680u;
        public const uint PROFILE_BODY_0_7_23 = 2888572299u;
        public const uint PROFILE_BODY_0_7_24 = 2972460394u;
        public const uint PROFILE_BODY_0_7_25 = 2989238013u;
        public const uint PROFILE_BODY_0_7_26 = 2938905156u;
        public const uint PROFILE_BODY_0_7_27 = 2955682775u;
        public const uint PROFILE_BODY_0_7_28 = 2771128966u;
        public const uint PROFILE_BODY_0_7_29 = 2787906585u;
        public const uint PROFILE_BODY_0_7_3 = 3208827053u;
        public const uint PROFILE_BODY_0_7_30 = 3006162727u;
        public const uint PROFILE_BODY_0_7_31 = 2989385108u;
        public const uint PROFILE_BODY_0_7_4 = 3091383720u;
        public const uint PROFILE_BODY_0_7_6 = 3124938958u;
        public const uint PROFILE_BODY_0_7_8 = 3024273244u;
        public const uint PROFILE_BODY_0_7_9 = 3041050863u;
        public const uint PROFILE_GALACTIC_0_2_0 = 505087531u;
        public const uint PROFILE_HUMBLE_0_2_0 = 1301925768u;
        public const uint PROFILE_JAZZY_0_2_0 = 1300537497u;
        public const uint PROFILE_MELODIC_0_2_0 = 3307980152u;
        public const uint PROFILE_MUJOCO4_2026_5_7 = 2662064110u;
        public const uint PROFILE_MUJOCO_0_5_0 = 974232077u;
        public const uint PROFILE_NOETIC_0_2_0 = 1046466333u;
        public const uint PROFILE_ROS1_MASTER_0_2_0 = 555792169u;
        public const uint PROFILE_STRETCH4_JAZZY_0_2_0 = 2260725097u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED = 27731427u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE = 209019002u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST = 216336934u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE = 261969784u;
        public const uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY = 265191608u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED = 379056723u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST = 410791881u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT = 452671656u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE = 497220313u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT = 513572668u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK = 578427945u;
        public const uint WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME = 602331535u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST = 876846328u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL = 1176471202u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE = 1208276023u;
        public const uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS = 1229241973u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST = 1229721565u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK = 1364176134u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE = 1398552394u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK = 1500781242u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY = 1509570000u;
        public const uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE = 1526209352u;
        public const uint WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE = 1529606835u;
        public const uint WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST = 1542098331u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST = 1546736695u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED = 1549077947u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG = 1735752628u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL = 1756420151u;
        public const uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST = 1884041620u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE = 1998823941u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST = 2017688258u;
        public const uint WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK = 2032789587u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL = 2126304205u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE = 2162908813u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE = 2242827201u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST = 2385052046u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
        public const uint WIRE_TYPE_NAV_MSGS_MSG_PATH = 2465935183u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276u;
        public const uint WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE = 2519221657u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE = 2644063790u;
        public const uint WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY = 2649450038u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK = 2704869635u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD = 2879021989u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE = 2973667971u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE = 3082561106u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOY = 3130898549u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN = 3257335253u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST = 3284668379u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE = 3386635648u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT = 3461040661u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL = 3482099582u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D = 3577842101u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS = 3740891698u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
        public const uint WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D = 3945943615u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT = 4056475851u;
        public const uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE = 4084602068u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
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
        public const int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR = 2;
        public const int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK = 0;
        public const int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE = 3;
        public const int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN = 1;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED = 206;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP = 204;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER = 201;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE = 0;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH = 208;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED = 205;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP = 203;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR = 202;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT = 207;
        public const int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN = 200;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING = 3;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION = 2;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE = 1;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE = 0;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY = 5;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE = 4;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB = 901;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE = 906;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK = 904;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE = 903;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE = 0;
        public const int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN = 999;
        public const int CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE = 0;
        public const int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
        public const int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
        public const int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE = 0;
        public const int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN = 999;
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
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
        public const int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP = 12;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,";
                case 1: return ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,";
                case 2: return ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 3; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_hello_robot_command_result")]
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
        public const int DomainDof = 5;
        public const int DomainControlHz = 100;
        public const int STRETCH_RUNSTOP_OFF = 0;
        public const int STRETCH_RUNSTOP_ON = 1;
        public const int STRETCH_MODE_POSITION = 1;
        public const int STRETCH_MODE_NAVIGATION = 2;
        public const int STRETCH_MODE_TRAJECTORY = 3;
        public const int STRETCH_HOMED_TRUE = 1;
        public const int STRETCH_GRIPPER_CLOSE = 0;
        public const int STRETCH_GRIPPER_OPEN = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class StretchRunstopModeCmd {
        public const int Magic = 1464995585;
        public int CtrlModeCode;
        public int RunstopEngageBit;
        public int HomeLiftArmBit;
        public int WaccSafetyFlag;
        public int WatchdogMs;
        public static StretchRunstopModeCmd Sample() {
            StretchRunstopModeCmd r = new StretchRunstopModeCmd();
            r.CtrlModeCode = 1;
            r.RunstopEngageBit = 0;
            r.HomeLiftArmBit = 1;
            r.WaccSafetyFlag = 1;
            r.WatchdogMs = 200;
            return r;
        }
        public bool Validate() {
            if (CtrlModeCode < 0 || CtrlModeCode > 4) return false;
            if (RunstopEngageBit < 0 || RunstopEngageBit > 1) return false;
            if (HomeLiftArmBit < 0 || HomeLiftArmBit > 1) return false;
            if (WaccSafetyFlag < 0 || WaccSafetyFlag > 1) return false;
            if (WatchdogMs < 20 || WatchdogMs > 5000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CtrlModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, RunstopEngageBit);
            DomainSpec.WriteI32Le(outBuf, 12, HomeLiftArmBit);
            DomainSpec.WriteI32Le(outBuf, 16, WaccSafetyFlag);
            DomainSpec.WriteI32Le(outBuf, 20, WatchdogMs);
            return 24;
        }
        public static StretchRunstopModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            StretchRunstopModeCmd r = new StretchRunstopModeCmd();
            r.CtrlModeCode = DomainSpec.ReadI32Le(data, 4);
            r.RunstopEngageBit = DomainSpec.ReadI32Le(data, 8);
            r.HomeLiftArmBit = DomainSpec.ReadI32Le(data, 12);
            r.WaccSafetyFlag = DomainSpec.ReadI32Le(data, 16);
            r.WatchdogMs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class StretchMobileArmCmd {
        public const int Magic = 1464995586;
        public int AxisGroupCode;
        public int BaseVxMmS;
        public int LiftPosMm;
        public int ArmExtMm;
        public int BaseWzMradS;
        public static StretchMobileArmCmd Sample() {
            StretchMobileArmCmd r = new StretchMobileArmCmd();
            r.AxisGroupCode = 1;
            r.BaseVxMmS = 220;
            r.LiftPosMm = 620;
            r.ArmExtMm = 280;
            r.BaseWzMradS = 0;
            return r;
        }
        public bool Validate() {
            if (AxisGroupCode < 0 || AxisGroupCode > 3) return false;
            if (BaseVxMmS < -600 || BaseVxMmS > 600) return false;
            if (LiftPosMm < 0 || LiftPosMm > 1100) return false;
            if (ArmExtMm < 0 || ArmExtMm > 520) return false;
            if (BaseWzMradS < -1500 || BaseWzMradS > 1500) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, AxisGroupCode);
            DomainSpec.WriteI32Le(outBuf, 8, BaseVxMmS);
            DomainSpec.WriteI32Le(outBuf, 12, LiftPosMm);
            DomainSpec.WriteI32Le(outBuf, 16, ArmExtMm);
            DomainSpec.WriteI32Le(outBuf, 20, BaseWzMradS);
            return 24;
        }
        public static StretchMobileArmCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            StretchMobileArmCmd r = new StretchMobileArmCmd();
            r.AxisGroupCode = DomainSpec.ReadI32Le(data, 4);
            r.BaseVxMmS = DomainSpec.ReadI32Le(data, 8);
            r.LiftPosMm = DomainSpec.ReadI32Le(data, 12);
            r.ArmExtMm = DomainSpec.ReadI32Le(data, 16);
            r.BaseWzMradS = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class StretchDexWristGripperCmd {
        public const int Magic = 1464995587;
        public int WristYawMrad;
        public int WristPitchMrad;
        public int GripperPct;
        public int HeadPanMrad;
        public int HeadTiltMrad;
        public static StretchDexWristGripperCmd Sample() {
            StretchDexWristGripperCmd r = new StretchDexWristGripperCmd();
            r.WristYawMrad = 120;
            r.WristPitchMrad = -250;
            r.GripperPct = 50;
            r.HeadPanMrad = 0;
            r.HeadTiltMrad = -400;
            return r;
        }
        public bool Validate() {
            if (WristYawMrad < -1750 || WristYawMrad > 3900) return false;
            if (WristPitchMrad < -1570 || WristPitchMrad > 560) return false;
            if (GripperPct < -100 || GripperPct > 100) return false;
            if (HeadPanMrad < -3800 || HeadPanMrad > 1600) return false;
            if (HeadTiltMrad < -1600 || HeadTiltMrad > 450) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, WristYawMrad);
            DomainSpec.WriteI32Le(outBuf, 8, WristPitchMrad);
            DomainSpec.WriteI32Le(outBuf, 12, GripperPct);
            DomainSpec.WriteI32Le(outBuf, 16, HeadPanMrad);
            DomainSpec.WriteI32Le(outBuf, 20, HeadTiltMrad);
            return 24;
        }
        public static StretchDexWristGripperCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            StretchDexWristGripperCmd r = new StretchDexWristGripperCmd();
            r.WristYawMrad = DomainSpec.ReadI32Le(data, 4);
            r.WristPitchMrad = DomainSpec.ReadI32Le(data, 8);
            r.GripperPct = DomainSpec.ReadI32Le(data, 12);
            r.HeadPanMrad = DomainSpec.ReadI32Le(data, 16);
            r.HeadTiltMrad = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class StretchRobotTelemetry {
        public const int Magic = 1464995588;
        public int RunstopActiveBit;
        public int HomedReadyBit;
        public int PackVoltageMv;
        public int LiftMeasMm;
        public int ArmMeasMm;
        public static StretchRobotTelemetry Sample() {
            StretchRobotTelemetry r = new StretchRobotTelemetry();
            r.RunstopActiveBit = 0;
            r.HomedReadyBit = 1;
            r.PackVoltageMv = 12800;
            r.LiftMeasMm = 618;
            r.ArmMeasMm = 279;
            return r;
        }
        public bool Validate() {
            if (RunstopActiveBit < 0 || RunstopActiveBit > 1) return false;
            if (HomedReadyBit < 0 || HomedReadyBit > 1) return false;
            if (PackVoltageMv < 10500 || PackVoltageMv > 14600) return false;
            if (LiftMeasMm < 0 || LiftMeasMm > 1100) return false;
            if (ArmMeasMm < 0 || ArmMeasMm > 520) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RunstopActiveBit);
            DomainSpec.WriteI32Le(outBuf, 8, HomedReadyBit);
            DomainSpec.WriteI32Le(outBuf, 12, PackVoltageMv);
            DomainSpec.WriteI32Le(outBuf, 16, LiftMeasMm);
            DomainSpec.WriteI32Le(outBuf, 20, ArmMeasMm);
            return 24;
        }
        public static StretchRobotTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            StretchRobotTelemetry r = new StretchRobotTelemetry();
            r.RunstopActiveBit = DomainSpec.ReadI32Le(data, 4);
            r.HomedReadyBit = DomainSpec.ReadI32Le(data, 8);
            r.PackVoltageMv = DomainSpec.ReadI32Le(data, 12);
            r.LiftMeasMm = DomainSpec.ReadI32Le(data, 16);
            r.ArmMeasMm = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class StretchHomingModeClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public StretchHomingModeClient(RobotClient client) { Client = client; }
        public uint HomeAndSetRunstop(StretchRunstopModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class StretchBaseLiftArmClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public StretchBaseLiftArmClient(RobotClient client) { Client = client; }
        public uint MoveBaseLiftAndArm(StretchMobileArmCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class StretchWristGripperHeadClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public StretchWristGripperHeadClient(RobotClient client) { Client = client; }
        public uint SetDexWristAndGripper(StretchDexWristGripperCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class StretchTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public StretchTelemetryClient(RobotClient client) { Client = client; }
        public uint UnpackWaccStatus(StretchRobotTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 31;
        public const int Nv = 29;
        public const int Nu = 8;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,";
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
