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
            case 1: return ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,";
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
        for (int i = 0; i < 2; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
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
