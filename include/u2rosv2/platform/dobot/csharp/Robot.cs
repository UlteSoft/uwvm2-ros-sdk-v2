using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public bool IsEnable;
        public bool IsConnected;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.IsEnable = false;
            rec.IsConnected = true;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.IsEnable = bits != 0UL;
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 0, out bits, out rec.positions[1])) return null;
            rec.IsConnected = bits != 0UL;
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            dst[at0] = this.IsEnable ? (byte)1 : (byte)0;
            int at1 = wire == null ? 5 : positions[1];
            dst[at1] = this.IsConnected ? (byte)1 : (byte)0;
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.dobot.v1";
        public const uint DefaultVersion = 263685u;
        public const uint DefaultProfileId = 1184024337u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 14;
        public const int WireTypeCount = 294;
        public const int OfficialRecordCount = 294;
        public const int OfficialConstantCount = 40;
        public const int RouteCount = 1206;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 72;
        public const int CommandRouteCount = 1134;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_ATOM_SDK_0_0_0 = 1904563625u;
        public const uint PROFILE_ATOM_0_0_0 = 2995682040u;
        public const uint PROFILE_M1PRO_1_0_0 = 2937013493u;
        public const uint PROFILE_MAGICIAN_0_0_0 = 3043431004u;
        public const uint PROFILE_MG400_1_0_0 = 1144540664u;
        public const uint PROFILE_ROS1_V3_1_0_0 = 1268151081u;
        public const uint PROFILE_ROS1_V4_1_0_0 = 2738483588u;
        public const uint PROFILE_ROS2_V3_0_0_0 = 570730689u;
        public const uint PROFILE_ROS2_V4_SDK_4_6_5 = 200654840u;
        public const uint PROFILE_ROS2_V4_4_6_5 = 1184024337u;
        public const uint PROFILE_TCP4_1_0_0 = 29948543u;
        public const uint PROFILE_TCP6_V3_1_0_0 = 928681657u;
        public const uint PROFILE_TCP6_V4_4_6_5 = 203463102u;
        public const uint PROFILE_VISION_0_0_0 = 1097253777u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = 9043073u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = 32177694u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = 48299780u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = 55283760u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = 61836880u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = 63733464u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = 69891711u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = 78753926u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = 80366653u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = 81295057u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = 144369512u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = 172943906u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = 192690684u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = 195063432u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = 217152823u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = 272336390u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = 291894339u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = 306691645u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = 307830680u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = 335992133u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = 355208381u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = 378281934u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = 387314565u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = 388774708u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = 407189145u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = 431419619u;
        public const uint WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = 477373489u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = 522320911u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = 531008595u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = 539761604u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = 553559182u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = 565522125u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = 570664824u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = 576706944u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = 595472316u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = 596949737u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = 610203524u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = 617552712u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = 621259579u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = 622616391u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = 631505717u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = 633691301u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = 654381005u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = 660950545u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = 669448377u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = 673189959u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = 717149479u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = 724304046u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = 748835491u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = 749372105u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = 788419742u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = 791894204u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = 824773546u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = 863656534u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = 881352601u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = 887424747u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = 897404920u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = 898549084u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = 970398271u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = 1001678167u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = 1044055650u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = 1053991615u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = 1086332206u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = 1094423857u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = 1100001144u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = 1112379804u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = 1122697913u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = 1157711681u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = 1186745506u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = 1190505230u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = 1211896151u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = 1215205333u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = 1241001267u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = 1245612131u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = 1249941950u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = 1262288411u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = 1274269094u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = 1325792849u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = 1336031518u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = 1344260786u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = 1378552686u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = 1383486770u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = 1440058985u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = 1460091938u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = 1465285635u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = 1475307339u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = 1478768800u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = 1512921026u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = 1520258264u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = 1526631293u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = 1547325666u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = 1567373401u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = 1574980082u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = 1584015239u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = 1602959164u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = 1613852214u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = 1656648377u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = 1659579408u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = 1661069995u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = 1674196052u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = 1689337323u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = 1691241103u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = 1708474781u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = 1724298780u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = 1726949814u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = 1730998721u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = 1741538374u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = 1765842779u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = 1766476325u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = 1767656144u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = 1768452774u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = 1816824210u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = 1820942438u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = 1884994413u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = 1909381618u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = 1938841576u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = 1952075933u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = 1990999323u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = 2027839431u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = 2048151568u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = 2056258728u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = 2097204487u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = 2097344339u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = 2115233882u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = 2149806870u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = 2160891150u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = 2170570010u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = 2172559764u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = 2197258601u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = 2212243130u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = 2256213573u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = 2260270691u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = 2268780028u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = 2285739546u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = 2310183869u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = 2317326045u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = 2321442939u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = 2330308279u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = 2338105386u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = 2338118335u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = 2433970742u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = 2442984773u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = 2449005200u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = 2450281071u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = 2494782935u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = 2499307893u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = 2499772590u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = 2552830760u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = 2564378642u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = 2564527705u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = 2580312184u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = 2586170131u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = 2586184218u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = 2593188527u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = 2639549209u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = 2645227634u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = 2658292627u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = 2659155601u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = 2665834548u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = 2667727771u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = 2673534702u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = 2704127891u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = 2719163274u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = 2743120866u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = 2747402748u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = 2772469970u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = 2780700222u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = 2806212504u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = 2808828535u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = 2834269640u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = 2858169947u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = 2861265636u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = 2902768656u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = 2943645851u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = 2967690644u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = 2980966252u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = 3004001984u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = 3012858305u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = 3044920649u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = 3086772871u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = 3086855492u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = 3123191449u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = 3138216395u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = 3163264105u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = 3180829560u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = 3201024812u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = 3223095291u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = 3242965471u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = 3244087147u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = 3245479529u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = 3248632812u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = 3249660112u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = 3251624470u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = 3265482511u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = 3267164752u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = 3278885493u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = 3281140549u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = 3299913902u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = 3302257723u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = 3316298345u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = 3320695282u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = 3359732348u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = 3387583818u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = 3397373359u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = 3452729374u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = 3474546060u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = 3488061935u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = 3501400826u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = 3526533940u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = 3583421549u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = 3591787882u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = 3603617658u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = 3610316730u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = 3626445536u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = 3640960548u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = 3648279700u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = 3669767010u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = 3677599985u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = 3723914641u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = 3761767401u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = 3775785935u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = 3775997998u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = 3779780052u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = 3790544423u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = 3824995553u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = 3871941986u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = 3879407998u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = 3880767487u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = 3956718404u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = 3957377878u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = 3975267712u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = 4001919069u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = 4029205819u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = 4062109113u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = 4063344593u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = 4069416757u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = 4096859700u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = 4100064879u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = 4138367817u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = 4143945356u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = 4160936769u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = 4185395496u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = 4193700834u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = 4193882979u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = 4204300267u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = 4205074382u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = 4212686692u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = 4214013904u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = 4231576732u;
        public const uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = 4249379589u;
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
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2;
        public const int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,";
                case 1: return ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,";
                case 2: return ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,";
                case 3: return ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,";
                case 4: return ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,";
                case 5: return ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,";
                case 6: return ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 7; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_dobot_command_result")]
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
        public const int DomainControlHz = 250;
        public const int DOBOT_MODE_INIT = 1;
        public const int DOBOT_MODE_BRAKE_OPEN = 2;
        public const int DOBOT_MODE_POWEROFF = 3;
        public const int DOBOT_MODE_DISABLED = 4;
        public const int DOBOT_MODE_ENABLE = 5;
        public const int DOBOT_MODE_RUNNING = 7;
        public const int DOBOT_MODE_ERROR = 9;
        public const int DOBOT_SERVOJ_READY = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class DobotDashboardModeCmd {
        public const int Magic = 1464993793;
        public int DashboardOpCode;
        public int SpeedFactorPct;
        public int PayloadG;
        public int UserFrameIdx;
        public int ClearAlarmBit;
        public static DobotDashboardModeCmd Sample() {
            DobotDashboardModeCmd r = new DobotDashboardModeCmd();
            r.DashboardOpCode = 5;
            r.SpeedFactorPct = 60;
            r.PayloadG = 1500;
            r.UserFrameIdx = 0;
            r.ClearAlarmBit = 1;
            return r;
        }
        public bool Validate() {
            if (DashboardOpCode < 1 || DashboardOpCode > 11) return false;
            if (SpeedFactorPct < 1 || SpeedFactorPct > 100) return false;
            if (PayloadG < 0 || PayloadG > 20000) return false;
            if (UserFrameIdx < 0 || UserFrameIdx > 9) return false;
            if (ClearAlarmBit < 0 || ClearAlarmBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, DashboardOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, SpeedFactorPct);
            DomainSpec.WriteI32Le(outBuf, 12, PayloadG);
            DomainSpec.WriteI32Le(outBuf, 16, UserFrameIdx);
            DomainSpec.WriteI32Le(outBuf, 20, ClearAlarmBit);
            return 24;
        }
        public static DobotDashboardModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DobotDashboardModeCmd r = new DobotDashboardModeCmd();
            r.DashboardOpCode = DomainSpec.ReadI32Le(data, 4);
            r.SpeedFactorPct = DomainSpec.ReadI32Le(data, 8);
            r.PayloadG = DomainSpec.ReadI32Le(data, 12);
            r.UserFrameIdx = DomainSpec.ReadI32Le(data, 16);
            r.ClearAlarmBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DobotMovJServoCmd {
        public const int Magic = 1464993794;
        public int MotionCmdCode;
        public int AxisIndex;
        public int TargetMdeg;
        public int VelRatioPct;
        public int AccRatioPct;
        public static DobotMovJServoCmd Sample() {
            DobotMovJServoCmd r = new DobotMovJServoCmd();
            r.MotionCmdCode = 1;
            r.AxisIndex = 1;
            r.TargetMdeg = 30000;
            r.VelRatioPct = 50;
            r.AccRatioPct = 45;
            return r;
        }
        public bool Validate() {
            if (MotionCmdCode < 0 || MotionCmdCode > 5) return false;
            if (AxisIndex < 0 || AxisIndex > 5) return false;
            if (TargetMdeg < -360000 || TargetMdeg > 360000) return false;
            if (VelRatioPct < 1 || VelRatioPct > 100) return false;
            if (AccRatioPct < 1 || AccRatioPct > 100) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, MotionCmdCode);
            DomainSpec.WriteI32Le(outBuf, 8, AxisIndex);
            DomainSpec.WriteI32Le(outBuf, 12, TargetMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, VelRatioPct);
            DomainSpec.WriteI32Le(outBuf, 20, AccRatioPct);
            return 24;
        }
        public static DobotMovJServoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DobotMovJServoCmd r = new DobotMovJServoCmd();
            r.MotionCmdCode = DomainSpec.ReadI32Le(data, 4);
            r.AxisIndex = DomainSpec.ReadI32Le(data, 8);
            r.TargetMdeg = DomainSpec.ReadI32Le(data, 12);
            r.VelRatioPct = DomainSpec.ReadI32Le(data, 16);
            r.AccRatioPct = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DobotToolIoCmd {
        public const int Magic = 1464993795;
        public int ToolDoIdx;
        public int ToolDoState;
        public int ToolAoMv;
        public int CollisionLvl;
        public int SuctionEnableBit;
        public static DobotToolIoCmd Sample() {
            DobotToolIoCmd r = new DobotToolIoCmd();
            r.ToolDoIdx = 1;
            r.ToolDoState = 1;
            r.ToolAoMv = 5000;
            r.CollisionLvl = 3;
            r.SuctionEnableBit = 1;
            return r;
        }
        public bool Validate() {
            if (ToolDoIdx < 0 || ToolDoIdx > 15) return false;
            if (ToolDoState < 0 || ToolDoState > 1) return false;
            if (ToolAoMv < 0 || ToolAoMv > 10000) return false;
            if (CollisionLvl < 0 || CollisionLvl > 5) return false;
            if (SuctionEnableBit < 0 || SuctionEnableBit > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ToolDoIdx);
            DomainSpec.WriteI32Le(outBuf, 8, ToolDoState);
            DomainSpec.WriteI32Le(outBuf, 12, ToolAoMv);
            DomainSpec.WriteI32Le(outBuf, 16, CollisionLvl);
            DomainSpec.WriteI32Le(outBuf, 20, SuctionEnableBit);
            return 24;
        }
        public static DobotToolIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DobotToolIoCmd r = new DobotToolIoCmd();
            r.ToolDoIdx = DomainSpec.ReadI32Le(data, 4);
            r.ToolDoState = DomainSpec.ReadI32Le(data, 8);
            r.ToolAoMv = DomainSpec.ReadI32Le(data, 12);
            r.CollisionLvl = DomainSpec.ReadI32Le(data, 16);
            r.SuctionEnableBit = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DobotRealtimeTelemetry {
        public const int Magic = 1464993796;
        public int RobotModeCode;
        public int ErrorStatusFlag;
        public int SpeedScalingPct;
        public int ActualQMdeg;
        public int ToolDiMask;
        public static DobotRealtimeTelemetry Sample() {
            DobotRealtimeTelemetry r = new DobotRealtimeTelemetry();
            r.RobotModeCode = 5;
            r.ErrorStatusFlag = 0;
            r.SpeedScalingPct = 60;
            r.ActualQMdeg = 29980;
            r.ToolDiMask = 3;
            return r;
        }
        public bool Validate() {
            if (RobotModeCode < 1 || RobotModeCode > 11) return false;
            if (ErrorStatusFlag < 0 || ErrorStatusFlag > 1) return false;
            if (SpeedScalingPct < 0 || SpeedScalingPct > 100) return false;
            if (ActualQMdeg < -360000 || ActualQMdeg > 360000) return false;
            if (ToolDiMask < 0 || ToolDiMask > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, RobotModeCode);
            DomainSpec.WriteI32Le(outBuf, 8, ErrorStatusFlag);
            DomainSpec.WriteI32Le(outBuf, 12, SpeedScalingPct);
            DomainSpec.WriteI32Le(outBuf, 16, ActualQMdeg);
            DomainSpec.WriteI32Le(outBuf, 20, ToolDiMask);
            return 24;
        }
        public static DobotRealtimeTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            DobotRealtimeTelemetry r = new DobotRealtimeTelemetry();
            r.RobotModeCode = DomainSpec.ReadI32Le(data, 4);
            r.ErrorStatusFlag = DomainSpec.ReadI32Le(data, 8);
            r.SpeedScalingPct = DomainSpec.ReadI32Le(data, 12);
            r.ActualQMdeg = DomainSpec.ReadI32Le(data, 16);
            r.ToolDiMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class DobotDashboardClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DobotDashboardClient(RobotClient client) { Client = client; }
        public uint EnableAndClearError(DobotDashboardModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DobotMotionMoveClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DobotMotionMoveClient(RobotClient client) { Client = client; }
        public uint SendMovJOrServoJ(DobotMovJServoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DobotToolIoGripperClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DobotToolIoGripperClient(RobotClient client) { Client = client; }
        public uint SetToolDigitalOutput(DobotToolIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class DobotRealtimeTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public DobotRealtimeTelemetryClient(RobotClient client) { Client = client; }
        public uint ReadRobotStatusPacket(DobotRealtimeTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nu = 0;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,";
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
