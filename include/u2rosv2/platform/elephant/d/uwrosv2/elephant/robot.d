module uwrosv2.elephant.robot;
public import uwrosv2.elephant.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.elephant.v1";
enum uint DEFAULT_VERSION = 0u;
enum uint DEFAULT_PROFILE_ID = 4148910398u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 196;
enum size_t PROFILE_COUNT = 43;
enum size_t OFFICIAL_RECORD_COUNT = 196;
enum size_t OFFICIAL_CONSTANT_COUNT = 130;
enum size_t ROUTE_COUNT = 12161;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 2489;
enum size_t COMMAND_ROUTE_COUNT = 9672;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 5187;
enum uint PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8 = 782925785u;
enum uint PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8 = 3563145123u;
enum uint PROFILE_FOXY_0_0_0 = 3304424573u;
enum uint PROFILE_GALACTIC_0_0_0 = 1225428449u;
enum uint PROFILE_HUMBLE_0_0_0 = 4148910398u;
enum uint PROFILE_KINETIC_0_1_0 = 1374060347u;
enum uint PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0 = 2753158050u;
enum uint PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0 = 2809703971u;
enum uint PROFILE_MELODIC_0_1_0 = 1459073557u;
enum uint PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0 = 148827975u;
enum uint PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0 = 3305684269u;
enum uint PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0 = 2289636462u;
enum uint PROFILE_MERCURY_ROS_B3_URDF_0_1_0 = 875340020u;
enum uint PROFILE_MERCURY_ROS_NOETIC_0_1_0 = 4077659809u;
enum uint PROFILE_MERCURY_ROS2_GALACTIC_0_4_0 = 4051266936u;
enum uint PROFILE_MERCURY_ROS2_HUMBLE_0_4_0 = 3464990267u;
enum uint PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0 = 602633830u;
enum uint PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0 = 1480564859u;
enum uint PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0 = 299372540u;
enum uint PROFILE_MERCURY_X1_ROS_MAIN_0_0_0 = 2622385943u;
enum uint PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0 = 1583069327u;
enum uint PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0 = 443897365u;
enum uint PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0 = 3393296063u;
enum uint PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0 = 260174315u;
enum uint PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0 = 2807653249u;
enum uint PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0 = 3482657466u;
enum uint PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0 = 2967575275u;
enum uint PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0 = 399070286u;
enum uint PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0 = 935576441u;
enum uint PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0 = 546306549u;
enum uint PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0 = 3918935422u;
enum uint PROFILE_MYCOBOT_ROS_MAIN_0_1_0 = 3617122478u;
enum uint PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0 = 1888427280u;
enum uint PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0 = 879517379u;
enum uint PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0 = 1417966139u;
enum uint PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0 = 1926881405u;
enum uint PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0 = 3790711514u;
enum uint PROFILE_MYCOBOTCPP_0_1_0 = 1639922216u;
enum uint PROFILE_MYCOBOTCPPLIB_0_1_0 = 2147288709u;
enum uint PROFILE_NOETIC_0_1_0 = 2368934880u;
enum uint PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0 = 212718355u;
enum uint PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0 = 229950999u;
enum uint PROFILE_PYMYCOBOT_4_0_8 = 1033834955u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE = 5037111u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 55792468u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 109156463u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS = 145367230u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS = 157271548u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE = 168723548u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST = 176616262u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST = 214978139u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE = 261204871u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS = 308118490u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS = 327691582u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST = 416174258u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE = 440929000u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE = 450967154u;
enum uint WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT = 479875479u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL = 506028302u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK = 535818194u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS = 555584940u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE = 579217124u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 580424234u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE = 580881132u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 596435974u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST = 637163484u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES = 700372822u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST = 721356334u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST = 847181767u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS = 922071188u;
enum uint WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE = 967100605u;
enum uint WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE = 969946829u;
enum uint WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE = 1016417540u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES = 1032338600u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT = 1046650220u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 1071209689u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE = 1162984669u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS = 1182040095u;
enum uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE = 1220869993u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 1226658743u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST = 1246978503u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1274783880u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1286097572u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST = 1300397763u;
enum uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
enum uint WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST = 1307126391u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST = 1322957997u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 1360475183u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1409825137u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST = 1439191275u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION = 1455395032u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES = 1460201143u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT = 1462963354u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE = 1527306314u;
enum uint WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST = 1542884315u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE = 1560982298u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST = 1576972918u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE = 1689970867u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS = 1725199954u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST = 1874193474u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1876347320u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS = 1886886619u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD = 1954036294u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1954815329u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST = 1966688278u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 1982816841u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR = 1995036703u;
enum uint WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP = 1997750961u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 2051093813u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS = 2096198265u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 2139638007u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE = 2153295648u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS = 2179536925u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST = 2207300121u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE = 2311254100u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS = 2321069758u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES = 2355810268u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST = 2383249296u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST = 2393101565u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE = 2434527927u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING = 2452646660u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 2510118489u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES = 2516481625u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS = 2647259087u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE = 2684665432u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME = 2744139905u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE = 2797724334u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE = 2809439338u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS = 2820294552u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE = 2829282394u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES = 2832608085u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST = 2847822176u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES = 2858166427u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST = 2865629755u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE = 2867151386u;
enum uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST = 2922973129u;
enum uint WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE = 2932879065u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST = 3040239174u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES = 3208041128u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE = 3229189854u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE = 3253657309u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3285729848u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE = 3312670193u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS = 3326974057u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3327095647u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX = 3386229266u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE = 3396304275u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT = 3480724124u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS = 3558315859u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3563937236u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST = 3602290253u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES = 3604868255u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY = 3626744857u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST = 3678509857u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE = 3723650349u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS = 3746500269u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY = 3753745686u;
enum uint WIRE_TYPE_STD_MSGS_MSG_EMPTY = 3773208729u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST = 3781210670u;
enum uint WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST = 3788024103u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST = 3849109079u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION = 3915608917u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 3957317228u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST = 3961850521u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3969836324u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE = 3994481159u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES = 4044597332u;
enum uint WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE = 4044927344u;
enum uint WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST = 4051798020u;
enum uint WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST = 4097660428u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE = 4113859415u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES = 4164861030u;
enum uint WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE = 4191487779u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE = 4194697145u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT = 4195229743u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER = 4203326197u;
enum uint WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 4207309064u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE = 4280250994u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
enum int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED = 2;
enum int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK = 0;
enum int CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT = 1;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT = -30;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE = -22;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE = -25;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED = -4;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH = -29;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE = 99999;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE = -21;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED = -14;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION = -12;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID = -27;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS = -13;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS = -16;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME = -15;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME = -18;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN = -2;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME = -19;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE = -17;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE = -3;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION = -31;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED = -1;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED = -7;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE = -23;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE = -24;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID = -26;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION = -10;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS = -11;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS = 1;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT = -6;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA = -5;
enum int CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE = -28;
enum int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR = 1;
enum int CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES = 0;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX = 128;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING = 256;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS = 512;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP = 32;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE = 2;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS = 4;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS = 1;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS = 64;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY = 16;
enum int CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES = 8;
enum int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X = 2;
enum int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y = 1;
enum int CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D = 7;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE = 4;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE = 6;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D = 9;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D = 8;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS = 5;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN = 4;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP = 5;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11;
enum int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN = 1;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[5] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,controller_manager_msgs/msg/ChainConnection,controller_manager_msgs/msg/ControllerState,controller_manager_msgs/srv/ListControllers_Request,controller_manager_msgs/srv/ListControllers_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,mecharm_interfaces/msg/MecharmAngles,mecharm_interfaces/msg/MecharmCoords,mecharm_interfaces/msg/MecharmGripperStatus,mecharm_interfaces/msg/MecharmPumpStatus,mecharm_interfaces/msg/MecharmSetAngles,mecharm_interfaces/msg/MecharmSetCoords,mecharm_interfaces/srv/GetAngles_Request,mecharm_interfaces/srv/GetAngles_Response,mecharm_interfaces/srv/GetCoords_Request,mecharm_interfaces/srv/GetCoords_Response,mecharm_interfaces/srv/GripperStatus_Request,",
        ",mecharm_interfaces/srv/GripperStatus_Response,mecharm_interfaces/srv/PumpStatus_Request,mecharm_interfaces/srv/PumpStatus_Response,mecharm_interfaces/srv/SetAngles_Request,mecharm_interfaces/srv/SetAngles_Response,mecharm_interfaces/srv/SetCoords_Request,mecharm_interfaces/srv/SetCoords_Response,moveit_msgs/msg/AllowedCollisionEntry,moveit_msgs/msg/AllowedCollisionMatrix,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/BoundingVolume,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/ConstraintEvalResult,moveit_msgs/msg/Constraints,moveit_msgs/msg/ContactInformation,moveit_msgs/msg/CostSource,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/JointConstraint,moveit_msgs/msg/LinkPadding,moveit_msgs/msg/LinkScale,moveit_msgs/msg/MoveItErrorCodes,moveit_msgs/msg/ObjectColor,moveit_msgs/msg/OrientationConstraint,moveit_msgs/msg/PlanningScene,moveit_msgs/msg/PlanningSceneComponents,moveit_msgs/msg/PlanningSceneWorld,moveit_msgs/msg/PositionConstraint,moveit_msgs/msg/PositionIKRequest,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,moveit_msgs/msg/VisibilityConstraint,moveit_msgs/srv/ApplyPlanningScene_Request,moveit_msgs/srv/ApplyPlanningScene_Response,moveit_msgs/srv/GetPlanningScene_Request,moveit_msgs/srv/GetPlanningScene_Response,moveit_msgs/srv/GetPositionIK_Request,moveit_msgs/srv/GetPositionIK_Response,moveit_msgs/srv/GetStateValidity_Request,moveit_msgs/srv/GetStateValidity_Response,mycobot_interfaces/msg/MycobotAngles,mycobot_interfaces/msg/MycobotCoords,mycobot_interfaces/msg/MycobotGripperStatus,mycobot_interfaces/msg/MycobotPumpStatus,mycobot_interfaces/msg/MycobotSetAngles,mycobot_interfaces/msg/MycobotSetCoords,mycobot_interfaces/srv/GetAngles_Request,mycobot_interfaces/srv/GetAngles_Response,mycobot_interfaces/srv/GetCoords_Request,",
        ",mycobot_interfaces/srv/GetCoords_Response,mycobot_interfaces/srv/GripperStatus_Request,mycobot_interfaces/srv/GripperStatus_Response,mycobot_interfaces/srv/PumpStatus_Request,mycobot_interfaces/srv/PumpStatus_Response,mycobot_interfaces/srv/SetAngles_Request,mycobot_interfaces/srv/SetAngles_Response,mycobot_interfaces/srv/SetCoords_Request,mycobot_interfaces/srv/SetCoords_Response,mycobot_pro450_interfaces/msg/MycobotAngles,mycobot_pro450_interfaces/msg/MycobotCoords,mycobot_pro450_interfaces/msg/MycobotGripperStatus,mycobot_pro450_interfaces/msg/MycobotSetAngles,mycobot_pro450_interfaces/msg/MycobotSetCoords,mycobot_pro450_interfaces/srv/GetAngles_Request,mycobot_pro450_interfaces/srv/GetAngles_Response,mycobot_pro450_interfaces/srv/GetCoords_Request,mycobot_pro450_interfaces/srv/GetCoords_Response,mycobot_pro450_interfaces/srv/GetGripperValue_Request,mycobot_pro450_interfaces/srv/GetGripperValue_Response,mycobot_pro450_interfaces/srv/GripperStatus_Request,mycobot_pro450_interfaces/srv/GripperStatus_Response,mycobot_pro450_interfaces/srv/SetAngles_Request,mycobot_pro450_interfaces/srv/SetAngles_Response,mycobot_pro450_interfaces/srv/SetCoords_Request,mycobot_pro450_interfaces/srv/SetCoords_Response,mycobotpro450_gazeboros2/srv/Pro450Rpc_Request,mycobotpro450_gazeboros2/srv/Pro450Rpc_Response,mycobotpro630_gazeboros2/srv/Pro630Rpc_Request,mycobotpro630_gazeboros2/srv/Pro630Rpc_Response,mypalletizer_interfaces/msg/MypalAngles,mypalletizer_interfaces/msg/MypalCoords,mypalletizer_interfaces/msg/MypalGripperStatus,mypalletizer_interfaces/msg/MypalPumpStatus,mypalletizer_interfaces/msg/MypalSetAngles,mypalletizer_interfaces/msg/MypalSetCoords,mypalletizer_interfaces/srv/GetAngles_Request,mypalletizer_interfaces/srv/GetAngles_Response,",
        ",mypalletizer_interfaces/srv/GetCoords_Request,mypalletizer_interfaces/srv/GetCoords_Response,mypalletizer_interfaces/srv/GripperStatus_Request,mypalletizer_interfaces/srv/GripperStatus_Response,mypalletizer_interfaces/srv/PumpStatus_Request,mypalletizer_interfaces/srv/PumpStatus_Response,mypalletizer_interfaces/srv/SetAngles_Request,mypalletizer_interfaces/srv/SetAngles_Response,mypalletizer_interfaces/srv/SetCoords_Request,mypalletizer_interfaces/srv/SetCoords_Response,object_recognition_msgs/msg/ObjectType,octomap_msgs/msg/Octomap,octomap_msgs/msg/OctomapWithPose,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Bool,std_msgs/msg/ColorRGBA,std_msgs/msg/Empty,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/Empty_Request,std_srvs/srv/Empty_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,ultraarm_p1_interfaces/msg/MycobotAngles,ultraarm_p1_interfaces/msg/MycobotCoords,ultraarm_p1_interfaces/msg/MycobotGripperStatus,ultraarm_p1_interfaces/msg/MycobotSetAngles,ultraarm_p1_interfaces/msg/MycobotSetCoords,ultraarm_p1_interfaces/srv/GetAngles_Request,ultraarm_p1_interfaces/srv/GetAngles_Response,ultraarm_p1_interfaces/srv/GetCoords_Request,ultraarm_p1_interfaces/srv/GetCoords_Response,ultraarm_p1_interfaces/srv/GetGripperValue_Request,",
        ",ultraarm_p1_interfaces/srv/GetGripperValue_Response,ultraarm_p1_interfaces/srv/GripperStatus_Request,ultraarm_p1_interfaces/srv/GripperStatus_Response,ultraarm_p1_interfaces/srv/SetAngles_Request,ultraarm_p1_interfaces/srv/SetAngles_Response,ultraarm_p1_interfaces/srv/SetCoords_Request,ultraarm_p1_interfaces/srv/SetCoords_Response,unique_identifier_msgs/msg/UUID,visualization_msgs/msg/InteractiveMarker,visualization_msgs/msg/InteractiveMarkerControl,visualization_msgs/msg/InteractiveMarkerFeedback,visualization_msgs/msg/InteractiveMarkerPose,visualization_msgs/msg/InteractiveMarkerUpdate,visualization_msgs/msg/Marker,visualization_msgs/msg/MenuEntry,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_digital_input,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/battery_status,/binding/agv_pro_msgs_msg_AGVProStatus,/binding/agv_pro_msgs_msg_FollowerPoint,/binding/cartographer_ros_msgs_msg_BagfileProgress,/binding/cartographer_ros_msgs_msg_HistogramBucket,/binding/cartographer_ros_msgs_msg_LandmarkEntry,"
    ];
    static immutable string[1] cmd = [
        ",/get_digital_input,/navigate_to_pose/_action/get_result,/robot1/navigate_through_poses/_action/get_result,/get_angles,/binding/agv_pro_msgs_srv_GetDigitalInput,/binding/agv_pro_msgs_srv_SetDigitalOutput,/binding/agv_pro_msgs_srv_SetLedColor,/binding/agv_pro_msgs_srv_SetLedMode,/binding/cartographer_ros_msgs_srv_FinishTrajectory,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_elephant_version();
    uint uwrosv2_d_plat_elephant_profile();
    uint uwrosv2_d_plat_elephant_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_elephant_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_elephant_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_elephant_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_elephant_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_elephant_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[3] wire;
    private size_t[3] positions;
    private size_t wireSize;
    bool status;
    byte pin1;
    byte pin2;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.status = true;
        rec.pin1 = -1;
        rec.pin2 = 2;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_status(data, rec.status, &rec.positions[0])) return false;
        if (!read_pin1(data, rec.pin1, &rec.positions[1])) return false;
        if (!read_pin2(data, rec.pin2, &rec.positions[2])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 0;
        outBuf[at0] = status ? cast(ubyte)1 : cast(ubyte)0;
        size_t at1 = wireSize ? positions[1] : 1;
        outBuf[at1] = cast(ubyte)pin1;
        size_t at2 = wireSize ? positions[2] : 2;
        outBuf[at2] = cast(ubyte)pin2;
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_elephant_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_elephant_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_elephant_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[3] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 100u;
enum int MYCOBOT_POWER_OFF = 0;
enum int MYCOBOT_POWER_ON = 1;
enum int MYCOBOT_SERVO_FOCUS_ALL = 7;
enum int MYCOBOT_GRIPPER_OPEN = 0;
enum int MYCOBOT_GRIPPER_CLOSE = 1;
enum int MYARM_PUMP_OFF = 0;
enum int MYARM_PUMP_ON = 1;
enum int MYCOBOT_FRESH_MODE_RT = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct MyCobotPowerModeCmd {
    enum int MAGIC = 1464994305;
    int powerOnBit;
    int freshModeCode;
    int servoFocusBit;
    int baudPresetCode;
    int rgbLedCode;
    @nogc nothrow static MyCobotPowerModeCmd sample() {
        MyCobotPowerModeCmd r;
        r.powerOnBit = 1;
        r.freshModeCode = 1;
        r.servoFocusBit = 1;
        r.baudPresetCode = 2;
        r.rgbLedCode = 2;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (powerOnBit < 0 || powerOnBit > 1) return false;
        if (freshModeCode < 0 || freshModeCode > 1) return false;
        if (servoFocusBit < 0 || servoFocusBit > 1) return false;
        if (baudPresetCode < 0 || baudPresetCode > 4) return false;
        if (rgbLedCode < 0 || rgbLedCode > 7) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, powerOnBit);
        wrosWriteI32Le(outBuf, 8, freshModeCode);
        wrosWriteI32Le(outBuf, 12, servoFocusBit);
        wrosWriteI32Le(outBuf, 16, baudPresetCode);
        wrosWriteI32Le(outBuf, 20, rgbLedCode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MyCobotPowerModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.powerOnBit = wrosReadI32Le(data, 4);
        outRec.freshModeCode = wrosReadI32Le(data, 8);
        outRec.servoFocusBit = wrosReadI32Le(data, 12);
        outRec.baudPresetCode = wrosReadI32Le(data, 16);
        outRec.rgbLedCode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MyCobotAnglesSpeedCmd {
    enum int MAGIC = 1464994306;
    int servoId;
    int coordMode;
    int angleMdeg;
    int speedPct;
    int interpMode;
    @nogc nothrow static MyCobotAnglesSpeedCmd sample() {
        MyCobotAnglesSpeedCmd r;
        r.servoId = 1;
        r.coordMode = 0;
        r.angleMdeg = 30000;
        r.speedPct = 50;
        r.interpMode = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (servoId < 1 || servoId > 7) return false;
        if (coordMode < 0 || coordMode > 2) return false;
        if (angleMdeg < -175000 || angleMdeg > 175000) return false;
        if (speedPct < 1 || speedPct > 100) return false;
        if (interpMode < 0 || interpMode > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, servoId);
        wrosWriteI32Le(outBuf, 8, coordMode);
        wrosWriteI32Le(outBuf, 12, angleMdeg);
        wrosWriteI32Le(outBuf, 16, speedPct);
        wrosWriteI32Le(outBuf, 20, interpMode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MyCobotAnglesSpeedCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.servoId = wrosReadI32Le(data, 4);
        outRec.coordMode = wrosReadI32Le(data, 8);
        outRec.angleMdeg = wrosReadI32Le(data, 12);
        outRec.speedPct = wrosReadI32Le(data, 16);
        outRec.interpMode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MyCobotGripperIoCmd {
    enum int MAGIC = 1464994307;
    int gripperStateCode;
    int gripperValueU8;
    int gripperSpeedPct;
    int pumpEnableBit;
    int pinIoMask;
    @nogc nothrow static MyCobotGripperIoCmd sample() {
        MyCobotGripperIoCmd r;
        r.gripperStateCode = 1;
        r.gripperValueU8 = 45;
        r.gripperSpeedPct = 60;
        r.pumpEnableBit = 1;
        r.pinIoMask = 3;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gripperStateCode < 0 || gripperStateCode > 1) return false;
        if (gripperValueU8 < 0 || gripperValueU8 > 100) return false;
        if (gripperSpeedPct < 1 || gripperSpeedPct > 100) return false;
        if (pumpEnableBit < 0 || pumpEnableBit > 1) return false;
        if (pinIoMask < 0 || pinIoMask > 15) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gripperStateCode);
        wrosWriteI32Le(outBuf, 8, gripperValueU8);
        wrosWriteI32Le(outBuf, 12, gripperSpeedPct);
        wrosWriteI32Le(outBuf, 16, pumpEnableBit);
        wrosWriteI32Le(outBuf, 20, pinIoMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MyCobotGripperIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gripperStateCode = wrosReadI32Le(data, 4);
        outRec.gripperValueU8 = wrosReadI32Le(data, 8);
        outRec.gripperSpeedPct = wrosReadI32Le(data, 12);
        outRec.pumpEnableBit = wrosReadI32Le(data, 16);
        outRec.pinIoMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MyCobotStatusTelemetry {
    enum int MAGIC = 1464994308;
    int powerStatusBit;
    int pumpActiveBit;
    int measAngleMdeg;
    int servoTempMc;
    int errorFlagWord;
    @nogc nothrow static MyCobotStatusTelemetry sample() {
        MyCobotStatusTelemetry r;
        r.powerStatusBit = 1;
        r.pumpActiveBit = 1;
        r.measAngleMdeg = 29950;
        r.servoTempMc = 36500;
        r.errorFlagWord = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (powerStatusBit < 0 || powerStatusBit > 1) return false;
        if (pumpActiveBit < 0 || pumpActiveBit > 1) return false;
        if (measAngleMdeg < -175000 || measAngleMdeg > 175000) return false;
        if (servoTempMc < 0 || servoTempMc > 85000) return false;
        if (errorFlagWord < 0 || errorFlagWord > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, powerStatusBit);
        wrosWriteI32Le(outBuf, 8, pumpActiveBit);
        wrosWriteI32Le(outBuf, 12, measAngleMdeg);
        wrosWriteI32Le(outBuf, 16, servoTempMc);
        wrosWriteI32Le(outBuf, 20, errorFlagWord);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out MyCobotStatusTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.powerStatusBit = wrosReadI32Le(data, 4);
        outRec.pumpActiveBit = wrosReadI32Le(data, 8);
        outRec.measAngleMdeg = wrosReadI32Le(data, 12);
        outRec.servoTempMc = wrosReadI32Le(data, 16);
        outRec.errorFlagWord = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct MyCobotPowerServoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint powerOnAndEnableFreshMode(ref const MyCobotPowerModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MyCobotJointAnglesClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendJointAngles(ref const MyCobotAnglesSpeedCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MyCobotGripperPumpClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint controlGripperAndPump(ref const MyCobotGripperIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct MyCobotStatusTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodePumpAndServoState(ref const MyCobotStatusTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "mycobot_pro/mycobotpro450_gazebo/config/mycobot_pro_450_force_gripper.urdf";
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "";
enum string MUJOCO_ACTUATION = "urdf-joint-effort";
enum size_t MUJOCO_NQ = 12;
enum size_t MUJOCO_NV = 12;
enum size_t MUJOCO_NU = 0;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[2] chunks = [
        ",ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port,",
        ",CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",vendor_native,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
