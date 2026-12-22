using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[4];
        public float ForceX;
        public float ForceZ;
        public float MomentZ;
        public uint FsType;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.ForceX = -2.5f;
            rec.ForceZ = 8.25f;
            rec.MomentZ = -0.125f;
            rec.FsType = 2u;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.ForceX = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 2, 0, out bits, out rec.positions[1])) return null;
            rec.ForceZ = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 5, 0, out bits, out rec.positions[2])) return null;
            rec.MomentZ = BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0);
            if (!Observation.ProjectAt(data, data.Length, 1, 6, 0, out bits, out rec.positions[3])) return null;
            rec.FsType = unchecked((uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            { byte[] fb = BitConverter.GetBytes(this.ForceX);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at0, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at0, 4);
            int at1 = wire == null ? 12 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.ForceZ);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            int at2 = wire == null ? 24 : positions[2];
            { byte[] fb = BitConverter.GetBytes(this.MomentZ);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at2, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at2, 4);
            int at3 = wire == null ? 28 : positions[3];
            { byte[] fb = BitConverter.GetBytes(this.FsType);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at3, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at3, 4);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.fanuc.v1";
        public const uint DefaultVersion = 132352u;
        public const uint DefaultProfileId = 1130163310u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 28;
        public const int WireTypeCount = 151;
        public const int OfficialRecordCount = 151;
        public const int OfficialConstantCount = 102;
        public const int RouteCount = 1274;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 449;
        public const int CommandRouteCount = 825;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 65;
        public const uint PROFILE_GROOVY_0_1_0 = 2064046720u;
        public const uint PROFILE_HUMBLE_1_0_0 = 2366703953u;
        public const uint PROFILE_HUMBLE_1_0_1 = 2349926334u;
        public const uint PROFILE_HUMBLE_1_0_2 = 2333148715u;
        public const uint PROFILE_HUMBLE_1_0_3 = 2316371096u;
        public const uint PROFILE_HUMBLE_1_0_4 = 2433814429u;
        public const uint PROFILE_HUMBLE_1_1_0 = 640984170u;
        public const uint PROFILE_HUMBLE_1_1_1 = 657761789u;
        public const uint PROFILE_HUMBLE_1_2_0 = 3793898267u;
        public const uint PROFILE_HUMBLE_1_2_1 = 3777120648u;
        public const uint PROFILE_HUMBLE_1_2_2 = 3827453505u;
        public const uint PROFILE_HUMBLE_1_2_3 = 3810675886u;
        public const uint PROFILE_HUMBLE_1_3_0 = 2068178484u;
        public const uint PROFILE_HUMBLE_1_4_0 = 1633839325u;
        public const uint PROFILE_HUMBLE_1_5_0 = 1508325206u;
        public const uint PROFILE_HUMBLE_1_6_0 = 3066256519u;
        public const uint PROFILE_HUMBLE_1_7_0 = 2956307872u;
        public const uint PROFILE_HYDRO_0_3_2 = 835905910u;
        public const uint PROFILE_INDIGO_0_5_0 = 159277864u;
        public const uint PROFILE_JAZZY_2_0_0 = 1436092777u;
        public const uint PROFILE_JAZZY_2_1_0 = 4005340290u;
        public const uint PROFILE_JAZZY_2_2_0 = 2878852563u;
        public const uint PROFILE_JAZZY_2_3_0 = 3290222252u;
        public const uint PROFILE_JAZZY_2_4_0 = 708451029u;
        public const uint PROFILE_JAZZY_2_5_0 = 1130163310u;
        public const uint PROFILE_KINETIC_0_5_1 = 2777073044u;
        public const uint PROFILE_MELODIC_0_5_1 = 2169937686u;
        public const uint PROFILE_NOETIC_0_6_0 = 1779330961u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592u;
        public const uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494u;
        public const uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337u;
        public const uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830u;
        public const uint WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445u;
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
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_F = "F";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_M = "M";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI";
        public const string CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO";
        public const int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3;
        public const int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4;
        public const int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0;
        public const int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1;
        public const int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2;
        public const int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1;
        public const int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0;
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_P = "P";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_R = "R";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String";
        public const string CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String";
        public const string CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT";
        public const string CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE";
        public const string CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE";
        public const string CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE";
        public const string CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF";
        public const string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON";
        public const string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB";
        public const string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA";
        public const string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB";
        public const int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1;
        public const int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1;
        public const int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2;
        public const int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2;
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S";
        public const string CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S";
        public const string CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN";
        public const string CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN";
        public const string CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN";
        public const string CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT";
        public const string CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time";
        public const string CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time";
        public const string CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD";
        public const string CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT";
        public const string CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR";
        public const string CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE";

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,";
                case 1: return ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,";
                case 2: return ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_command_result")]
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
        public const int DomainDof = 6;
        public const int DomainControlHz = 125;
        public const int FANUC_RMI_CONNECT = 1;
        public const int FANUC_RMI_INIT = 2;
        public const int FANUC_STREAM_START = 1;
        public const int FANUC_STREAM_STOP = 2;
        public const int FANUC_MOTION_JOINT = 0;
        public const int FANUC_MOTION_CARTESIAN = 1;
        public const int FANUC_DO_ON = 1;
        public const int FANUC_SAFETY_NORMAL = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class FanucRmiModeCmd {
        public const int Magic = 1464994561;
        public int RmiOpCode;
        public int StreamModeBit;
        public int MotionGroupIdx;
        public int SpeedOverridePct;
        public int SeqSyncId;
        public static FanucRmiModeCmd Sample() {
            FanucRmiModeCmd r = new FanucRmiModeCmd();
            r.RmiOpCode = 2;
            r.StreamModeBit = 1;
            r.MotionGroupIdx = 1;
            r.SpeedOverridePct = 60;
            r.SeqSyncId = 100;
            return r;
        }
        public bool Validate() {
            if (RmiOpCode < 0 || RmiOpCode > 5) return false;
            if (StreamModeBit < 0 || StreamModeBit > 1) return false;
            if (MotionGroupIdx < 1 || MotionGroupIdx > 4) return false;
            if (SpeedOverridePct < 1 || SpeedOverridePct > 100) return false;
            if (SeqSyncId < 1 || SeqSyncId > 999999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RmiOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, StreamModeBit);
            DomainSpec.WriteI32Le(outBuf, 12, MotionGroupIdx);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedOverridePct);
            DomainSpec.WriteI32Le(outBuf, 20, SeqSyncId);
            return 24;
        }
        public static FanucRmiModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FanucRmiModeCmd r = new FanucRmiModeCmd();
            r.RmiOpCode = DomainSpec.ReadI32Le(data, 4);
            r.StreamModeBit = DomainSpec.ReadI32Le(data, 8);
            r.MotionGroupIdx = DomainSpec.ReadI32Le(data, 12);
            r.SpeedOverridePct = DomainSpec.ReadI32Le(data, 16);
            r.SeqSyncId = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FanucStreamJointCmd {
        public const int Magic = 1464994562;
        public int CoordSelectCode;
        public int AxisIndex;
        public int JointCmdMdeg;
        public int IoTypeCode;
        public int LastPacketFlag;
        public static FanucStreamJointCmd Sample() {
            FanucStreamJointCmd r = new FanucStreamJointCmd();
            r.CoordSelectCode = 0;
            r.AxisIndex = 1;
            r.JointCmdMdeg = 25000;
            r.IoTypeCode = 0;
            r.LastPacketFlag = 0;
            return r;
        }
        public bool Validate() {
            if (CoordSelectCode < 0 || CoordSelectCode > 1) return false;
            if (AxisIndex < 0 || AxisIndex > 5) return false;
            if (JointCmdMdeg < -360000 || JointCmdMdeg > 360000) return false;
            if (IoTypeCode < 0 || IoTypeCode > 4) return false;
            if (LastPacketFlag < 0 || LastPacketFlag > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, CoordSelectCode);
            DomainSpec.WriteI32Le(outBuf, 8, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 12, JointCmdMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, IoTypeCode);
            DomainSpec.WriteI32Le(outBuf, 20, LastPacketFlag);
            return 24;
        }
        public static FanucStreamJointCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FanucStreamJointCmd r = new FanucStreamJointCmd();
            r.CoordSelectCode = DomainSpec.ReadI32Le(data, 4);
            r.AxisIndex = DomainSpec.ReadI32Le(data, 8);
            r.JointCmdMdeg = DomainSpec.ReadI32Le(data, 12);
            r.IoTypeCode = DomainSpec.ReadI32Le(data, 16);
            r.LastPacketFlag = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FanucToolIoRegCmd {
        public const int Magic = 1464994563;
        public int RegKindCode;
        public int PortIndex;
        public int RegIntVal;
        public int DoBitVal;
        public int GroupMask;
        public static FanucToolIoRegCmd Sample() {
            FanucToolIoRegCmd r = new FanucToolIoRegCmd();
            r.RegKindCode = 1;
            r.PortIndex = 10;
            r.RegIntVal = 250;
            r.DoBitVal = 1;
            r.GroupMask = 1;
            return r;
        }
        public bool Validate() {
            if (RegKindCode < 0 || RegKindCode > 3) return false;
            if (PortIndex < 1 || PortIndex > 512) return false;
            if (RegIntVal < -100000 || RegIntVal > 100000) return false;
            if (DoBitVal < 0 || DoBitVal > 1) return false;
            if (GroupMask < 1 || GroupMask > 15) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RegKindCode);
            DomainSpec.WriteI32Le(outBuf, 8, PortIndex);
            DomainSpec.WriteI32Le(outBuf, 12, RegIntVal);
            DomainSpec.WriteI32Le(outBuf, 16, DoBitVal);
            DomainSpec.WriteI32Le(outBuf, 20, GroupMask);
            return 24;
        }
        public static FanucToolIoRegCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FanucToolIoRegCmd r = new FanucToolIoRegCmd();
            r.RegKindCode = DomainSpec.ReadI32Le(data, 4);
            r.PortIndex = DomainSpec.ReadI32Le(data, 8);
            r.RegIntVal = DomainSpec.ReadI32Le(data, 12);
            r.DoBitVal = DomainSpec.ReadI32Le(data, 16);
            r.GroupMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FanucStreamStatusTelemetry {
        public const int Magic = 1464994564;
        public int StreamStatusCode;
        public int ServoReadyBit;
        public int MeasForceMn;
        public int MeasJointMdeg;
        public int FaultCode;
        public static FanucStreamStatusTelemetry Sample() {
            FanucStreamStatusTelemetry r = new FanucStreamStatusTelemetry();
            r.StreamStatusCode = 1;
            r.ServoReadyBit = 1;
            r.MeasForceMn = 4200;
            r.MeasJointMdeg = 24980;
            r.FaultCode = 0;
            return r;
        }
        public bool Validate() {
            if (StreamStatusCode < 0 || StreamStatusCode > 8) return false;
            if (ServoReadyBit < 0 || ServoReadyBit > 1) return false;
            if (MeasForceMn < -500000 || MeasForceMn > 500000) return false;
            if (MeasJointMdeg < -360000 || MeasJointMdeg > 360000) return false;
            if (FaultCode < 0 || FaultCode > 99999) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, StreamStatusCode);
            DomainSpec.WriteI32Le(outBuf, 8, ServoReadyBit);
            DomainSpec.WriteI32Le(outBuf, 12, MeasForceMn);
            DomainSpec.WriteI32Le(outBuf, 16, MeasJointMdeg);
            DomainSpec.WriteI32Le(outBuf, 20, FaultCode);
            return 24;
        }
        public static FanucStreamStatusTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            FanucStreamStatusTelemetry r = new FanucStreamStatusTelemetry();
            r.StreamStatusCode = DomainSpec.ReadI32Le(data, 4);
            r.ServoReadyBit = DomainSpec.ReadI32Le(data, 8);
            r.MeasForceMn = DomainSpec.ReadI32Le(data, 12);
            r.MeasJointMdeg = DomainSpec.ReadI32Le(data, 16);
            r.FaultCode = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class FanucRmiControllerClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FanucRmiControllerClient(RobotClient client) { Client = client; }
        public uint InitializeRmiAndStartStream(FanucRmiModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FanucStreamMotionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FanucStreamMotionClient(RobotClient client) { Client = client; }
        public uint SendStreamJointCommand(FanucStreamJointCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FanucToolIoRegisterClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FanucToolIoRegisterClient(RobotClient client) { Client = client; }
        public uint WriteRegisterOrDout(FanucToolIoRegCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class FanucStreamStatusClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public FanucStreamStatusClient(RobotClient client) { Client = client; }
        public uint ReadForceAndStreamStatus(FanucStreamStatusTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 6;
        public const int Nv = 6;
        public const int Nu = 6;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,";
                case 1: return ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",fanuc_stream,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 2; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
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
