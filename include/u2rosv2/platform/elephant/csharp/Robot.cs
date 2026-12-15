using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[3];
        public bool Status;
        public sbyte Pin1;
        public sbyte Pin2;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Status = true;
            rec.Pin1 = (sbyte)(-1);
            rec.Pin2 = (sbyte)(2);
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 0, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Status = bits != 0UL;
            if (!Observation.ProjectAt(data, data.Length, 0, 1, 0, out bits, out rec.positions[1])) return null;
            rec.Pin1 = unchecked((sbyte)(byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 0, 2, 0, out bits, out rec.positions[2])) return null;
            rec.Pin2 = unchecked((sbyte)(byte)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 0 : positions[0];
            dst[at0] = this.Status ? (byte)1 : (byte)0;
            int at1 = wire == null ? 1 : positions[1];
            dst[at1] = unchecked((byte)this.Pin1);
            int at2 = wire == null ? 2 : positions[2];
            dst[at2] = unchecked((byte)this.Pin2);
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
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.elephant.v1";
        public const uint DefaultVersion = 0u;
        public const uint DefaultProfileId = 4148910398u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 43;
        public const int WireTypeCount = 196;
        public const int OfficialRecordCount = 196;
        public const int OfficialConstantCount = 130;
        public const int RouteCount = 12161;
        public const int RouteSampleCount = 16;
        public const int FeedbackRouteCount = 2489;
        public const int CommandRouteCount = 9672;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 5187;
        public const uint PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8 = 782925785u;
        public const uint PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8 = 3563145123u;
        public const uint PROFILE_FOXY_0_0_0 = 3304424573u;
        public const uint PROFILE_GALACTIC_0_0_0 = 1225428449u;
        public const uint PROFILE_HUMBLE_0_0_0 = 4148910398u;
        public const uint PROFILE_KINETIC_0_1_0 = 1374060347u;
        public const uint PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0 = 2753158050u;
        public const uint PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0 = 2809703971u;
        public const uint PROFILE_MELODIC_0_1_0 = 1459073557u;
        public const uint PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0 = 148827975u;
        public const uint PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0 = 3305684269u;
        public const uint PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0 = 2289636462u;
        public const uint PROFILE_MERCURY_ROS_B3_URDF_0_1_0 = 875340020u;
        public const uint PROFILE_MERCURY_ROS_NOETIC_0_1_0 = 4077659809u;
        public const uint PROFILE_MERCURY_ROS2_GALACTIC_0_4_0 = 4051266936u;
        public const uint PROFILE_MERCURY_ROS2_HUMBLE_0_4_0 = 3464990267u;
        public const uint PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0 = 602633830u;
        public const uint PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0 = 1480564859u;
        public const uint PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0 = 299372540u;
        public const uint PROFILE_MERCURY_X1_ROS_MAIN_0_0_0 = 2622385943u;
        public const uint PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0 = 1583069327u;
        public const uint PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0 = 443897365u;
        public const uint PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0 = 3393296063u;
        public const uint PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0 = 260174315u;
        public const uint PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0 = 2807653249u;
        public const uint PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0 = 3482657466u;
        public const uint PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0 = 2967575275u;
        public const uint PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0 = 399070286u;
        public const uint PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0 = 935576441u;
        public const uint PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0 = 546306549u;
        public const uint PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0 = 3918935422u;
        public const uint PROFILE_MYCOBOT_ROS_MAIN_0_1_0 = 3617122478u;
        public const uint PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0 = 1888427280u;
        public const uint PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0 = 879517379u;
        public const uint PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0 = 1417966139u;
        public const uint PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0 = 1926881405u;
        public const uint PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0 = 3790711514u;
        public const uint PROFILE_MYCOBOTCPP_0_1_0 = 1639922216u;
        public const uint PROFILE_MYCOBOTCPPLIB_0_1_0 = 2147288709u;
        public const uint PROFILE_NOETIC_0_1_0 = 2368934880u;
        public const uint PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0 = 212718355u;
        public const uint PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0 = 229950999u;
        public const uint PROFILE_PYMYCOBOT_4_0_8 = 1033834955u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE = 5037111u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 55792468u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 109156463u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS = 145367230u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS = 157271548u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE = 168723548u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST = 176616262u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST = 214978139u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE = 261204871u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS = 308118490u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS = 327691582u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST = 416174258u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE = 440929000u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE = 450967154u;
        public const uint WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT = 479875479u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL = 506028302u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK = 535818194u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS = 555584940u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE = 579217124u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 580424234u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE = 580881132u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 596435974u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST = 637163484u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES = 700372822u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST = 721356334u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST = 847181767u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS = 922071188u;
        public const uint WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE = 967100605u;
        public const uint WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE = 969946829u;
        public const uint WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE = 1016417540u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES = 1032338600u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT = 1046650220u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 1071209689u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE = 1162984669u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS = 1182040095u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE = 1220869993u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 1226658743u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST = 1246978503u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1274783880u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1286097572u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST = 1300397763u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
        public const uint WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST = 1307126391u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST = 1322957997u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 1360475183u;
        public const uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1409825137u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST = 1439191275u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION = 1455395032u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES = 1460201143u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT = 1462963354u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE = 1527306314u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST = 1542884315u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE = 1560982298u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST = 1576972918u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE = 1689970867u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS = 1725199954u;
        public const uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST = 1874193474u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1876347320u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS = 1886886619u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD = 1954036294u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1954815329u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST = 1966688278u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 1982816841u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR = 1995036703u;
        public const uint WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP = 1997750961u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 2051093813u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS = 2096198265u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 2139638007u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE = 2153295648u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS = 2179536925u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST = 2207300121u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE = 2311254100u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS = 2321069758u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES = 2355810268u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST = 2383249296u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST = 2393101565u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE = 2434527927u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING = 2452646660u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 2510118489u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES = 2516481625u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS = 2647259087u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE = 2684665432u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME = 2744139905u;
        public const uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE = 2797724334u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE = 2809439338u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS = 2820294552u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE = 2829282394u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES = 2832608085u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST = 2847822176u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
        public const uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES = 2858166427u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST = 2865629755u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE = 2867151386u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST = 2922973129u;
        public const uint WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE = 2932879065u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970u;
        public const uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST = 3040239174u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES = 3208041128u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE = 3229189854u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE = 3253657309u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3285729848u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE = 3312670193u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS = 3326974057u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3327095647u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX = 3386229266u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE = 3396304275u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT = 3480724124u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS = 3558315859u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3563937236u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST = 3602290253u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES = 3604868255u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY = 3626744857u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST = 3678509857u;
        public const uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE = 3723650349u;
        public const uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228u;
        public const uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
        public const uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS = 3746500269u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY = 3753745686u;
        public const uint WIRE_TYPE_STD_MSGS_MSG_EMPTY = 3773208729u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST = 3781210670u;
        public const uint WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST = 3788024103u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST = 3849109079u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION = 3915608917u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 3957317228u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST = 3961850521u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3969836324u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE = 3994481159u;
        public const uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
        public const uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES = 4044597332u;
        public const uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE = 4044927344u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST = 4051798020u;
        public const uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST = 4097660428u;
        public const uint WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366u;
        public const uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE = 4113859415u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES = 4164861030u;
        public const uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE = 4191487779u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE = 4194697145u;
        public const uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT = 4195229743u;
        public const uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER = 4203326197u;
        public const uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 4207309064u;
        public const uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE = 4280250994u;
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
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
        public const int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
        public const int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
        public const int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED = 2;
        public const int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK = 0;
        public const int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT = 1;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT = -30;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE = -22;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE = -25;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED = -4;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH = -29;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE = 99999;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE = -21;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED = -14;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION = -12;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID = -27;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS = -13;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS = -16;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME = -15;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME = -18;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN = -2;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME = -19;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE = -17;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE = -3;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION = -31;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED = -1;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED = -7;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE = -23;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE = -24;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID = -26;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION = -10;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS = -11;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS = 1;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT = -6;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA = -5;
        public const int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE = -28;
        public const int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR = 1;
        public const int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES = 0;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX = 128;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING = 256;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS = 512;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP = 32;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE = 2;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS = 4;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS = 1;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS = 64;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY = 16;
        public const int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES = 8;
        public const int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X = 2;
        public const int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y = 1;
        public const int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z = 0;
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
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED = 1;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU = 1;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D = 7;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS = 3;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE = 4;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE = 6;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D = 9;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D = 8;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS = 5;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK = 3;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN = 4;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP = 5;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE = 1;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE = 1;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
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
        public const int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK = 0;
        public const int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH = 2;
        public const int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN = 1;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,controller_manager_msgs/msg/ChainConnection,controller_manager_msgs/msg/ControllerState,controller_manager_msgs/srv/ListControllers_Request,controller_manager_msgs/srv/ListControllers_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,mecharm_interfaces/msg/MecharmAngles,mecharm_interfaces/msg/MecharmCoords,mecharm_interfaces/msg/MecharmGripperStatus,mecharm_interfaces/msg/MecharmPumpStatus,mecharm_interfaces/msg/MecharmSetAngles,mecharm_interfaces/msg/MecharmSetCoords,mecharm_interfaces/srv/GetAngles_Request,mecharm_interfaces/srv/GetAngles_Response,mecharm_interfaces/srv/GetCoords_Request,mecharm_interfaces/srv/GetCoords_Response,mecharm_interfaces/srv/GripperStatus_Request,";
                case 1: return ",mecharm_interfaces/srv/GripperStatus_Response,mecharm_interfaces/srv/PumpStatus_Request,mecharm_interfaces/srv/PumpStatus_Response,mecharm_interfaces/srv/SetAngles_Request,mecharm_interfaces/srv/SetAngles_Response,mecharm_interfaces/srv/SetCoords_Request,mecharm_interfaces/srv/SetCoords_Response,moveit_msgs/msg/AllowedCollisionEntry,moveit_msgs/msg/AllowedCollisionMatrix,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/BoundingVolume,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/ConstraintEvalResult,moveit_msgs/msg/Constraints,moveit_msgs/msg/ContactInformation,moveit_msgs/msg/CostSource,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/JointConstraint,moveit_msgs/msg/LinkPadding,moveit_msgs/msg/LinkScale,moveit_msgs/msg/MoveItErrorCodes,moveit_msgs/msg/ObjectColor,moveit_msgs/msg/OrientationConstraint,moveit_msgs/msg/PlanningScene,moveit_msgs/msg/PlanningSceneComponents,moveit_msgs/msg/PlanningSceneWorld,moveit_msgs/msg/PositionConstraint,moveit_msgs/msg/PositionIKRequest,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,moveit_msgs/msg/VisibilityConstraint,moveit_msgs/srv/ApplyPlanningScene_Request,moveit_msgs/srv/ApplyPlanningScene_Response,moveit_msgs/srv/GetPlanningScene_Request,moveit_msgs/srv/GetPlanningScene_Response,moveit_msgs/srv/GetPositionIK_Request,moveit_msgs/srv/GetPositionIK_Response,moveit_msgs/srv/GetStateValidity_Request,moveit_msgs/srv/GetStateValidity_Response,mycobot_interfaces/msg/MycobotAngles,mycobot_interfaces/msg/MycobotCoords,mycobot_interfaces/msg/MycobotGripperStatus,mycobot_interfaces/msg/MycobotPumpStatus,mycobot_interfaces/msg/MycobotSetAngles,mycobot_interfaces/msg/MycobotSetCoords,mycobot_interfaces/srv/GetAngles_Request,mycobot_interfaces/srv/GetAngles_Response,mycobot_interfaces/srv/GetCoords_Request,";
                case 2: return ",mycobot_interfaces/srv/GetCoords_Response,mycobot_interfaces/srv/GripperStatus_Request,mycobot_interfaces/srv/GripperStatus_Response,mycobot_interfaces/srv/PumpStatus_Request,mycobot_interfaces/srv/PumpStatus_Response,mycobot_interfaces/srv/SetAngles_Request,mycobot_interfaces/srv/SetAngles_Response,mycobot_interfaces/srv/SetCoords_Request,mycobot_interfaces/srv/SetCoords_Response,mycobot_pro450_interfaces/msg/MycobotAngles,mycobot_pro450_interfaces/msg/MycobotCoords,mycobot_pro450_interfaces/msg/MycobotGripperStatus,mycobot_pro450_interfaces/msg/MycobotSetAngles,mycobot_pro450_interfaces/msg/MycobotSetCoords,mycobot_pro450_interfaces/srv/GetAngles_Request,mycobot_pro450_interfaces/srv/GetAngles_Response,mycobot_pro450_interfaces/srv/GetCoords_Request,mycobot_pro450_interfaces/srv/GetCoords_Response,mycobot_pro450_interfaces/srv/GetGripperValue_Request,mycobot_pro450_interfaces/srv/GetGripperValue_Response,mycobot_pro450_interfaces/srv/GripperStatus_Request,mycobot_pro450_interfaces/srv/GripperStatus_Response,mycobot_pro450_interfaces/srv/SetAngles_Request,mycobot_pro450_interfaces/srv/SetAngles_Response,mycobot_pro450_interfaces/srv/SetCoords_Request,mycobot_pro450_interfaces/srv/SetCoords_Response,mycobotpro450_gazeboros2/srv/Pro450Rpc_Request,mycobotpro450_gazeboros2/srv/Pro450Rpc_Response,mycobotpro630_gazeboros2/srv/Pro630Rpc_Request,mycobotpro630_gazeboros2/srv/Pro630Rpc_Response,mypalletizer_interfaces/msg/MypalAngles,mypalletizer_interfaces/msg/MypalCoords,mypalletizer_interfaces/msg/MypalGripperStatus,mypalletizer_interfaces/msg/MypalPumpStatus,mypalletizer_interfaces/msg/MypalSetAngles,mypalletizer_interfaces/msg/MypalSetCoords,mypalletizer_interfaces/srv/GetAngles_Request,mypalletizer_interfaces/srv/GetAngles_Response,";
                case 3: return ",mypalletizer_interfaces/srv/GetCoords_Request,mypalletizer_interfaces/srv/GetCoords_Response,mypalletizer_interfaces/srv/GripperStatus_Request,mypalletizer_interfaces/srv/GripperStatus_Response,mypalletizer_interfaces/srv/PumpStatus_Request,mypalletizer_interfaces/srv/PumpStatus_Response,mypalletizer_interfaces/srv/SetAngles_Request,mypalletizer_interfaces/srv/SetAngles_Response,mypalletizer_interfaces/srv/SetCoords_Request,mypalletizer_interfaces/srv/SetCoords_Response,object_recognition_msgs/msg/ObjectType,octomap_msgs/msg/Octomap,octomap_msgs/msg/OctomapWithPose,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Bool,std_msgs/msg/ColorRGBA,std_msgs/msg/Empty,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/Empty_Request,std_srvs/srv/Empty_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,ultraarm_p1_interfaces/msg/MycobotAngles,ultraarm_p1_interfaces/msg/MycobotCoords,ultraarm_p1_interfaces/msg/MycobotGripperStatus,ultraarm_p1_interfaces/msg/MycobotSetAngles,ultraarm_p1_interfaces/msg/MycobotSetCoords,ultraarm_p1_interfaces/srv/GetAngles_Request,ultraarm_p1_interfaces/srv/GetAngles_Response,ultraarm_p1_interfaces/srv/GetCoords_Request,ultraarm_p1_interfaces/srv/GetCoords_Response,ultraarm_p1_interfaces/srv/GetGripperValue_Request,";
                case 4: return ",ultraarm_p1_interfaces/srv/GetGripperValue_Response,ultraarm_p1_interfaces/srv/GripperStatus_Request,ultraarm_p1_interfaces/srv/GripperStatus_Response,ultraarm_p1_interfaces/srv/SetAngles_Request,ultraarm_p1_interfaces/srv/SetAngles_Response,ultraarm_p1_interfaces/srv/SetCoords_Request,ultraarm_p1_interfaces/srv/SetCoords_Response,unique_identifier_msgs/msg/UUID,visualization_msgs/msg/InteractiveMarker,visualization_msgs/msg/InteractiveMarkerControl,visualization_msgs/msg/InteractiveMarkerFeedback,visualization_msgs/msg/InteractiveMarkerPose,visualization_msgs/msg/InteractiveMarkerUpdate,visualization_msgs/msg/Marker,visualization_msgs/msg/MenuEntry,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_digital_input,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 5; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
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

        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_elephant_command_result")]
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
        public const int DomainControlHz = 100;
        public const int MYCOBOT_POWER_OFF = 0;
        public const int MYCOBOT_POWER_ON = 1;
        public const int MYCOBOT_SERVO_FOCUS_ALL = 7;
        public const int MYCOBOT_GRIPPER_OPEN = 0;
        public const int MYCOBOT_GRIPPER_CLOSE = 1;
        public const int MYARM_PUMP_OFF = 0;
        public const int MYARM_PUMP_ON = 1;
        public const int MYCOBOT_FRESH_MODE_RT = 1;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class MyCobotPowerModeCmd {
        public const int Magic = 1464994305;
        public int PowerOnBit;
        public int FreshModeCode;
        public int ServoFocusBit;
        public int BaudPresetCode;
        public int RgbLedCode;
        public static MyCobotPowerModeCmd Sample() {
            MyCobotPowerModeCmd r = new MyCobotPowerModeCmd();
            r.PowerOnBit = 1;
            r.FreshModeCode = 1;
            r.ServoFocusBit = 1;
            r.BaudPresetCode = 2;
            r.RgbLedCode = 2;
            return r;
        }
        public bool Validate() {
            if (PowerOnBit < 0 || PowerOnBit > 1) return false;
            if (FreshModeCode < 0 || FreshModeCode > 1) return false;
            if (ServoFocusBit < 0 || ServoFocusBit > 1) return false;
            if (BaudPresetCode < 0 || BaudPresetCode > 4) return false;
            if (RgbLedCode < 0 || RgbLedCode > 7) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PowerOnBit);
            DomainSpec.WriteI32Le(outBuf, 8, FreshModeCode);
            DomainSpec.WriteI32Le(outBuf, 12, ServoFocusBit);
            DomainSpec.WriteI32Le(outBuf, 16, BaudPresetCode);
            DomainSpec.WriteI32Le(outBuf, 20, RgbLedCode);
            return 24;
        }
        public static MyCobotPowerModeCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            MyCobotPowerModeCmd r = new MyCobotPowerModeCmd();
            r.PowerOnBit = DomainSpec.ReadI32Le(data, 4);
            r.FreshModeCode = DomainSpec.ReadI32Le(data, 8);
            r.ServoFocusBit = DomainSpec.ReadI32Le(data, 12);
            r.BaudPresetCode = DomainSpec.ReadI32Le(data, 16);
            r.RgbLedCode = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class MyCobotAnglesSpeedCmd {
        public const int Magic = 1464994306;
        public int ServoId;
        public int CoordMode;
        public int AngleMdeg;
        public int SpeedPct;
        public int InterpMode;
        public static MyCobotAnglesSpeedCmd Sample() {
            MyCobotAnglesSpeedCmd r = new MyCobotAnglesSpeedCmd();
            r.ServoId = 1;
            r.CoordMode = 0;
            r.AngleMdeg = 30000;
            r.SpeedPct = 50;
            r.InterpMode = 0;
            return r;
        }
        public bool Validate() {
            if (ServoId < 1 || ServoId > 7) return false;
            if (CoordMode < 0 || CoordMode > 2) return false;
            if (AngleMdeg < -175000 || AngleMdeg > 175000) return false;
            if (SpeedPct < 1 || SpeedPct > 100) return false;
            if (InterpMode < 0 || InterpMode > 1) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, ServoId);
            DomainSpec.WriteI32Le(outBuf, 8, CoordMode);
            DomainSpec.WriteI32Le(outBuf, 12, AngleMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, SpeedPct);
            DomainSpec.WriteI32Le(outBuf, 20, InterpMode);
            return 24;
        }
        public static MyCobotAnglesSpeedCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            MyCobotAnglesSpeedCmd r = new MyCobotAnglesSpeedCmd();
            r.ServoId = DomainSpec.ReadI32Le(data, 4);
            r.CoordMode = DomainSpec.ReadI32Le(data, 8);
            r.AngleMdeg = DomainSpec.ReadI32Le(data, 12);
            r.SpeedPct = DomainSpec.ReadI32Le(data, 16);
            r.InterpMode = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class MyCobotGripperIoCmd {
        public const int Magic = 1464994307;
        public int GripperStateCode;
        public int GripperValueU8;
        public int GripperSpeedPct;
        public int PumpEnableBit;
        public int PinIoMask;
        public static MyCobotGripperIoCmd Sample() {
            MyCobotGripperIoCmd r = new MyCobotGripperIoCmd();
            r.GripperStateCode = 1;
            r.GripperValueU8 = 45;
            r.GripperSpeedPct = 60;
            r.PumpEnableBit = 1;
            r.PinIoMask = 3;
            return r;
        }
        public bool Validate() {
            if (GripperStateCode < 0 || GripperStateCode > 1) return false;
            if (GripperValueU8 < 0 || GripperValueU8 > 100) return false;
            if (GripperSpeedPct < 1 || GripperSpeedPct > 100) return false;
            if (PumpEnableBit < 0 || PumpEnableBit > 1) return false;
            if (PinIoMask < 0 || PinIoMask > 15) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GripperStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, GripperValueU8);
            DomainSpec.WriteI32Le(outBuf, 12, GripperSpeedPct);
            DomainSpec.WriteI32Le(outBuf, 16, PumpEnableBit);
            DomainSpec.WriteI32Le(outBuf, 20, PinIoMask);
            return 24;
        }
        public static MyCobotGripperIoCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            MyCobotGripperIoCmd r = new MyCobotGripperIoCmd();
            r.GripperStateCode = DomainSpec.ReadI32Le(data, 4);
            r.GripperValueU8 = DomainSpec.ReadI32Le(data, 8);
            r.GripperSpeedPct = DomainSpec.ReadI32Le(data, 12);
            r.PumpEnableBit = DomainSpec.ReadI32Le(data, 16);
            r.PinIoMask = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class MyCobotStatusTelemetry {
        public const int Magic = 1464994308;
        public int PowerStatusBit;
        public int PumpActiveBit;
        public int MeasAngleMdeg;
        public int ServoTempMc;
        public int ErrorFlagWord;
        public static MyCobotStatusTelemetry Sample() {
            MyCobotStatusTelemetry r = new MyCobotStatusTelemetry();
            r.PowerStatusBit = 1;
            r.PumpActiveBit = 1;
            r.MeasAngleMdeg = 29950;
            r.ServoTempMc = 36500;
            r.ErrorFlagWord = 0;
            return r;
        }
        public bool Validate() {
            if (PowerStatusBit < 0 || PowerStatusBit > 1) return false;
            if (PumpActiveBit < 0 || PumpActiveBit > 1) return false;
            if (MeasAngleMdeg < -175000 || MeasAngleMdeg > 175000) return false;
            if (ServoTempMc < 0 || ServoTempMc > 85000) return false;
            if (ErrorFlagWord < 0 || ErrorFlagWord > 255) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, PowerStatusBit);
            DomainSpec.WriteI32Le(outBuf, 8, PumpActiveBit);
            DomainSpec.WriteI32Le(outBuf, 12, MeasAngleMdeg);
            DomainSpec.WriteI32Le(outBuf, 16, ServoTempMc);
            DomainSpec.WriteI32Le(outBuf, 20, ErrorFlagWord);
            return 24;
        }
        public static MyCobotStatusTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            MyCobotStatusTelemetry r = new MyCobotStatusTelemetry();
            r.PowerStatusBit = DomainSpec.ReadI32Le(data, 4);
            r.PumpActiveBit = DomainSpec.ReadI32Le(data, 8);
            r.MeasAngleMdeg = DomainSpec.ReadI32Le(data, 12);
            r.ServoTempMc = DomainSpec.ReadI32Le(data, 16);
            r.ErrorFlagWord = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class MyCobotPowerServoClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public MyCobotPowerServoClient(RobotClient client) { Client = client; }
        public uint PowerOnAndEnableFreshMode(MyCobotPowerModeCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MyCobotJointAnglesClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public MyCobotJointAnglesClient(RobotClient client) { Client = client; }
        public uint SendJointAngles(MyCobotAnglesSpeedCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MyCobotGripperPumpClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public MyCobotGripperPumpClient(RobotClient client) { Client = client; }
        public uint ControlGripperAndPump(MyCobotGripperIoCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MyCobotStatusTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public MyCobotStatusTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodePumpAndServoState(MyCobotStatusTelemetry cmd, byte[] dst, out int written) {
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
        public const int Nq = 12;
        public const int Nv = 12;
        public const int Nu = 0;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port,";
                case 1: return ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,";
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
