package u2rosv2.platform.elephant;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for elephant. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.elephant.v1";
    public static final int DEFAULT_VERSION = (int)(0L);
    public static final int DEFAULT_PROFILE_ID = (int)(4148910398L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 43;
    public static final int WIRE_TYPE_COUNT = 196;
    public static final int OFFICIAL_RECORD_COUNT = 196;
    public static final int OFFICIAL_CONSTANT_COUNT = 130;
    public static final int ROUTE_COUNT = 12161;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 2489;
    public static final int COMMAND_ROUTE_COUNT = 9672;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 5187;
    public static final int PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8 = (int)(782925785L);
    public static final int PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8 = (int)(3563145123L);
    public static final int PROFILE_FOXY_0_0_0 = (int)(3304424573L);
    public static final int PROFILE_GALACTIC_0_0_0 = (int)(1225428449L);
    public static final int PROFILE_HUMBLE_0_0_0 = (int)(4148910398L);
    public static final int PROFILE_KINETIC_0_1_0 = (int)(1374060347L);
    public static final int PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0 = (int)(2753158050L);
    public static final int PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0 = (int)(2809703971L);
    public static final int PROFILE_MELODIC_0_1_0 = (int)(1459073557L);
    public static final int PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0 = (int)(148827975L);
    public static final int PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0 = (int)(3305684269L);
    public static final int PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0 = (int)(2289636462L);
    public static final int PROFILE_MERCURY_ROS_B3_URDF_0_1_0 = (int)(875340020L);
    public static final int PROFILE_MERCURY_ROS_NOETIC_0_1_0 = (int)(4077659809L);
    public static final int PROFILE_MERCURY_ROS2_GALACTIC_0_4_0 = (int)(4051266936L);
    public static final int PROFILE_MERCURY_ROS2_HUMBLE_0_4_0 = (int)(3464990267L);
    public static final int PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0 = (int)(602633830L);
    public static final int PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0 = (int)(1480564859L);
    public static final int PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0 = (int)(299372540L);
    public static final int PROFILE_MERCURY_X1_ROS_MAIN_0_0_0 = (int)(2622385943L);
    public static final int PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0 = (int)(1583069327L);
    public static final int PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0 = (int)(443897365L);
    public static final int PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0 = (int)(3393296063L);
    public static final int PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0 = (int)(260174315L);
    public static final int PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0 = (int)(2807653249L);
    public static final int PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0 = (int)(3482657466L);
    public static final int PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0 = (int)(2967575275L);
    public static final int PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0 = (int)(399070286L);
    public static final int PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0 = (int)(935576441L);
    public static final int PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0 = (int)(546306549L);
    public static final int PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0 = (int)(3918935422L);
    public static final int PROFILE_MYCOBOT_ROS_MAIN_0_1_0 = (int)(3617122478L);
    public static final int PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0 = (int)(1888427280L);
    public static final int PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0 = (int)(879517379L);
    public static final int PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0 = (int)(1417966139L);
    public static final int PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0 = (int)(1926881405L);
    public static final int PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0 = (int)(3790711514L);
    public static final int PROFILE_MYCOBOTCPP_0_1_0 = (int)(1639922216L);
    public static final int PROFILE_MYCOBOTCPPLIB_0_1_0 = (int)(2147288709L);
    public static final int PROFILE_NOETIC_0_1_0 = (int)(2368934880L);
    public static final int PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0 = (int)(212718355L);
    public static final int PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0 = (int)(229950999L);
    public static final int PROFILE_PYMYCOBOT_4_0_8 = (int)(1033834955L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE = (int)(5037111L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = (int)(28441470L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = (int)(55792468L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = (int)(109156463L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS = (int)(145367230L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS = (int)(157271548L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE = (int)(168723548L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST = (int)(176616262L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST = (int)(214978139L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = (int)(232456162L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE = (int)(261204871L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS = (int)(308118490L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS = (int)(327691582L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST = (int)(416174258L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE = (int)(440929000L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE = (int)(450967154L);
    public static final int WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = (int)(457600839L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT = (int)(479875479L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL = (int)(506028302L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK = (int)(535818194L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS = (int)(555584940L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE = (int)(579217124L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = (int)(580424234L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE = (int)(580881132L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = (int)(596435974L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST = (int)(637163484L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES = (int)(700372822L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST = (int)(721356334L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST = (int)(847181767L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS = (int)(922071188L);
    public static final int WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE = (int)(967100605L);
    public static final int WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE = (int)(969946829L);
    public static final int WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE = (int)(1016417540L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES = (int)(1032338600L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = (int)(1039484123L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT = (int)(1046650220L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = (int)(1071209689L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE = (int)(1162984669L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS = (int)(1182040095L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_STRING = (int)(1195749121L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE = (int)(1220869993L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = (int)(1226658743L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST = (int)(1246978503L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE = (int)(1274783880L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = (int)(1286097572L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST = (int)(1300397763L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = (int)(1303890382L);
    public static final int WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST = (int)(1307126391L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST = (int)(1322957997L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = (int)(1358257962L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = (int)(1360475183L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = (int)(1409825137L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST = (int)(1439191275L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION = (int)(1455395032L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES = (int)(1460201143L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT = (int)(1462963354L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE = (int)(1527306314L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST = (int)(1542884315L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE = (int)(1560982298L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST = (int)(1576972918L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = (int)(1666071670L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE = (int)(1689970867L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = (int)(1706268826L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS = (int)(1725199954L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = (int)(1731710282L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST = (int)(1874193474L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE = (int)(1876347320L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS = (int)(1886886619L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = (int)(1928177903L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD = (int)(1954036294L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = (int)(1954815329L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = (int)(1958916600L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST = (int)(1966688278L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = (int)(1969367320L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = (int)(1982816841L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR = (int)(1995036703L);
    public static final int WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP = (int)(1997750961L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = (int)(2007778622L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = (int)(2051093813L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS = (int)(2096198265L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = (int)(2139638007L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE = (int)(2153295648L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS = (int)(2179536925L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST = (int)(2207300121L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = (int)(2294980202L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE = (int)(2311254100L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS = (int)(2321069758L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES = (int)(2355810268L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_MESH = (int)(2377203833L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = (int)(2382950438L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST = (int)(2383249296L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST = (int)(2393101565L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = (int)(2434480433L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE = (int)(2434527927L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING = (int)(2452646660L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE = (int)(2510118489L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES = (int)(2516481625L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS = (int)(2647259087L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE = (int)(2684665432L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME = (int)(2744139905L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = (int)(2766414990L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE = (int)(2797724334L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE = (int)(2809439338L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS = (int)(2820294552L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE = (int)(2829282394L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES = (int)(2832608085L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST = (int)(2847822176L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = (int)(2848275800L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = (int)(2849356969L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES = (int)(2858166427L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST = (int)(2865629755L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE = (int)(2867151386L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_BOOL = (int)(2889004680L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST = (int)(2922973129L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE = (int)(2932879065L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = (int)(2960653970L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = (int)(3005912773L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST = (int)(3040239174L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = (int)(3059935537L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = (int)(3073711352L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = (int)(3186201064L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES = (int)(3208041128L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE = (int)(3229189854L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE = (int)(3253657309L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = (int)(3285729848L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE = (int)(3312670193L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS = (int)(3326974057L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = (int)(3327095647L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX = (int)(3386229266L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE = (int)(3396304275L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = (int)(3463828636L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT = (int)(3480724124L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = (int)(3525738587L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS = (int)(3558315859L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST = (int)(3563937236L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST = (int)(3602290253L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES = (int)(3604868255L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY = (int)(3626744857L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST = (int)(3678509857L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE = (int)(3723650349L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = (int)(3724410228L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = (int)(3741478445L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS = (int)(3746500269L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY = (int)(3753745686L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_EMPTY = (int)(3773208729L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST = (int)(3781210670L);
    public static final int WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST = (int)(3788024103L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST = (int)(3849109079L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION = (int)(3915608917L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = (int)(3957317228L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST = (int)(3961850521L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST = (int)(3969836324L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE = (int)(3994481159L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES = (int)(4044597332L);
    public static final int WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE = (int)(4044927344L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST = (int)(4051798020L);
    public static final int WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST = (int)(4097660428L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = (int)(4102875366L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE = (int)(4113859415L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES = (int)(4164861030L);
    public static final int WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE = (int)(4191487779L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE = (int)(4194697145L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT = (int)(4195229743L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER = (int)(4203326197L);
    public static final int WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = (int)(4207309064L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE = (int)(4280250994L);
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
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK = 0;
    public static final int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT = -30;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE = -22;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE = -25;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED = -4;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH = -29;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE = 99999;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE = -21;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED = -14;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION = -12;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID = -27;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS = -13;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS = -16;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME = -15;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME = -18;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN = -2;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME = -19;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE = -17;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE = -3;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION = -31;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED = -1;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED = -7;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE = -23;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE = -24;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID = -26;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION = -10;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS = -11;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT = -6;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA = -5;
    public static final int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE = -28;
    public static final int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES = 0;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX = 128;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING = 256;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS = 512;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP = 32;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS = 4;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS = 64;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY = 16;
    public static final int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES = 8;
    public static final int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y = 1;
    public static final int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D = 7;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE = 4;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE = 6;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D = 9;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D = 8;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS = 5;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN = 4;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP = 5;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN = 1;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,controller_manager_msgs/msg/ChainConnection,controller_manager_msgs/msg/ControllerState,controller_manager_msgs/srv/ListControllers_Request,controller_manager_msgs/srv/ListControllers_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,mecharm_interfaces/msg/MecharmAngles,mecharm_interfaces/msg/MecharmCoords,mecharm_interfaces/msg/MecharmGripperStatus,mecharm_interfaces/msg/MecharmPumpStatus,mecharm_interfaces/msg/MecharmSetAngles,mecharm_interfaces/msg/MecharmSetCoords,mecharm_interfaces/srv/GetAngles_Request,mecharm_interfaces/srv/GetAngles_Response,mecharm_interfaces/srv/GetCoords_Request,mecharm_interfaces/srv/GetCoords_Response,mecharm_interfaces/srv/GripperStatus_Request,";
            case 1: return ",mecharm_interfaces/srv/GripperStatus_Response,mecharm_interfaces/srv/PumpStatus_Request,mecharm_interfaces/srv/PumpStatus_Response,mecharm_interfaces/srv/SetAngles_Request,mecharm_interfaces/srv/SetAngles_Response,mecharm_interfaces/srv/SetCoords_Request,mecharm_interfaces/srv/SetCoords_Response,moveit_msgs/msg/AllowedCollisionEntry,moveit_msgs/msg/AllowedCollisionMatrix,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/BoundingVolume,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/ConstraintEvalResult,moveit_msgs/msg/Constraints,moveit_msgs/msg/ContactInformation,moveit_msgs/msg/CostSource,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/JointConstraint,moveit_msgs/msg/LinkPadding,moveit_msgs/msg/LinkScale,moveit_msgs/msg/MoveItErrorCodes,moveit_msgs/msg/ObjectColor,moveit_msgs/msg/OrientationConstraint,moveit_msgs/msg/PlanningScene,moveit_msgs/msg/PlanningSceneComponents,moveit_msgs/msg/PlanningSceneWorld,moveit_msgs/msg/PositionConstraint,moveit_msgs/msg/PositionIKRequest,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,moveit_msgs/msg/VisibilityConstraint,moveit_msgs/srv/ApplyPlanningScene_Request,moveit_msgs/srv/ApplyPlanningScene_Response,moveit_msgs/srv/GetPlanningScene_Request,moveit_msgs/srv/GetPlanningScene_Response,moveit_msgs/srv/GetPositionIK_Request,moveit_msgs/srv/GetPositionIK_Response,moveit_msgs/srv/GetStateValidity_Request,moveit_msgs/srv/GetStateValidity_Response,mycobot_interfaces/msg/MycobotAngles,mycobot_interfaces/msg/MycobotCoords,mycobot_interfaces/msg/MycobotGripperStatus,mycobot_interfaces/msg/MycobotPumpStatus,mycobot_interfaces/msg/MycobotSetAngles,mycobot_interfaces/msg/MycobotSetCoords,mycobot_interfaces/srv/GetAngles_Request,mycobot_interfaces/srv/GetAngles_Response,mycobot_interfaces/srv/GetCoords_Request,";
            case 2: return ",mycobot_interfaces/srv/GetCoords_Response,mycobot_interfaces/srv/GripperStatus_Request,mycobot_interfaces/srv/GripperStatus_Response,mycobot_interfaces/srv/PumpStatus_Request,mycobot_interfaces/srv/PumpStatus_Response,mycobot_interfaces/srv/SetAngles_Request,mycobot_interfaces/srv/SetAngles_Response,mycobot_interfaces/srv/SetCoords_Request,mycobot_interfaces/srv/SetCoords_Response,mycobot_pro450_interfaces/msg/MycobotAngles,mycobot_pro450_interfaces/msg/MycobotCoords,mycobot_pro450_interfaces/msg/MycobotGripperStatus,mycobot_pro450_interfaces/msg/MycobotSetAngles,mycobot_pro450_interfaces/msg/MycobotSetCoords,mycobot_pro450_interfaces/srv/GetAngles_Request,mycobot_pro450_interfaces/srv/GetAngles_Response,mycobot_pro450_interfaces/srv/GetCoords_Request,mycobot_pro450_interfaces/srv/GetCoords_Response,mycobot_pro450_interfaces/srv/GetGripperValue_Request,mycobot_pro450_interfaces/srv/GetGripperValue_Response,mycobot_pro450_interfaces/srv/GripperStatus_Request,mycobot_pro450_interfaces/srv/GripperStatus_Response,mycobot_pro450_interfaces/srv/SetAngles_Request,mycobot_pro450_interfaces/srv/SetAngles_Response,mycobot_pro450_interfaces/srv/SetCoords_Request,mycobot_pro450_interfaces/srv/SetCoords_Response,mycobotpro450_gazeboros2/srv/Pro450Rpc_Request,mycobotpro450_gazeboros2/srv/Pro450Rpc_Response,mycobotpro630_gazeboros2/srv/Pro630Rpc_Request,mycobotpro630_gazeboros2/srv/Pro630Rpc_Response,mypalletizer_interfaces/msg/MypalAngles,mypalletizer_interfaces/msg/MypalCoords,mypalletizer_interfaces/msg/MypalGripperStatus,mypalletizer_interfaces/msg/MypalPumpStatus,mypalletizer_interfaces/msg/MypalSetAngles,mypalletizer_interfaces/msg/MypalSetCoords,mypalletizer_interfaces/srv/GetAngles_Request,mypalletizer_interfaces/srv/GetAngles_Response,";
            case 3: return ",mypalletizer_interfaces/srv/GetCoords_Request,mypalletizer_interfaces/srv/GetCoords_Response,mypalletizer_interfaces/srv/GripperStatus_Request,mypalletizer_interfaces/srv/GripperStatus_Response,mypalletizer_interfaces/srv/PumpStatus_Request,mypalletizer_interfaces/srv/PumpStatus_Response,mypalletizer_interfaces/srv/SetAngles_Request,mypalletizer_interfaces/srv/SetAngles_Response,mypalletizer_interfaces/srv/SetCoords_Request,mypalletizer_interfaces/srv/SetCoords_Response,object_recognition_msgs/msg/ObjectType,octomap_msgs/msg/Octomap,octomap_msgs/msg/OctomapWithPose,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Bool,std_msgs/msg/ColorRGBA,std_msgs/msg/Empty,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/Empty_Request,std_srvs/srv/Empty_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,ultraarm_p1_interfaces/msg/MycobotAngles,ultraarm_p1_interfaces/msg/MycobotCoords,ultraarm_p1_interfaces/msg/MycobotGripperStatus,ultraarm_p1_interfaces/msg/MycobotSetAngles,ultraarm_p1_interfaces/msg/MycobotSetCoords,ultraarm_p1_interfaces/srv/GetAngles_Request,ultraarm_p1_interfaces/srv/GetAngles_Response,ultraarm_p1_interfaces/srv/GetCoords_Request,ultraarm_p1_interfaces/srv/GetCoords_Response,ultraarm_p1_interfaces/srv/GetGripperValue_Request,";
            case 4: return ",ultraarm_p1_interfaces/srv/GetGripperValue_Response,ultraarm_p1_interfaces/srv/GripperStatus_Request,ultraarm_p1_interfaces/srv/GripperStatus_Response,ultraarm_p1_interfaces/srv/SetAngles_Request,ultraarm_p1_interfaces/srv/SetAngles_Response,ultraarm_p1_interfaces/srv/SetCoords_Request,ultraarm_p1_interfaces/srv/SetCoords_Response,unique_identifier_msgs/msg/UUID,visualization_msgs/msg/InteractiveMarker,visualization_msgs/msg/InteractiveMarkerControl,visualization_msgs/msg/InteractiveMarkerFeedback,visualization_msgs/msg/InteractiveMarkerPose,visualization_msgs/msg/InteractiveMarkerUpdate,visualization_msgs/msg/Marker,visualization_msgs/msg/MenuEntry,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_digital_input,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,";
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
        for (int i = 0; i < 5; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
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

    @Import(name = "wros_java_plat_elephant_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_elephant_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_elephant_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_elephant_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_elephant_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_elephant_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_elephant_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_elephant_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x01, (byte)0xff, (byte)0x02};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public boolean status;
        public int pin1;
        public int pin2;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.status = true;
            rec.pin1 = -1;
            rec.pin2 = 2;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 1, 0, 2, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[3];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.status = (bits[0] != 0L);
            rec.pin1 = (int)(byte)(bits[1] & 0xffL);
            rec.pin2 = (int)(byte)(bits[2] & 0xffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            out[at0] = (byte)(this.status ? 1 : 0);
            int at1 = wire == null ? 1 : positions[1];
            out[at1] = (byte)(this.pin1 & 0xff);
            int at2 = wire == null ? 2 : positions[2];
            out[at2] = (byte)(this.pin2 & 0xff);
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
    public static final int DOMAIN_DOF = 6;
    public static final int DOMAIN_CONTROL_HZ = 100;
    public static final int MYCOBOT_POWER_OFF = 0;
    public static final int MYCOBOT_POWER_ON = 1;
    public static final int MYCOBOT_SERVO_FOCUS_ALL = 7;
    public static final int MYCOBOT_GRIPPER_OPEN = 0;
    public static final int MYCOBOT_GRIPPER_CLOSE = 1;
    public static final int MYARM_PUMP_OFF = 0;
    public static final int MYARM_PUMP_ON = 1;
    public static final int MYCOBOT_FRESH_MODE_RT = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class MyCobotPowerModeCmd {
        public static final int MAGIC = 1464994305;
        public int powerOnBit;
        public int freshModeCode;
        public int servoFocusBit;
        public int baudPresetCode;
        public int rgbLedCode;
        public MyCobotPowerModeCmd() {
            this.powerOnBit = 1;
            this.freshModeCode = 1;
            this.servoFocusBit = 1;
            this.baudPresetCode = 2;
            this.rgbLedCode = 2;
        }
        public static MyCobotPowerModeCmd sample() { return new MyCobotPowerModeCmd(); }
        public boolean validate() {
            if (this.powerOnBit < 0 || this.powerOnBit > 1) return false;
            if (this.freshModeCode < 0 || this.freshModeCode > 1) return false;
            if (this.servoFocusBit < 0 || this.servoFocusBit > 1) return false;
            if (this.baudPresetCode < 0 || this.baudPresetCode > 4) return false;
            if (this.rgbLedCode < 0 || this.rgbLedCode > 7) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.powerOnBit);
            writeI32Le(out, 8, this.freshModeCode);
            writeI32Le(out, 12, this.servoFocusBit);
            writeI32Le(out, 16, this.baudPresetCode);
            writeI32Le(out, 20, this.rgbLedCode);
            return 24;
        }
        public static MyCobotPowerModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            MyCobotPowerModeCmd r = new MyCobotPowerModeCmd();
            r.powerOnBit = readI32Le(data, 4);
            r.freshModeCode = readI32Le(data, 8);
            r.servoFocusBit = readI32Le(data, 12);
            r.baudPresetCode = readI32Le(data, 16);
            r.rgbLedCode = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class MyCobotAnglesSpeedCmd {
        public static final int MAGIC = 1464994306;
        public int servoId;
        public int coordMode;
        public int angleMdeg;
        public int speedPct;
        public int interpMode;
        public MyCobotAnglesSpeedCmd() {
            this.servoId = 1;
            this.coordMode = 0;
            this.angleMdeg = 30000;
            this.speedPct = 50;
            this.interpMode = 0;
        }
        public static MyCobotAnglesSpeedCmd sample() { return new MyCobotAnglesSpeedCmd(); }
        public boolean validate() {
            if (this.servoId < 1 || this.servoId > 7) return false;
            if (this.coordMode < 0 || this.coordMode > 2) return false;
            if (this.angleMdeg < -175000 || this.angleMdeg > 175000) return false;
            if (this.speedPct < 1 || this.speedPct > 100) return false;
            if (this.interpMode < 0 || this.interpMode > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.servoId);
            writeI32Le(out, 8, this.coordMode);
            writeI32Le(out, 12, this.angleMdeg);
            writeI32Le(out, 16, this.speedPct);
            writeI32Le(out, 20, this.interpMode);
            return 24;
        }
        public static MyCobotAnglesSpeedCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            MyCobotAnglesSpeedCmd r = new MyCobotAnglesSpeedCmd();
            r.servoId = readI32Le(data, 4);
            r.coordMode = readI32Le(data, 8);
            r.angleMdeg = readI32Le(data, 12);
            r.speedPct = readI32Le(data, 16);
            r.interpMode = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class MyCobotGripperIoCmd {
        public static final int MAGIC = 1464994307;
        public int gripperStateCode;
        public int gripperValueU8;
        public int gripperSpeedPct;
        public int pumpEnableBit;
        public int pinIoMask;
        public MyCobotGripperIoCmd() {
            this.gripperStateCode = 1;
            this.gripperValueU8 = 45;
            this.gripperSpeedPct = 60;
            this.pumpEnableBit = 1;
            this.pinIoMask = 3;
        }
        public static MyCobotGripperIoCmd sample() { return new MyCobotGripperIoCmd(); }
        public boolean validate() {
            if (this.gripperStateCode < 0 || this.gripperStateCode > 1) return false;
            if (this.gripperValueU8 < 0 || this.gripperValueU8 > 100) return false;
            if (this.gripperSpeedPct < 1 || this.gripperSpeedPct > 100) return false;
            if (this.pumpEnableBit < 0 || this.pumpEnableBit > 1) return false;
            if (this.pinIoMask < 0 || this.pinIoMask > 15) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperStateCode);
            writeI32Le(out, 8, this.gripperValueU8);
            writeI32Le(out, 12, this.gripperSpeedPct);
            writeI32Le(out, 16, this.pumpEnableBit);
            writeI32Le(out, 20, this.pinIoMask);
            return 24;
        }
        public static MyCobotGripperIoCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            MyCobotGripperIoCmd r = new MyCobotGripperIoCmd();
            r.gripperStateCode = readI32Le(data, 4);
            r.gripperValueU8 = readI32Le(data, 8);
            r.gripperSpeedPct = readI32Le(data, 12);
            r.pumpEnableBit = readI32Le(data, 16);
            r.pinIoMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class MyCobotStatusTelemetry {
        public static final int MAGIC = 1464994308;
        public int powerStatusBit;
        public int pumpActiveBit;
        public int measAngleMdeg;
        public int servoTempMc;
        public int errorFlagWord;
        public MyCobotStatusTelemetry() {
            this.powerStatusBit = 1;
            this.pumpActiveBit = 1;
            this.measAngleMdeg = 29950;
            this.servoTempMc = 36500;
            this.errorFlagWord = 0;
        }
        public static MyCobotStatusTelemetry sample() { return new MyCobotStatusTelemetry(); }
        public boolean validate() {
            if (this.powerStatusBit < 0 || this.powerStatusBit > 1) return false;
            if (this.pumpActiveBit < 0 || this.pumpActiveBit > 1) return false;
            if (this.measAngleMdeg < -175000 || this.measAngleMdeg > 175000) return false;
            if (this.servoTempMc < 0 || this.servoTempMc > 85000) return false;
            if (this.errorFlagWord < 0 || this.errorFlagWord > 255) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.powerStatusBit);
            writeI32Le(out, 8, this.pumpActiveBit);
            writeI32Le(out, 12, this.measAngleMdeg);
            writeI32Le(out, 16, this.servoTempMc);
            writeI32Le(out, 20, this.errorFlagWord);
            return 24;
        }
        public static MyCobotStatusTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            MyCobotStatusTelemetry r = new MyCobotStatusTelemetry();
            r.powerStatusBit = readI32Le(data, 4);
            r.pumpActiveBit = readI32Le(data, 8);
            r.measAngleMdeg = readI32Le(data, 12);
            r.servoTempMc = readI32Le(data, 16);
            r.errorFlagWord = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class MyCobotPowerServoClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public MyCobotPowerServoClient(RobotClient client) { this.client = client; }
        public IoResult powerOnAndEnableFreshModeIo(MyCobotPowerModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int powerOnAndEnableFreshMode(MyCobotPowerModeCmd cmd, byte[] dst) {
            IoResult r = powerOnAndEnableFreshModeIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class MyCobotJointAnglesClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public MyCobotJointAnglesClient(RobotClient client) { this.client = client; }
        public IoResult sendJointAnglesIo(MyCobotAnglesSpeedCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendJointAngles(MyCobotAnglesSpeedCmd cmd, byte[] dst) {
            IoResult r = sendJointAnglesIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class MyCobotGripperPumpClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public MyCobotGripperPumpClient(RobotClient client) { this.client = client; }
        public IoResult controlGripperAndPumpIo(MyCobotGripperIoCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int controlGripperAndPump(MyCobotGripperIoCmd cmd, byte[] dst) {
            IoResult r = controlGripperAndPumpIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class MyCobotStatusTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public MyCobotStatusTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodePumpAndServoStateIo(MyCobotStatusTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodePumpAndServoState(MyCobotStatusTelemetry cmd, byte[] dst) {
            IoResult r = decodePumpAndServoStateIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 12;
    public static final int MUJOCO_NV = 12;
    public static final int MUJOCO_NU = 0;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port,";
            case 1: return ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,ConveyorAPI/flush,ConveyorAPI/get_motor_direction,ConveyorAPI/get_motor_speed,ConveyorAPI/open,ConveyorAPI/read,ConveyorAPI/read_firmware_version,ConveyorAPI/set_motor_direction,ConveyorAPI/set_motor_speed,ConveyorAPI/stop,ConveyorAPI/write,DualMercury/check_python_version,DualMercury/close,DualMercury/crc_check,DualMercury/focus_all_servos,DualMercury/focus_servo,DualMercury/get_angle,DualMercury/get_angles,DualMercury/get_basic_input,DualMercury/get_basic_version,DualMercury/get_coords,DualMercury/get_digital_input,DualMercury/get_encoder,DualMercury/get_encoders,DualMercury/get_error_information,DualMercury/get_joint_max_angle,DualMercury/get_joint_min_angle,DualMercury/get_servo_data,DualMercury/get_solution_angles,DualMercury/get_ssid_pwd,DualMercury/get_system_version,DualMercury/get_tof_distance,DualMercury/go_zero,DualMercury/is_all_servo_enable,DualMercury/is_gone_zero,DualMercury/is_in_position,DualMercury/is_moving,DualMercury/is_paused,DualMercury/is_power_on,DualMercury/is_servo_enable,DualMercury/jog_angle,DualMercury/jog_coord,DualMercury/jog_increment,DualMercury/joint_brake,DualMercury/open,DualMercury/pause,DualMercury/power_off,DualMercury/power_on,DualMercury/release_all_servos,DualMercury/release_servo,DualMercury/resume,DualMercury/send_angle,DualMercury/send_angles,DualMercury/send_coord,DualMercury/send_coords,DualMercury/servo_restore,DualMercury/set_basic_output,DualMercury/set_color,DualMercury/set_digital_output,DualMercury/set_encoder,DualMercury/set_encoders,DualMercury/set_encoders_drag,DualMercury/set_gripper_calibration,DualMercury/set_gripper_state,DualMercury/set_gripper_value,";
            case 2: return ",DualMercury/set_server_port,DualMercury/set_servo_calibration,DualMercury/set_servo_data,DualMercury/set_solution_angles,DualMercury/set_ssid_pwd,DualMercury/stop,DualMercury/sync_send_angles,DualMercury/sync_send_coords,DualMercury/write_move_c,ElephantRobot/angles_equal,ElephantRobot/assign_variable,ElephantRobot/check_running,ElephantRobot/clear_all_errors,ElephantRobot/command_wait_done,ElephantRobot/coords_equal,ElephantRobot/detect_robot,ElephantRobot/enable_manual_brake_control,ElephantRobot/float_equal,ElephantRobot/force_get_angle,ElephantRobot/force_get_close,ElephantRobot/force_get_firmware,ElephantRobot/force_get_gripper,ElephantRobot/force_get_id,ElephantRobot/force_get_modified,ElephantRobot/force_get_open,ElephantRobot/force_get_speed,ElephantRobot/force_get_torque,ElephantRobot/force_pause,ElephantRobot/force_resume,ElephantRobot/force_set_absangle,ElephantRobot/force_set_angle,ElephantRobot/force_set_calibrate,ElephantRobot/force_set_close,ElephantRobot/force_set_enabled,ElephantRobot/force_set_id,ElephantRobot/force_set_open,ElephantRobot/force_set_speed,ElephantRobot/force_set_torque,ElephantRobot/force_stop,ElephantRobot/froce_get_queuecount,ElephantRobot/get_acceleration,ElephantRobot/get_analog_in,ElephantRobot/get_analog_out,ElephantRobot/get_angle,ElephantRobot/get_angles,ElephantRobot/get_coord,ElephantRobot/get_coords,ElephantRobot/get_digital_in,ElephantRobot/get_digital_out,ElephantRobot/get_end_bt_status,ElephantRobot/get_end_firmware,ElephantRobot/get_end_modify,ElephantRobot/get_five_fingers_angles,ElephantRobot/get_ip,ElephantRobot/get_joint_current,ElephantRobot/get_joint_loss_pkg,ElephantRobot/get_payload,ElephantRobot/get_robot_state,ElephantRobot/get_speed,ElephantRobot/get_tool_coords,ElephantRobot/get_variable,";
            case 3: return ",ElephantRobot/hand_get_firmware,ElephantRobot/hand_get_fullangles,ElephantRobot/hand_get_id,ElephantRobot/hand_get_joint_angle,ElephantRobot/hand_get_model,ElephantRobot/hand_get_modified,ElephantRobot/hand_get_speed,ElephantRobot/hand_get_state,ElephantRobot/hand_get_torque,ElephantRobot/hand_set_catch,ElephantRobot/hand_set_enabled,ElephantRobot/hand_set_fullangles,ElephantRobot/hand_set_id,ElephantRobot/hand_set_joint_angle,ElephantRobot/hand_set_joint_calibrate,ElephantRobot/hand_set_speed,ElephantRobot/hand_set_torque,ElephantRobot/init_ele_gripper,ElephantRobot/invalid_coords,ElephantRobot/is_collision_detected,ElephantRobot/is_in_position,ElephantRobot/is_power_on,ElephantRobot/jog_angle,ElephantRobot/jog_coord,ElephantRobot/jog_relative,ElephantRobot/program_open,ElephantRobot/program_run,ElephantRobot/read_next_error,ElephantRobot/read_text_file,ElephantRobot/recover_robot,ElephantRobot/release_joint_brake,ElephantRobot/send_command,ElephantRobot/send_feed_override,ElephantRobot/set_acceleration,ElephantRobot/set_analog_out,ElephantRobot/set_carte_torque_limit,ElephantRobot/set_digital_out,ElephantRobot/set_ele_gripper_close,ElephantRobot/set_ele_gripper_open,ElephantRobot/set_end_color,ElephantRobot/set_five_fingers_angles,ElephantRobot/set_free_move_mode,ElephantRobot/set_gripper_calibrate,ElephantRobot/set_gripper_enabled,ElephantRobot/set_gripper_mode,ElephantRobot/set_gripper_state,ElephantRobot/set_gripper_value,ElephantRobot/set_ip,ElephantRobot/set_payload,ElephantRobot/set_servos_calibration,ElephantRobot/set_speed,ElephantRobot/set_tool_reference,ElephantRobot/set_upside_down,ElephantRobot/start_client,ElephantRobot/start_robot,ElephantRobot/state_check,ElephantRobot/stop_client,ElephantRobot/string_to_coords,ElephantRobot/string_to_double,";
            case 4: return ",ElephantRobot/string_to_int,ElephantRobot/task_stop,ElephantRobot/upload_file,ElephantRobot/wait,ElephantRobot/write_angle,ElephantRobot/write_angles,ElephantRobot/write_coord,ElephantRobot/write_coords,ElephantRobot/write_tool_coords,Exoskeleton/get_all_data,Exoskeleton/get_arm_data,Exoskeleton/get_atom_version,Exoskeleton/get_basic_version,Exoskeleton/get_joint_data,Exoskeleton/set_atom_matrix,Exoskeleton/set_color,Exoskeleton/set_zero,ExoskeletonSocket/get_all_data,ExoskeletonSocket/get_arm_data,ExoskeletonSocket/get_atom_version,ExoskeletonSocket/get_basic_version,ExoskeletonSocket/get_joint_data,ExoskeletonSocket/set_atom_matrix,ExoskeletonSocket/set_color,ExoskeletonSocket/set_zero,MapNavigation/agvOff,MapNavigation/agvOn,MapNavigation/batteryState,MapNavigation/clearPosition,MapNavigation/deleteMap,MapNavigation/getCharge,MapNavigation/getHomePosition,MapNavigation/getLastError,MapNavigation/getLoad,MapNavigation/getParking,MapNavigation/getPose,MapNavigation/getPosition,MapNavigation/getRobotVersion,MapNavigation/getSystemVersion,MapNavigation/getUnload,MapNavigation/goBack,MapNavigation/goStraight,MapNavigation/goToCharge,MapNavigation/goToHomePosition,MapNavigation/goToLoad,MapNavigation/goToParking,MapNavigation/goToPosition,MapNavigation/goToUnload,MapNavigation/goTopoint,MapNavigation/goalCntCallback,MapNavigation/initPosition,MapNavigation/initial_pose_callback,MapNavigation/isAgvOn,MapNavigation/moveToGoal,MapNavigation/pause,MapNavigation/pub_vel,MapNavigation/setCharge,MapNavigation/setHomePosition,MapNavigation/setLoad,MapNavigation/setParking,MapNavigation/setUnload,MapNavigation/set_pose,MapNavigation/setpoint,MapNavigation/shutdown,MapNavigation/startMapping,MapNavigation/startNavigation,MapNavigation/stop,MapNavigation/stopMapping,";
            case 5: return ",MapNavigation/stop_navigation,MapNavigation/turnLeft,MapNavigation/turnRight,MapNavigation/unpause,MapNavigation/vel_control,MapNavigation/voltage_callback,MechArm/angles_to_coords,MechArm/check_python_version,MechArm/close,MechArm/crc_check,MechArm/focus_all_servos,MechArm/focus_servo,MechArm/get_acceleration,MechArm/get_angles,MechArm/get_basic_input,MechArm/get_basic_version,MechArm/get_coords,MechArm/get_digital_input,MechArm/get_encoder,MechArm/get_encoders,MechArm/get_error_information,MechArm/get_joint_max_angle,MechArm/get_joint_min_angle,MechArm/get_radians,MechArm/get_servo_baud,MechArm/get_servo_clockwise,MechArm/get_servo_counter_clockwise,MechArm/get_servo_d_time,MechArm/get_servo_data,MechArm/get_servo_error,MechArm/get_servo_firmware_version,MechArm/get_servo_max_temperature,MechArm/get_servo_max_voltage,MechArm/get_servo_min_start,MechArm/get_servo_phase,MechArm/get_servo_pid,MechArm/get_servo_response_speed,MechArm/get_ssid_pwd,MechArm/get_system_version,MechArm/get_tof_distance,MechArm/go_home,MechArm/gpio_init,MechArm/gpio_output,MechArm/is_all_servo_enable,MechArm/is_in_position,MechArm/is_moving,MechArm/is_paused,MechArm/is_power_on,MechArm/is_servo_enable,MechArm/jog_angle,MechArm/jog_coord,MechArm/jog_increment,MechArm/joint_brake,MechArm/open,MechArm/pause,MechArm/ping,MechArm/power_off,MechArm/power_on,MechArm/read1ByteTxRx,MechArm/read2ByteTxRx,MechArm/readTxRx,MechArm/release_all_servos,MechArm/release_servo,MechArm/resume,MechArm/rxPacket,MechArm/save_command,MechArm/scs_hibyte,MechArm/scs_lobyte,MechArm/scs_makeword,MechArm/scs_tohost,MechArm/search_servo,MechArm/send_angle,MechArm/send_angles,MechArm/send_coord,MechArm/send_coords,MechArm/send_radians,MechArm/set_acceleration,MechArm/set_basic_output,MechArm/set_color,";
            case 6: return ",MechArm/set_digital_output,MechArm/set_encoder,MechArm/set_encoders,MechArm/set_encoders_drag,MechArm/set_gripper_calibration,MechArm/set_gripper_state,MechArm/set_gripper_value,MechArm/set_server_port,MechArm/set_servo_baud,MechArm/set_servo_calibration,MechArm/set_servo_clockwise,MechArm/set_servo_counter_clockwise,MechArm/set_servo_d_time,MechArm/set_servo_data,MechArm/set_servo_max_temperature,MechArm/set_servo_max_voltage,MechArm/set_servo_min_start,MechArm/set_servo_phase,MechArm/set_servo_pid,MechArm/set_servo_response_speed,MechArm/set_ssid_pwd,MechArm/solve_inv_kinematics,MechArm/stop,MechArm/sync_send_angles,MechArm/sync_send_coords,MechArm/txPacket,MechArm/txRxPacket,MechArm/wait,MechArm/write1ByteTxRx,MechArm/write2ByteTxRx,MechArm/writeTxRx,MechArm270/angles_to_coords,MechArm270/check_python_version,MechArm270/clear_error_information,MechArm270/clear_queue,MechArm270/close,MechArm270/crc_check,MechArm270/focus_all_servos,MechArm270/focus_servo,MechArm270/get_HTS_gripper_torque,MechArm270/get_angles,MechArm270/get_angles_coords,MechArm270/get_angles_plan,MechArm270/get_basic_input,MechArm270/get_basic_version,MechArm270/get_coords,MechArm270/get_coords_plan,MechArm270/get_digital_input,MechArm270/get_encoder,MechArm270/get_encoders,MechArm270/get_end_type,MechArm270/get_error_information,MechArm270/get_fresh_mode,MechArm270/get_gripper_protect_current,MechArm270/get_gripper_value,MechArm270/get_joint_max_angle,MechArm270/get_joint_min_angle,MechArm270/get_modify_version,MechArm270/get_movement_type,MechArm270/get_radians,MechArm270/get_reboot_count,MechArm270/get_reference_frame,MechArm270/get_servo_data,MechArm270/get_servo_speeds,MechArm270/get_servo_status,MechArm270/get_servo_temps,MechArm270/get_servo_voltages,MechArm270/get_ssid_pwd,";
            case 7: return ",MechArm270/get_system_version,MechArm270/get_tof_distance,MechArm270/get_tool_reference,MechArm270/get_transponder_mode,MechArm270/get_world_reference,MechArm270/go_home,MechArm270/gpio_init,MechArm270/gpio_output,MechArm270/init_gripper,MechArm270/is_all_servo_enable,MechArm270/is_gripper_moving,MechArm270/is_in_position,MechArm270/is_moving,MechArm270/is_paused,MechArm270/is_power_on,MechArm270/is_servo_enable,MechArm270/is_torque_gripper,MechArm270/jog_angle,MechArm270/jog_coord,MechArm270/jog_increment,MechArm270/jog_increment_angle,MechArm270/jog_increment_coord,MechArm270/jog_rpy,MechArm270/joint_brake,MechArm270/open,MechArm270/pause,MechArm270/power_off,MechArm270/power_on,MechArm270/read_next_error,MechArm270/release_all_servos,MechArm270/release_servo,MechArm270/resume,MechArm270/send_angle,MechArm270/send_angles,MechArm270/send_coord,MechArm270/send_coords,MechArm270/send_radians,MechArm270/set_HTS_gripper_torque,MechArm270/set_basic_output,MechArm270/set_color,MechArm270/set_digital_output,MechArm270/set_encoder,MechArm270/set_encoders,MechArm270/set_encoders_drag,MechArm270/set_end_type,MechArm270/set_fresh_mode,MechArm270/set_gripper_calibration,MechArm270/set_gripper_protect_current,MechArm270/set_gripper_state,MechArm270/set_gripper_value,MechArm270/set_joint_max,MechArm270/set_joint_min,MechArm270/set_movement_type,MechArm270/set_pin_mode,MechArm270/set_pwm_output,MechArm270/set_reference_frame,MechArm270/set_server_port,MechArm270/set_servo_calibration,MechArm270/set_servo_data,MechArm270/set_ssid_pwd,MechArm270/set_tool_reference,MechArm270/set_transponder_mode,MechArm270/set_vision_mode,MechArm270/set_world_reference,MechArm270/solve_inv_kinematics,MechArm270/stop,MechArm270/sync_send_angles,MechArm270/sync_send_coords,MechArm270/wait,";
            case 8: return ",MechArmSocket/angles_to_coords,MechArmSocket/check_python_version,MechArmSocket/clear_error_information,MechArmSocket/clear_queue,MechArmSocket/close,MechArmSocket/connect_socket,MechArmSocket/crc_check,MechArmSocket/focus_all_servos,MechArmSocket/focus_servo,MechArmSocket/get_HTS_gripper_torque,MechArmSocket/get_angles,MechArmSocket/get_angles_coords,MechArmSocket/get_angles_plan,MechArmSocket/get_basic_input,MechArmSocket/get_basic_version,MechArmSocket/get_coords,MechArmSocket/get_coords_plan,MechArmSocket/get_digital_input,MechArmSocket/get_encoder,MechArmSocket/get_encoders,MechArmSocket/get_end_type,MechArmSocket/get_error_information,MechArmSocket/get_fresh_mode,MechArmSocket/get_gpio_in,MechArmSocket/get_gripper_protect_current,MechArmSocket/get_gripper_value,MechArmSocket/get_joint_max_angle,MechArmSocket/get_joint_min_angle,MechArmSocket/get_modify_version,MechArmSocket/get_movement_type,MechArmSocket/get_radians,MechArmSocket/get_reboot_count,MechArmSocket/get_reference_frame,MechArmSocket/get_servo_data,MechArmSocket/get_servo_speeds,MechArmSocket/get_servo_status,MechArmSocket/get_servo_temps,MechArmSocket/get_servo_voltages,MechArmSocket/get_ssid_pwd,MechArmSocket/get_system_version,MechArmSocket/get_tof_distance,MechArmSocket/get_tool_reference,MechArmSocket/get_transponder_mode,MechArmSocket/get_world_reference,MechArmSocket/go_home,MechArmSocket/init_gripper,MechArmSocket/is_all_servo_enable,MechArmSocket/is_gripper_moving,MechArmSocket/is_in_position,MechArmSocket/is_moving,MechArmSocket/is_paused,MechArmSocket/is_power_on,MechArmSocket/is_servo_enable,MechArmSocket/is_torque_gripper,MechArmSocket/jog_angle,MechArmSocket/jog_coord,MechArmSocket/jog_increment,MechArmSocket/jog_increment_angle,MechArmSocket/jog_increment_coord,MechArmSocket/jog_rpy,";
            case 9: return ",MechArmSocket/joint_brake,MechArmSocket/pause,MechArmSocket/power_off,MechArmSocket/power_on,MechArmSocket/read_next_error,MechArmSocket/release_all_servos,MechArmSocket/release_servo,MechArmSocket/resume,MechArmSocket/send_angle,MechArmSocket/send_angles,MechArmSocket/send_coord,MechArmSocket/send_coords,MechArmSocket/send_radians,MechArmSocket/set_HTS_gripper_torque,MechArmSocket/set_basic_output,MechArmSocket/set_color,MechArmSocket/set_digital_output,MechArmSocket/set_encoder,MechArmSocket/set_encoders,MechArmSocket/set_encoders_drag,MechArmSocket/set_end_type,MechArmSocket/set_fresh_mode,MechArmSocket/set_gpio_mode,MechArmSocket/set_gpio_out,MechArmSocket/set_gpio_output,MechArmSocket/set_gripper_calibration,MechArmSocket/set_gripper_protect_current,MechArmSocket/set_gripper_state,MechArmSocket/set_gripper_value,MechArmSocket/set_joint_max,MechArmSocket/set_joint_min,MechArmSocket/set_movement_type,MechArmSocket/set_pin_mode,MechArmSocket/set_pwm_output,MechArmSocket/set_reference_frame,MechArmSocket/set_server_port,MechArmSocket/set_servo_calibration,MechArmSocket/set_servo_data,MechArmSocket/set_ssid_pwd,MechArmSocket/set_tool_reference,MechArmSocket/set_transponder_mode,MechArmSocket/set_vision_mode,MechArmSocket/set_world_reference,MechArmSocket/solve_inv_kinematics,MechArmSocket/stop,MechArmSocket/sync_send_angles,MechArmSocket/sync_send_coords,MechArmSocket/wait,Mercury/bytes4_to_int,Mercury/calibration_parameters,Mercury/check_python_version,Mercury/clear_encoder_error,Mercury/clear_encoders_error,Mercury/clear_error_information,Mercury/clear_waist_queue,Mercury/clear_zero_pos,Mercury/close,Mercury/crc_check,Mercury/drag_teach_clean,Mercury/drag_teach_execute,Mercury/drag_teach_pause,Mercury/drag_teach_save,Mercury/focus_all_servos,Mercury/focus_servo,";
            case 10: return ",Mercury/fourier_trajectories,Mercury/get_angle,Mercury/get_angles,Mercury/get_atom_modify_version,Mercury/get_atom_version,Mercury/get_base_coords,Mercury/get_base_io_input,Mercury/get_collision_mode,Mercury/get_collision_threshold,Mercury/get_comm_error_counts,Mercury/get_control_mode,Mercury/get_coords,Mercury/get_digital_input,Mercury/get_digital_inputs,Mercury/get_down_encoders,Mercury/get_drag_fifo,Mercury/get_drag_fifo_len,Mercury/get_dynamic_parameters,Mercury/get_end_type,Mercury/get_err_protect_status,Mercury/get_error_information,Mercury/get_filter_len,Mercury/get_fresh_mode,Mercury/get_fusion_parameters,Mercury/get_gripper_mode,Mercury/get_hand_firmware_major_version,Mercury/get_hand_firmware_minor_version,Mercury/get_hand_gripper_angle,Mercury/get_hand_gripper_angles,Mercury/get_hand_gripper_clockwise,Mercury/get_hand_gripper_counterclockwise,Mercury/get_hand_gripper_d,Mercury/get_hand_gripper_default_speed,Mercury/get_hand_gripper_i,Mercury/get_hand_gripper_id,Mercury/get_hand_gripper_min_pressure,Mercury/get_hand_gripper_p,Mercury/get_hand_gripper_status,Mercury/get_hand_gripper_torque,Mercury/get_hand_model,Mercury/get_identify_mode,Mercury/get_joint_max_angle,Mercury/get_joint_min_angle,Mercury/get_limit_switch,Mercury/get_max_acc,Mercury/get_max_speed,Mercury/get_model_direction,Mercury/get_modified_version,Mercury/get_monitor_mode,Mercury/get_motors_run_err,Mercury/get_movement_type,Mercury/get_pos_over,Mercury/get_pos_over_shoot,Mercury/get_pro_gripper,Mercury/get_pro_gripper_angle,Mercury/get_pro_gripper_speed,Mercury/get_pro_gripper_status,Mercury/get_pro_gripper_torque,Mercury/get_quick_move_info,Mercury/get_reference_frame,Mercury/get_robot_status,Mercury/get_robot_type,Mercury/get_servo_currents,Mercury/get_servo_cw,Mercury/get_servo_data,";
            case 11: return ",Mercury/get_servo_encoder,Mercury/get_servo_encoders,Mercury/get_servo_speeds,Mercury/get_servo_status,Mercury/get_solution_angles,Mercury/get_system_version,Mercury/get_tool_reference,Mercury/get_torque_comp,Mercury/get_vr_mode,Mercury/get_world_reference,Mercury/get_zero_pos,Mercury/go_home,Mercury/identify_print,Mercury/init_electric_gripper,Mercury/is_all_servo_enable,Mercury/is_btn_clicked,Mercury/is_drag_fifo_empty,Mercury/is_in_position,Mercury/is_init_calibration,Mercury/is_moving,Mercury/is_paused,Mercury/is_power_on,Mercury/is_servo_enable,Mercury/jog_angle,Mercury/jog_base_coord,Mercury/jog_base_increment_coord,Mercury/jog_base_rpy,Mercury/jog_coord,Mercury/jog_increment_angle,Mercury/jog_increment_coord,Mercury/jog_rpy,Mercury/open,Mercury/over_limit_return_zero,Mercury/pause,Mercury/power_off,Mercury/power_on,Mercury/power_on_only,Mercury/read_thread,Mercury/release_all_servos,Mercury/release_servo,Mercury/resume,Mercury/send_angle,Mercury/send_angles,Mercury/send_base_coord,Mercury/send_base_coords,Mercury/send_coord,Mercury/send_coords,Mercury/servo_restore,Mercury/set_base_io_output,Mercury/set_break,Mercury/set_collision_mode,Mercury/set_collision_threshold,Mercury/set_color,Mercury/set_control_mode,Mercury/set_digital_output,Mercury/set_drag_fifo,Mercury/set_dynamic_parameters,Mercury/set_electric_gripper,Mercury/set_end_type,Mercury/set_err_protect_status,Mercury/set_filter_len,Mercury/set_fresh_mode,Mercury/set_fusion_parameters,Mercury/set_gripper_calibration,Mercury/set_gripper_enabled,Mercury/set_gripper_mode,Mercury/set_gripper_state,Mercury/set_gripper_value,Mercury/set_hand_gripper_angle,Mercury/set_hand_gripper_angles,Mercury/set_hand_gripper_calibrate,Mercury/set_hand_gripper_clockwise,Mercury/set_hand_gripper_counterclockwise,";
            case 12: return ",Mercury/set_hand_gripper_d,Mercury/set_hand_gripper_enabled,Mercury/set_hand_gripper_i,Mercury/set_hand_gripper_id,Mercury/set_hand_gripper_min_pressure,Mercury/set_hand_gripper_p,Mercury/set_hand_gripper_pinch_action_speed_consort,Mercury/set_hand_gripper_speed,Mercury/set_hand_gripper_torque,Mercury/set_identify_mode,Mercury/set_joint_max_angle,Mercury/set_joint_min_angle,Mercury/set_limit_switch,Mercury/set_max_acc,Mercury/set_max_speed,Mercury/set_model_direction,Mercury/set_monitor_mode,Mercury/set_movement_type,Mercury/set_pos_over_shoot,Mercury/set_pro_gripper,Mercury/set_pro_gripper_abs_angle,Mercury/set_pro_gripper_angle,Mercury/set_pro_gripper_calibration,Mercury/set_pro_gripper_close,Mercury/set_pro_gripper_open,Mercury/set_pro_gripper_pause,Mercury/set_pro_gripper_resume,Mercury/set_pro_gripper_speed,Mercury/set_pro_gripper_stop,Mercury/set_pro_gripper_torque,Mercury/set_reference_frame,Mercury/set_servo_calibration,Mercury/set_servo_cw,Mercury/set_servo_data,Mercury/set_servos_calibration,Mercury/set_solution_angles,Mercury/set_tool_reference,Mercury/set_torque_comp,Mercury/set_vr_mode,Mercury/set_world_reference,Mercury/solve_inv_kinematics,Mercury/stop,Mercury/sync_send_angles,Mercury/tool_serial_available,Mercury/tool_serial_flush,Mercury/tool_serial_peek,Mercury/tool_serial_read_data,Mercury/tool_serial_ready,Mercury/tool_serial_restore,Mercury/tool_serial_set_baud,Mercury/tool_serial_set_timeout,Mercury/tool_serial_write_data,Mercury/write_move_c,Mercury/write_move_c_r,Mercury/write_waist_sync,MercuryArmsSocket/bytes4_to_int,MercuryArmsSocket/calibration_parameters,MercuryArmsSocket/check_python_version,MercuryArmsSocket/clear_encoder_error,MercuryArmsSocket/clear_encoders_error,MercuryArmsSocket/clear_error_information,";
            case 13: return ",MercuryArmsSocket/clear_waist_queue,MercuryArmsSocket/clear_zero_pos,MercuryArmsSocket/close,MercuryArmsSocket/connect_socket,MercuryArmsSocket/crc_check,MercuryArmsSocket/drag_teach_clean,MercuryArmsSocket/drag_teach_execute,MercuryArmsSocket/drag_teach_pause,MercuryArmsSocket/drag_teach_save,MercuryArmsSocket/focus_all_servos,MercuryArmsSocket/focus_servo,MercuryArmsSocket/fourier_trajectories,MercuryArmsSocket/get_angle,MercuryArmsSocket/get_angles,MercuryArmsSocket/get_atom_modify_version,MercuryArmsSocket/get_atom_version,MercuryArmsSocket/get_base_coords,MercuryArmsSocket/get_base_io_input,MercuryArmsSocket/get_collision_mode,MercuryArmsSocket/get_collision_threshold,MercuryArmsSocket/get_comm_error_counts,MercuryArmsSocket/get_control_mode,MercuryArmsSocket/get_coords,MercuryArmsSocket/get_digital_input,MercuryArmsSocket/get_digital_inputs,MercuryArmsSocket/get_down_encoders,MercuryArmsSocket/get_drag_fifo,MercuryArmsSocket/get_drag_fifo_len,MercuryArmsSocket/get_dynamic_parameters,MercuryArmsSocket/get_end_type,MercuryArmsSocket/get_err_protect_status,MercuryArmsSocket/get_error_information,MercuryArmsSocket/get_filter_len,MercuryArmsSocket/get_fresh_mode,MercuryArmsSocket/get_fusion_parameters,MercuryArmsSocket/get_gripper_mode,MercuryArmsSocket/get_hand_firmware_major_version,MercuryArmsSocket/get_hand_firmware_minor_version,MercuryArmsSocket/get_hand_gripper_angle,MercuryArmsSocket/get_hand_gripper_angles,MercuryArmsSocket/get_hand_gripper_clockwise,MercuryArmsSocket/get_hand_gripper_counterclockwise,MercuryArmsSocket/get_hand_gripper_d,MercuryArmsSocket/get_hand_gripper_default_speed,MercuryArmsSocket/get_hand_gripper_i,MercuryArmsSocket/get_hand_gripper_id,MercuryArmsSocket/get_hand_gripper_min_pressure,MercuryArmsSocket/get_hand_gripper_p,";
            case 14: return ",MercuryArmsSocket/get_hand_gripper_status,MercuryArmsSocket/get_hand_gripper_torque,MercuryArmsSocket/get_hand_model,MercuryArmsSocket/get_identify_mode,MercuryArmsSocket/get_joint_max_angle,MercuryArmsSocket/get_joint_min_angle,MercuryArmsSocket/get_limit_switch,MercuryArmsSocket/get_max_acc,MercuryArmsSocket/get_max_speed,MercuryArmsSocket/get_model_direction,MercuryArmsSocket/get_modified_version,MercuryArmsSocket/get_monitor_mode,MercuryArmsSocket/get_motors_run_err,MercuryArmsSocket/get_movement_type,MercuryArmsSocket/get_pos_over,MercuryArmsSocket/get_pos_over_shoot,MercuryArmsSocket/get_pro_gripper,MercuryArmsSocket/get_pro_gripper_angle,MercuryArmsSocket/get_pro_gripper_speed,MercuryArmsSocket/get_pro_gripper_status,MercuryArmsSocket/get_pro_gripper_torque,MercuryArmsSocket/get_quick_move_info,MercuryArmsSocket/get_reference_frame,MercuryArmsSocket/get_robot_status,MercuryArmsSocket/get_robot_type,MercuryArmsSocket/get_servo_currents,MercuryArmsSocket/get_servo_cw,MercuryArmsSocket/get_servo_data,MercuryArmsSocket/get_servo_encoder,MercuryArmsSocket/get_servo_encoders,MercuryArmsSocket/get_servo_speeds,MercuryArmsSocket/get_servo_status,MercuryArmsSocket/get_solution_angles,MercuryArmsSocket/get_system_version,MercuryArmsSocket/get_tool_reference,MercuryArmsSocket/get_torque_comp,MercuryArmsSocket/get_vr_mode,MercuryArmsSocket/get_world_reference,MercuryArmsSocket/get_zero_pos,MercuryArmsSocket/go_home,MercuryArmsSocket/identify_print,MercuryArmsSocket/init_electric_gripper,MercuryArmsSocket/is_all_servo_enable,MercuryArmsSocket/is_btn_clicked,MercuryArmsSocket/is_drag_fifo_empty,MercuryArmsSocket/is_in_position,MercuryArmsSocket/is_init_calibration,MercuryArmsSocket/is_moving,MercuryArmsSocket/is_paused,MercuryArmsSocket/is_power_on,";
            case 15: return ",MercuryArmsSocket/is_servo_enable,MercuryArmsSocket/jog_angle,MercuryArmsSocket/jog_base_coord,MercuryArmsSocket/jog_base_increment_coord,MercuryArmsSocket/jog_base_rpy,MercuryArmsSocket/jog_coord,MercuryArmsSocket/jog_increment_angle,MercuryArmsSocket/jog_increment_coord,MercuryArmsSocket/jog_rpy,MercuryArmsSocket/open,MercuryArmsSocket/over_limit_return_zero,MercuryArmsSocket/pause,MercuryArmsSocket/power_off,MercuryArmsSocket/power_on,MercuryArmsSocket/power_on_only,MercuryArmsSocket/read_thread,MercuryArmsSocket/release_all_servos,MercuryArmsSocket/release_servo,MercuryArmsSocket/resume,MercuryArmsSocket/send_angle,MercuryArmsSocket/send_angles,MercuryArmsSocket/send_base_coord,MercuryArmsSocket/send_base_coords,MercuryArmsSocket/send_coord,MercuryArmsSocket/send_coords,MercuryArmsSocket/servo_restore,MercuryArmsSocket/set_base_io_output,MercuryArmsSocket/set_break,MercuryArmsSocket/set_collision_mode,MercuryArmsSocket/set_collision_threshold,MercuryArmsSocket/set_color,MercuryArmsSocket/set_control_mode,MercuryArmsSocket/set_digital_output,MercuryArmsSocket/set_drag_fifo,MercuryArmsSocket/set_dynamic_parameters,MercuryArmsSocket/set_electric_gripper,MercuryArmsSocket/set_end_type,MercuryArmsSocket/set_err_protect_status,MercuryArmsSocket/set_filter_len,MercuryArmsSocket/set_fresh_mode,MercuryArmsSocket/set_fusion_parameters,MercuryArmsSocket/set_gripper_calibration,MercuryArmsSocket/set_gripper_enabled,MercuryArmsSocket/set_gripper_mode,MercuryArmsSocket/set_gripper_state,MercuryArmsSocket/set_gripper_value,MercuryArmsSocket/set_hand_gripper_angle,MercuryArmsSocket/set_hand_gripper_angles,MercuryArmsSocket/set_hand_gripper_calibrate,MercuryArmsSocket/set_hand_gripper_clockwise,MercuryArmsSocket/set_hand_gripper_counterclockwise,";
            case 16: return ",MercuryArmsSocket/set_hand_gripper_d,MercuryArmsSocket/set_hand_gripper_enabled,MercuryArmsSocket/set_hand_gripper_i,MercuryArmsSocket/set_hand_gripper_id,MercuryArmsSocket/set_hand_gripper_min_pressure,MercuryArmsSocket/set_hand_gripper_p,MercuryArmsSocket/set_hand_gripper_pinch_action_speed_consort,MercuryArmsSocket/set_hand_gripper_speed,MercuryArmsSocket/set_hand_gripper_torque,MercuryArmsSocket/set_identify_mode,MercuryArmsSocket/set_joint_max_angle,MercuryArmsSocket/set_joint_min_angle,MercuryArmsSocket/set_limit_switch,MercuryArmsSocket/set_max_acc,MercuryArmsSocket/set_max_speed,MercuryArmsSocket/set_model_direction,MercuryArmsSocket/set_monitor_mode,MercuryArmsSocket/set_movement_type,MercuryArmsSocket/set_pos_over_shoot,MercuryArmsSocket/set_pro_gripper,MercuryArmsSocket/set_pro_gripper_abs_angle,MercuryArmsSocket/set_pro_gripper_angle,MercuryArmsSocket/set_pro_gripper_calibration,MercuryArmsSocket/set_pro_gripper_close,MercuryArmsSocket/set_pro_gripper_open,MercuryArmsSocket/set_pro_gripper_pause,MercuryArmsSocket/set_pro_gripper_resume,MercuryArmsSocket/set_pro_gripper_speed,MercuryArmsSocket/set_pro_gripper_stop,MercuryArmsSocket/set_pro_gripper_torque,MercuryArmsSocket/set_reference_frame,MercuryArmsSocket/set_servo_calibration,MercuryArmsSocket/set_servo_cw,MercuryArmsSocket/set_servo_data,MercuryArmsSocket/set_servos_calibration,MercuryArmsSocket/set_solution_angles,MercuryArmsSocket/set_tool_reference,MercuryArmsSocket/set_torque_comp,MercuryArmsSocket/set_vr_mode,MercuryArmsSocket/set_world_reference,MercuryArmsSocket/solve_inv_kinematics,MercuryArmsSocket/stop,MercuryArmsSocket/sync_send_angles,MercuryArmsSocket/tool_serial_available,MercuryArmsSocket/tool_serial_flush,MercuryArmsSocket/tool_serial_peek,MercuryArmsSocket/tool_serial_read_data,";
            case 17: return ",MercuryArmsSocket/tool_serial_ready,MercuryArmsSocket/tool_serial_restore,MercuryArmsSocket/tool_serial_set_baud,MercuryArmsSocket/tool_serial_set_timeout,MercuryArmsSocket/tool_serial_write_data,MercuryArmsSocket/write_move_c,MercuryArmsSocket/write_move_c_r,MercuryArmsSocket/write_waist_sync,MercuryChassis/cancel_navigation,MercuryChassis/check_move_end,MercuryChassis/close,MercuryChassis/get_base_ros_version,MercuryChassis/get_battery_state,MercuryChassis/get_software_version,MercuryChassis/go_back,MercuryChassis/go_straight,MercuryChassis/goto_position,MercuryChassis/init_position,MercuryChassis/is_move_end,MercuryChassis/open,MercuryChassis/stop,MercuryChassis/turn_left,MercuryChassis/turn_right,MercurySocket/bytes4_to_int,MercurySocket/calibration_parameters,MercurySocket/check_python_version,MercurySocket/clear_encoder_error,MercurySocket/clear_encoders_error,MercurySocket/clear_error_information,MercurySocket/clear_waist_queue,MercurySocket/clear_zero_pos,MercurySocket/close,MercurySocket/connect_socket,MercurySocket/crc_check,MercurySocket/drag_teach_clean,MercurySocket/drag_teach_execute,MercurySocket/drag_teach_pause,MercurySocket/drag_teach_save,MercurySocket/focus_all_servos,MercurySocket/focus_servo,MercurySocket/fourier_trajectories,MercurySocket/get_angle,MercurySocket/get_angles,MercurySocket/get_atom_modify_version,MercurySocket/get_atom_version,MercurySocket/get_base_coords,MercurySocket/get_base_io_input,MercurySocket/get_collision_mode,MercurySocket/get_collision_threshold,MercurySocket/get_comm_error_counts,MercurySocket/get_control_mode,MercurySocket/get_coords,MercurySocket/get_digital_input,MercurySocket/get_digital_inputs,MercurySocket/get_down_encoders,MercurySocket/get_drag_fifo,MercurySocket/get_drag_fifo_len,";
            case 18: return ",MercurySocket/get_dynamic_parameters,MercurySocket/get_end_type,MercurySocket/get_err_protect_status,MercurySocket/get_error_information,MercurySocket/get_filter_len,MercurySocket/get_fresh_mode,MercurySocket/get_fusion_parameters,MercurySocket/get_gripper_mode,MercurySocket/get_hand_firmware_major_version,MercurySocket/get_hand_firmware_minor_version,MercurySocket/get_hand_gripper_angle,MercurySocket/get_hand_gripper_angles,MercurySocket/get_hand_gripper_clockwise,MercurySocket/get_hand_gripper_counterclockwise,MercurySocket/get_hand_gripper_d,MercurySocket/get_hand_gripper_default_speed,MercurySocket/get_hand_gripper_i,MercurySocket/get_hand_gripper_id,MercurySocket/get_hand_gripper_min_pressure,MercurySocket/get_hand_gripper_p,MercurySocket/get_hand_gripper_status,MercurySocket/get_hand_gripper_torque,MercurySocket/get_hand_model,MercurySocket/get_identify_mode,MercurySocket/get_joint_max_angle,MercurySocket/get_joint_min_angle,MercurySocket/get_limit_switch,MercurySocket/get_max_acc,MercurySocket/get_max_speed,MercurySocket/get_model_direction,MercurySocket/get_modified_version,MercurySocket/get_monitor_mode,MercurySocket/get_motors_run_err,MercurySocket/get_movement_type,MercurySocket/get_pos_over,MercurySocket/get_pos_over_shoot,MercurySocket/get_pro_gripper,MercurySocket/get_pro_gripper_angle,MercurySocket/get_pro_gripper_speed,MercurySocket/get_pro_gripper_status,MercurySocket/get_pro_gripper_torque,MercurySocket/get_quick_move_info,MercurySocket/get_reference_frame,MercurySocket/get_robot_status,MercurySocket/get_robot_type,MercurySocket/get_servo_currents,MercurySocket/get_servo_cw,MercurySocket/get_servo_data,MercurySocket/get_servo_encoder,MercurySocket/get_servo_encoders,MercurySocket/get_servo_speeds,MercurySocket/get_servo_status,";
            case 19: return ",MercurySocket/get_solution_angles,MercurySocket/get_system_version,MercurySocket/get_tool_reference,MercurySocket/get_torque_comp,MercurySocket/get_vr_mode,MercurySocket/get_world_reference,MercurySocket/get_zero_pos,MercurySocket/go_home,MercurySocket/identify_print,MercurySocket/init_electric_gripper,MercurySocket/is_all_servo_enable,MercurySocket/is_btn_clicked,MercurySocket/is_drag_fifo_empty,MercurySocket/is_in_position,MercurySocket/is_init_calibration,MercurySocket/is_moving,MercurySocket/is_paused,MercurySocket/is_power_on,MercurySocket/is_servo_enable,MercurySocket/jog_angle,MercurySocket/jog_base_coord,MercurySocket/jog_base_increment_coord,MercurySocket/jog_base_rpy,MercurySocket/jog_coord,MercurySocket/jog_increment_angle,MercurySocket/jog_increment_coord,MercurySocket/jog_rpy,MercurySocket/open,MercurySocket/over_limit_return_zero,MercurySocket/pause,MercurySocket/power_off,MercurySocket/power_on,MercurySocket/power_on_only,MercurySocket/read_thread,MercurySocket/release_all_servos,MercurySocket/release_servo,MercurySocket/resume,MercurySocket/send_angle,MercurySocket/send_angles,MercurySocket/send_base_coord,MercurySocket/send_base_coords,MercurySocket/send_coord,MercurySocket/send_coords,MercurySocket/servo_restore,MercurySocket/set_base_io_output,MercurySocket/set_break,MercurySocket/set_collision_mode,MercurySocket/set_collision_threshold,MercurySocket/set_color,MercurySocket/set_control_mode,MercurySocket/set_digital_output,MercurySocket/set_drag_fifo,MercurySocket/set_dynamic_parameters,MercurySocket/set_electric_gripper,MercurySocket/set_end_type,MercurySocket/set_err_protect_status,MercurySocket/set_filter_len,MercurySocket/set_fresh_mode,MercurySocket/set_fusion_parameters,MercurySocket/set_gripper_calibration,MercurySocket/set_gripper_enabled,";
            case 20: return ",MercurySocket/set_gripper_mode,MercurySocket/set_gripper_state,MercurySocket/set_gripper_value,MercurySocket/set_hand_gripper_angle,MercurySocket/set_hand_gripper_angles,MercurySocket/set_hand_gripper_calibrate,MercurySocket/set_hand_gripper_clockwise,MercurySocket/set_hand_gripper_counterclockwise,MercurySocket/set_hand_gripper_d,MercurySocket/set_hand_gripper_enabled,MercurySocket/set_hand_gripper_i,MercurySocket/set_hand_gripper_id,MercurySocket/set_hand_gripper_min_pressure,MercurySocket/set_hand_gripper_p,MercurySocket/set_hand_gripper_pinch_action_speed_consort,MercurySocket/set_hand_gripper_speed,MercurySocket/set_hand_gripper_torque,MercurySocket/set_identify_mode,MercurySocket/set_joint_max_angle,MercurySocket/set_joint_min_angle,MercurySocket/set_limit_switch,MercurySocket/set_max_acc,MercurySocket/set_max_speed,MercurySocket/set_model_direction,MercurySocket/set_monitor_mode,MercurySocket/set_movement_type,MercurySocket/set_pos_over_shoot,MercurySocket/set_pro_gripper,MercurySocket/set_pro_gripper_abs_angle,MercurySocket/set_pro_gripper_angle,MercurySocket/set_pro_gripper_calibration,MercurySocket/set_pro_gripper_close,MercurySocket/set_pro_gripper_open,MercurySocket/set_pro_gripper_pause,MercurySocket/set_pro_gripper_resume,MercurySocket/set_pro_gripper_speed,MercurySocket/set_pro_gripper_stop,MercurySocket/set_pro_gripper_torque,MercurySocket/set_reference_frame,MercurySocket/set_servo_calibration,MercurySocket/set_servo_cw,MercurySocket/set_servo_data,MercurySocket/set_servos_calibration,MercurySocket/set_solution_angles,MercurySocket/set_tool_reference,MercurySocket/set_torque_comp,MercurySocket/set_vr_mode,MercurySocket/set_world_reference,MercurySocket/solve_inv_kinematics,MercurySocket/stop,MercurySocket/sync_send_angles,";
            case 21: return ",MercurySocket/tool_serial_available,MercurySocket/tool_serial_flush,MercurySocket/tool_serial_peek,MercurySocket/tool_serial_read_data,MercurySocket/tool_serial_ready,MercurySocket/tool_serial_restore,MercurySocket/tool_serial_set_baud,MercurySocket/tool_serial_set_timeout,MercurySocket/tool_serial_write_data,MercurySocket/write_move_c,MercurySocket/write_move_c_r,MercurySocket/write_waist_sync,MyAGVPlus/change_motor_limit_param,MyAGVPlus/change_motor_param,MyAGVPlus/clear_motor_error,MyAGVPlus/control_motor_delay,MyAGVPlus/control_motor_mit,MyAGVPlus/control_motor_pos_force,MyAGVPlus/control_motor_pos_vel,MyAGVPlus/control_motor_pos_vel_csp,MyAGVPlus/control_motor_tor_csp,MyAGVPlus/control_motor_vel,MyAGVPlus/control_motor_vel_csp,MyAGVPlus/debug,MyAGVPlus/get_all_msg,MyAGVPlus/get_auto_report_message,MyAGVPlus/get_auto_report_state,MyAGVPlus/get_bluetooth_address,MyAGVPlus/get_communication_state,MyAGVPlus/get_debug_state,MyAGVPlus/get_last_serial_logs,MyAGVPlus/get_modify_version,MyAGVPlus/get_motor_enable_status,MyAGVPlus/get_motor_move_speeds,MyAGVPlus/get_motor_param_cache,MyAGVPlus/get_motor_status,MyAGVPlus/get_motor_temps,MyAGVPlus/get_motor_torque,MyAGVPlus/get_motor_torques,MyAGVPlus/get_motor_turn_speeds,MyAGVPlus/get_motor_velocity,MyAGVPlus/get_pin_input,MyAGVPlus/get_robot_status,MyAGVPlus/get_system_version,MyAGVPlus/get_wifi_account,MyAGVPlus/get_wifi_ip,MyAGVPlus/is_power_on,MyAGVPlus/move_backward,MyAGVPlus/move_forward,MyAGVPlus/move_left_lateral,MyAGVPlus/move_right_lateral,MyAGVPlus/power_off,MyAGVPlus/power_on,MyAGVPlus/read_motor_param,MyAGVPlus/refresh_motor_status_by_id,MyAGVPlus/save_motor_param,MyAGVPlus/set_auto_report_state,MyAGVPlus/set_communication_state,MyAGVPlus/set_debug_property,MyAGVPlus/set_debug_state,MyAGVPlus/set_fan_state,";
            case 22: return ",MyAGVPlus/set_led_color,MyAGVPlus/set_led_mode,MyAGVPlus/set_motor_enable,MyAGVPlus/set_pin_output,MyAGVPlus/set_pump_io,MyAGVPlus/set_pump_state,MyAGVPlus/set_stall_protection,MyAGVPlus/stop,MyAGVPlus/switch_motor_control_mode,MyAGVPlus/turn_left,MyAGVPlus/turn_right,MyAGVPlusSocket/clear_motor_error,MyAGVPlusSocket/close,MyAGVPlusSocket/get_all_msg,MyAGVPlusSocket/get_auto_report_message,MyAGVPlusSocket/get_auto_report_state,MyAGVPlusSocket/get_bluetooth_address,MyAGVPlusSocket/get_communication_state,MyAGVPlusSocket/get_debug_state,MyAGVPlusSocket/get_modify_version,MyAGVPlusSocket/get_motor_enable_status,MyAGVPlusSocket/get_motor_move_speeds,MyAGVPlusSocket/get_motor_param_cache,MyAGVPlusSocket/get_motor_status,MyAGVPlusSocket/get_motor_temps,MyAGVPlusSocket/get_motor_torque,MyAGVPlusSocket/get_motor_torques,MyAGVPlusSocket/get_motor_turn_speeds,MyAGVPlusSocket/get_motor_velocity,MyAGVPlusSocket/get_pin_input,MyAGVPlusSocket/get_robot_status,MyAGVPlusSocket/get_system_version,MyAGVPlusSocket/get_wifi_account,MyAGVPlusSocket/get_wifi_ip,MyAGVPlusSocket/is_power_on,MyAGVPlusSocket/move_backward,MyAGVPlusSocket/move_forward,MyAGVPlusSocket/move_left_lateral,MyAGVPlusSocket/move_right_lateral,MyAGVPlusSocket/power_off,MyAGVPlusSocket/power_on,MyAGVPlusSocket/set_auto_report_state,MyAGVPlusSocket/set_communication_state,MyAGVPlusSocket/set_debug_state,MyAGVPlusSocket/set_fan_state,MyAGVPlusSocket/set_led_color,MyAGVPlusSocket/set_led_mode,MyAGVPlusSocket/set_motor_enable,MyAGVPlusSocket/set_pin_output,MyAGVPlusSocket/set_pump_io,MyAGVPlusSocket/set_pump_state,MyAGVPlusSocket/set_stall_protection,MyAGVPlusSocket/stop,MyAGVPlusSocket/turn_left,MyAGVPlusSocket/turn_right,MyAGVPro/clear,MyAGVPro/close,MyAGVPro/get_auto_report_message,MyAGVPro/get_auto_report_state,";
            case 23: return ",MyAGVPro/get_bluetooth_address,MyAGVPro/get_bluetooth_uuid,MyAGVPro/get_communication_state,MyAGVPro/get_estop_state,MyAGVPro/get_handle_control_button_states,MyAGVPro/get_handle_control_state,MyAGVPro/get_modify_version,MyAGVPro/get_motor_enable_status,MyAGVPro/get_motor_loss_count,MyAGVPro/get_motor_speeds,MyAGVPro/get_motor_status,MyAGVPro/get_motor_temps,MyAGVPro/get_motor_torques,MyAGVPro/get_pin_input,MyAGVPro/get_robot_status,MyAGVPro/get_significant_bit,MyAGVPro/get_system_version,MyAGVPro/get_wifi_account,MyAGVPro/get_wifi_ip_port,MyAGVPro/is_open,MyAGVPro/is_power_on,MyAGVPro/move_backward,MyAGVPro/move_forward,MyAGVPro/move_left_lateral,MyAGVPro/move_right_lateral,MyAGVPro/open,MyAGVPro/power_off,MyAGVPro/power_on,MyAGVPro/power_on_only,MyAGVPro/read,MyAGVPro/set_auto_report_state,MyAGVPro/set_communication_state,MyAGVPro/set_handle_control_state,MyAGVPro/set_led_color,MyAGVPro/set_led_mode,MyAGVPro/set_motor_enable,MyAGVPro/set_pin_output,MyAGVPro/stop,MyAGVPro/turn_left,MyAGVPro/turn_right,MyAGVPro/write,MyAGVProBluetooth/clear,MyAGVProBluetooth/close,MyAGVProBluetooth/connect,MyAGVProBluetooth/connect_by_name,MyAGVProBluetooth/disconnect,MyAGVProBluetooth/get_auto_report_message,MyAGVProBluetooth/get_auto_report_state,MyAGVProBluetooth/get_bluetooth_address,MyAGVProBluetooth/get_bluetooth_uuid,MyAGVProBluetooth/get_communication_state,MyAGVProBluetooth/get_estop_state,MyAGVProBluetooth/get_handle_control_button_states,MyAGVProBluetooth/get_handle_control_state,MyAGVProBluetooth/get_modify_version,MyAGVProBluetooth/get_motor_enable_status,MyAGVProBluetooth/get_motor_loss_count,MyAGVProBluetooth/get_motor_speeds,MyAGVProBluetooth/get_motor_status,MyAGVProBluetooth/get_motor_temps,MyAGVProBluetooth/get_motor_torques,MyAGVProBluetooth/get_pin_input,";
            case 24: return ",MyAGVProBluetooth/get_robot_status,MyAGVProBluetooth/get_significant_bit,MyAGVProBluetooth/get_system_version,MyAGVProBluetooth/get_wifi_account,MyAGVProBluetooth/get_wifi_ip_port,MyAGVProBluetooth/is_connected,MyAGVProBluetooth/is_open,MyAGVProBluetooth/is_power_on,MyAGVProBluetooth/move_backward,MyAGVProBluetooth/move_forward,MyAGVProBluetooth/move_left_lateral,MyAGVProBluetooth/move_right_lateral,MyAGVProBluetooth/open,MyAGVProBluetooth/power_off,MyAGVProBluetooth/power_on,MyAGVProBluetooth/power_on_only,MyAGVProBluetooth/read,MyAGVProBluetooth/set_auto_report_state,MyAGVProBluetooth/set_communication_state,MyAGVProBluetooth/set_handle_control_state,MyAGVProBluetooth/set_led_color,MyAGVProBluetooth/set_led_mode,MyAGVProBluetooth/set_motor_enable,MyAGVProBluetooth/set_pin_output,MyAGVProBluetooth/stop,MyAGVProBluetooth/turn_left,MyAGVProBluetooth/turn_right,MyAGVProBluetooth/write,MyAGVProSocket/clear,MyAGVProSocket/close,MyAGVProSocket/get_auto_report_message,MyAGVProSocket/get_auto_report_state,MyAGVProSocket/get_bluetooth_address,MyAGVProSocket/get_bluetooth_uuid,MyAGVProSocket/get_communication_state,MyAGVProSocket/get_estop_state,MyAGVProSocket/get_handle_control_button_states,MyAGVProSocket/get_handle_control_state,MyAGVProSocket/get_modify_version,MyAGVProSocket/get_motor_enable_status,MyAGVProSocket/get_motor_loss_count,MyAGVProSocket/get_motor_speeds,MyAGVProSocket/get_motor_status,MyAGVProSocket/get_motor_temps,MyAGVProSocket/get_motor_torques,MyAGVProSocket/get_pin_input,MyAGVProSocket/get_robot_status,MyAGVProSocket/get_significant_bit,MyAGVProSocket/get_system_version,MyAGVProSocket/get_wifi_account,MyAGVProSocket/get_wifi_ip_port,MyAGVProSocket/is_open,MyAGVProSocket/is_power_on,MyAGVProSocket/move_backward,MyAGVProSocket/move_forward,";
            case 25: return ",MyAGVProSocket/move_left_lateral,MyAGVProSocket/move_right_lateral,MyAGVProSocket/open,MyAGVProSocket/power_off,MyAGVProSocket/power_on,MyAGVProSocket/power_on_only,MyAGVProSocket/read,MyAGVProSocket/set_auto_report_state,MyAGVProSocket/set_communication_state,MyAGVProSocket/set_handle_control_state,MyAGVProSocket/set_led_color,MyAGVProSocket/set_led_mode,MyAGVProSocket/set_motor_enable,MyAGVProSocket/set_pin_output,MyAGVProSocket/stop,MyAGVProSocket/turn_left,MyAGVProSocket/turn_right,MyAGVProSocket/write,MyAgv/clear,MyAgv/clockwise_rotation,MyAgv/close,MyAgv/counterclockwise_rotation,MyAgv/get_auto_report_state,MyAgv/get_firmware_version,MyAgv/get_gyro_state,MyAgv/get_mcu_info,MyAgv/get_modified_version,MyAgv/go_ahead,MyAgv/is_open,MyAgv/open,MyAgv/pan_left,MyAgv/pan_right,MyAgv/read,MyAgv/restore,MyAgv/retreat,MyAgv/set_auto_report_state,MyAgv/set_gyro_state,MyAgv/set_led,MyAgv/set_led_mode,MyAgv/stop,MyAgv/write,MyArm/check_python_version,MyArm/clear_error_information,MyArm/close,MyArm/crc_check,MyArm/focus_all_servos,MyArm/focus_servo,MyArm/get_HTS_gripper_torque,MyArm/get_angles,MyArm/get_angles_coords,MyArm/get_basic_input,MyArm/get_basic_version,MyArm/get_coords,MyArm/get_digital_input,MyArm/get_encoder,MyArm/get_encoders,MyArm/get_end_type,MyArm/get_error_information,MyArm/get_fresh_mode,MyArm/get_gripper_protect_current,MyArm/get_joint_max_angle,MyArm/get_joint_min_angle,MyArm/get_movement_type,MyArm/get_quick_move_info,MyArm/get_radians,MyArm/get_reference_frame,MyArm/get_servo_baud,MyArm/get_servo_clockwise,MyArm/get_servo_counter_clockwise,MyArm/get_servo_d_time,MyArm/get_servo_data,MyArm/get_servo_error,MyArm/get_servo_firmware_version,MyArm/get_servo_max_temperature,MyArm/get_servo_max_voltage,MyArm/get_servo_min_start,MyArm/get_servo_phase,";
            case 26: return ",MyArm/get_servo_pid,MyArm/get_servo_response_speed,MyArm/get_servo_speeds,MyArm/get_servo_status,MyArm/get_servo_temps,MyArm/get_servo_voltages,MyArm/get_solution_angles,MyArm/get_ssid_pwd,MyArm/get_system_version,MyArm/get_tof_distance,MyArm/get_tool_reference,MyArm/get_transponder_mode,MyArm/get_world_reference,MyArm/go_home,MyArm/gpio_init,MyArm/gpio_output,MyArm/init_gripper,MyArm/is_all_servo_enable,MyArm/is_in_position,MyArm/is_moving,MyArm/is_paused,MyArm/is_power_on,MyArm/is_servo_enable,MyArm/jog_absolute,MyArm/jog_angle,MyArm/jog_coord,MyArm/jog_increment,MyArm/joint_brake,MyArm/open,MyArm/pause,MyArm/ping,MyArm/power_off,MyArm/power_on,MyArm/read1ByteTxRx,MyArm/read2ByteTxRx,MyArm/readTxRx,MyArm/read_next_error,MyArm/release_all_servos,MyArm/release_servo,MyArm/resume,MyArm/rxPacket,MyArm/save_command,MyArm/scs_hibyte,MyArm/scs_lobyte,MyArm/scs_makeword,MyArm/scs_tohost,MyArm/search_servo,MyArm/send_angle,MyArm/send_angles,MyArm/send_coord,MyArm/send_coords,MyArm/send_radians,MyArm/set_HTS_gripper_torque,MyArm/set_basic_output,MyArm/set_color,MyArm/set_digital_output,MyArm/set_encoder,MyArm/set_encoders,MyArm/set_encoders_drag,MyArm/set_end_type,MyArm/set_four_pieces_zero,MyArm/set_fresh_mode,MyArm/set_gripper_calibration,MyArm/set_gripper_protect_current,MyArm/set_gripper_state,MyArm/set_gripper_value,MyArm/set_joint_max,MyArm/set_joint_min,MyArm/set_movement_type,MyArm/set_reference_frame,MyArm/set_server_port,MyArm/set_servo_baud,MyArm/set_servo_calibration,MyArm/set_servo_clockwise,MyArm/set_servo_counter_clockwise,MyArm/set_servo_d_time,MyArm/set_servo_data,MyArm/set_servo_max_temperature,MyArm/set_servo_max_voltage,MyArm/set_servo_min_start,MyArm/set_servo_phase,MyArm/set_servo_pid,MyArm/set_servo_response_speed,MyArm/set_solution_angles,";
            case 27: return ",MyArm/set_ssid_pwd,MyArm/set_tool_reference,MyArm/set_transponder_mode,MyArm/set_world_reference,MyArm/stop,MyArm/sync_send_angles,MyArm/sync_send_coords,MyArm/txPacket,MyArm/txRxPacket,MyArm/wait,MyArm/write1ByteTxRx,MyArm/write2ByteTxRx,MyArm/writeTxRx,MyArmC/check_python_version,MyArmC/clear_recv_queue,MyArmC/crc_check,MyArmC/get_joint_angle,MyArmC/get_joints_angle,MyArmC/get_joints_coord,MyArmC/get_master_in_io_state,MyArmC/get_recv_queue_len,MyArmC/get_recv_queue_max_len,MyArmC/get_robot_err_check_state,MyArmC/get_robot_error_status,MyArmC/get_robot_firmware_version,MyArmC/get_robot_modified_version,MyArmC/get_robot_tool_firmware_version,MyArmC/get_robot_tool_modified_version,MyArmC/get_servo_cw,MyArmC/get_servo_cww,MyArmC/get_servo_d,MyArmC/get_servo_encoder,MyArmC/get_servo_i,MyArmC/get_servo_p,MyArmC/get_servo_system_data,MyArmC/get_servos_current,MyArmC/get_servos_encoder,MyArmC/get_servos_encoder_drag,MyArmC/get_servos_protect_current,MyArmC/get_servos_speed,MyArmC/get_servos_status,MyArmC/get_servos_temp,MyArmC/get_servos_voltage,MyArmC/get_tool_in_io_state,MyArmC/is_all_servos_enabled,MyArmC/is_tool_btn_clicked,MyArmC/restore_servo_system_param,MyArmC/set_master_out_io_state,MyArmC/set_recv_queue_max_len,MyArmC/set_robot_err_check_state,MyArmC/set_servo_calibrate,MyArmC/set_servo_cw,MyArmC/set_servo_cww,MyArmC/set_servo_d,MyArmC/set_servo_i,MyArmC/set_servo_p,MyArmC/set_servo_system_data,MyArmC/set_tool_led_color,MyArmC/set_tool_out_io_state,MyArmM/check_python_version,MyArmM/clear_recv_queue,MyArmM/clear_robot_err,MyArmM/crc_check,MyArmM/get_assist_in_io_state,MyArmM/get_joint_angle,MyArmM/get_joints_angle,MyArmM/get_joints_coord,MyArmM/get_joints_max,MyArmM/get_joints_min,MyArmM/get_master_in_io_state,MyArmM/get_recv_queue_len,";
            case 28: return ",MyArmM/get_recv_queue_max_len,MyArmM/get_robot_err_check_state,MyArmM/get_robot_error_status,MyArmM/get_robot_firmware_version,MyArmM/get_robot_modified_version,MyArmM/get_robot_power_status,MyArmM/get_robot_tool_firmware_version,MyArmM/get_robot_tool_modified_version,MyArmM/get_servo_cw,MyArmM/get_servo_cww,MyArmM/get_servo_d,MyArmM/get_servo_encoder,MyArmM/get_servo_i,MyArmM/get_servo_p,MyArmM/get_servo_system_data,MyArmM/get_servos_current,MyArmM/get_servos_encoder,MyArmM/get_servos_encoder_drag,MyArmM/get_servos_protect_current,MyArmM/get_servos_speed,MyArmM/get_servos_status,MyArmM/get_servos_temp,MyArmM/get_servos_voltage,MyArmM/get_tool_in_io_state,MyArmM/is_all_servos_enabled,MyArmM/is_robot_moving,MyArmM/is_sd_insert,MyArmM/is_tool_btn_clicked,MyArmM/restore_servo_system_param,MyArmM/set_assist_out_io_state,MyArmM/set_joint_angle,MyArmM/set_joints_angle,MyArmM/set_master_out_io_state,MyArmM/set_recv_queue_max_len,MyArmM/set_robot_err_check_state,MyArmM/set_robot_power_off,MyArmM/set_robot_power_on,MyArmM/set_servo_calibrate,MyArmM/set_servo_cw,MyArmM/set_servo_cww,MyArmM/set_servo_d,MyArmM/set_servo_enabled,MyArmM/set_servo_encoder,MyArmM/set_servo_i,MyArmM/set_servo_p,MyArmM/set_servo_system_data,MyArmM/set_servos_encoder,MyArmM/set_servos_encoder_drag,MyArmM/set_tool_led_color,MyArmM/set_tool_out_io_state,MyArmM/stop_robot,MyArmMControl/check_python_version,MyArmMControl/crc_check,MyArmMControl/focus_servo,MyArmMControl/get_angles,MyArmMControl/get_basic_input,MyArmMControl/get_coords,MyArmMControl/get_digital_input,MyArmMControl/get_encoder,MyArmMControl/get_encoders,MyArmMControl/get_end_type,MyArmMControl/get_fresh_mode,MyArmMControl/get_gripper_value,MyArmMControl/get_joint_max,MyArmMControl/get_joint_min,MyArmMControl/get_movement_type,";
            case 29: return ",MyArmMControl/get_plan_acceleration,MyArmMControl/get_plan_speed,MyArmMControl/get_reference_frame,MyArmMControl/get_robot_modify_version,MyArmMControl/get_robot_status,MyArmMControl/get_robot_system_version,MyArmMControl/get_robot_tool_modify_version,MyArmMControl/get_robot_tool_system_version,MyArmMControl/get_servo_currents,MyArmMControl/get_servo_data,MyArmMControl/get_servo_speeds,MyArmMControl/get_servo_status,MyArmMControl/get_servo_temps,MyArmMControl/get_servo_voltages,MyArmMControl/get_speed,MyArmMControl/get_ssid_pwd,MyArmMControl/get_tof_distance,MyArmMControl/get_tool_reference,MyArmMControl/get_world_reference,MyArmMControl/is_all_servo_enable,MyArmMControl/is_gripper_moving,MyArmMControl/is_in_position,MyArmMControl/is_moving,MyArmMControl/is_paused,MyArmMControl/is_powered_on,MyArmMControl/is_servo_enable,MyArmMControl/is_tool_btn_clicked,MyArmMControl/jog_angle,MyArmMControl/jog_coord,MyArmMControl/jog_increment,MyArmMControl/jog_rpy,MyArmMControl/pause,MyArmMControl/power_off,MyArmMControl/power_on,MyArmMControl/release_all_servos,MyArmMControl/release_servo,MyArmMControl/resume,MyArmMControl/set_basic_output,MyArmMControl/set_digital_output,MyArmMControl/set_end_type,MyArmMControl/set_fresh_mode,MyArmMControl/set_gripper_calibration,MyArmMControl/set_gripper_enabled,MyArmMControl/set_gripper_state,MyArmMControl/set_gripper_value,MyArmMControl/set_joint_max,MyArmMControl/set_joint_min,MyArmMControl/set_led_color,MyArmMControl/set_movement_type,MyArmMControl/set_plan_acceleration,MyArmMControl/set_plan_speed,MyArmMControl/set_reference_frame,MyArmMControl/set_server_port,MyArmMControl/set_servo_calibration,MyArmMControl/set_servo_data,MyArmMControl/set_speed,MyArmMControl/set_ssid_pwd,MyArmMControl/set_tool_reference,MyArmMControl/set_void_compensate,";
            case 30: return ",MyArmMControl/set_world_reference,MyArmMControl/stop,MyArmMControl/write_angle,MyArmMControl/write_angles,MyArmMControl/write_coord,MyArmMControl/write_coords,MyArmSocket/check_python_version,MyArmSocket/clear_error_information,MyArmSocket/close,MyArmSocket/connect_socket,MyArmSocket/crc_check,MyArmSocket/focus_all_servos,MyArmSocket/focus_servo,MyArmSocket/get_HTS_gripper_torque,MyArmSocket/get_angles,MyArmSocket/get_angles_coords,MyArmSocket/get_basic_input,MyArmSocket/get_basic_version,MyArmSocket/get_coords,MyArmSocket/get_digital_input,MyArmSocket/get_encoder,MyArmSocket/get_encoders,MyArmSocket/get_end_type,MyArmSocket/get_error_information,MyArmSocket/get_fresh_mode,MyArmSocket/get_gpio_in,MyArmSocket/get_gripper_protect_current,MyArmSocket/get_joint_max_angle,MyArmSocket/get_joint_min_angle,MyArmSocket/get_movement_type,MyArmSocket/get_radians,MyArmSocket/get_reference_frame,MyArmSocket/get_servo_baud,MyArmSocket/get_servo_clockwise,MyArmSocket/get_servo_counter_clockwise,MyArmSocket/get_servo_d_time,MyArmSocket/get_servo_data,MyArmSocket/get_servo_error,MyArmSocket/get_servo_firmware_version,MyArmSocket/get_servo_max_temperature,MyArmSocket/get_servo_max_voltage,MyArmSocket/get_servo_min_start,MyArmSocket/get_servo_phase,MyArmSocket/get_servo_pid,MyArmSocket/get_servo_response_speed,MyArmSocket/get_servo_speeds,MyArmSocket/get_servo_status,MyArmSocket/get_servo_temps,MyArmSocket/get_servo_voltages,MyArmSocket/get_solution_angles,MyArmSocket/get_ssid_pwd,MyArmSocket/get_system_version,MyArmSocket/get_tof_distance,MyArmSocket/get_tool_reference,MyArmSocket/get_transponder_mode,MyArmSocket/get_world_reference,MyArmSocket/init_gripper,MyArmSocket/is_all_servo_enable,MyArmSocket/is_in_position,MyArmSocket/is_moving,MyArmSocket/is_paused,MyArmSocket/is_power_on,";
            case 31: return ",MyArmSocket/is_servo_enable,MyArmSocket/jog_absolute,MyArmSocket/jog_angle,MyArmSocket/jog_coord,MyArmSocket/jog_increment,MyArmSocket/joint_brake,MyArmSocket/pause,MyArmSocket/ping,MyArmSocket/power_off,MyArmSocket/power_on,MyArmSocket/read1ByteTxRx,MyArmSocket/read2ByteTxRx,MyArmSocket/readTxRx,MyArmSocket/read_next_error,MyArmSocket/release_all_servos,MyArmSocket/release_servo,MyArmSocket/resume,MyArmSocket/rxPacket,MyArmSocket/save_command,MyArmSocket/scs_hibyte,MyArmSocket/scs_lobyte,MyArmSocket/scs_makeword,MyArmSocket/scs_tohost,MyArmSocket/search_servo,MyArmSocket/send_angle,MyArmSocket/send_angles,MyArmSocket/send_coord,MyArmSocket/send_coords,MyArmSocket/send_radians,MyArmSocket/set_HTS_gripper_torque,MyArmSocket/set_basic_output,MyArmSocket/set_color,MyArmSocket/set_digital_output,MyArmSocket/set_encoder,MyArmSocket/set_encoders,MyArmSocket/set_encoders_drag,MyArmSocket/set_end_type,MyArmSocket/set_four_pieces_zero,MyArmSocket/set_fresh_mode,MyArmSocket/set_gpio_mode,MyArmSocket/set_gpio_out,MyArmSocket/set_gpio_output,MyArmSocket/set_gripper_calibration,MyArmSocket/set_gripper_protect_current,MyArmSocket/set_gripper_state,MyArmSocket/set_gripper_value,MyArmSocket/set_joint_max,MyArmSocket/set_joint_min,MyArmSocket/set_movement_type,MyArmSocket/set_reference_frame,MyArmSocket/set_server_port,MyArmSocket/set_servo_baud,MyArmSocket/set_servo_calibration,MyArmSocket/set_servo_clockwise,MyArmSocket/set_servo_counter_clockwise,MyArmSocket/set_servo_d_time,MyArmSocket/set_servo_data,MyArmSocket/set_servo_max_temperature,MyArmSocket/set_servo_max_voltage,MyArmSocket/set_servo_min_start,MyArmSocket/set_servo_phase,MyArmSocket/set_servo_pid,MyArmSocket/set_servo_response_speed,MyArmSocket/set_solution_angles,MyArmSocket/set_ssid_pwd,MyArmSocket/set_tool_reference,";
            case 32: return ",MyArmSocket/set_transponder_mode,MyArmSocket/set_world_reference,MyArmSocket/stop,MyArmSocket/sync_send_angles,MyArmSocket/sync_send_coords,MyArmSocket/txPacket,MyArmSocket/txRxPacket,MyArmSocket/wait,MyArmSocket/write1ByteTxRx,MyArmSocket/write2ByteTxRx,MyArmSocket/writeTxRx,MyBuddy/base_io_to_gpio,MyBuddy/base_to_single_coords,MyBuddy/check_python_version,MyBuddy/clear_error_information,MyBuddy/close,MyBuddy/collision,MyBuddy/collision_switch,MyBuddy/crc_check,MyBuddy/focus_all_servos,MyBuddy/focus_servo,MyBuddy/get_acceleration,MyBuddy/get_angle,MyBuddy/get_angles,MyBuddy/get_base_coord,MyBuddy/get_base_coords,MyBuddy/get_basic_input,MyBuddy/get_basic_version,MyBuddy/get_coord,MyBuddy/get_coords,MyBuddy/get_digital_input,MyBuddy/get_encoder,MyBuddy/get_encoders,MyBuddy/get_end_type,MyBuddy/get_error_information,MyBuddy/get_fresh_mode,MyBuddy/get_gpio_input,MyBuddy/get_gripper_value,MyBuddy/get_joint_current,MyBuddy/get_joint_max_angle,MyBuddy/get_joint_min_angle,MyBuddy/get_movement_type,MyBuddy/get_plan_acceleration,MyBuddy/get_plan_speed,MyBuddy/get_radians,MyBuddy/get_reference_frame,MyBuddy/get_servo_baud,MyBuddy/get_servo_clockwise,MyBuddy/get_servo_counter_clockwise,MyBuddy/get_servo_d_time,MyBuddy/get_servo_data,MyBuddy/get_servo_error,MyBuddy/get_servo_firmware_version,MyBuddy/get_servo_max_temperature,MyBuddy/get_servo_max_voltage,MyBuddy/get_servo_min_start,MyBuddy/get_servo_phase,MyBuddy/get_servo_pid,MyBuddy/get_servo_response_speed,MyBuddy/get_servo_speeds,MyBuddy/get_servo_status,MyBuddy/get_servo_temps,MyBuddy/get_servo_voltages,MyBuddy/get_speed,MyBuddy/get_ssid_pwd,MyBuddy/get_system_version,MyBuddy/get_tof_distance,MyBuddy/get_tool_digital_input,MyBuddy/get_tool_reference,MyBuddy/get_world_reference,MyBuddy/is_all_servo_enable,";
            case 33: return ",MyBuddy/is_collision_on,MyBuddy/is_controller_connected,MyBuddy/is_free_mode,MyBuddy/is_gripper_moving,MyBuddy/is_in_position,MyBuddy/is_moving,MyBuddy/is_open,MyBuddy/is_paused,MyBuddy/is_power_on,MyBuddy/is_servo_enable,MyBuddy/jog_absolute,MyBuddy/jog_angle,MyBuddy/jog_coord,MyBuddy/jog_inc_coord,MyBuddy/jog_increment,MyBuddy/jog_stop,MyBuddy/joint_brake,MyBuddy/open,MyBuddy/pause,MyBuddy/ping,MyBuddy/power_off,MyBuddy/power_on,MyBuddy/read1ByteTxRx,MyBuddy/read2ByteTxRx,MyBuddy/readTxRx,MyBuddy/read_next_error,MyBuddy/release_all_servos,MyBuddy/release_servo,MyBuddy/resume,MyBuddy/rxPacket,MyBuddy/save_command,MyBuddy/scs_hibyte,MyBuddy/scs_lobyte,MyBuddy/scs_makeword,MyBuddy/scs_tohost,MyBuddy/search_servo,MyBuddy/send_angle,MyBuddy/send_angles,MyBuddy/send_angles_auto,MyBuddy/send_coord,MyBuddy/send_coords,MyBuddy/send_radians,MyBuddy/set_acceleration,MyBuddy/set_basic_output,MyBuddy/set_color,MyBuddy/set_digital_output,MyBuddy/set_encoder,MyBuddy/set_encoders,MyBuddy/set_encoders_drag,MyBuddy/set_end_type,MyBuddy/set_free_mode,MyBuddy/set_fresh_mode,MyBuddy/set_gpio_clearup,MyBuddy/set_gpio_init_mode,MyBuddy/set_gpio_output,MyBuddy/set_gpio_pwm_change_dc,MyBuddy/set_gpio_pwm_change_freq,MyBuddy/set_gpio_pwm_start,MyBuddy/set_gpio_pwm_stop,MyBuddy/set_gpio_setup,MyBuddy/set_gripper_calibration,MyBuddy/set_gripper_state,MyBuddy/set_gripper_value,MyBuddy/set_iic_init,MyBuddy/set_joint_current,MyBuddy/set_joint_max,MyBuddy/set_joint_min,MyBuddy/set_movement_type,MyBuddy/set_plan_acceleration,MyBuddy/set_plan_speed,MyBuddy/set_reference_frame,MyBuddy/set_server_port,MyBuddy/set_servo_baud,MyBuddy/set_servo_calibration,MyBuddy/set_servo_clockwise,MyBuddy/set_servo_counter_clockwise,MyBuddy/set_servo_d_time,MyBuddy/set_servo_data,MyBuddy/set_servo_max_temperature,";
            case 34: return ",MyBuddy/set_servo_max_voltage,MyBuddy/set_servo_min_start,MyBuddy/set_servo_phase,MyBuddy/set_servo_pid,MyBuddy/set_servo_response_speed,MyBuddy/set_speed,MyBuddy/set_ssid_pwd,MyBuddy/set_tool_color,MyBuddy/set_tool_digital_output,MyBuddy/set_tool_pin_mode,MyBuddy/set_tool_pwm_output,MyBuddy/set_tool_reference,MyBuddy/set_world_reference,MyBuddy/stop,MyBuddy/sync_send_angles,MyBuddy/sync_send_coords,MyBuddy/txPacket,MyBuddy/txRxPacket,MyBuddy/wait,MyBuddy/write1ByteTxRx,MyBuddy/write2ByteTxRx,MyBuddy/writeTxRx,MyBuddy/write_base_coord,MyBuddy/write_base_coords,MyBuddyBlueTooth/base_to_single_coords,MyBuddyBlueTooth/check_python_version,MyBuddyBlueTooth/clear_error_information,MyBuddyBlueTooth/close,MyBuddyBlueTooth/collision,MyBuddyBlueTooth/collision_switch,MyBuddyBlueTooth/connect,MyBuddyBlueTooth/crc_check,MyBuddyBlueTooth/focus_all_servos,MyBuddyBlueTooth/focus_servo,MyBuddyBlueTooth/get_acceleration,MyBuddyBlueTooth/get_angle,MyBuddyBlueTooth/get_angles,MyBuddyBlueTooth/get_base_coord,MyBuddyBlueTooth/get_base_coords,MyBuddyBlueTooth/get_basic_input,MyBuddyBlueTooth/get_basic_version,MyBuddyBlueTooth/get_coord,MyBuddyBlueTooth/get_coords,MyBuddyBlueTooth/get_digital_input,MyBuddyBlueTooth/get_encoder,MyBuddyBlueTooth/get_encoders,MyBuddyBlueTooth/get_end_type,MyBuddyBlueTooth/get_error_information,MyBuddyBlueTooth/get_fresh_mode,MyBuddyBlueTooth/get_gripper_value,MyBuddyBlueTooth/get_joint_current,MyBuddyBlueTooth/get_joint_max_angle,MyBuddyBlueTooth/get_joint_min_angle,MyBuddyBlueTooth/get_movement_type,MyBuddyBlueTooth/get_plan_acceleration,MyBuddyBlueTooth/get_plan_speed,MyBuddyBlueTooth/get_reference_frame,MyBuddyBlueTooth/get_servo_data,MyBuddyBlueTooth/get_servo_speeds,MyBuddyBlueTooth/get_servo_status,MyBuddyBlueTooth/get_servo_temps,";
            case 35: return ",MyBuddyBlueTooth/get_servo_voltages,MyBuddyBlueTooth/get_speed,MyBuddyBlueTooth/get_ssid_pwd,MyBuddyBlueTooth/get_system_version,MyBuddyBlueTooth/get_tof_distance,MyBuddyBlueTooth/get_tool_digital_input,MyBuddyBlueTooth/get_tool_reference,MyBuddyBlueTooth/get_world_reference,MyBuddyBlueTooth/is_all_servo_enable,MyBuddyBlueTooth/is_collision_on,MyBuddyBlueTooth/is_controller_connected,MyBuddyBlueTooth/is_free_mode,MyBuddyBlueTooth/is_gripper_moving,MyBuddyBlueTooth/is_in_position,MyBuddyBlueTooth/is_moving,MyBuddyBlueTooth/is_paused,MyBuddyBlueTooth/is_power_on,MyBuddyBlueTooth/is_servo_enable,MyBuddyBlueTooth/jog_absolute,MyBuddyBlueTooth/jog_angle,MyBuddyBlueTooth/jog_coord,MyBuddyBlueTooth/jog_inc_coord,MyBuddyBlueTooth/jog_increment,MyBuddyBlueTooth/jog_stop,MyBuddyBlueTooth/joint_brake,MyBuddyBlueTooth/pause,MyBuddyBlueTooth/power_off,MyBuddyBlueTooth/power_on,MyBuddyBlueTooth/read_next_error,MyBuddyBlueTooth/release_all_servos,MyBuddyBlueTooth/release_servo,MyBuddyBlueTooth/resume,MyBuddyBlueTooth/send_angle,MyBuddyBlueTooth/send_angles,MyBuddyBlueTooth/send_angles_auto,MyBuddyBlueTooth/send_coord,MyBuddyBlueTooth/send_coords,MyBuddyBlueTooth/set_acceleration,MyBuddyBlueTooth/set_basic_output,MyBuddyBlueTooth/set_color,MyBuddyBlueTooth/set_digital_output,MyBuddyBlueTooth/set_encoder,MyBuddyBlueTooth/set_encoders,MyBuddyBlueTooth/set_encoders_drag,MyBuddyBlueTooth/set_end_type,MyBuddyBlueTooth/set_free_mode,MyBuddyBlueTooth/set_fresh_mode,MyBuddyBlueTooth/set_gripper_calibration,MyBuddyBlueTooth/set_gripper_state,MyBuddyBlueTooth/set_gripper_value,MyBuddyBlueTooth/set_joint_current,MyBuddyBlueTooth/set_joint_max,MyBuddyBlueTooth/set_joint_min,MyBuddyBlueTooth/set_movement_type,MyBuddyBlueTooth/set_plan_acceleration,MyBuddyBlueTooth/set_plan_speed,";
            case 36: return ",MyBuddyBlueTooth/set_reference_frame,MyBuddyBlueTooth/set_server_port,MyBuddyBlueTooth/set_servo_calibration,MyBuddyBlueTooth/set_servo_data,MyBuddyBlueTooth/set_speed,MyBuddyBlueTooth/set_ssid_pwd,MyBuddyBlueTooth/set_tool_color,MyBuddyBlueTooth/set_tool_digital_output,MyBuddyBlueTooth/set_tool_pin_mode,MyBuddyBlueTooth/set_tool_pwm_output,MyBuddyBlueTooth/set_tool_reference,MyBuddyBlueTooth/set_world_reference,MyBuddyBlueTooth/stop,MyBuddyBlueTooth/write_base_coord,MyBuddyBlueTooth/write_base_coords,MyBuddyCommandGenerator/base_to_single_coords,MyBuddyCommandGenerator/check_python_version,MyBuddyCommandGenerator/clear_error_information,MyBuddyCommandGenerator/collision,MyBuddyCommandGenerator/collision_switch,MyBuddyCommandGenerator/crc_check,MyBuddyCommandGenerator/focus_all_servos,MyBuddyCommandGenerator/focus_servo,MyBuddyCommandGenerator/get_acceleration,MyBuddyCommandGenerator/get_angle,MyBuddyCommandGenerator/get_angles,MyBuddyCommandGenerator/get_base_coord,MyBuddyCommandGenerator/get_base_coords,MyBuddyCommandGenerator/get_basic_input,MyBuddyCommandGenerator/get_basic_version,MyBuddyCommandGenerator/get_coord,MyBuddyCommandGenerator/get_coords,MyBuddyCommandGenerator/get_digital_input,MyBuddyCommandGenerator/get_encoder,MyBuddyCommandGenerator/get_encoders,MyBuddyCommandGenerator/get_end_type,MyBuddyCommandGenerator/get_error_information,MyBuddyCommandGenerator/get_fresh_mode,MyBuddyCommandGenerator/get_gripper_value,MyBuddyCommandGenerator/get_joint_current,MyBuddyCommandGenerator/get_joint_max_angle,MyBuddyCommandGenerator/get_joint_min_angle,MyBuddyCommandGenerator/get_movement_type,MyBuddyCommandGenerator/get_plan_acceleration,MyBuddyCommandGenerator/get_plan_speed,MyBuddyCommandGenerator/get_reference_frame,MyBuddyCommandGenerator/get_servo_data,";
            case 37: return ",MyBuddyCommandGenerator/get_servo_speeds,MyBuddyCommandGenerator/get_servo_status,MyBuddyCommandGenerator/get_servo_temps,MyBuddyCommandGenerator/get_servo_voltages,MyBuddyCommandGenerator/get_speed,MyBuddyCommandGenerator/get_ssid_pwd,MyBuddyCommandGenerator/get_system_version,MyBuddyCommandGenerator/get_tof_distance,MyBuddyCommandGenerator/get_tool_digital_input,MyBuddyCommandGenerator/get_tool_reference,MyBuddyCommandGenerator/get_world_reference,MyBuddyCommandGenerator/is_all_servo_enable,MyBuddyCommandGenerator/is_collision_on,MyBuddyCommandGenerator/is_controller_connected,MyBuddyCommandGenerator/is_free_mode,MyBuddyCommandGenerator/is_gripper_moving,MyBuddyCommandGenerator/is_in_position,MyBuddyCommandGenerator/is_moving,MyBuddyCommandGenerator/is_paused,MyBuddyCommandGenerator/is_power_on,MyBuddyCommandGenerator/is_servo_enable,MyBuddyCommandGenerator/jog_absolute,MyBuddyCommandGenerator/jog_angle,MyBuddyCommandGenerator/jog_coord,MyBuddyCommandGenerator/jog_inc_coord,MyBuddyCommandGenerator/jog_increment,MyBuddyCommandGenerator/jog_stop,MyBuddyCommandGenerator/joint_brake,MyBuddyCommandGenerator/pause,MyBuddyCommandGenerator/power_off,MyBuddyCommandGenerator/power_on,MyBuddyCommandGenerator/read_next_error,MyBuddyCommandGenerator/release_all_servos,MyBuddyCommandGenerator/release_servo,MyBuddyCommandGenerator/resume,MyBuddyCommandGenerator/send_angle,MyBuddyCommandGenerator/send_angles,MyBuddyCommandGenerator/send_angles_auto,MyBuddyCommandGenerator/send_coord,MyBuddyCommandGenerator/send_coords,MyBuddyCommandGenerator/set_acceleration,MyBuddyCommandGenerator/set_basic_output,MyBuddyCommandGenerator/set_color,MyBuddyCommandGenerator/set_digital_output,MyBuddyCommandGenerator/set_encoder,MyBuddyCommandGenerator/set_encoders,";
            case 38: return ",MyBuddyCommandGenerator/set_encoders_drag,MyBuddyCommandGenerator/set_end_type,MyBuddyCommandGenerator/set_free_mode,MyBuddyCommandGenerator/set_fresh_mode,MyBuddyCommandGenerator/set_gripper_calibration,MyBuddyCommandGenerator/set_gripper_state,MyBuddyCommandGenerator/set_gripper_value,MyBuddyCommandGenerator/set_joint_current,MyBuddyCommandGenerator/set_joint_max,MyBuddyCommandGenerator/set_joint_min,MyBuddyCommandGenerator/set_movement_type,MyBuddyCommandGenerator/set_plan_acceleration,MyBuddyCommandGenerator/set_plan_speed,MyBuddyCommandGenerator/set_reference_frame,MyBuddyCommandGenerator/set_server_port,MyBuddyCommandGenerator/set_servo_calibration,MyBuddyCommandGenerator/set_servo_data,MyBuddyCommandGenerator/set_speed,MyBuddyCommandGenerator/set_ssid_pwd,MyBuddyCommandGenerator/set_tool_color,MyBuddyCommandGenerator/set_tool_digital_output,MyBuddyCommandGenerator/set_tool_pin_mode,MyBuddyCommandGenerator/set_tool_pwm_output,MyBuddyCommandGenerator/set_tool_reference,MyBuddyCommandGenerator/set_world_reference,MyBuddyCommandGenerator/stop,MyBuddyCommandGenerator/write_base_coord,MyBuddyCommandGenerator/write_base_coords,MyBuddyEmoticon/add_file_path,MyBuddyEmoticon/del_file_path,MyBuddyEmoticon/file_path,MyBuddyEmoticon/join,MyBuddyEmoticon/mouse_callback,MyBuddyEmoticon/pause,MyBuddyEmoticon/play,MyBuddyEmoticon/run,MyBuddyEmoticon/set_window_size_property,MyBuddyEmoticon/start,MyBuddyEmoticon/window_size,MyBuddySocket/base_to_single_coords,MyBuddySocket/check_python_version,MyBuddySocket/clear_error_information,MyBuddySocket/close,MyBuddySocket/collision,MyBuddySocket/collision_switch,MyBuddySocket/connect,MyBuddySocket/connect_socket,MyBuddySocket/crc_check,MyBuddySocket/focus_all_servos,MyBuddySocket/focus_servo,MyBuddySocket/get_acceleration,";
            case 39: return ",MyBuddySocket/get_angle,MyBuddySocket/get_angles,MyBuddySocket/get_base_coord,MyBuddySocket/get_base_coords,MyBuddySocket/get_basic_input,MyBuddySocket/get_basic_version,MyBuddySocket/get_coord,MyBuddySocket/get_coords,MyBuddySocket/get_digital_input,MyBuddySocket/get_encoder,MyBuddySocket/get_encoders,MyBuddySocket/get_end_type,MyBuddySocket/get_error_information,MyBuddySocket/get_fresh_mode,MyBuddySocket/get_gpio_in,MyBuddySocket/get_gripper_value,MyBuddySocket/get_joint_current,MyBuddySocket/get_joint_max_angle,MyBuddySocket/get_joint_min_angle,MyBuddySocket/get_movement_type,MyBuddySocket/get_plan_acceleration,MyBuddySocket/get_plan_speed,MyBuddySocket/get_radians,MyBuddySocket/get_reference_frame,MyBuddySocket/get_servo_data,MyBuddySocket/get_servo_speeds,MyBuddySocket/get_servo_status,MyBuddySocket/get_servo_temps,MyBuddySocket/get_servo_voltages,MyBuddySocket/get_speed,MyBuddySocket/get_ssid_pwd,MyBuddySocket/get_system_version,MyBuddySocket/get_tof_distance,MyBuddySocket/get_tool_digital_input,MyBuddySocket/get_tool_reference,MyBuddySocket/get_world_reference,MyBuddySocket/is_all_servo_enable,MyBuddySocket/is_collision_on,MyBuddySocket/is_controller_connected,MyBuddySocket/is_free_mode,MyBuddySocket/is_gripper_moving,MyBuddySocket/is_in_position,MyBuddySocket/is_moving,MyBuddySocket/is_paused,MyBuddySocket/is_power_on,MyBuddySocket/is_servo_enable,MyBuddySocket/jog_absolute,MyBuddySocket/jog_angle,MyBuddySocket/jog_coord,MyBuddySocket/jog_inc_coord,MyBuddySocket/jog_increment,MyBuddySocket/jog_stop,MyBuddySocket/joint_brake,MyBuddySocket/pause,MyBuddySocket/power_off,MyBuddySocket/power_on,MyBuddySocket/read_next_error,MyBuddySocket/release_all_servos,MyBuddySocket/release_servo,MyBuddySocket/resume,MyBuddySocket/send_angle,MyBuddySocket/send_angles,";
            case 40: return ",MyBuddySocket/send_angles_auto,MyBuddySocket/send_coord,MyBuddySocket/send_coords,MyBuddySocket/send_radians,MyBuddySocket/set_acceleration,MyBuddySocket/set_basic_output,MyBuddySocket/set_color,MyBuddySocket/set_digital_output,MyBuddySocket/set_encoder,MyBuddySocket/set_encoders,MyBuddySocket/set_encoders_drag,MyBuddySocket/set_end_type,MyBuddySocket/set_free_mode,MyBuddySocket/set_fresh_mode,MyBuddySocket/set_gpio_mode,MyBuddySocket/set_gpio_out,MyBuddySocket/set_gpio_output,MyBuddySocket/set_gripper_calibration,MyBuddySocket/set_gripper_state,MyBuddySocket/set_gripper_value,MyBuddySocket/set_joint_current,MyBuddySocket/set_joint_max,MyBuddySocket/set_joint_min,MyBuddySocket/set_movement_type,MyBuddySocket/set_plan_acceleration,MyBuddySocket/set_plan_speed,MyBuddySocket/set_reference_frame,MyBuddySocket/set_server_port,MyBuddySocket/set_servo_calibration,MyBuddySocket/set_servo_data,MyBuddySocket/set_speed,MyBuddySocket/set_ssid_pwd,MyBuddySocket/set_tool_color,MyBuddySocket/set_tool_digital_output,MyBuddySocket/set_tool_pin_mode,MyBuddySocket/set_tool_pwm_output,MyBuddySocket/set_tool_reference,MyBuddySocket/set_world_reference,MyBuddySocket/stop,MyBuddySocket/sync_send_angles,MyBuddySocket/sync_send_coords,MyBuddySocket/wait,MyBuddySocket/write_base_coord,MyBuddySocket/write_base_coords,MyCobot/angles_to_coords,MyCobot/check_python_version,MyCobot/close,MyCobot/crc_check,MyCobot/focus_all_servos,MyCobot/focus_servo,MyCobot/get_acceleration,MyCobot/get_angles,MyCobot/get_basic_input,MyCobot/get_basic_version,MyCobot/get_coords,MyCobot/get_digital_input,MyCobot/get_encoder,MyCobot/get_encoders,MyCobot/get_error_information,MyCobot/get_joint_max_angle,MyCobot/get_joint_min_angle,MyCobot/get_radians,MyCobot/get_servo_baud,MyCobot/get_servo_clockwise,";
            case 41: return ",MyCobot/get_servo_counter_clockwise,MyCobot/get_servo_d_time,MyCobot/get_servo_data,MyCobot/get_servo_error,MyCobot/get_servo_firmware_version,MyCobot/get_servo_max_temperature,MyCobot/get_servo_max_voltage,MyCobot/get_servo_min_start,MyCobot/get_servo_phase,MyCobot/get_servo_pid,MyCobot/get_servo_response_speed,MyCobot/get_ssid_pwd,MyCobot/get_system_version,MyCobot/get_tof_distance,MyCobot/go_home,MyCobot/gpio_init,MyCobot/gpio_output,MyCobot/is_all_servo_enable,MyCobot/is_in_position,MyCobot/is_moving,MyCobot/is_paused,MyCobot/is_power_on,MyCobot/is_servo_enable,MyCobot/jog_angle,MyCobot/jog_coord,MyCobot/jog_increment,MyCobot/joint_brake,MyCobot/open,MyCobot/pause,MyCobot/ping,MyCobot/power_off,MyCobot/power_on,MyCobot/read1ByteTxRx,MyCobot/read2ByteTxRx,MyCobot/readTxRx,MyCobot/release_all_servos,MyCobot/release_servo,MyCobot/resume,MyCobot/rxPacket,MyCobot/save_command,MyCobot/scs_hibyte,MyCobot/scs_lobyte,MyCobot/scs_makeword,MyCobot/scs_tohost,MyCobot/search_servo,MyCobot/send_angle,MyCobot/send_angles,MyCobot/send_coord,MyCobot/send_coords,MyCobot/send_radians,MyCobot/set_acceleration,MyCobot/set_basic_output,MyCobot/set_color,MyCobot/set_digital_output,MyCobot/set_encoder,MyCobot/set_encoders,MyCobot/set_encoders_drag,MyCobot/set_gripper_calibration,MyCobot/set_gripper_state,MyCobot/set_gripper_value,MyCobot/set_server_port,MyCobot/set_servo_baud,MyCobot/set_servo_calibration,MyCobot/set_servo_clockwise,MyCobot/set_servo_counter_clockwise,MyCobot/set_servo_d_time,MyCobot/set_servo_data,MyCobot/set_servo_max_temperature,MyCobot/set_servo_max_voltage,MyCobot/set_servo_min_start,MyCobot/set_servo_phase,MyCobot/set_servo_pid,MyCobot/set_servo_response_speed,MyCobot/set_ssid_pwd,MyCobot/solve_inv_kinematics,MyCobot/stop,MyCobot/sync_send_angles,";
            case 42: return ",MyCobot/sync_send_coords,MyCobot/txPacket,MyCobot/txRxPacket,MyCobot/wait,MyCobot/write1ByteTxRx,MyCobot/write2ByteTxRx,MyCobot/writeTxRx,MyCobot280/angles_to_coords,MyCobot280/backup_servo_params,MyCobot280/check_async_or_sync,MyCobot280/check_python_version,MyCobot280/clear_error_information,MyCobot280/clear_queue,MyCobot280/close,MyCobot280/crc_check,MyCobot280/drag_clear_record_data,MyCobot280/drag_end_record,MyCobot280/drag_get_record_data,MyCobot280/drag_get_record_len,MyCobot280/drag_start_record,MyCobot280/focus_all_servos,MyCobot280/focus_servo,MyCobot280/get_HTS_gripper_torque,MyCobot280/get_angles,MyCobot280/get_angles_coords,MyCobot280/get_angles_plan,MyCobot280/get_basic_input,MyCobot280/get_basic_version,MyCobot280/get_coords,MyCobot280/get_coords_plan,MyCobot280/get_digital_input,MyCobot280/get_encoder,MyCobot280/get_encoders,MyCobot280/get_end_type,MyCobot280/get_error_information,MyCobot280/get_fresh_mode,MyCobot280/get_gripper_protect_current,MyCobot280/get_gripper_value,MyCobot280/get_joint_max_angle,MyCobot280/get_joint_min_angle,MyCobot280/get_modify_version,MyCobot280/get_movement_type,MyCobot280/get_radians,MyCobot280/get_reboot_count,MyCobot280/get_reference_frame,MyCobot280/get_servo_data,MyCobot280/get_servo_speeds,MyCobot280/get_servo_status,MyCobot280/get_servo_temps,MyCobot280/get_servo_voltages,MyCobot280/get_ssid_pwd,MyCobot280/get_system_version,MyCobot280/get_tof_distance,MyCobot280/get_tool_reference,MyCobot280/get_transponder_mode,MyCobot280/get_world_reference,MyCobot280/go_home,MyCobot280/gpio_init,MyCobot280/gpio_output,MyCobot280/gripper_stop,MyCobot280/init_gripper,MyCobot280/is_all_servo_enable,MyCobot280/is_free_mode,MyCobot280/is_gripper_moving,MyCobot280/is_in_position,MyCobot280/is_moving,MyCobot280/is_paused,";
            case 43: return ",MyCobot280/is_power_on,MyCobot280/is_servo_enable,MyCobot280/is_torque_gripper,MyCobot280/jog_angle,MyCobot280/jog_coord,MyCobot280/jog_increment,MyCobot280/jog_increment_angle,MyCobot280/jog_increment_coord,MyCobot280/jog_rpy,MyCobot280/joint_brake,MyCobot280/move_round,MyCobot280/open,MyCobot280/pause,MyCobot280/power_off,MyCobot280/power_on,MyCobot280/read_next_error,MyCobot280/release_all_servos,MyCobot280/release_servo,MyCobot280/restore_servo_params,MyCobot280/resume,MyCobot280/send_angle,MyCobot280/send_angles,MyCobot280/send_coord,MyCobot280/send_coords,MyCobot280/send_radians,MyCobot280/set_HTS_gripper_torque,MyCobot280/set_basic_output,MyCobot280/set_color,MyCobot280/set_digital_output,MyCobot280/set_encoder,MyCobot280/set_encoders,MyCobot280/set_encoders_drag,MyCobot280/set_end_type,MyCobot280/set_four_pieces_zero,MyCobot280/set_free_mode,MyCobot280/set_fresh_mode,MyCobot280/set_gripper_calibration,MyCobot280/set_gripper_protect_current,MyCobot280/set_gripper_state,MyCobot280/set_gripper_value,MyCobot280/set_joint_max,MyCobot280/set_joint_min,MyCobot280/set_movement_type,MyCobot280/set_pin_mode,MyCobot280/set_pwm_output,MyCobot280/set_reference_frame,MyCobot280/set_server_port,MyCobot280/set_servo_calibration,MyCobot280/set_servo_data,MyCobot280/set_ssid_pwd,MyCobot280/set_tool_reference,MyCobot280/set_transponder_mode,MyCobot280/set_vision_mode,MyCobot280/set_world_reference,MyCobot280/solve_inv_kinematics,MyCobot280/stop,MyCobot280/sync_send_angles,MyCobot280/sync_send_coords,MyCobot280/wait,MyCobot280RDKX5/angles_to_coords,MyCobot280RDKX5/async_or_sync,MyCobot280RDKX5/check_python_version,MyCobot280RDKX5/clear_drag_record_data,MyCobot280RDKX5/clear_error_information,MyCobot280RDKX5/clear_queue,MyCobot280RDKX5/close,MyCobot280RDKX5/crc_check,";
            case 44: return ",MyCobot280RDKX5/end_drag_record,MyCobot280RDKX5/focus_all_servos,MyCobot280RDKX5/focus_servo,MyCobot280RDKX5/get_HTS_gripper_torque,MyCobot280RDKX5/get_angles,MyCobot280RDKX5/get_angles_coords,MyCobot280RDKX5/get_coords,MyCobot280RDKX5/get_digital_input,MyCobot280RDKX5/get_drag_record_data,MyCobot280RDKX5/get_drag_record_len,MyCobot280RDKX5/get_encoder,MyCobot280RDKX5/get_end_type,MyCobot280RDKX5/get_error_information,MyCobot280RDKX5/get_fresh_mode,MyCobot280RDKX5/get_gripper_protect_current,MyCobot280RDKX5/get_gripper_value,MyCobot280RDKX5/get_joint_max_angle,MyCobot280RDKX5/get_joint_min_angle,MyCobot280RDKX5/get_modify_version,MyCobot280RDKX5/get_monitor_state,MyCobot280RDKX5/get_movement_type,MyCobot280RDKX5/get_queue_length,MyCobot280RDKX5/get_reboot_count,MyCobot280RDKX5/get_reference_frame,MyCobot280RDKX5/get_servo_currents,MyCobot280RDKX5/get_servo_data,MyCobot280RDKX5/get_servo_speeds,MyCobot280RDKX5/get_servo_status,MyCobot280RDKX5/get_servo_temps,MyCobot280RDKX5/get_servo_voltages,MyCobot280RDKX5/get_system_version,MyCobot280RDKX5/get_tool_modify_version,MyCobot280RDKX5/get_tool_reference,MyCobot280RDKX5/get_tool_system_version,MyCobot280RDKX5/get_world_reference,MyCobot280RDKX5/init_gripper,MyCobot280RDKX5/is_all_servo_enable,MyCobot280RDKX5/is_gripper_moving,MyCobot280RDKX5/is_in_position,MyCobot280RDKX5/is_moving,MyCobot280RDKX5/is_paused,MyCobot280RDKX5/is_power_on,MyCobot280RDKX5/is_servo_enable,MyCobot280RDKX5/is_tool_button_click,MyCobot280RDKX5/is_tool_connected,MyCobot280RDKX5/jog_angle,MyCobot280RDKX5/jog_coord,MyCobot280RDKX5/jog_increment_angle,MyCobot280RDKX5/jog_increment_coord,MyCobot280RDKX5/jog_rpy,MyCobot280RDKX5/joint_brake,MyCobot280RDKX5/move_round,MyCobot280RDKX5/open,MyCobot280RDKX5/parametric_verification,MyCobot280RDKX5/pause,";
            case 45: return ",MyCobot280RDKX5/power_off,MyCobot280RDKX5/power_on,MyCobot280RDKX5/read_next_error,MyCobot280RDKX5/release_all_servos,MyCobot280RDKX5/release_servo,MyCobot280RDKX5/resume,MyCobot280RDKX5/send_angle,MyCobot280RDKX5/send_angles,MyCobot280RDKX5/send_coord,MyCobot280RDKX5/send_coords,MyCobot280RDKX5/set_HTS_gripper_torque,MyCobot280RDKX5/set_digital_output,MyCobot280RDKX5/set_encoder,MyCobot280RDKX5/set_encoders,MyCobot280RDKX5/set_encoders_drag,MyCobot280RDKX5/set_end_type,MyCobot280RDKX5/set_four_pieces_zero,MyCobot280RDKX5/set_fresh_mode,MyCobot280RDKX5/set_gripper_calibration,MyCobot280RDKX5/set_gripper_protect_current,MyCobot280RDKX5/set_gripper_state,MyCobot280RDKX5/set_gripper_value,MyCobot280RDKX5/set_joint_max,MyCobot280RDKX5/set_joint_min,MyCobot280RDKX5/set_monitor_state,MyCobot280RDKX5/set_movement_type,MyCobot280RDKX5/set_reference_frame,MyCobot280RDKX5/set_servo_calibration,MyCobot280RDKX5/set_servo_data,MyCobot280RDKX5/set_tool_color,MyCobot280RDKX5/set_tool_reference,MyCobot280RDKX5/set_vision_mode,MyCobot280RDKX5/set_world_reference,MyCobot280RDKX5/solve_inv_kinematics,MyCobot280RDKX5/start_drag_record,MyCobot280RDKX5/stop,MyCobot280RDKX5/sync_send_angles,MyCobot280RDKX5/sync_send_coords,MyCobot280RDKX5/wait,MyCobot280RDKX5Socket/angles_to_coords,MyCobot280RDKX5Socket/async_or_sync,MyCobot280RDKX5Socket/check_python_version,MyCobot280RDKX5Socket/clear_drag_record_data,MyCobot280RDKX5Socket/clear_error_information,MyCobot280RDKX5Socket/clear_queue,MyCobot280RDKX5Socket/close,MyCobot280RDKX5Socket/crc_check,MyCobot280RDKX5Socket/end_drag_record,MyCobot280RDKX5Socket/focus_all_servos,MyCobot280RDKX5Socket/focus_servo,MyCobot280RDKX5Socket/get_HTS_gripper_torque,MyCobot280RDKX5Socket/get_angles,MyCobot280RDKX5Socket/get_angles_coords,";
            case 46: return ",MyCobot280RDKX5Socket/get_coords,MyCobot280RDKX5Socket/get_digital_input,MyCobot280RDKX5Socket/get_drag_record_data,MyCobot280RDKX5Socket/get_drag_record_len,MyCobot280RDKX5Socket/get_encoder,MyCobot280RDKX5Socket/get_end_type,MyCobot280RDKX5Socket/get_error_information,MyCobot280RDKX5Socket/get_fresh_mode,MyCobot280RDKX5Socket/get_gpio_input,MyCobot280RDKX5Socket/get_gripper_protect_current,MyCobot280RDKX5Socket/get_gripper_value,MyCobot280RDKX5Socket/get_joint_max_angle,MyCobot280RDKX5Socket/get_joint_min_angle,MyCobot280RDKX5Socket/get_modify_version,MyCobot280RDKX5Socket/get_monitor_state,MyCobot280RDKX5Socket/get_movement_type,MyCobot280RDKX5Socket/get_queue_length,MyCobot280RDKX5Socket/get_reboot_count,MyCobot280RDKX5Socket/get_reference_frame,MyCobot280RDKX5Socket/get_servo_currents,MyCobot280RDKX5Socket/get_servo_data,MyCobot280RDKX5Socket/get_servo_speeds,MyCobot280RDKX5Socket/get_servo_status,MyCobot280RDKX5Socket/get_servo_temps,MyCobot280RDKX5Socket/get_servo_voltages,MyCobot280RDKX5Socket/get_system_version,MyCobot280RDKX5Socket/get_tool_modify_version,MyCobot280RDKX5Socket/get_tool_reference,MyCobot280RDKX5Socket/get_tool_system_version,MyCobot280RDKX5Socket/get_world_reference,MyCobot280RDKX5Socket/init_gripper,MyCobot280RDKX5Socket/is_all_servo_enable,MyCobot280RDKX5Socket/is_gripper_moving,MyCobot280RDKX5Socket/is_in_position,MyCobot280RDKX5Socket/is_moving,MyCobot280RDKX5Socket/is_paused,MyCobot280RDKX5Socket/is_power_on,MyCobot280RDKX5Socket/is_servo_enable,MyCobot280RDKX5Socket/is_tool_button_click,MyCobot280RDKX5Socket/is_tool_connected,MyCobot280RDKX5Socket/jog_angle,MyCobot280RDKX5Socket/jog_coord,MyCobot280RDKX5Socket/jog_increment_angle,MyCobot280RDKX5Socket/jog_increment_coord,MyCobot280RDKX5Socket/jog_rpy,MyCobot280RDKX5Socket/joint_brake,";
            case 47: return ",MyCobot280RDKX5Socket/move_round,MyCobot280RDKX5Socket/parametric_verification,MyCobot280RDKX5Socket/pause,MyCobot280RDKX5Socket/power_off,MyCobot280RDKX5Socket/power_on,MyCobot280RDKX5Socket/read_next_error,MyCobot280RDKX5Socket/release_all_servos,MyCobot280RDKX5Socket/release_servo,MyCobot280RDKX5Socket/resume,MyCobot280RDKX5Socket/send_angle,MyCobot280RDKX5Socket/send_angles,MyCobot280RDKX5Socket/send_coord,MyCobot280RDKX5Socket/send_coords,MyCobot280RDKX5Socket/set_HTS_gripper_torque,MyCobot280RDKX5Socket/set_digital_output,MyCobot280RDKX5Socket/set_encoder,MyCobot280RDKX5Socket/set_encoders,MyCobot280RDKX5Socket/set_encoders_drag,MyCobot280RDKX5Socket/set_end_type,MyCobot280RDKX5Socket/set_four_pieces_zero,MyCobot280RDKX5Socket/set_fresh_mode,MyCobot280RDKX5Socket/set_gpio_mode,MyCobot280RDKX5Socket/set_gpio_output,MyCobot280RDKX5Socket/set_gripper_calibration,MyCobot280RDKX5Socket/set_gripper_protect_current,MyCobot280RDKX5Socket/set_gripper_state,MyCobot280RDKX5Socket/set_gripper_value,MyCobot280RDKX5Socket/set_joint_max,MyCobot280RDKX5Socket/set_joint_min,MyCobot280RDKX5Socket/set_monitor_state,MyCobot280RDKX5Socket/set_movement_type,MyCobot280RDKX5Socket/set_reference_frame,MyCobot280RDKX5Socket/set_servo_calibration,MyCobot280RDKX5Socket/set_servo_data,MyCobot280RDKX5Socket/set_tool_color,MyCobot280RDKX5Socket/set_tool_reference,MyCobot280RDKX5Socket/set_vision_mode,MyCobot280RDKX5Socket/set_world_reference,MyCobot280RDKX5Socket/setup_gpio_state,MyCobot280RDKX5Socket/solve_inv_kinematics,MyCobot280RDKX5Socket/start_drag_record,MyCobot280RDKX5Socket/stop,MyCobot280RDKX5Socket/sync_send_angles,MyCobot280RDKX5Socket/sync_send_coords,MyCobot280RDKX5Socket/wait,MyCobot280Socket/angles_to_coords,MyCobot280Socket/backup_servo_params,";
            case 48: return ",MyCobot280Socket/check_async_or_sync,MyCobot280Socket/check_python_version,MyCobot280Socket/clear_error_information,MyCobot280Socket/clear_queue,MyCobot280Socket/close,MyCobot280Socket/connect_socket,MyCobot280Socket/crc_check,MyCobot280Socket/drag_clear_record_data,MyCobot280Socket/drag_end_record,MyCobot280Socket/drag_get_record_data,MyCobot280Socket/drag_get_record_len,MyCobot280Socket/drag_start_record,MyCobot280Socket/focus_all_servos,MyCobot280Socket/focus_servo,MyCobot280Socket/get_HTS_gripper_torque,MyCobot280Socket/get_angles,MyCobot280Socket/get_angles_coords,MyCobot280Socket/get_angles_plan,MyCobot280Socket/get_basic_input,MyCobot280Socket/get_basic_version,MyCobot280Socket/get_coords,MyCobot280Socket/get_coords_plan,MyCobot280Socket/get_digital_input,MyCobot280Socket/get_encoder,MyCobot280Socket/get_encoders,MyCobot280Socket/get_end_type,MyCobot280Socket/get_error_information,MyCobot280Socket/get_fresh_mode,MyCobot280Socket/get_gpio_in,MyCobot280Socket/get_gripper_protect_current,MyCobot280Socket/get_gripper_value,MyCobot280Socket/get_joint_max_angle,MyCobot280Socket/get_joint_min_angle,MyCobot280Socket/get_modify_version,MyCobot280Socket/get_movement_type,MyCobot280Socket/get_radians,MyCobot280Socket/get_reboot_count,MyCobot280Socket/get_reference_frame,MyCobot280Socket/get_servo_data,MyCobot280Socket/get_servo_speeds,MyCobot280Socket/get_servo_status,MyCobot280Socket/get_servo_temps,MyCobot280Socket/get_servo_voltages,MyCobot280Socket/get_ssid_pwd,MyCobot280Socket/get_system_version,MyCobot280Socket/get_tof_distance,MyCobot280Socket/get_tool_reference,MyCobot280Socket/get_transponder_mode,MyCobot280Socket/get_world_reference,MyCobot280Socket/go_home,MyCobot280Socket/gpio_init,MyCobot280Socket/gpio_output,MyCobot280Socket/gripper_stop,";
            case 49: return ",MyCobot280Socket/init_gripper,MyCobot280Socket/is_all_servo_enable,MyCobot280Socket/is_free_mode,MyCobot280Socket/is_gripper_moving,MyCobot280Socket/is_in_position,MyCobot280Socket/is_moving,MyCobot280Socket/is_paused,MyCobot280Socket/is_power_on,MyCobot280Socket/is_servo_enable,MyCobot280Socket/is_torque_gripper,MyCobot280Socket/jog_angle,MyCobot280Socket/jog_coord,MyCobot280Socket/jog_increment,MyCobot280Socket/jog_increment_angle,MyCobot280Socket/jog_increment_coord,MyCobot280Socket/jog_rpy,MyCobot280Socket/joint_brake,MyCobot280Socket/move_round,MyCobot280Socket/pause,MyCobot280Socket/power_off,MyCobot280Socket/power_on,MyCobot280Socket/read_next_error,MyCobot280Socket/release_all_servos,MyCobot280Socket/release_servo,MyCobot280Socket/restore_servo_params,MyCobot280Socket/resume,MyCobot280Socket/send_angle,MyCobot280Socket/send_angles,MyCobot280Socket/send_coord,MyCobot280Socket/send_coords,MyCobot280Socket/send_radians,MyCobot280Socket/set_HTS_gripper_torque,MyCobot280Socket/set_basic_output,MyCobot280Socket/set_color,MyCobot280Socket/set_digital_output,MyCobot280Socket/set_encoder,MyCobot280Socket/set_encoders,MyCobot280Socket/set_encoders_drag,MyCobot280Socket/set_end_type,MyCobot280Socket/set_four_pieces_zero,MyCobot280Socket/set_free_mode,MyCobot280Socket/set_fresh_mode,MyCobot280Socket/set_gpio_mode,MyCobot280Socket/set_gpio_out,MyCobot280Socket/set_gpio_output,MyCobot280Socket/set_gripper_calibration,MyCobot280Socket/set_gripper_protect_current,MyCobot280Socket/set_gripper_state,MyCobot280Socket/set_gripper_value,MyCobot280Socket/set_joint_max,MyCobot280Socket/set_joint_min,MyCobot280Socket/set_movement_type,MyCobot280Socket/set_pin_mode,MyCobot280Socket/set_pwm_output,MyCobot280Socket/set_reference_frame,MyCobot280Socket/set_server_port,";
            case 50: return ",MyCobot280Socket/set_servo_calibration,MyCobot280Socket/set_servo_data,MyCobot280Socket/set_ssid_pwd,MyCobot280Socket/set_tool_reference,MyCobot280Socket/set_transponder_mode,MyCobot280Socket/set_vision_mode,MyCobot280Socket/set_world_reference,MyCobot280Socket/solve_inv_kinematics,MyCobot280Socket/stop,MyCobot280Socket/sync_send_angles,MyCobot280Socket/sync_send_coords,MyCobot280Socket/wait,MyCobot320/angles_to_coords,MyCobot320/check_python_version,MyCobot320/clear_error_information,MyCobot320/close,MyCobot320/crc_check,MyCobot320/focus_all_servos,MyCobot320/focus_servo,MyCobot320/get_angles,MyCobot320/get_angles_coords,MyCobot320/get_angles_plan,MyCobot320/get_atom_version,MyCobot320/get_basic_input,MyCobot320/get_basic_version,MyCobot320/get_coords,MyCobot320/get_coords_plan,MyCobot320/get_digital_input,MyCobot320/get_encoder,MyCobot320/get_encoders,MyCobot320/get_end_type,MyCobot320/get_error_information,MyCobot320/get_fresh_mode,MyCobot320/get_gripper_mode,MyCobot320/get_hand_firmware_major_version,MyCobot320/get_hand_firmware_minor_version,MyCobot320/get_hand_gripper_angle,MyCobot320/get_hand_gripper_angles,MyCobot320/get_hand_gripper_clockwise,MyCobot320/get_hand_gripper_counterclockwise,MyCobot320/get_hand_gripper_d,MyCobot320/get_hand_gripper_default_speed,MyCobot320/get_hand_gripper_i,MyCobot320/get_hand_gripper_id,MyCobot320/get_hand_gripper_min_pressure,MyCobot320/get_hand_gripper_p,MyCobot320/get_hand_gripper_status,MyCobot320/get_hand_gripper_torque,MyCobot320/get_hand_gripper_type,MyCobot320/get_joint_max_angle,MyCobot320/get_joint_min_angle,MyCobot320/get_movement_type,MyCobot320/get_pro_gripper,MyCobot320/get_pro_gripper_angle,MyCobot320/get_pro_gripper_speed,MyCobot320/get_pro_gripper_status,MyCobot320/get_pro_gripper_torque,MyCobot320/get_radians,";
            case 51: return ",MyCobot320/get_reboot_count,MyCobot320/get_reference_frame,MyCobot320/get_robot_status,MyCobot320/get_servo_currents,MyCobot320/get_servo_data,MyCobot320/get_servo_speeds,MyCobot320/get_servo_status,MyCobot320/get_servo_temps,MyCobot320/get_servo_voltages,MyCobot320/get_ssid_pwd,MyCobot320/get_system_version,MyCobot320/get_tof_distance,MyCobot320/get_tool_reference,MyCobot320/get_world_reference,MyCobot320/go_home,MyCobot320/gpio_init,MyCobot320/gpio_output,MyCobot320/init_electric_gripper,MyCobot320/is_all_servo_enable,MyCobot320/is_controller_connected,MyCobot320/is_in_position,MyCobot320/is_moving,MyCobot320/is_paused,MyCobot320/is_power_on,MyCobot320/is_servo_enable,MyCobot320/jog_angle,MyCobot320/jog_coord,MyCobot320/jog_increment,MyCobot320/jog_increment_angle,MyCobot320/jog_increment_coord,MyCobot320/jog_rpy,MyCobot320/joint_brake,MyCobot320/open,MyCobot320/pause,MyCobot320/power_off,MyCobot320/power_on,MyCobot320/read_next_error,MyCobot320/release_all_servos,MyCobot320/release_servo,MyCobot320/resume,MyCobot320/send_angle,MyCobot320/send_angles,MyCobot320/send_coord,MyCobot320/send_coords,MyCobot320/send_radians,MyCobot320/set_basic_output,MyCobot320/set_color,MyCobot320/set_digital_output,MyCobot320/set_electric_gripper,MyCobot320/set_encoder,MyCobot320/set_encoders,MyCobot320/set_encoders_drag,MyCobot320/set_end_type,MyCobot320/set_fresh_mode,MyCobot320/set_gripper_calibration,MyCobot320/set_gripper_mode,MyCobot320/set_gripper_state,MyCobot320/set_gripper_value,MyCobot320/set_hand_gripper_angle,MyCobot320/set_hand_gripper_angles,MyCobot320/set_hand_gripper_calibrate,MyCobot320/set_hand_gripper_clockwise,MyCobot320/set_hand_gripper_counterclockwise,MyCobot320/set_hand_gripper_d,MyCobot320/set_hand_gripper_enabled,MyCobot320/set_hand_gripper_i,";
            case 52: return ",MyCobot320/set_hand_gripper_id,MyCobot320/set_hand_gripper_min_pressure,MyCobot320/set_hand_gripper_p,MyCobot320/set_hand_gripper_pinch_action,MyCobot320/set_hand_gripper_speed,MyCobot320/set_hand_gripper_torque,MyCobot320/set_joint_max,MyCobot320/set_joint_min,MyCobot320/set_movement_type,MyCobot320/set_pro_gripper,MyCobot320/set_pro_gripper_abs_angle,MyCobot320/set_pro_gripper_angle,MyCobot320/set_pro_gripper_calibration,MyCobot320/set_pro_gripper_close,MyCobot320/set_pro_gripper_open,MyCobot320/set_pro_gripper_pause,MyCobot320/set_pro_gripper_resume,MyCobot320/set_pro_gripper_speed,MyCobot320/set_pro_gripper_stop,MyCobot320/set_pro_gripper_torque,MyCobot320/set_reference_frame,MyCobot320/set_server_port,MyCobot320/set_servo_calibration,MyCobot320/set_servo_data,MyCobot320/set_ssid_pwd,MyCobot320/set_tool_reference,MyCobot320/set_vision_mode,MyCobot320/set_void_compensate,MyCobot320/set_world_reference,MyCobot320/solve_inv_kinematics,MyCobot320/stop,MyCobot320/sync_send_angles,MyCobot320/sync_send_coords,MyCobot320/wait,MyCobot320Socket/angles_to_coords,MyCobot320Socket/check_python_version,MyCobot320Socket/clear_error_information,MyCobot320Socket/close,MyCobot320Socket/connect_socket,MyCobot320Socket/crc_check,MyCobot320Socket/focus_all_servos,MyCobot320Socket/focus_servo,MyCobot320Socket/get_angles,MyCobot320Socket/get_angles_coords,MyCobot320Socket/get_angles_plan,MyCobot320Socket/get_atom_version,MyCobot320Socket/get_basic_input,MyCobot320Socket/get_basic_version,MyCobot320Socket/get_coords,MyCobot320Socket/get_coords_plan,MyCobot320Socket/get_digital_input,MyCobot320Socket/get_encoder,MyCobot320Socket/get_encoders,MyCobot320Socket/get_end_type,MyCobot320Socket/get_error_information,MyCobot320Socket/get_fresh_mode,MyCobot320Socket/get_gpio_in,";
            case 53: return ",MyCobot320Socket/get_gripper_mode,MyCobot320Socket/get_hand_firmware_major_version,MyCobot320Socket/get_hand_firmware_minor_version,MyCobot320Socket/get_hand_gripper_angle,MyCobot320Socket/get_hand_gripper_angles,MyCobot320Socket/get_hand_gripper_clockwise,MyCobot320Socket/get_hand_gripper_counterclockwise,MyCobot320Socket/get_hand_gripper_d,MyCobot320Socket/get_hand_gripper_default_speed,MyCobot320Socket/get_hand_gripper_i,MyCobot320Socket/get_hand_gripper_id,MyCobot320Socket/get_hand_gripper_min_pressure,MyCobot320Socket/get_hand_gripper_p,MyCobot320Socket/get_hand_gripper_status,MyCobot320Socket/get_hand_gripper_torque,MyCobot320Socket/get_hand_gripper_type,MyCobot320Socket/get_joint_max_angle,MyCobot320Socket/get_joint_min_angle,MyCobot320Socket/get_movement_type,MyCobot320Socket/get_pro_gripper,MyCobot320Socket/get_pro_gripper_angle,MyCobot320Socket/get_pro_gripper_speed,MyCobot320Socket/get_pro_gripper_status,MyCobot320Socket/get_pro_gripper_torque,MyCobot320Socket/get_radians,MyCobot320Socket/get_reboot_count,MyCobot320Socket/get_reference_frame,MyCobot320Socket/get_robot_status,MyCobot320Socket/get_servo_currents,MyCobot320Socket/get_servo_data,MyCobot320Socket/get_servo_speeds,MyCobot320Socket/get_servo_status,MyCobot320Socket/get_servo_temps,MyCobot320Socket/get_servo_voltages,MyCobot320Socket/get_ssid_pwd,MyCobot320Socket/get_system_version,MyCobot320Socket/get_tof_distance,MyCobot320Socket/get_tool_reference,MyCobot320Socket/get_world_reference,MyCobot320Socket/go_home,MyCobot320Socket/gpio_init,MyCobot320Socket/gpio_output,MyCobot320Socket/init_electric_gripper,MyCobot320Socket/is_all_servo_enable,MyCobot320Socket/is_controller_connected,MyCobot320Socket/is_in_position,MyCobot320Socket/is_moving,MyCobot320Socket/is_paused,MyCobot320Socket/is_power_on,";
            case 54: return ",MyCobot320Socket/is_servo_enable,MyCobot320Socket/jog_angle,MyCobot320Socket/jog_coord,MyCobot320Socket/jog_increment,MyCobot320Socket/jog_increment_angle,MyCobot320Socket/jog_increment_coord,MyCobot320Socket/jog_rpy,MyCobot320Socket/joint_brake,MyCobot320Socket/pause,MyCobot320Socket/power_off,MyCobot320Socket/power_on,MyCobot320Socket/read_next_error,MyCobot320Socket/release_all_servos,MyCobot320Socket/release_servo,MyCobot320Socket/resume,MyCobot320Socket/send_angle,MyCobot320Socket/send_angles,MyCobot320Socket/send_coord,MyCobot320Socket/send_coords,MyCobot320Socket/send_radians,MyCobot320Socket/set_basic_output,MyCobot320Socket/set_color,MyCobot320Socket/set_digital_output,MyCobot320Socket/set_electric_gripper,MyCobot320Socket/set_encoder,MyCobot320Socket/set_encoders,MyCobot320Socket/set_encoders_drag,MyCobot320Socket/set_end_type,MyCobot320Socket/set_fresh_mode,MyCobot320Socket/set_gpio_mode,MyCobot320Socket/set_gpio_out,MyCobot320Socket/set_gpio_output,MyCobot320Socket/set_gripper_calibration,MyCobot320Socket/set_gripper_mode,MyCobot320Socket/set_gripper_state,MyCobot320Socket/set_gripper_value,MyCobot320Socket/set_hand_gripper_angle,MyCobot320Socket/set_hand_gripper_angles,MyCobot320Socket/set_hand_gripper_calibrate,MyCobot320Socket/set_hand_gripper_clockwise,MyCobot320Socket/set_hand_gripper_counterclockwise,MyCobot320Socket/set_hand_gripper_d,MyCobot320Socket/set_hand_gripper_enabled,MyCobot320Socket/set_hand_gripper_i,MyCobot320Socket/set_hand_gripper_id,MyCobot320Socket/set_hand_gripper_min_pressure,MyCobot320Socket/set_hand_gripper_p,MyCobot320Socket/set_hand_gripper_pinch_action,MyCobot320Socket/set_hand_gripper_speed,MyCobot320Socket/set_hand_gripper_torque,MyCobot320Socket/set_joint_max,MyCobot320Socket/set_joint_min,MyCobot320Socket/set_movement_type,";
            case 55: return ",MyCobot320Socket/set_pro_gripper,MyCobot320Socket/set_pro_gripper_abs_angle,MyCobot320Socket/set_pro_gripper_angle,MyCobot320Socket/set_pro_gripper_calibration,MyCobot320Socket/set_pro_gripper_close,MyCobot320Socket/set_pro_gripper_open,MyCobot320Socket/set_pro_gripper_pause,MyCobot320Socket/set_pro_gripper_resume,MyCobot320Socket/set_pro_gripper_speed,MyCobot320Socket/set_pro_gripper_stop,MyCobot320Socket/set_pro_gripper_torque,MyCobot320Socket/set_reference_frame,MyCobot320Socket/set_server_port,MyCobot320Socket/set_servo_calibration,MyCobot320Socket/set_servo_data,MyCobot320Socket/set_ssid_pwd,MyCobot320Socket/set_tool_reference,MyCobot320Socket/set_vision_mode,MyCobot320Socket/set_void_compensate,MyCobot320Socket/set_world_reference,MyCobot320Socket/solve_inv_kinematics,MyCobot320Socket/stop,MyCobot320Socket/sync_send_angles,MyCobot320Socket/sync_send_coords,MyCobot320Socket/wait,MyCobotSocket/check_python_version,MyCobotSocket/close,MyCobotSocket/connect_socket,MyCobotSocket/crc_check,MyCobotSocket/focus_all_servos,MyCobotSocket/focus_servo,MyCobotSocket/get_angles,MyCobotSocket/get_basic_input,MyCobotSocket/get_basic_version,MyCobotSocket/get_coords,MyCobotSocket/get_digital_input,MyCobotSocket/get_encoder,MyCobotSocket/get_encoders,MyCobotSocket/get_error_information,MyCobotSocket/get_gpio_in,MyCobotSocket/get_joint_max_angle,MyCobotSocket/get_joint_min_angle,MyCobotSocket/get_radians,MyCobotSocket/get_servo_data,MyCobotSocket/get_ssid_pwd,MyCobotSocket/get_system_version,MyCobotSocket/get_tof_distance,MyCobotSocket/go_home,MyCobotSocket/is_all_servo_enable,MyCobotSocket/is_in_position,MyCobotSocket/is_moving,MyCobotSocket/is_paused,MyCobotSocket/is_power_on,MyCobotSocket/is_servo_enable,MyCobotSocket/jog_angle,MyCobotSocket/jog_coord,";
            case 56: return ",MyCobotSocket/jog_increment,MyCobotSocket/joint_brake,MyCobotSocket/open,MyCobotSocket/pause,MyCobotSocket/power_off,MyCobotSocket/power_on,MyCobotSocket/release_all_servos,MyCobotSocket/release_servo,MyCobotSocket/resume,MyCobotSocket/send_angle,MyCobotSocket/send_angles,MyCobotSocket/send_coord,MyCobotSocket/send_coords,MyCobotSocket/send_radians,MyCobotSocket/set_basic_output,MyCobotSocket/set_color,MyCobotSocket/set_digital_output,MyCobotSocket/set_encoder,MyCobotSocket/set_encoders,MyCobotSocket/set_encoders_drag,MyCobotSocket/set_gpio_mode,MyCobotSocket/set_gpio_out,MyCobotSocket/set_gpio_output,MyCobotSocket/set_gripper_calibration,MyCobotSocket/set_gripper_state,MyCobotSocket/set_gripper_value,MyCobotSocket/set_server_port,MyCobotSocket/set_servo_calibration,MyCobotSocket/set_servo_data,MyCobotSocket/set_ssid_pwd,MyCobotSocket/stop,MyCobotSocket/sync_send_angles,MyCobotSocket/sync_send_coords,MyCobotSocket/wait,MyPalletizer/check_python_version,MyPalletizer/close,MyPalletizer/crc_check,MyPalletizer/focus_all_servos,MyPalletizer/focus_servo,MyPalletizer/get_accie_data,MyPalletizer/get_angles,MyPalletizer/get_basic_input,MyPalletizer/get_basic_version,MyPalletizer/get_coords,MyPalletizer/get_digital_input,MyPalletizer/get_encoder,MyPalletizer/get_encoders,MyPalletizer/get_error_information,MyPalletizer/get_joint_max_angle,MyPalletizer/get_joint_min_angle,MyPalletizer/get_radians,MyPalletizer/get_servo_baud,MyPalletizer/get_servo_clockwise,MyPalletizer/get_servo_counter_clockwise,MyPalletizer/get_servo_d_time,MyPalletizer/get_servo_data,MyPalletizer/get_servo_error,MyPalletizer/get_servo_firmware_version,MyPalletizer/get_servo_max_temperature,MyPalletizer/get_servo_max_voltage,MyPalletizer/get_servo_min_start,MyPalletizer/get_servo_phase,";
            case 57: return ",MyPalletizer/get_servo_pid,MyPalletizer/get_servo_response_speed,MyPalletizer/get_ssid_pwd,MyPalletizer/get_system_version,MyPalletizer/get_tof_distance,MyPalletizer/gpio_init,MyPalletizer/gpio_output,MyPalletizer/is_all_servo_enable,MyPalletizer/is_in_position,MyPalletizer/is_moving,MyPalletizer/is_paused,MyPalletizer/is_power_on,MyPalletizer/is_servo_enable,MyPalletizer/jog_angle,MyPalletizer/jog_coord,MyPalletizer/jog_increment,MyPalletizer/joint_brake,MyPalletizer/open,MyPalletizer/pause,MyPalletizer/ping,MyPalletizer/power_off,MyPalletizer/power_on,MyPalletizer/read1ByteTxRx,MyPalletizer/read2ByteTxRx,MyPalletizer/readTxRx,MyPalletizer/release_all_servos,MyPalletizer/release_servo,MyPalletizer/resume,MyPalletizer/rxPacket,MyPalletizer/save_command,MyPalletizer/scs_hibyte,MyPalletizer/scs_lobyte,MyPalletizer/scs_makeword,MyPalletizer/scs_tohost,MyPalletizer/search_servo,MyPalletizer/send_angle,MyPalletizer/send_angles,MyPalletizer/send_coord,MyPalletizer/send_coords,MyPalletizer/send_radians,MyPalletizer/set_basic_output,MyPalletizer/set_color,MyPalletizer/set_digital_output,MyPalletizer/set_encoder,MyPalletizer/set_encoders,MyPalletizer/set_encoders_drag,MyPalletizer/set_gripper_calibration,MyPalletizer/set_gripper_state,MyPalletizer/set_gripper_value,MyPalletizer/set_server_port,MyPalletizer/set_servo_baud,MyPalletizer/set_servo_calibration,MyPalletizer/set_servo_clockwise,MyPalletizer/set_servo_counter_clockwise,MyPalletizer/set_servo_d_time,MyPalletizer/set_servo_data,MyPalletizer/set_servo_max_temperature,MyPalletizer/set_servo_max_voltage,MyPalletizer/set_servo_min_start,MyPalletizer/set_servo_phase,MyPalletizer/set_servo_pid,MyPalletizer/set_servo_response_speed,MyPalletizer/set_ssid_pwd,MyPalletizer/stop,MyPalletizer/sync_send_angles,";
            case 58: return ",MyPalletizer/sync_send_coords,MyPalletizer/txPacket,MyPalletizer/txRxPacket,MyPalletizer/wait,MyPalletizer/write1ByteTxRx,MyPalletizer/write2ByteTxRx,MyPalletizer/writeTxRx,MyPalletizer260/check_python_version,MyPalletizer260/close,MyPalletizer260/crc_check,MyPalletizer260/focus_all_servos,MyPalletizer260/focus_servo,MyPalletizer260/get_acceleration,MyPalletizer260/get_angles,MyPalletizer260/get_basic_input,MyPalletizer260/get_basic_version,MyPalletizer260/get_coords,MyPalletizer260/get_digital_input,MyPalletizer260/get_encoder,MyPalletizer260/get_encoders,MyPalletizer260/get_error_information,MyPalletizer260/get_feed_override,MyPalletizer260/get_gripper_value,MyPalletizer260/get_joint_max_angle,MyPalletizer260/get_joint_min_angle,MyPalletizer260/get_radians,MyPalletizer260/get_servo_data,MyPalletizer260/get_speed,MyPalletizer260/get_ssid_pwd,MyPalletizer260/get_system_version,MyPalletizer260/get_tof_distance,MyPalletizer260/go_home,MyPalletizer260/gpio_init,MyPalletizer260/gpio_output,MyPalletizer260/is_all_servo_enable,MyPalletizer260/is_free_mode,MyPalletizer260/is_gripper_moving,MyPalletizer260/is_in_position,MyPalletizer260/is_moving,MyPalletizer260/is_paused,MyPalletizer260/is_power_on,MyPalletizer260/is_servo_enable,MyPalletizer260/jog_absolute,MyPalletizer260/jog_angle,MyPalletizer260/jog_coord,MyPalletizer260/jog_increment,MyPalletizer260/jog_stop,MyPalletizer260/joint_brake,MyPalletizer260/open,MyPalletizer260/pause,MyPalletizer260/power_off,MyPalletizer260/power_on,MyPalletizer260/release_all_servos,MyPalletizer260/release_servo,MyPalletizer260/resume,MyPalletizer260/send_angle,MyPalletizer260/send_angles,MyPalletizer260/send_coord,MyPalletizer260/send_coords,MyPalletizer260/send_radians,MyPalletizer260/set_acceleration,MyPalletizer260/set_basic_output,";
            case 59: return ",MyPalletizer260/set_color,MyPalletizer260/set_digital_output,MyPalletizer260/set_encoder,MyPalletizer260/set_encoders,MyPalletizer260/set_encoders_drag,MyPalletizer260/set_free_mode,MyPalletizer260/set_gripper_calibration,MyPalletizer260/set_gripper_state,MyPalletizer260/set_gripper_value,MyPalletizer260/set_joint_max,MyPalletizer260/set_joint_min,MyPalletizer260/set_pin_mode,MyPalletizer260/set_server_port,MyPalletizer260/set_servo_calibration,MyPalletizer260/set_servo_data,MyPalletizer260/set_speed,MyPalletizer260/set_ssid_pwd,MyPalletizer260/stop,MyPalletizer260/sync_send_angles,MyPalletizer260/sync_send_coords,MyPalletizer260/wait,MyPalletizerSocket/check_python_version,MyPalletizerSocket/close,MyPalletizerSocket/connect_socket,MyPalletizerSocket/crc_check,MyPalletizerSocket/focus_all_servos,MyPalletizerSocket/focus_servo,MyPalletizerSocket/get_acceleration,MyPalletizerSocket/get_angles,MyPalletizerSocket/get_basic_input,MyPalletizerSocket/get_basic_version,MyPalletizerSocket/get_coords,MyPalletizerSocket/get_digital_input,MyPalletizerSocket/get_encoder,MyPalletizerSocket/get_encoders,MyPalletizerSocket/get_error_information,MyPalletizerSocket/get_feed_override,MyPalletizerSocket/get_gripper_value,MyPalletizerSocket/get_joint_max_angle,MyPalletizerSocket/get_joint_min_angle,MyPalletizerSocket/get_radians,MyPalletizerSocket/get_servo_baud,MyPalletizerSocket/get_servo_clockwise,MyPalletizerSocket/get_servo_counter_clockwise,MyPalletizerSocket/get_servo_d_time,MyPalletizerSocket/get_servo_data,MyPalletizerSocket/get_servo_error,MyPalletizerSocket/get_servo_firmware_version,MyPalletizerSocket/get_servo_max_temperature,MyPalletizerSocket/get_servo_max_voltage,MyPalletizerSocket/get_servo_min_start,MyPalletizerSocket/get_servo_phase,MyPalletizerSocket/get_servo_pid,";
            case 60: return ",MyPalletizerSocket/get_servo_response_speed,MyPalletizerSocket/get_speed,MyPalletizerSocket/get_ssid_pwd,MyPalletizerSocket/get_system_version,MyPalletizerSocket/get_tof_distance,MyPalletizerSocket/go_home,MyPalletizerSocket/gpio_init,MyPalletizerSocket/gpio_output,MyPalletizerSocket/is_all_servo_enable,MyPalletizerSocket/is_free_mode,MyPalletizerSocket/is_gripper_moving,MyPalletizerSocket/is_in_position,MyPalletizerSocket/is_moving,MyPalletizerSocket/is_paused,MyPalletizerSocket/is_power_on,MyPalletizerSocket/is_servo_enable,MyPalletizerSocket/jog_absolute,MyPalletizerSocket/jog_angle,MyPalletizerSocket/jog_coord,MyPalletizerSocket/jog_increment,MyPalletizerSocket/jog_stop,MyPalletizerSocket/joint_brake,MyPalletizerSocket/pause,MyPalletizerSocket/ping,MyPalletizerSocket/power_off,MyPalletizerSocket/power_on,MyPalletizerSocket/read1ByteTxRx,MyPalletizerSocket/read2ByteTxRx,MyPalletizerSocket/readTxRx,MyPalletizerSocket/release_all_servos,MyPalletizerSocket/release_servo,MyPalletizerSocket/resume,MyPalletizerSocket/rxPacket,MyPalletizerSocket/save_command,MyPalletizerSocket/scs_hibyte,MyPalletizerSocket/scs_lobyte,MyPalletizerSocket/scs_makeword,MyPalletizerSocket/scs_tohost,MyPalletizerSocket/search_servo,MyPalletizerSocket/send_angle,MyPalletizerSocket/send_angles,MyPalletizerSocket/send_coord,MyPalletizerSocket/send_coords,MyPalletizerSocket/send_radians,MyPalletizerSocket/set_acceleration,MyPalletizerSocket/set_basic_output,MyPalletizerSocket/set_color,MyPalletizerSocket/set_digital_output,MyPalletizerSocket/set_encoder,MyPalletizerSocket/set_encoders,MyPalletizerSocket/set_encoders_drag,MyPalletizerSocket/set_free_mode,MyPalletizerSocket/set_gripper_calibration,MyPalletizerSocket/set_gripper_state,MyPalletizerSocket/set_gripper_value,";
            case 61: return ",MyPalletizerSocket/set_joint_max,MyPalletizerSocket/set_joint_min,MyPalletizerSocket/set_pin_mode,MyPalletizerSocket/set_server_port,MyPalletizerSocket/set_servo_baud,MyPalletizerSocket/set_servo_calibration,MyPalletizerSocket/set_servo_clockwise,MyPalletizerSocket/set_servo_counter_clockwise,MyPalletizerSocket/set_servo_d_time,MyPalletizerSocket/set_servo_data,MyPalletizerSocket/set_servo_max_temperature,MyPalletizerSocket/set_servo_max_voltage,MyPalletizerSocket/set_servo_min_start,MyPalletizerSocket/set_servo_phase,MyPalletizerSocket/set_servo_pid,MyPalletizerSocket/set_servo_response_speed,MyPalletizerSocket/set_speed,MyPalletizerSocket/set_ssid_pwd,MyPalletizerSocket/stop,MyPalletizerSocket/sync_send_angles,MyPalletizerSocket/sync_send_coords,MyPalletizerSocket/txPacket,MyPalletizerSocket/txRxPacket,MyPalletizerSocket/wait,MyPalletizerSocket/write1ByteTxRx,MyPalletizerSocket/write2ByteTxRx,MyPalletizerSocket/writeTxRx,Phoenix/angles_equal,Phoenix/angles_to_gcode,Phoenix/check_running,Phoenix/clear_all_errors,Phoenix/coords_equal,Phoenix/coords_to_gcode,Phoenix/detect_robot,Phoenix/enable_manual_brake_control,Phoenix/float_equal,Phoenix/get_acceleration,Phoenix/get_analog_in,Phoenix/get_analog_out,Phoenix/get_angle,Phoenix/get_angles,Phoenix/get_axis_limits,Phoenix/get_axis_speed,Phoenix/get_cmd_joint,Phoenix/get_cmd_pos,Phoenix/get_coord,Phoenix/get_coords,Phoenix/get_current_command,Phoenix/get_current_gcodes,Phoenix/get_current_line,Phoenix/get_current_speed,Phoenix/get_default_acceleration,Phoenix/get_default_speed,Phoenix/get_digital_in,Phoenix/get_digital_out,Phoenix/get_elerob_status,Phoenix/get_error,Phoenix/get_feedrate,Phoenix/get_joint_communication,Phoenix/get_joint_current,Phoenix/get_joint_error_mask,Phoenix/get_joint_max_pos_limit,";
            case 62: return ",Phoenix/get_joint_min_pos_limit,Phoenix/get_joint_state,Phoenix/get_joint_temperature,Phoenix/get_max_acceleration,Phoenix/get_max_speed,Phoenix/get_motion_enabled,Phoenix/get_motion_line,Phoenix/get_payload,Phoenix/get_power_limit,Phoenix/get_read_line,Phoenix/get_robot_power,Phoenix/get_robot_status,Phoenix/get_robot_temperature,Phoenix/get_stopping_distance,Phoenix/get_stopping_time,Phoenix/get_task_mode,Phoenix/get_tool_force,Phoenix/get_tool_speed,Phoenix/is_all_homed,Phoenix/is_all_servos_enabled,Phoenix/is_hardware_free_move,Phoenix/is_in_commanded_position,Phoenix/is_in_position,Phoenix/is_manual_ok,Phoenix/is_mdi_mode,Phoenix/is_power_on,Phoenix/is_program_paused,Phoenix/is_program_run_finished,Phoenix/is_program_running,Phoenix/is_servo_enabled,Phoenix/is_software_free_move,Phoenix/is_task_idle,Phoenix/jog_absolute_angle,Phoenix/jog_absolute_coord,Phoenix/jog_angle,Phoenix/jog_coord,Phoenix/jog_increment_angle,Phoenix/jog_increment_coord,Phoenix/jog_stop,Phoenix/jog_stop_all,Phoenix/optional_stop_resume,Phoenix/program_execution_status,Phoenix/program_open,Phoenix/program_pause,Phoenix/program_resume,Phoenix/program_run,Phoenix/recover_robot,Phoenix/release_joint_brake,Phoenix/run_gcode,Phoenix/run_gcode_wait,Phoenix/send_home,Phoenix/set_acceleration,Phoenix/set_analog_out,Phoenix/set_angle,Phoenix/set_angles,Phoenix/set_axis_torque_limit,Phoenix/set_coord,Phoenix/set_coords,Phoenix/set_digital_out,Phoenix/set_feedrate,Phoenix/set_free_move_mode,Phoenix/set_jog_mode,Phoenix/set_joint_max_pos_limit,Phoenix/set_joint_min_pos_limit,Phoenix/set_joint_torque_limit,Phoenix/set_max_speed,Phoenix/set_mdi_mode,Phoenix/set_mode,Phoenix/set_motion_flexible,Phoenix/set_payload,Phoenix/set_power_limit,Phoenix/set_state,Phoenix/set_stopping_distance,";
            case 63: return ",Phoenix/set_stopping_time,Phoenix/set_task_mode,Phoenix/set_teleop,Phoenix/set_tool_force,Phoenix/set_tool_speed,Phoenix/shutdown_robot,Phoenix/start_power_on_only,Phoenix/start_robot,Phoenix/state_check,Phoenix/task_stop,Phoenix/task_stop_async,Phoenix/tool_get_digital_in,Phoenix/tool_get_firmware_version,Phoenix/tool_get_value,Phoenix/tool_gripper_pro_close,Phoenix/tool_gripper_pro_get_angle,Phoenix/tool_gripper_pro_get_torque,Phoenix/tool_gripper_pro_open,Phoenix/tool_gripper_pro_set_angle,Phoenix/tool_gripper_pro_set_torque,Phoenix/tool_hand_close,Phoenix/tool_hand_open,Phoenix/tool_hand_set_angles,Phoenix/tool_is_btn_clicked,Phoenix/tool_serial_available,Phoenix/tool_serial_flush,Phoenix/tool_serial_is_ready,Phoenix/tool_serial_peek,Phoenix/tool_serial_read_data,Phoenix/tool_serial_restore,Phoenix/tool_serial_set_baudrate,Phoenix/tool_serial_set_timeout,Phoenix/tool_serial_write_data,Phoenix/tool_set_digital_out,Phoenix/tool_set_gripper_calibrate,Phoenix/tool_set_gripper_electric_close,Phoenix/tool_set_gripper_electric_init,Phoenix/tool_set_gripper_electric_open,Phoenix/tool_set_gripper_enabled,Phoenix/tool_set_gripper_mode,Phoenix/tool_set_gripper_state,Phoenix/tool_set_gripper_value,Phoenix/tool_set_led_color,Phoenix/tool_set_value,Phoenix/update,Pro320Modbus/clear_error_information,Pro320Modbus/crc16,Pro320Modbus/focus_all_servos,Pro320Modbus/focus_servo,Pro320Modbus/get_angles,Pro320Modbus/get_basic_input,Pro320Modbus/get_coords,Pro320Modbus/get_digital_input,Pro320Modbus/get_error_information,Pro320Modbus/get_fresh_mode,Pro320Modbus/get_robot_status,Pro320Modbus/get_servos_current,Pro320Modbus/get_servos_speed,Pro320Modbus/get_servos_status,Pro320Modbus/go_home,Pro320Modbus/is_moving,Pro320Modbus/is_power_on,Pro320Modbus/jog_angle,Pro320Modbus/jog_coord,";
            case 64: return ",Pro320Modbus/jog_increment,Pro320Modbus/jog_increment_coord,Pro320Modbus/jog_rpy,Pro320Modbus/pause,Pro320Modbus/power_off,Pro320Modbus/power_on,Pro320Modbus/process_modbus_command,Pro320Modbus/release_all_servos,Pro320Modbus/release_servo,Pro320Modbus/resume,Pro320Modbus/send_angle,Pro320Modbus/send_angles,Pro320Modbus/send_coord,Pro320Modbus/send_coords,Pro320Modbus/set_basic_output,Pro320Modbus/set_color,Pro320Modbus/set_digital_output,Pro320Modbus/set_fresh_mode,Pro320Modbus/stop,Pro400/bytes4_to_int,Pro400/calibration_parameters,Pro400/check_python_version,Pro400/clear_encoder_error,Pro400/clear_encoders_error,Pro400/clear_error_information,Pro400/clear_zero_pos,Pro400/close,Pro400/crc_check,Pro400/drag_teach_clean,Pro400/drag_teach_execute,Pro400/drag_teach_pause,Pro400/drag_teach_save,Pro400/focus_all_servos,Pro400/focus_servo,Pro400/fourier_trajectories,Pro400/get_angle,Pro400/get_angles,Pro400/get_atom_modify_version,Pro400/get_atom_version,Pro400/get_base_io_input,Pro400/get_collision_mode,Pro400/get_collision_threshold,Pro400/get_comm_error_counts,Pro400/get_control_mode,Pro400/get_coords,Pro400/get_digital_input,Pro400/get_digital_inputs,Pro400/get_down_encoders,Pro400/get_drag_fifo,Pro400/get_drag_fifo_len,Pro400/get_dynamic_parameters,Pro400/get_end_type,Pro400/get_error_information,Pro400/get_filter_len,Pro400/get_fusion_parameters,Pro400/get_gripper_mode,Pro400/get_hand_firmware_major_version,Pro400/get_hand_firmware_minor_version,Pro400/get_hand_gripper_angle,Pro400/get_hand_gripper_angles,Pro400/get_hand_gripper_clockwise,Pro400/get_hand_gripper_counterclockwise,Pro400/get_hand_gripper_d,Pro400/get_hand_gripper_default_speed,Pro400/get_hand_gripper_i,Pro400/get_hand_gripper_id,Pro400/get_hand_gripper_min_pressure,Pro400/get_hand_gripper_p,";
            case 65: return ",Pro400/get_hand_gripper_status,Pro400/get_hand_gripper_torque,Pro400/get_hand_model,Pro400/get_identify_mode,Pro400/get_joint_max_angle,Pro400/get_joint_min_angle,Pro400/get_limit_switch,Pro400/get_max_acc,Pro400/get_max_speed,Pro400/get_model_direction,Pro400/get_modified_version,Pro400/get_monitor_mode,Pro400/get_motors_run_err,Pro400/get_movement_type,Pro400/get_pos_over,Pro400/get_pos_over_shoot,Pro400/get_pos_switch,Pro400/get_pro_gripper,Pro400/get_pro_gripper_angle,Pro400/get_pro_gripper_speed,Pro400/get_pro_gripper_status,Pro400/get_pro_gripper_torque,Pro400/get_quick_move_info,Pro400/get_reference_frame,Pro400/get_robot_status,Pro400/get_robot_type,Pro400/get_servo_currents,Pro400/get_servo_data,Pro400/get_servo_encoder,Pro400/get_servo_encoders,Pro400/get_servo_speeds,Pro400/get_servo_status,Pro400/get_solution_angles,Pro400/get_system_version,Pro400/get_tool_reference,Pro400/get_torque_comp,Pro400/get_vr_mode,Pro400/get_world_reference,Pro400/get_zero_pos,Pro400/go_home,Pro400/identify_print,Pro400/init_electric_gripper,Pro400/is_all_servo_enable,Pro400/is_btn_clicked,Pro400/is_drag_fifo_empty,Pro400/is_in_position,Pro400/is_init_calibration,Pro400/is_moving,Pro400/is_paused,Pro400/is_power_on,Pro400/is_servo_enable,Pro400/jog_angle,Pro400/jog_coord,Pro400/jog_increment_angle,Pro400/jog_increment_coord,Pro400/jog_rpy,Pro400/open,Pro400/over_limit_return_zero,Pro400/pause,Pro400/power_off,Pro400/power_on,Pro400/power_on_only,Pro400/read_thread,Pro400/release_all_servos,Pro400/release_servo,Pro400/resume,Pro400/send_angle,Pro400/send_angles,Pro400/send_coord,Pro400/send_coords,Pro400/servo_restore,Pro400/set_base_io_output,Pro400/set_break,Pro400/set_collision_mode,Pro400/set_collision_threshold,Pro400/set_color,Pro400/set_control_mode,";
            case 66: return ",Pro400/set_digital_output,Pro400/set_drag_fifo,Pro400/set_dynamic_parameters,Pro400/set_electric_gripper,Pro400/set_end_type,Pro400/set_filter_len,Pro400/set_fusion_parameters,Pro400/set_gripper_calibration,Pro400/set_gripper_enabled,Pro400/set_gripper_mode,Pro400/set_gripper_state,Pro400/set_gripper_value,Pro400/set_hand_gripper_angle,Pro400/set_hand_gripper_angles,Pro400/set_hand_gripper_calibrate,Pro400/set_hand_gripper_clockwise,Pro400/set_hand_gripper_counterclockwise,Pro400/set_hand_gripper_d,Pro400/set_hand_gripper_enabled,Pro400/set_hand_gripper_i,Pro400/set_hand_gripper_id,Pro400/set_hand_gripper_min_pressure,Pro400/set_hand_gripper_p,Pro400/set_hand_gripper_pinch_action_speed_consort,Pro400/set_hand_gripper_speed,Pro400/set_hand_gripper_torque,Pro400/set_identify_mode,Pro400/set_joint_max_angle,Pro400/set_joint_min_angle,Pro400/set_limit_switch,Pro400/set_max_acc,Pro400/set_max_speed,Pro400/set_model_direction,Pro400/set_monitor_mode,Pro400/set_movement_type,Pro400/set_pos_over_shoot,Pro400/set_pos_switch,Pro400/set_pro_gripper,Pro400/set_pro_gripper_abs_angle,Pro400/set_pro_gripper_angle,Pro400/set_pro_gripper_calibration,Pro400/set_pro_gripper_close,Pro400/set_pro_gripper_open,Pro400/set_pro_gripper_pause,Pro400/set_pro_gripper_resume,Pro400/set_pro_gripper_speed,Pro400/set_pro_gripper_stop,Pro400/set_pro_gripper_torque,Pro400/set_reference_frame,Pro400/set_servo_calibration,Pro400/set_servo_data,Pro400/set_servos_calibration,Pro400/set_solution_angles,Pro400/set_tool_reference,Pro400/set_torque_comp,Pro400/set_vr_mode,Pro400/set_world_reference,Pro400/solve_inv_kinematics,Pro400/stop,Pro400/sync_send_angles,Pro400/tool_serial_available,Pro400/tool_serial_flush,Pro400/tool_serial_peek,Pro400/tool_serial_read_data,Pro400/tool_serial_ready,";
            case 67: return ",Pro400/tool_serial_restore,Pro400/tool_serial_set_baud,Pro400/tool_serial_set_timeout,Pro400/tool_serial_write_data,Pro400/write_move_c,Pro400/write_move_c_r,Pro400Client/bytes4_to_int,Pro400Client/calibration_parameters,Pro400Client/check_python_version,Pro400Client/clear_encoder_error,Pro400Client/clear_encoders_error,Pro400Client/clear_error_information,Pro400Client/clear_zero_pos,Pro400Client/close,Pro400Client/connect_socket,Pro400Client/crc_check,Pro400Client/drag_teach_clean,Pro400Client/drag_teach_execute,Pro400Client/drag_teach_pause,Pro400Client/drag_teach_save,Pro400Client/focus_all_servos,Pro400Client/focus_servo,Pro400Client/fourier_trajectories,Pro400Client/get_angle,Pro400Client/get_angles,Pro400Client/get_atom_modify_version,Pro400Client/get_atom_version,Pro400Client/get_base_io_input,Pro400Client/get_collision_mode,Pro400Client/get_collision_threshold,Pro400Client/get_comm_error_counts,Pro400Client/get_control_mode,Pro400Client/get_coords,Pro400Client/get_digital_input,Pro400Client/get_digital_inputs,Pro400Client/get_down_encoders,Pro400Client/get_drag_fifo,Pro400Client/get_drag_fifo_len,Pro400Client/get_dynamic_parameters,Pro400Client/get_end_type,Pro400Client/get_error_information,Pro400Client/get_filter_len,Pro400Client/get_fusion_parameters,Pro400Client/get_gripper_mode,Pro400Client/get_hand_firmware_major_version,Pro400Client/get_hand_firmware_minor_version,Pro400Client/get_hand_gripper_angle,Pro400Client/get_hand_gripper_angles,Pro400Client/get_hand_gripper_clockwise,Pro400Client/get_hand_gripper_counterclockwise,Pro400Client/get_hand_gripper_d,Pro400Client/get_hand_gripper_default_speed,Pro400Client/get_hand_gripper_i,Pro400Client/get_hand_gripper_id,Pro400Client/get_hand_gripper_min_pressure,Pro400Client/get_hand_gripper_p,";
            case 68: return ",Pro400Client/get_hand_gripper_status,Pro400Client/get_hand_gripper_torque,Pro400Client/get_hand_model,Pro400Client/get_identify_mode,Pro400Client/get_joint_max_angle,Pro400Client/get_joint_min_angle,Pro400Client/get_limit_switch,Pro400Client/get_max_acc,Pro400Client/get_max_speed,Pro400Client/get_model_direction,Pro400Client/get_modified_version,Pro400Client/get_monitor_mode,Pro400Client/get_motors_run_err,Pro400Client/get_movement_type,Pro400Client/get_pos_over,Pro400Client/get_pos_over_shoot,Pro400Client/get_pos_switch,Pro400Client/get_pro_gripper,Pro400Client/get_pro_gripper_angle,Pro400Client/get_pro_gripper_speed,Pro400Client/get_pro_gripper_status,Pro400Client/get_pro_gripper_torque,Pro400Client/get_quick_move_info,Pro400Client/get_reference_frame,Pro400Client/get_robot_status,Pro400Client/get_robot_type,Pro400Client/get_servo_currents,Pro400Client/get_servo_data,Pro400Client/get_servo_encoder,Pro400Client/get_servo_encoders,Pro400Client/get_servo_speeds,Pro400Client/get_servo_status,Pro400Client/get_solution_angles,Pro400Client/get_system_version,Pro400Client/get_tool_reference,Pro400Client/get_torque_comp,Pro400Client/get_vr_mode,Pro400Client/get_world_reference,Pro400Client/get_zero_pos,Pro400Client/go_home,Pro400Client/identify_print,Pro400Client/init_electric_gripper,Pro400Client/is_all_servo_enable,Pro400Client/is_btn_clicked,Pro400Client/is_drag_fifo_empty,Pro400Client/is_in_position,Pro400Client/is_init_calibration,Pro400Client/is_moving,Pro400Client/is_paused,Pro400Client/is_power_on,Pro400Client/is_servo_enable,Pro400Client/jog_angle,Pro400Client/jog_coord,Pro400Client/jog_increment_angle,Pro400Client/jog_increment_coord,Pro400Client/jog_rpy,Pro400Client/open,Pro400Client/over_limit_return_zero,Pro400Client/pause,Pro400Client/power_off,";
            case 69: return ",Pro400Client/power_on,Pro400Client/power_on_only,Pro400Client/read_thread,Pro400Client/release_all_servos,Pro400Client/release_servo,Pro400Client/resume,Pro400Client/send_angle,Pro400Client/send_angles,Pro400Client/send_coord,Pro400Client/send_coords,Pro400Client/servo_restore,Pro400Client/set_base_io_output,Pro400Client/set_break,Pro400Client/set_collision_mode,Pro400Client/set_collision_threshold,Pro400Client/set_color,Pro400Client/set_control_mode,Pro400Client/set_digital_output,Pro400Client/set_drag_fifo,Pro400Client/set_dynamic_parameters,Pro400Client/set_electric_gripper,Pro400Client/set_end_type,Pro400Client/set_filter_len,Pro400Client/set_fusion_parameters,Pro400Client/set_gripper_calibration,Pro400Client/set_gripper_enabled,Pro400Client/set_gripper_mode,Pro400Client/set_gripper_state,Pro400Client/set_gripper_value,Pro400Client/set_hand_gripper_angle,Pro400Client/set_hand_gripper_angles,Pro400Client/set_hand_gripper_calibrate,Pro400Client/set_hand_gripper_clockwise,Pro400Client/set_hand_gripper_counterclockwise,Pro400Client/set_hand_gripper_d,Pro400Client/set_hand_gripper_enabled,Pro400Client/set_hand_gripper_i,Pro400Client/set_hand_gripper_id,Pro400Client/set_hand_gripper_min_pressure,Pro400Client/set_hand_gripper_p,Pro400Client/set_hand_gripper_pinch_action_speed_consort,Pro400Client/set_hand_gripper_speed,Pro400Client/set_hand_gripper_torque,Pro400Client/set_identify_mode,Pro400Client/set_joint_max_angle,Pro400Client/set_joint_min_angle,Pro400Client/set_limit_switch,Pro400Client/set_max_acc,Pro400Client/set_max_speed,Pro400Client/set_model_direction,Pro400Client/set_monitor_mode,Pro400Client/set_movement_type,Pro400Client/set_pos_over_shoot,Pro400Client/set_pos_switch,Pro400Client/set_pro_gripper,Pro400Client/set_pro_gripper_abs_angle,";
            case 70: return ",Pro400Client/set_pro_gripper_angle,Pro400Client/set_pro_gripper_calibration,Pro400Client/set_pro_gripper_close,Pro400Client/set_pro_gripper_open,Pro400Client/set_pro_gripper_pause,Pro400Client/set_pro_gripper_resume,Pro400Client/set_pro_gripper_speed,Pro400Client/set_pro_gripper_stop,Pro400Client/set_pro_gripper_torque,Pro400Client/set_reference_frame,Pro400Client/set_servo_calibration,Pro400Client/set_servo_data,Pro400Client/set_servos_calibration,Pro400Client/set_solution_angles,Pro400Client/set_tool_reference,Pro400Client/set_torque_comp,Pro400Client/set_vr_mode,Pro400Client/set_world_reference,Pro400Client/solve_inv_kinematics,Pro400Client/stop,Pro400Client/sync_send_angles,Pro400Client/tool_serial_available,Pro400Client/tool_serial_flush,Pro400Client/tool_serial_peek,Pro400Client/tool_serial_read_data,Pro400Client/tool_serial_ready,Pro400Client/tool_serial_restore,Pro400Client/tool_serial_set_baud,Pro400Client/tool_serial_set_timeout,Pro400Client/tool_serial_write_data,Pro400Client/write_move_c,Pro400Client/write_move_c_r,Pro450Client/base_external_485_control,Pro450Client/base_external_can_control,Pro450Client/bytes4_to_int,Pro450Client/check_python_version,Pro450Client/clear_error_information,Pro450Client/clear_socket_buffer,Pro450Client/close,Pro450Client/connect_socket,Pro450Client/crc_check,Pro450Client/debug_clear_socket,Pro450Client/drag_teach_clean,Pro450Client/drag_teach_execute,Pro450Client/drag_teach_pause,Pro450Client/drag_teach_save,Pro450Client/flash_tool_firmware,Pro450Client/fourier_trajectories,Pro450Client/get_angle,Pro450Client/get_angles,Pro450Client/get_atom_version,Pro450Client/get_base_external_config,Pro450Client/get_base_io_input,Pro450Client/get_collision_mode,Pro450Client/get_collision_threshold,Pro450Client/get_comm_error_counts,";
            case 71: return ",Pro450Client/get_communication_mode,Pro450Client/get_control_mode,Pro450Client/get_coords,Pro450Client/get_debug_state,Pro450Client/get_digital_input,Pro450Client/get_digital_inputs,Pro450Client/get_end_type,Pro450Client/get_error_information,Pro450Client/get_filter_len,Pro450Client/get_force_sensor_data,Pro450Client/get_free_move_mode,Pro450Client/get_fresh_mode,Pro450Client/get_fusion_parameters,Pro450Client/get_joint_max_angle,Pro450Client/get_joint_min_angle,Pro450Client/get_machine_version,Pro450Client/get_max_acc,Pro450Client/get_max_speed,Pro450Client/get_model_direction,Pro450Client/get_modified_version,Pro450Client/get_motor_temps,Pro450Client/get_motors_run_err,Pro450Client/get_movement_type,Pro450Client/get_pro_gripper_angle,Pro450Client/get_pro_gripper_baud,Pro450Client/get_pro_gripper_firmware_modified_version,Pro450Client/get_pro_gripper_firmware_version,Pro450Client/get_pro_gripper_id,Pro450Client/get_pro_gripper_io_close_angle,Pro450Client/get_pro_gripper_io_open_angle,Pro450Client/get_pro_gripper_mini_pressure,Pro450Client/get_pro_gripper_offset,Pro450Client/get_pro_gripper_protection_current,Pro450Client/get_pro_gripper_speed,Pro450Client/get_pro_gripper_status,Pro450Client/get_pro_gripper_torque,Pro450Client/get_reference_frame,Pro450Client/get_robot_status,Pro450Client/get_robot_type,Pro450Client/get_servo_currents,Pro450Client/get_servo_encoders,Pro450Client/get_servo_speeds,Pro450Client/get_servo_status,Pro450Client/get_system_version,Pro450Client/get_tool_config,Pro450Client/get_tool_modify_version,Pro450Client/get_tool_reference,Pro450Client/get_torque_comp,Pro450Client/get_vr_mode,Pro450Client/get_world_reference,Pro450Client/get_zero_pos,Pro450Client/go_home,Pro450Client/is_in_position,Pro450Client/is_init_calibration,";
            case 72: return ",Pro450Client/is_motor_pause,Pro450Client/is_moving,Pro450Client/is_paused,Pro450Client/is_power_on,Pro450Client/jog_angle,Pro450Client/jog_coord,Pro450Client/jog_increment_angle,Pro450Client/jog_increment_coord,Pro450Client/jog_rpy,Pro450Client/open,Pro450Client/over_limit_return_zero,Pro450Client/parameter_identify,Pro450Client/pause,Pro450Client/power_off,Pro450Client/power_on,Pro450Client/read_thread,Pro450Client/read_thread_old,Pro450Client/resume,Pro450Client/send_angle,Pro450Client/send_angles,Pro450Client/send_coord,Pro450Client/send_coords,Pro450Client/servo_restore,Pro450Client/set_base_external_config,Pro450Client/set_base_io_output,Pro450Client/set_break,Pro450Client/set_collision_mode,Pro450Client/set_collision_threshold,Pro450Client/set_color,Pro450Client/set_communication_mode,Pro450Client/set_control_mode,Pro450Client/set_debug_state,Pro450Client/set_digital_output,Pro450Client/set_end_type,Pro450Client/set_filter_len,Pro450Client/set_free_move_mode,Pro450Client/set_fresh_mode,Pro450Client/set_fusion_parameters,Pro450Client/set_joint_max_angle,Pro450Client/set_joint_min_angle,Pro450Client/set_limit_switch,Pro450Client/set_machine_version,Pro450Client/set_max_acc,Pro450Client/set_max_speed,Pro450Client/set_model_direction,Pro450Client/set_motor_enabled,Pro450Client/set_motor_type,Pro450Client/set_movement_type,Pro450Client/set_pro_gripper_abs_angle,Pro450Client/set_pro_gripper_angle,Pro450Client/set_pro_gripper_baud,Pro450Client/set_pro_gripper_calibration,Pro450Client/set_pro_gripper_close,Pro450Client/set_pro_gripper_enabled,Pro450Client/set_pro_gripper_id,Pro450Client/set_pro_gripper_init,Pro450Client/set_pro_gripper_io_close_angle,Pro450Client/set_pro_gripper_io_open_angle,Pro450Client/set_pro_gripper_mini_pressure,Pro450Client/set_pro_gripper_modbus,";
            case 73: return ",Pro450Client/set_pro_gripper_offset,Pro450Client/set_pro_gripper_open,Pro450Client/set_pro_gripper_protection_current,Pro450Client/set_pro_gripper_speed,Pro450Client/set_pro_gripper_torque,Pro450Client/set_reference_frame,Pro450Client/set_servo_calibration,Pro450Client/set_servos_calibration,Pro450Client/set_tool_reference,Pro450Client/set_tool_serial_baud_rate,Pro450Client/set_tool_serial_timeout,Pro450Client/set_torque_comp,Pro450Client/set_vr_mode,Pro450Client/set_world_reference,Pro450Client/solve_inv_kinematics,Pro450Client/stop,Pro450Client/tool_serial_write_data,Pro450Client/update_screen_firmware,Pro450Client/write_move_c,Pro630/bytes4_to_int,Pro630/calibration_parameters,Pro630/check_python_version,Pro630/clear_encoder_error,Pro630/clear_encoders_error,Pro630/clear_error_information,Pro630/clear_zero_pos,Pro630/close,Pro630/crc_check,Pro630/drag_teach_clean,Pro630/drag_teach_execute,Pro630/drag_teach_pause,Pro630/drag_teach_save,Pro630/focus_all_servos,Pro630/focus_servo,Pro630/fourier_trajectories,Pro630/get_angle,Pro630/get_angles,Pro630/get_atom_modify_version,Pro630/get_atom_version,Pro630/get_base_io_input,Pro630/get_basic_input,Pro630/get_collision_mode,Pro630/get_collision_threshold,Pro630/get_comm_error_counts,Pro630/get_control_mode,Pro630/get_coords,Pro630/get_digital_input,Pro630/get_digital_inputs,Pro630/get_down_encoders,Pro630/get_drag_fifo,Pro630/get_drag_fifo_len,Pro630/get_dynamic_parameters,Pro630/get_end_type,Pro630/get_error_information,Pro630/get_filter_len,Pro630/get_fusion_parameters,Pro630/get_gripper_mode,Pro630/get_hand_firmware_major_version,Pro630/get_hand_firmware_minor_version,Pro630/get_hand_gripper_angle,Pro630/get_hand_gripper_angles,Pro630/get_hand_gripper_clockwise,Pro630/get_hand_gripper_counterclockwise,";
            case 74: return ",Pro630/get_hand_gripper_d,Pro630/get_hand_gripper_default_speed,Pro630/get_hand_gripper_i,Pro630/get_hand_gripper_id,Pro630/get_hand_gripper_min_pressure,Pro630/get_hand_gripper_p,Pro630/get_hand_gripper_status,Pro630/get_hand_gripper_torque,Pro630/get_hand_model,Pro630/get_identify_mode,Pro630/get_joint_max_angle,Pro630/get_joint_min_angle,Pro630/get_limit_switch,Pro630/get_max_acc,Pro630/get_max_speed,Pro630/get_model_direction,Pro630/get_modified_version,Pro630/get_monitor_mode,Pro630/get_motors_run_err,Pro630/get_movement_type,Pro630/get_pos_over,Pro630/get_pos_over_shoot,Pro630/get_pro_gripper,Pro630/get_pro_gripper_angle,Pro630/get_pro_gripper_speed,Pro630/get_pro_gripper_status,Pro630/get_pro_gripper_torque,Pro630/get_quick_move_info,Pro630/get_reference_frame,Pro630/get_robot_status,Pro630/get_robot_type,Pro630/get_servo_currents,Pro630/get_servo_data,Pro630/get_servo_encoder,Pro630/get_servo_encoders,Pro630/get_servo_speeds,Pro630/get_servo_status,Pro630/get_solution_angles,Pro630/get_system_version,Pro630/get_tool_reference,Pro630/get_torque_comp,Pro630/get_vr_mode,Pro630/get_world_reference,Pro630/get_zero_pos,Pro630/go_home,Pro630/identify_print,Pro630/init_electric_gripper,Pro630/is_all_servo_enable,Pro630/is_btn_clicked,Pro630/is_drag_fifo_empty,Pro630/is_in_position,Pro630/is_init_calibration,Pro630/is_moving,Pro630/is_paused,Pro630/is_power_on,Pro630/is_servo_enable,Pro630/jog_angle,Pro630/jog_coord,Pro630/jog_increment_angle,Pro630/jog_increment_coord,Pro630/jog_rpy,Pro630/open,Pro630/over_limit_return_zero,Pro630/pause,Pro630/power_off,Pro630/power_on,Pro630/power_on_only,Pro630/read_thread,Pro630/release_all_servos,Pro630/release_servo,Pro630/resume,Pro630/send_angle,Pro630/send_angles,Pro630/send_angles_sync,Pro630/send_coord,Pro630/send_coords,";
            case 75: return ",Pro630/servo_restore,Pro630/set_base_io_output,Pro630/set_basic_output,Pro630/set_break,Pro630/set_collision_mode,Pro630/set_collision_threshold,Pro630/set_color,Pro630/set_control_mode,Pro630/set_digital_output,Pro630/set_drag_fifo,Pro630/set_dynamic_parameters,Pro630/set_electric_gripper,Pro630/set_end_type,Pro630/set_filter_len,Pro630/set_fusion_parameters,Pro630/set_gripper_calibration,Pro630/set_gripper_enabled,Pro630/set_gripper_mode,Pro630/set_gripper_state,Pro630/set_gripper_value,Pro630/set_hand_gripper_angle,Pro630/set_hand_gripper_angles,Pro630/set_hand_gripper_calibrate,Pro630/set_hand_gripper_clockwise,Pro630/set_hand_gripper_counterclockwise,Pro630/set_hand_gripper_d,Pro630/set_hand_gripper_enabled,Pro630/set_hand_gripper_i,Pro630/set_hand_gripper_id,Pro630/set_hand_gripper_min_pressure,Pro630/set_hand_gripper_p,Pro630/set_hand_gripper_pinch_action_speed_consort,Pro630/set_hand_gripper_speed,Pro630/set_hand_gripper_torque,Pro630/set_identify_mode,Pro630/set_joint_max_angle,Pro630/set_joint_min_angle,Pro630/set_limit_switch,Pro630/set_max_acc,Pro630/set_max_speed,Pro630/set_model_direction,Pro630/set_monitor_mode,Pro630/set_movement_type,Pro630/set_pos_over_shoot,Pro630/set_pro_gripper,Pro630/set_pro_gripper_abs_angle,Pro630/set_pro_gripper_angle,Pro630/set_pro_gripper_calibration,Pro630/set_pro_gripper_close,Pro630/set_pro_gripper_open,Pro630/set_pro_gripper_pause,Pro630/set_pro_gripper_resume,Pro630/set_pro_gripper_speed,Pro630/set_pro_gripper_stop,Pro630/set_pro_gripper_torque,Pro630/set_reference_frame,Pro630/set_servo_calibration,Pro630/set_servo_data,Pro630/set_servos_calibration,Pro630/set_solution_angles,Pro630/set_tool_reference,Pro630/set_torque_comp,Pro630/set_vr_mode,Pro630/set_world_reference,Pro630/solve_inv_kinematics,Pro630/stop,";
            case 76: return ",Pro630/sync_send_angles,Pro630/tool_serial_available,Pro630/tool_serial_flush,Pro630/tool_serial_peek,Pro630/tool_serial_read_data,Pro630/tool_serial_ready,Pro630/tool_serial_restore,Pro630/tool_serial_set_baud,Pro630/tool_serial_set_timeout,Pro630/tool_serial_write_data,Pro630/write_move_c,Pro630/write_move_c_r,Pro630Client/bytes4_to_int,Pro630Client/calibration_parameters,Pro630Client/check_python_version,Pro630Client/clear_encoder_error,Pro630Client/clear_encoders_error,Pro630Client/clear_error_information,Pro630Client/clear_zero_pos,Pro630Client/close,Pro630Client/crc_check,Pro630Client/drag_teach_clean,Pro630Client/drag_teach_execute,Pro630Client/drag_teach_pause,Pro630Client/drag_teach_save,Pro630Client/focus_all_servos,Pro630Client/focus_servo,Pro630Client/fourier_trajectories,Pro630Client/get_angle,Pro630Client/get_angles,Pro630Client/get_atom_modify_version,Pro630Client/get_atom_version,Pro630Client/get_base_io_input,Pro630Client/get_basic_input,Pro630Client/get_collision_mode,Pro630Client/get_collision_threshold,Pro630Client/get_comm_error_counts,Pro630Client/get_control_mode,Pro630Client/get_coords,Pro630Client/get_digital_input,Pro630Client/get_digital_inputs,Pro630Client/get_down_encoders,Pro630Client/get_drag_fifo,Pro630Client/get_drag_fifo_len,Pro630Client/get_dynamic_parameters,Pro630Client/get_end_type,Pro630Client/get_error_information,Pro630Client/get_filter_len,Pro630Client/get_fusion_parameters,Pro630Client/get_gripper_mode,Pro630Client/get_hand_firmware_major_version,Pro630Client/get_hand_firmware_minor_version,Pro630Client/get_hand_gripper_angle,Pro630Client/get_hand_gripper_angles,Pro630Client/get_hand_gripper_clockwise,Pro630Client/get_hand_gripper_counterclockwise,Pro630Client/get_hand_gripper_d,Pro630Client/get_hand_gripper_default_speed,";
            case 77: return ",Pro630Client/get_hand_gripper_i,Pro630Client/get_hand_gripper_id,Pro630Client/get_hand_gripper_min_pressure,Pro630Client/get_hand_gripper_p,Pro630Client/get_hand_gripper_status,Pro630Client/get_hand_gripper_torque,Pro630Client/get_hand_model,Pro630Client/get_identify_mode,Pro630Client/get_joint_max_angle,Pro630Client/get_joint_min_angle,Pro630Client/get_limit_switch,Pro630Client/get_max_acc,Pro630Client/get_max_speed,Pro630Client/get_model_direction,Pro630Client/get_modified_version,Pro630Client/get_monitor_mode,Pro630Client/get_motors_run_err,Pro630Client/get_movement_type,Pro630Client/get_pos_over,Pro630Client/get_pos_over_shoot,Pro630Client/get_pro_gripper,Pro630Client/get_pro_gripper_angle,Pro630Client/get_pro_gripper_speed,Pro630Client/get_pro_gripper_status,Pro630Client/get_pro_gripper_torque,Pro630Client/get_quick_move_info,Pro630Client/get_reference_frame,Pro630Client/get_robot_status,Pro630Client/get_robot_type,Pro630Client/get_servo_currents,Pro630Client/get_servo_data,Pro630Client/get_servo_encoder,Pro630Client/get_servo_encoders,Pro630Client/get_servo_speeds,Pro630Client/get_servo_status,Pro630Client/get_solution_angles,Pro630Client/get_system_version,Pro630Client/get_tool_reference,Pro630Client/get_torque_comp,Pro630Client/get_vr_mode,Pro630Client/get_world_reference,Pro630Client/get_zero_pos,Pro630Client/go_home,Pro630Client/identify_print,Pro630Client/init_electric_gripper,Pro630Client/is_all_servo_enable,Pro630Client/is_btn_clicked,Pro630Client/is_drag_fifo_empty,Pro630Client/is_in_position,Pro630Client/is_init_calibration,Pro630Client/is_moving,Pro630Client/is_paused,Pro630Client/is_power_on,Pro630Client/is_servo_enable,Pro630Client/jog_angle,Pro630Client/jog_coord,Pro630Client/jog_increment_angle,Pro630Client/jog_increment_coord,Pro630Client/jog_rpy,";
            case 78: return ",Pro630Client/over_limit_return_zero,Pro630Client/pause,Pro630Client/power_off,Pro630Client/power_on,Pro630Client/power_on_only,Pro630Client/read_thread,Pro630Client/release_all_servos,Pro630Client/release_servo,Pro630Client/resume,Pro630Client/send_angle,Pro630Client/send_angles,Pro630Client/send_angles_sync,Pro630Client/send_coord,Pro630Client/send_coords,Pro630Client/servo_restore,Pro630Client/set_base_io_output,Pro630Client/set_basic_output,Pro630Client/set_break,Pro630Client/set_collision_mode,Pro630Client/set_collision_threshold,Pro630Client/set_color,Pro630Client/set_control_mode,Pro630Client/set_digital_output,Pro630Client/set_drag_fifo,Pro630Client/set_dynamic_parameters,Pro630Client/set_electric_gripper,Pro630Client/set_end_type,Pro630Client/set_filter_len,Pro630Client/set_fusion_parameters,Pro630Client/set_gripper_calibration,Pro630Client/set_gripper_enabled,Pro630Client/set_gripper_mode,Pro630Client/set_gripper_state,Pro630Client/set_gripper_value,Pro630Client/set_hand_gripper_angle,Pro630Client/set_hand_gripper_angles,Pro630Client/set_hand_gripper_calibrate,Pro630Client/set_hand_gripper_clockwise,Pro630Client/set_hand_gripper_counterclockwise,Pro630Client/set_hand_gripper_d,Pro630Client/set_hand_gripper_enabled,Pro630Client/set_hand_gripper_i,Pro630Client/set_hand_gripper_id,Pro630Client/set_hand_gripper_min_pressure,Pro630Client/set_hand_gripper_p,Pro630Client/set_hand_gripper_pinch_action_speed_consort,Pro630Client/set_hand_gripper_speed,Pro630Client/set_hand_gripper_torque,Pro630Client/set_identify_mode,Pro630Client/set_joint_max_angle,Pro630Client/set_joint_min_angle,Pro630Client/set_limit_switch,Pro630Client/set_max_acc,Pro630Client/set_max_speed,Pro630Client/set_model_direction,Pro630Client/set_monitor_mode,Pro630Client/set_movement_type,";
            case 79: return ",Pro630Client/set_pos_over_shoot,Pro630Client/set_pro_gripper,Pro630Client/set_pro_gripper_abs_angle,Pro630Client/set_pro_gripper_angle,Pro630Client/set_pro_gripper_calibration,Pro630Client/set_pro_gripper_close,Pro630Client/set_pro_gripper_open,Pro630Client/set_pro_gripper_pause,Pro630Client/set_pro_gripper_resume,Pro630Client/set_pro_gripper_speed,Pro630Client/set_pro_gripper_stop,Pro630Client/set_pro_gripper_torque,Pro630Client/set_reference_frame,Pro630Client/set_servo_calibration,Pro630Client/set_servo_data,Pro630Client/set_servos_calibration,Pro630Client/set_solution_angles,Pro630Client/set_tool_reference,Pro630Client/set_torque_comp,Pro630Client/set_vr_mode,Pro630Client/set_world_reference,Pro630Client/solve_inv_kinematics,Pro630Client/stop,Pro630Client/sync_send_angles,Pro630Client/tool_serial_available,Pro630Client/tool_serial_flush,Pro630Client/tool_serial_peek,Pro630Client/tool_serial_read_data,Pro630Client/tool_serial_ready,Pro630Client/tool_serial_restore,Pro630Client/tool_serial_set_baud,Pro630Client/tool_serial_set_timeout,Pro630Client/tool_serial_write_data,Pro630Client/write_move_c,Pro630Client/write_move_c_r,UltraArmP1/angle_correct_solution,UltraArmP1/check_sd_card,UltraArmP1/clear_error_status,UltraArmP1/clear_zero_calibration_status,UltraArmP1/close,UltraArmP1/collision_unlock,UltraArmP1/coord_inverse_solution,UltraArmP1/download_firmware_sd,UltraArmP1/finish_firmware_upgrade,UltraArmP1/forced_reset_zero,UltraArmP1/get_all_base_io_states,UltraArmP1/get_all_end_io_states,UltraArmP1/get_angles_info,UltraArmP1/get_base_io_state,UltraArmP1/get_bluetooth_mac,UltraArmP1/get_bluetooth_signal_strength,UltraArmP1/get_collision_threshold,UltraArmP1/get_communication_mode,UltraArmP1/get_coords_info,UltraArmP1/get_default_sensor_initialize,";
            case 80: return ",UltraArmP1/get_end_button_state,UltraArmP1/get_end_io_state,UltraArmP1/get_error_information,UltraArmP1/get_gripper_angle,UltraArmP1/get_gripper_parameter,UltraArmP1/get_gripper_run_status,UltraArmP1/get_joint_acc,UltraArmP1/get_limit_switch_state,UltraArmP1/get_modify_version,UltraArmP1/get_motor_enable_status,UltraArmP1/get_move_pause_status,UltraArmP1/get_pwm_status,UltraArmP1/get_queue_size,UltraArmP1/get_robot_id,UltraArmP1/get_run_status,UltraArmP1/get_screen_modify_version,UltraArmP1/get_sd_card_space,UltraArmP1/get_system_screen_version,UltraArmP1/get_system_version,UltraArmP1/get_wifi_ip,UltraArmP1/get_wifi_signal_strength,UltraArmP1/get_zero_calibration_state,UltraArmP1/go_home,UltraArmP1/is_open,UltraArmP1/jog_increment_angle,UltraArmP1/jog_increment_coord,UltraArmP1/laser_engraving_pause_time,UltraArmP1/move_pause,UltraArmP1/move_resume,UltraArmP1/open,UltraArmP1/play_gcode_file,UltraArmP1/play_gcode_file_laser,UltraArmP1/set_angle,UltraArmP1/set_angles,UltraArmP1/set_base_io_output,UltraArmP1/set_collision_threshold,UltraArmP1/set_color,UltraArmP1/set_communication_baud_rate,UltraArmP1/set_conveyor_control,UltraArmP1/set_conveyor_stop,UltraArmP1/set_coord,UltraArmP1/set_coords,UltraArmP1/set_digital_io_output,UltraArmP1/set_end_button_disable,UltraArmP1/set_end_button_enable,UltraArmP1/set_gripper_angle,UltraArmP1/set_gripper_enable_status,UltraArmP1/set_gripper_parameter,UltraArmP1/set_gripper_zero,UltraArmP1/set_i2c_data,UltraArmP1/set_jog_angle,UltraArmP1/set_jog_coord,UltraArmP1/set_joint_acc,UltraArmP1/set_joint_enable,UltraArmP1/set_joint_release,UltraArmP1/set_modbus_mode,UltraArmP1/set_preview_mode,UltraArmP1/set_pump_state,UltraArmP1/set_pwm_custom,UltraArmP1/set_pwm_custom_mode,UltraArmP1/set_pwm_laser,UltraArmP1/set_pwm_laser_mode,";
            case 81: return ",UltraArmP1/set_robot_id,UltraArmP1/set_uart1_communication,UltraArmP1/set_wifi_password,UltraArmP1/set_zero_calibration,UltraArmP1/stop,UltraArmP1/update_encoder_data,UltraArmP1/upgrade_restart,UltraArmP1Bluetooth/angle_correct_solution,UltraArmP1Bluetooth/check_sd_card,UltraArmP1Bluetooth/clear_error_status,UltraArmP1Bluetooth/clear_zero_calibration_status,UltraArmP1Bluetooth/close,UltraArmP1Bluetooth/collision_unlock,UltraArmP1Bluetooth/coord_inverse_solution,UltraArmP1Bluetooth/forced_reset_zero,UltraArmP1Bluetooth/get_all_base_io_states,UltraArmP1Bluetooth/get_all_end_io_states,UltraArmP1Bluetooth/get_angles_info,UltraArmP1Bluetooth/get_base_io_state,UltraArmP1Bluetooth/get_bluetooth_mac,UltraArmP1Bluetooth/get_bluetooth_signal_strength,UltraArmP1Bluetooth/get_collision_threshold,UltraArmP1Bluetooth/get_communication_mode,UltraArmP1Bluetooth/get_coords_info,UltraArmP1Bluetooth/get_default_sensor_initialize,UltraArmP1Bluetooth/get_end_button_state,UltraArmP1Bluetooth/get_end_io_state,UltraArmP1Bluetooth/get_error_information,UltraArmP1Bluetooth/get_gripper_angle,UltraArmP1Bluetooth/get_gripper_parameter,UltraArmP1Bluetooth/get_gripper_run_status,UltraArmP1Bluetooth/get_joint_acc,UltraArmP1Bluetooth/get_limit_switch_state,UltraArmP1Bluetooth/get_modify_version,UltraArmP1Bluetooth/get_motor_enable_status,UltraArmP1Bluetooth/get_move_pause_status,UltraArmP1Bluetooth/get_pwm_status,UltraArmP1Bluetooth/get_queue_size,UltraArmP1Bluetooth/get_robot_id,UltraArmP1Bluetooth/get_run_status,UltraArmP1Bluetooth/get_screen_modify_version,UltraArmP1Bluetooth/get_sd_card_space,UltraArmP1Bluetooth/get_system_screen_version,UltraArmP1Bluetooth/get_system_version,UltraArmP1Bluetooth/get_wifi_ip,UltraArmP1Bluetooth/get_wifi_signal_strength,";
            case 82: return ",UltraArmP1Bluetooth/get_zero_calibration_state,UltraArmP1Bluetooth/go_home,UltraArmP1Bluetooth/jog_increment_angle,UltraArmP1Bluetooth/jog_increment_coord,UltraArmP1Bluetooth/laser_engraving_pause_time,UltraArmP1Bluetooth/move_pause,UltraArmP1Bluetooth/move_resume,UltraArmP1Bluetooth/open,UltraArmP1Bluetooth/play_gcode_file,UltraArmP1Bluetooth/play_gcode_file_laser,UltraArmP1Bluetooth/set_angle,UltraArmP1Bluetooth/set_angles,UltraArmP1Bluetooth/set_base_io_output,UltraArmP1Bluetooth/set_collision_threshold,UltraArmP1Bluetooth/set_color,UltraArmP1Bluetooth/set_communication_baud_rate,UltraArmP1Bluetooth/set_conveyor_control,UltraArmP1Bluetooth/set_conveyor_stop,UltraArmP1Bluetooth/set_coord,UltraArmP1Bluetooth/set_coords,UltraArmP1Bluetooth/set_digital_io_output,UltraArmP1Bluetooth/set_end_button_disable,UltraArmP1Bluetooth/set_end_button_enable,UltraArmP1Bluetooth/set_gripper_angle,UltraArmP1Bluetooth/set_gripper_enable_status,UltraArmP1Bluetooth/set_gripper_parameter,UltraArmP1Bluetooth/set_gripper_zero,UltraArmP1Bluetooth/set_i2c_data,UltraArmP1Bluetooth/set_jog_angle,UltraArmP1Bluetooth/set_jog_coord,UltraArmP1Bluetooth/set_joint_acc,UltraArmP1Bluetooth/set_joint_enable,UltraArmP1Bluetooth/set_joint_release,UltraArmP1Bluetooth/set_modbus_mode,UltraArmP1Bluetooth/set_preview_mode,UltraArmP1Bluetooth/set_pump_state,UltraArmP1Bluetooth/set_pwm_custom,UltraArmP1Bluetooth/set_pwm_custom_mode,UltraArmP1Bluetooth/set_pwm_laser,UltraArmP1Bluetooth/set_pwm_laser_mode,UltraArmP1Bluetooth/set_robot_id,UltraArmP1Bluetooth/set_uart1_communication,UltraArmP1Bluetooth/set_wifi_password,UltraArmP1Bluetooth/set_zero_calibration,UltraArmP1Bluetooth/stop,UltraArmP1Bluetooth/update_encoder_data,UltraArmP1Socket/angle_correct_solution,UltraArmP1Socket/check_sd_card,";
            case 83: return ",UltraArmP1Socket/clear_error_status,UltraArmP1Socket/clear_zero_calibration_status,UltraArmP1Socket/close,UltraArmP1Socket/collision_unlock,UltraArmP1Socket/connect_socket,UltraArmP1Socket/coord_inverse_solution,UltraArmP1Socket/forced_reset_zero,UltraArmP1Socket/get_all_base_io_states,UltraArmP1Socket/get_all_end_io_states,UltraArmP1Socket/get_angles_info,UltraArmP1Socket/get_base_io_state,UltraArmP1Socket/get_bluetooth_mac,UltraArmP1Socket/get_bluetooth_signal_strength,UltraArmP1Socket/get_collision_threshold,UltraArmP1Socket/get_communication_mode,UltraArmP1Socket/get_coords_info,UltraArmP1Socket/get_default_sensor_initialize,UltraArmP1Socket/get_end_button_state,UltraArmP1Socket/get_end_io_state,UltraArmP1Socket/get_error_information,UltraArmP1Socket/get_gripper_angle,UltraArmP1Socket/get_gripper_parameter,UltraArmP1Socket/get_gripper_run_status,UltraArmP1Socket/get_joint_acc,UltraArmP1Socket/get_limit_switch_state,UltraArmP1Socket/get_modify_version,UltraArmP1Socket/get_motor_enable_status,UltraArmP1Socket/get_move_pause_status,UltraArmP1Socket/get_pwm_status,UltraArmP1Socket/get_queue_size,UltraArmP1Socket/get_robot_id,UltraArmP1Socket/get_run_status,UltraArmP1Socket/get_screen_modify_version,UltraArmP1Socket/get_sd_card_space,UltraArmP1Socket/get_system_screen_version,UltraArmP1Socket/get_system_version,UltraArmP1Socket/get_wifi_ip,UltraArmP1Socket/get_wifi_signal_strength,UltraArmP1Socket/get_zero_calibration_state,UltraArmP1Socket/go_home,UltraArmP1Socket/jog_increment_angle,UltraArmP1Socket/jog_increment_coord,UltraArmP1Socket/laser_engraving_pause_time,UltraArmP1Socket/move_pause,UltraArmP1Socket/move_resume,UltraArmP1Socket/open,UltraArmP1Socket/play_gcode_file,UltraArmP1Socket/play_gcode_file_laser,UltraArmP1Socket/set_angle,UltraArmP1Socket/set_angles,";
            case 84: return ",UltraArmP1Socket/set_base_io_output,UltraArmP1Socket/set_collision_threshold,UltraArmP1Socket/set_color,UltraArmP1Socket/set_communication_baud_rate,UltraArmP1Socket/set_conveyor_control,UltraArmP1Socket/set_conveyor_stop,UltraArmP1Socket/set_coord,UltraArmP1Socket/set_coords,UltraArmP1Socket/set_digital_io_output,UltraArmP1Socket/set_end_button_disable,UltraArmP1Socket/set_end_button_enable,UltraArmP1Socket/set_gripper_angle,UltraArmP1Socket/set_gripper_enable_status,UltraArmP1Socket/set_gripper_parameter,UltraArmP1Socket/set_gripper_zero,UltraArmP1Socket/set_i2c_data,UltraArmP1Socket/set_jog_angle,UltraArmP1Socket/set_jog_coord,UltraArmP1Socket/set_joint_acc,UltraArmP1Socket/set_joint_enable,UltraArmP1Socket/set_joint_release,UltraArmP1Socket/set_modbus_mode,UltraArmP1Socket/set_preview_mode,UltraArmP1Socket/set_pump_state,UltraArmP1Socket/set_pwm_custom,UltraArmP1Socket/set_pwm_custom_mode,UltraArmP1Socket/set_pwm_laser,UltraArmP1Socket/set_pwm_laser_mode,UltraArmP1Socket/set_robot_id,UltraArmP1Socket/set_uart1_communication,UltraArmP1Socket/set_wifi_password,UltraArmP1Socket/set_zero_calibration,UltraArmP1Socket/stop,UltraArmP1Socket/update_encoder_data,ultraArm/close,ultraArm/get_angles_info,ultraArm/get_coords_info,ultraArm/get_gripper_angle,ultraArm/get_modify_version,ultraArm/get_radians_info,ultraArm/get_switch_state,ultraArm/get_system_value,ultraArm/get_system_version,ultraArm/go_zero,ultraArm/is_moving_end,ultraArm/open,ultraArm/play_gcode_file,ultraArm/power_on,ultraArm/release_all_servos,ultraArm/set_angle,ultraArm/set_angles,ultraArm/set_coord,ultraArm/set_coords,ultraArm/set_fan_state,ultraArm/set_gpio_state,ultraArm/set_gripper_release,ultraArm/set_gripper_state,ultraArm/set_gripper_zero,ultraArm/set_init_pose,ultraArm/set_jog_angle,";
            case 85: return ",ultraArm/set_jog_coord,ultraArm/set_jog_stop,ultraArm/set_mode,ultraArm/set_pwm,ultraArm/set_radians,ultraArm/set_speed_mode,ultraArm/set_system_value,ultraArm/sleep,ultraArm/sync,ultraArmP340/calibrate_joint,ultraArmP340/close,ultraArmP340/get_angles_info,ultraArmP340/get_calibrate_step,ultraArmP340/get_coords_info,ultraArmP340/get_gripper_angle,ultraArmP340/get_gripper_position,ultraArmP340/get_modify_version,ultraArmP340/get_radians_info,ultraArmP340/get_switch_state,ultraArmP340/get_system_value,ultraArmP340/get_system_version,ultraArmP340/go_zero,ultraArmP340/is_moving_end,ultraArmP340/open,ultraArmP340/play_gcode_file,ultraArmP340/power_on,ultraArmP340/release_all_servos,ultraArmP340/set_angle,ultraArmP340/set_angles,ultraArmP340/set_coord,ultraArmP340/set_coords,ultraArmP340/set_fan_state,ultraArmP340/set_gpio_state,ultraArmP340/set_gripper_close_position,ultraArmP340/set_gripper_release,ultraArmP340/set_gripper_state,ultraArmP340/set_gripper_zero,ultraArmP340/set_init_pose,ultraArmP340/set_jog_angle,ultraArmP340/set_jog_coord,ultraArmP340/set_jog_stop,ultraArmP340/set_mode,ultraArmP340/set_pwm,ultraArmP340/set_radians,ultraArmP340/set_speed_mode,ultraArmP340/set_system_value,ultraArmP340/sleep,ultraArmP340/sync,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",vendor_native,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 86; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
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
