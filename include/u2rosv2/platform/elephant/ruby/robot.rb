require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.elephant.v1".freeze
  DEFAULT_VERSION = 0
  DEFAULT_PROFILE_ID = 4148910398
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 43
  WIRE_TYPE_COUNT = 196
  OFFICIAL_RECORD_COUNT = 196
  OFFICIAL_CONSTANT_COUNT = 130
  ROUTE_COUNT = 12161
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 2489
  COMMAND_ROUTE_COUNT = 9672
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 5187
  OPERATIONS = [
    "elephant.version", "elephant.profile", "elephant.wire.decode", "elephant.wire.encode",
    "elephant.feedback.submit", "elephant.feedback.take", "elephant.command.submit", "elephant.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8" => 782925785, "PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8" => 3563145123, "PROFILE_FOXY_0_0_0" => 3304424573, "PROFILE_GALACTIC_0_0_0" => 1225428449,
    "PROFILE_HUMBLE_0_0_0" => 4148910398, "PROFILE_KINETIC_0_1_0" => 1374060347, "PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0" => 2753158050, "PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0" => 2809703971,
    "PROFILE_MELODIC_0_1_0" => 1459073557, "PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0" => 148827975, "PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0" => 3305684269, "PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0" => 2289636462,
    "PROFILE_MERCURY_ROS_B3_URDF_0_1_0" => 875340020, "PROFILE_MERCURY_ROS_NOETIC_0_1_0" => 4077659809, "PROFILE_MERCURY_ROS2_GALACTIC_0_4_0" => 4051266936, "PROFILE_MERCURY_ROS2_HUMBLE_0_4_0" => 3464990267,
    "PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0" => 602633830, "PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0" => 1480564859, "PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0" => 299372540, "PROFILE_MERCURY_X1_ROS_MAIN_0_0_0" => 2622385943,
    "PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0" => 1583069327, "PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0" => 443897365, "PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0" => 3393296063, "PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0" => 260174315,
    "PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0" => 2807653249, "PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0" => 3482657466, "PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0" => 2967575275, "PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0" => 399070286,
    "PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0" => 935576441, "PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0" => 546306549, "PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0" => 3918935422, "PROFILE_MYCOBOT_ROS_MAIN_0_1_0" => 3617122478,
    "PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0" => 1888427280, "PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0" => 879517379, "PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0" => 1417966139, "PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0" => 1926881405,
    "PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0" => 3790711514, "PROFILE_MYCOBOTCPP_0_1_0" => 1639922216, "PROFILE_MYCOBOTCPPLIB_0_1_0" => 2147288709, "PROFILE_NOETIC_0_1_0" => 2368934880,
    "PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0" => 212718355, "PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0" => 229950999, "PROFILE_PYMYCOBOT_4_0_8" => 1033834955
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE" => 5037111, "WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE" => 28441470, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 55792468, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" => 109156463,
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS" => 145367230, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS" => 157271548, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE" => 168723548,
    "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST" => 176616262, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 214978139, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162,
    "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE" => 261204871, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS" => 308118490, "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS" => 327691582, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
    "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST" => 416174258, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE" => 440929000, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE" => 450967154, "WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE" => 457600839,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT" => 479875479, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL" => 506028302, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK" => 535818194, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS" => 555584940,
    "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE" => 579217124, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 580424234, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE" => 580881132, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 596435974,
    "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST" => 637163484, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES" => 700372822, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST" => 721356334,
    "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST" => 847181767, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS" => 922071188, "WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE" => 967100605,
    "WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE" => 969946829, "WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE" => 1016417540, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES" => 1032338600, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER" => 1039484123,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT" => 1046650220, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 1071209689, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE" => 1162984669, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS" => 1182040095, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121,
    "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE" => 1220869993, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" => 1226658743, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST" => 1246978503, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 1274783880,
    "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1286097572, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST" => 1300397763, "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382, "WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST" => 1307126391,
    "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST" => 1322957997, "WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT" => 1358257962, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 1360475183, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1409825137, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST" => 1439191275, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION" => 1455395032,
    "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES" => 1460201143, "WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT" => 1462963354, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE" => 1527306314,
    "WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST" => 1542884315, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE" => 1560982298, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST" => 1576972918,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE" => 1689970867, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE" => 1706268826, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS" => 1725199954,
    "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" => 1731710282, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST" => 1874193474, "WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 1876347320, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS" => 1886886619,
    "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE" => 1928177903, "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD" => 1954036294, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1954815329, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE" => 1958916600,
    "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST" => 1966688278, "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST" => 1969367320, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" => 1982816841, "WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR" => 1995036703,
    "WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP" => 1997750961, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" => 2051093813, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021,
    "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS" => 2096198265, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 2139638007,
    "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE" => 2153295648, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS" => 2179536925, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST" => 2207300121,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE" => 2311254100, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS" => 2321069758, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES" => 2355810268,
    "WIRE_TYPE_SHAPE_MSGS_MSG_MESH" => 2377203833, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE" => 2382950438, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST" => 2383249296, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST" => 2393101565,
    "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST" => 2434480433, "WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE" => 2434527927, "WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING" => 2452646660, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 2510118489,
    "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES" => 2516481625, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS" => 2647259087, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE" => 2684665432, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME" => 2744139905, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT" => 2766414990,
    "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE" => 2797724334, "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE" => 2809439338, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS" => 2820294552,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE" => 2829282394, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES" => 2832608085, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST" => 2847822176, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" => 2848275800,
    "WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" => 2849356969, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES" => 2858166427, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST" => 2865629755, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE" => 2867151386,
    "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST" => 2922973129, "WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE" => 2932879065, "WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY" => 2960653970,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_STD_MSGS_MSG_COLORRGBA" => 3005912773, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST" => 3040239174, "WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE" => 3059935537,
    "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352, "WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE" => 3186201064, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES" => 3208041128, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE" => 3229189854,
    "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE" => 3253657309, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 3285729848, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE" => 3312670193, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS" => 3326974057,
    "WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 3327095647, "WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX" => 3386229266, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE" => 3396304275, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY" => 3463828636,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT" => 3480724124, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
    "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS" => 3558315859, "WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 3563937236, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST" => 3602290253, "WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES" => 3604868255,
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY" => 3626744857, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST" => 3678509857, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE" => 3723650349, "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE" => 3724410228,
    "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS" => 3746500269, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY" => 3753745686,
    "WIRE_TYPE_STD_MSGS_MSG_EMPTY" => 3773208729, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST" => 3781210670, "WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST" => 3788024103, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST" => 3849109079,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION" => 3915608917, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 3957317228, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST" => 3961850521, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 3969836324,
    "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE" => 3994481159, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES" => 4044597332, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE" => 4044927344,
    "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST" => 4051798020, "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST" => 4097660428, "WIRE_TYPE_SHAPE_MSGS_MSG_PLANE" => 4102875366, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE" => 4113859415, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES" => 4164861030, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE" => 4191487779, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE" => 4194697145,
    "WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT" => 4195229743, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER" => 4203326197, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 4207309064, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE" => 4280250994
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
    "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
    "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT" => 1, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT" => 2,
    "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD" => 0, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND" => 2, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE" => 3, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE" => 1,
    "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED" => 2, "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK" => 0, "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT" => 1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT" => -30,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE" => -22, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE" => -25, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED" => -4, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH" => -29,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE" => 99999, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE" => -21, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED" => -14, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION" => -12,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID" => -27, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS" => -13, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS" => -16, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME" => -15,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME" => -18, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN" => -2, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME" => -19, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE" => -17,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE" => -3, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION" => -31, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED" => -1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED" => -7,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE" => -23, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE" => -24, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID" => -26, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION" => -10,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS" => -11, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS" => 1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT" => -6, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA" => -5,
    "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE" => -28, "CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR" => 1, "CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES" => 0, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX" => 128,
    "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING" => 256, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS" => 512, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP" => 32, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE" => 2,
    "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS" => 4, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS" => 1, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS" => 64, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY" => 16,
    "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES" => 8, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X" => 2, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y" => 1, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z" => 0,
    "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z" => 2,
    "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE" => 4, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER" => 3,
    "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM" => 5, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT" => 0,
    "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE" => 2, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED" => 1,
    "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU" => 1, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D" => 7, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS" => 3,
    "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE" => 4, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE" => 6, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D" => 9, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE" => 0,
    "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D" => 8, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS" => 5, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK" => 3,
    "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN" => 4, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP" => 5,
    "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE" => 1, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE" => 1, "CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD" => 0,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE" => 1, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST" => 6, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER" => 3,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE" => 2, "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL" => 3, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST" => 5, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP" => 4,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE" => 10, "CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS" => 8, "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE" => 2,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST" => 7, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING" => 9, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST" => 11, "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK" => 0,
    "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH" => 2, "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN" => 1
  }.freeze
  OFFICIAL_RECORDS = [
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
    "control_msgs/msg/JointTolerance", "controller_manager_msgs/msg/ChainConnection", "controller_manager_msgs/msg/ControllerState", "controller_manager_msgs/srv/ListControllers_Request",
    "controller_manager_msgs/srv/ListControllers_Response", "controller_manager_msgs/srv/SwitchController_Request", "controller_manager_msgs/srv/SwitchController_Response", "geometry_msgs/msg/Point",
    "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/Vector3", "geometry_msgs/msg/Wrench", "mecharm_interfaces/msg/MecharmAngles", "mecharm_interfaces/msg/MecharmCoords",
    "mecharm_interfaces/msg/MecharmGripperStatus", "mecharm_interfaces/msg/MecharmPumpStatus", "mecharm_interfaces/msg/MecharmSetAngles", "mecharm_interfaces/msg/MecharmSetCoords",
    "mecharm_interfaces/srv/GetAngles_Request", "mecharm_interfaces/srv/GetAngles_Response", "mecharm_interfaces/srv/GetCoords_Request", "mecharm_interfaces/srv/GetCoords_Response",
    "mecharm_interfaces/srv/GripperStatus_Request", "mecharm_interfaces/srv/GripperStatus_Response", "mecharm_interfaces/srv/PumpStatus_Request", "mecharm_interfaces/srv/PumpStatus_Response",
    "mecharm_interfaces/srv/SetAngles_Request", "mecharm_interfaces/srv/SetAngles_Response", "mecharm_interfaces/srv/SetCoords_Request", "mecharm_interfaces/srv/SetCoords_Response",
    "moveit_msgs/msg/AllowedCollisionEntry", "moveit_msgs/msg/AllowedCollisionMatrix", "moveit_msgs/msg/AttachedCollisionObject", "moveit_msgs/msg/BoundingVolume",
    "moveit_msgs/msg/CollisionObject", "moveit_msgs/msg/ConstraintEvalResult", "moveit_msgs/msg/Constraints", "moveit_msgs/msg/ContactInformation",
    "moveit_msgs/msg/CostSource", "moveit_msgs/msg/DisplayTrajectory", "moveit_msgs/msg/JointConstraint", "moveit_msgs/msg/LinkPadding",
    "moveit_msgs/msg/LinkScale", "moveit_msgs/msg/MoveItErrorCodes", "moveit_msgs/msg/ObjectColor", "moveit_msgs/msg/OrientationConstraint",
    "moveit_msgs/msg/PlanningScene", "moveit_msgs/msg/PlanningSceneComponents", "moveit_msgs/msg/PlanningSceneWorld", "moveit_msgs/msg/PositionConstraint",
    "moveit_msgs/msg/PositionIKRequest", "moveit_msgs/msg/RobotState", "moveit_msgs/msg/RobotTrajectory", "moveit_msgs/msg/VisibilityConstraint",
    "moveit_msgs/srv/ApplyPlanningScene_Request", "moveit_msgs/srv/ApplyPlanningScene_Response", "moveit_msgs/srv/GetPlanningScene_Request", "moveit_msgs/srv/GetPlanningScene_Response",
    "moveit_msgs/srv/GetPositionIK_Request", "moveit_msgs/srv/GetPositionIK_Response", "moveit_msgs/srv/GetStateValidity_Request", "moveit_msgs/srv/GetStateValidity_Response",
    "mycobot_interfaces/msg/MycobotAngles", "mycobot_interfaces/msg/MycobotCoords", "mycobot_interfaces/msg/MycobotGripperStatus", "mycobot_interfaces/msg/MycobotPumpStatus",
    "mycobot_interfaces/msg/MycobotSetAngles", "mycobot_interfaces/msg/MycobotSetCoords", "mycobot_interfaces/srv/GetAngles_Request", "mycobot_interfaces/srv/GetAngles_Response",
    "mycobot_interfaces/srv/GetCoords_Request", "mycobot_interfaces/srv/GetCoords_Response", "mycobot_interfaces/srv/GripperStatus_Request", "mycobot_interfaces/srv/GripperStatus_Response",
    "mycobot_interfaces/srv/PumpStatus_Request", "mycobot_interfaces/srv/PumpStatus_Response", "mycobot_interfaces/srv/SetAngles_Request", "mycobot_interfaces/srv/SetAngles_Response",
    "mycobot_interfaces/srv/SetCoords_Request", "mycobot_interfaces/srv/SetCoords_Response", "mycobot_pro450_interfaces/msg/MycobotAngles", "mycobot_pro450_interfaces/msg/MycobotCoords",
    "mycobot_pro450_interfaces/msg/MycobotGripperStatus", "mycobot_pro450_interfaces/msg/MycobotSetAngles", "mycobot_pro450_interfaces/msg/MycobotSetCoords", "mycobot_pro450_interfaces/srv/GetAngles_Request",
    "mycobot_pro450_interfaces/srv/GetAngles_Response", "mycobot_pro450_interfaces/srv/GetCoords_Request", "mycobot_pro450_interfaces/srv/GetCoords_Response", "mycobot_pro450_interfaces/srv/GetGripperValue_Request",
    "mycobot_pro450_interfaces/srv/GetGripperValue_Response", "mycobot_pro450_interfaces/srv/GripperStatus_Request", "mycobot_pro450_interfaces/srv/GripperStatus_Response", "mycobot_pro450_interfaces/srv/SetAngles_Request",
    "mycobot_pro450_interfaces/srv/SetAngles_Response", "mycobot_pro450_interfaces/srv/SetCoords_Request", "mycobot_pro450_interfaces/srv/SetCoords_Response", "mycobotpro450_gazeboros2/srv/Pro450Rpc_Request",
    "mycobotpro450_gazeboros2/srv/Pro450Rpc_Response", "mycobotpro630_gazeboros2/srv/Pro630Rpc_Request", "mycobotpro630_gazeboros2/srv/Pro630Rpc_Response", "mypalletizer_interfaces/msg/MypalAngles",
    "mypalletizer_interfaces/msg/MypalCoords", "mypalletizer_interfaces/msg/MypalGripperStatus", "mypalletizer_interfaces/msg/MypalPumpStatus", "mypalletizer_interfaces/msg/MypalSetAngles",
    "mypalletizer_interfaces/msg/MypalSetCoords", "mypalletizer_interfaces/srv/GetAngles_Request", "mypalletizer_interfaces/srv/GetAngles_Response", "mypalletizer_interfaces/srv/GetCoords_Request",
    "mypalletizer_interfaces/srv/GetCoords_Response", "mypalletizer_interfaces/srv/GripperStatus_Request", "mypalletizer_interfaces/srv/GripperStatus_Response", "mypalletizer_interfaces/srv/PumpStatus_Request",
    "mypalletizer_interfaces/srv/PumpStatus_Response", "mypalletizer_interfaces/srv/SetAngles_Request", "mypalletizer_interfaces/srv/SetAngles_Response", "mypalletizer_interfaces/srv/SetCoords_Request",
    "mypalletizer_interfaces/srv/SetCoords_Response", "object_recognition_msgs/msg/ObjectType", "octomap_msgs/msg/Octomap", "octomap_msgs/msg/OctomapWithPose",
    "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/GetParameters_Request", "rcl_interfaces/srv/GetParameters_Response", "sensor_msgs/msg/CompressedImage",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/JointState", "sensor_msgs/msg/MultiDOFJointState", "shape_msgs/msg/Mesh",
    "shape_msgs/msg/MeshTriangle", "shape_msgs/msg/Plane", "shape_msgs/msg/SolidPrimitive", "std_msgs/msg/Bool",
    "std_msgs/msg/ColorRGBA", "std_msgs/msg/Empty", "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header",
    "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "std_msgs/msg/String", "std_srvs/srv/Empty_Request",
    "std_srvs/srv/Empty_Response", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory",
    "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "ultraarm_p1_interfaces/msg/MycobotAngles", "ultraarm_p1_interfaces/msg/MycobotCoords", "ultraarm_p1_interfaces/msg/MycobotGripperStatus",
    "ultraarm_p1_interfaces/msg/MycobotSetAngles", "ultraarm_p1_interfaces/msg/MycobotSetCoords", "ultraarm_p1_interfaces/srv/GetAngles_Request", "ultraarm_p1_interfaces/srv/GetAngles_Response",
    "ultraarm_p1_interfaces/srv/GetCoords_Request", "ultraarm_p1_interfaces/srv/GetCoords_Response", "ultraarm_p1_interfaces/srv/GetGripperValue_Request", "ultraarm_p1_interfaces/srv/GetGripperValue_Response",
    "ultraarm_p1_interfaces/srv/GripperStatus_Request", "ultraarm_p1_interfaces/srv/GripperStatus_Response", "ultraarm_p1_interfaces/srv/SetAngles_Request", "ultraarm_p1_interfaces/srv/SetAngles_Response",
    "ultraarm_p1_interfaces/srv/SetCoords_Request", "ultraarm_p1_interfaces/srv/SetCoords_Response", "unique_identifier_msgs/msg/UUID", "visualization_msgs/msg/InteractiveMarker",
    "visualization_msgs/msg/InteractiveMarkerControl", "visualization_msgs/msg/InteractiveMarkerFeedback", "visualization_msgs/msg/InteractiveMarkerPose", "visualization_msgs/msg/InteractiveMarkerUpdate",
    "visualization_msgs/msg/Marker", "visualization_msgs/msg/MenuEntry", "visualization_msgs/msg/MeshFile", "visualization_msgs/msg/UVCoordinate"
  ].freeze
  ROUTES = [
    "/battery_status", "/binding/agv_pro_msgs_msg_AGVProStatus", "/binding/agv_pro_msgs_msg_FollowerPoint", "/binding/cartographer_ros_msgs_msg_BagfileProgress",
    "/binding/cartographer_ros_msgs_msg_HistogramBucket", "/binding/cartographer_ros_msgs_msg_LandmarkEntry", "/get_digital_input", "/navigate_to_pose/_action/get_result",
    "/robot1/navigate_through_poses/_action/get_result", "/get_digital_input", "/get_angles", "/binding/agv_pro_msgs_srv_GetDigitalInput",
    "/binding/agv_pro_msgs_srv_SetDigitalOutput", "/binding/agv_pro_msgs_srv_SetLedColor", "/binding/agv_pro_msgs_srv_SetLedMode", "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/battery_status" => 'feedback',
    "/binding/agv_pro_msgs_msg_AGVProStatus" => 'feedback',
    "/binding/agv_pro_msgs_msg_FollowerPoint" => 'feedback',
    "/binding/cartographer_ros_msgs_msg_BagfileProgress" => 'feedback',
    "/binding/cartographer_ros_msgs_msg_HistogramBucket" => 'feedback',
    "/binding/cartographer_ros_msgs_msg_LandmarkEntry" => 'feedback',
    "/get_digital_input" => 'command',
    "/navigate_to_pose/_action/get_result" => 'command',
    "/robot1/navigate_through_poses/_action/get_result" => 'command',
    "/get_angles" => 'command',
    "/binding/agv_pro_msgs_srv_GetDigitalInput" => 'command',
    "/binding/agv_pro_msgs_srv_SetDigitalOutput" => 'command',
    "/binding/agv_pro_msgs_srv_SetLedColor" => 'command',
    "/binding/agv_pro_msgs_srv_SetLedMode" => 'command',
    "/binding/cartographer_ros_msgs_srv_FinishTrajectory" => 'command',
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [1, 255, 2].freeze
  RECORD_FIELDS = [
    { name: :status, num: 0, idx: 0, off: 0, w: 1, big: false, sample: [1] },
    { name: :pin1, num: 1, idx: 0, off: 1, w: 1, big: false, sample: [255] },
    { name: :pin2, num: 2, idx: 0, off: 2, w: 1, big: false, sample: [2] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 0, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("elephant.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("elephant.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("elephant.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("elephant.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("elephant.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("elephant.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("elephant.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("elephant.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 100
  MYCOBOT_POWER_OFF = 0
  MYCOBOT_POWER_ON = 1
  MYCOBOT_SERVO_FOCUS_ALL = 7
  MYCOBOT_GRIPPER_OPEN = 0
  MYCOBOT_GRIPPER_CLOSE = 1
  MYARM_PUMP_OFF = 0
  MYARM_PUMP_ON = 1
  MYCOBOT_FRESH_MODE_RT = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class MyCobotPowerModeCmd
    MAGIC = 1464994305
    attr_accessor :power_on_bit, :fresh_mode_code, :servo_focus_bit, :baud_preset_code, :rgb_led_code
    def initialize(power_on_bit = 1, fresh_mode_code = 1, servo_focus_bit = 1, baud_preset_code = 2, rgb_led_code = 2)
      @power_on_bit = power_on_bit; @fresh_mode_code = fresh_mode_code; @servo_focus_bit = servo_focus_bit; @baud_preset_code = baud_preset_code; @rgb_led_code = rgb_led_code
    end
    def self.sample; new; end
    def validate?
      @power_on_bit.is_a?(Integer) && @power_on_bit >= 0 && @power_on_bit <= 1 && @fresh_mode_code.is_a?(Integer) && @fresh_mode_code >= 0 && @fresh_mode_code <= 1 && @servo_focus_bit.is_a?(Integer) && @servo_focus_bit >= 0 && @servo_focus_bit <= 1 && @baud_preset_code.is_a?(Integer) && @baud_preset_code >= 0 && @baud_preset_code <= 4 && @rgb_led_code.is_a?(Integer) && @rgb_led_code >= 0 && @rgb_led_code <= 7
    end
    def encode
      return nil unless validate?
      [1, 10, 82, 87, (@power_on_bit & 0xff), ((@power_on_bit >> 8) & 0xff), ((@power_on_bit >> 16) & 0xff), ((@power_on_bit >> 24) & 0xff), (@fresh_mode_code & 0xff), ((@fresh_mode_code >> 8) & 0xff), ((@fresh_mode_code >> 16) & 0xff), ((@fresh_mode_code >> 24) & 0xff), (@servo_focus_bit & 0xff), ((@servo_focus_bit >> 8) & 0xff), ((@servo_focus_bit >> 16) & 0xff), ((@servo_focus_bit >> 24) & 0xff), (@baud_preset_code & 0xff), ((@baud_preset_code >> 8) & 0xff), ((@baud_preset_code >> 16) & 0xff), ((@baud_preset_code >> 24) & 0xff), (@rgb_led_code & 0xff), ((@rgb_led_code >> 8) & 0xff), ((@rgb_led_code >> 16) & 0xff), ((@rgb_led_code >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MyCobotAnglesSpeedCmd
    MAGIC = 1464994306
    attr_accessor :servo_id, :coord_mode, :angle_mdeg, :speed_pct, :interp_mode
    def initialize(servo_id = 1, coord_mode = 0, angle_mdeg = 30000, speed_pct = 50, interp_mode = 0)
      @servo_id = servo_id; @coord_mode = coord_mode; @angle_mdeg = angle_mdeg; @speed_pct = speed_pct; @interp_mode = interp_mode
    end
    def self.sample; new; end
    def validate?
      @servo_id.is_a?(Integer) && @servo_id >= 1 && @servo_id <= 7 && @coord_mode.is_a?(Integer) && @coord_mode >= 0 && @coord_mode <= 2 && @angle_mdeg.is_a?(Integer) && @angle_mdeg >= -175000 && @angle_mdeg <= 175000 && @speed_pct.is_a?(Integer) && @speed_pct >= 1 && @speed_pct <= 100 && @interp_mode.is_a?(Integer) && @interp_mode >= 0 && @interp_mode <= 1
    end
    def encode
      return nil unless validate?
      [2, 10, 82, 87, (@servo_id & 0xff), ((@servo_id >> 8) & 0xff), ((@servo_id >> 16) & 0xff), ((@servo_id >> 24) & 0xff), (@coord_mode & 0xff), ((@coord_mode >> 8) & 0xff), ((@coord_mode >> 16) & 0xff), ((@coord_mode >> 24) & 0xff), (@angle_mdeg & 0xff), ((@angle_mdeg >> 8) & 0xff), ((@angle_mdeg >> 16) & 0xff), ((@angle_mdeg >> 24) & 0xff), (@speed_pct & 0xff), ((@speed_pct >> 8) & 0xff), ((@speed_pct >> 16) & 0xff), ((@speed_pct >> 24) & 0xff), (@interp_mode & 0xff), ((@interp_mode >> 8) & 0xff), ((@interp_mode >> 16) & 0xff), ((@interp_mode >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MyCobotGripperIoCmd
    MAGIC = 1464994307
    attr_accessor :gripper_state_code, :gripper_value_u8, :gripper_speed_pct, :pump_enable_bit, :pin_io_mask
    def initialize(gripper_state_code = 1, gripper_value_u8 = 45, gripper_speed_pct = 60, pump_enable_bit = 1, pin_io_mask = 3)
      @gripper_state_code = gripper_state_code; @gripper_value_u8 = gripper_value_u8; @gripper_speed_pct = gripper_speed_pct; @pump_enable_bit = pump_enable_bit; @pin_io_mask = pin_io_mask
    end
    def self.sample; new; end
    def validate?
      @gripper_state_code.is_a?(Integer) && @gripper_state_code >= 0 && @gripper_state_code <= 1 && @gripper_value_u8.is_a?(Integer) && @gripper_value_u8 >= 0 && @gripper_value_u8 <= 100 && @gripper_speed_pct.is_a?(Integer) && @gripper_speed_pct >= 1 && @gripper_speed_pct <= 100 && @pump_enable_bit.is_a?(Integer) && @pump_enable_bit >= 0 && @pump_enable_bit <= 1 && @pin_io_mask.is_a?(Integer) && @pin_io_mask >= 0 && @pin_io_mask <= 15
    end
    def encode
      return nil unless validate?
      [3, 10, 82, 87, (@gripper_state_code & 0xff), ((@gripper_state_code >> 8) & 0xff), ((@gripper_state_code >> 16) & 0xff), ((@gripper_state_code >> 24) & 0xff), (@gripper_value_u8 & 0xff), ((@gripper_value_u8 >> 8) & 0xff), ((@gripper_value_u8 >> 16) & 0xff), ((@gripper_value_u8 >> 24) & 0xff), (@gripper_speed_pct & 0xff), ((@gripper_speed_pct >> 8) & 0xff), ((@gripper_speed_pct >> 16) & 0xff), ((@gripper_speed_pct >> 24) & 0xff), (@pump_enable_bit & 0xff), ((@pump_enable_bit >> 8) & 0xff), ((@pump_enable_bit >> 16) & 0xff), ((@pump_enable_bit >> 24) & 0xff), (@pin_io_mask & 0xff), ((@pin_io_mask >> 8) & 0xff), ((@pin_io_mask >> 16) & 0xff), ((@pin_io_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MyCobotStatusTelemetry
    MAGIC = 1464994308
    attr_accessor :power_status_bit, :pump_active_bit, :meas_angle_mdeg, :servo_temp_mc, :error_flag_word
    def initialize(power_status_bit = 1, pump_active_bit = 1, meas_angle_mdeg = 29950, servo_temp_mc = 36500, error_flag_word = 0)
      @power_status_bit = power_status_bit; @pump_active_bit = pump_active_bit; @meas_angle_mdeg = meas_angle_mdeg; @servo_temp_mc = servo_temp_mc; @error_flag_word = error_flag_word
    end
    def self.sample; new; end
    def validate?
      @power_status_bit.is_a?(Integer) && @power_status_bit >= 0 && @power_status_bit <= 1 && @pump_active_bit.is_a?(Integer) && @pump_active_bit >= 0 && @pump_active_bit <= 1 && @meas_angle_mdeg.is_a?(Integer) && @meas_angle_mdeg >= -175000 && @meas_angle_mdeg <= 175000 && @servo_temp_mc.is_a?(Integer) && @servo_temp_mc >= 0 && @servo_temp_mc <= 85000 && @error_flag_word.is_a?(Integer) && @error_flag_word >= 0 && @error_flag_word <= 255
    end
    def encode
      return nil unless validate?
      [4, 10, 82, 87, (@power_status_bit & 0xff), ((@power_status_bit >> 8) & 0xff), ((@power_status_bit >> 16) & 0xff), ((@power_status_bit >> 24) & 0xff), (@pump_active_bit & 0xff), ((@pump_active_bit >> 8) & 0xff), ((@pump_active_bit >> 16) & 0xff), ((@pump_active_bit >> 24) & 0xff), (@meas_angle_mdeg & 0xff), ((@meas_angle_mdeg >> 8) & 0xff), ((@meas_angle_mdeg >> 16) & 0xff), ((@meas_angle_mdeg >> 24) & 0xff), (@servo_temp_mc & 0xff), ((@servo_temp_mc >> 8) & 0xff), ((@servo_temp_mc >> 16) & 0xff), ((@servo_temp_mc >> 24) & 0xff), (@error_flag_word & 0xff), ((@error_flag_word >> 8) & 0xff), ((@error_flag_word >> 16) & 0xff), ((@error_flag_word >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MyCobotPowerServoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def power_on_and_enable_fresh_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MyCobotJointAnglesClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_joint_angles(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MyCobotGripperPumpClient
    def initialize(client); @client = client; @next_seq = 1; end
    def control_gripper_and_pump(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MyCobotStatusTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_pump_and_servo_state(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 12
  MUJOCO_NV = 12
  MUJOCO_NU = 0
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "ChassisControl/close" => true,
    "ChassisControl/get_base_version" => true,
    "ChassisControl/get_power_voltage" => true,
    "ChassisControl/get_ultrasonic_value" => true,
    "ChassisControl/go_back" => true,
    "ChassisControl/go_straight" => true,
    "ChassisControl/open" => true,
    "ChassisControl/set_color" => true,
    "ChassisControl/stop" => true,
    "ChassisControl/turn_left" => true,
    "ChassisControl/turn_right" => true,
    "CommandGenerator/check_python_version" => true,
    "CommandGenerator/crc_check" => true,
    "CommandGenerator/focus_all_servos" => true,
    "CommandGenerator/focus_servo" => true,
    "CommandGenerator/get_angles" => true,
    "CommandGenerator/get_basic_input" => true,
    "CommandGenerator/get_basic_version" => true,
    "CommandGenerator/get_coords" => true,
    "CommandGenerator/get_digital_input" => true,
    "CommandGenerator/get_encoder" => true,
    "CommandGenerator/get_encoders" => true,
    "CommandGenerator/get_error_information" => true,
    "CommandGenerator/get_joint_max_angle" => true,
    "CommandGenerator/get_joint_min_angle" => true,
    "CommandGenerator/get_servo_data" => true,
    "CommandGenerator/get_ssid_pwd" => true,
    "CommandGenerator/get_system_version" => true,
    "CommandGenerator/get_tof_distance" => true,
    "CommandGenerator/is_all_servo_enable" => true,
    "CommandGenerator/is_in_position" => true,
    "CommandGenerator/is_moving" => true,
    "CommandGenerator/is_paused" => true,
    "CommandGenerator/is_power_on" => true,
    "CommandGenerator/is_servo_enable" => true,
    "CommandGenerator/jog_angle" => true,
    "CommandGenerator/jog_coord" => true,
    "CommandGenerator/jog_increment" => true,
    "CommandGenerator/joint_brake" => true,
    "CommandGenerator/pause" => true,
    "CommandGenerator/power_off" => true,
    "CommandGenerator/power_on" => true,
    "CommandGenerator/release_all_servos" => true,
    "CommandGenerator/release_servo" => true,
    "CommandGenerator/resume" => true,
    "CommandGenerator/send_angle" => true,
    "CommandGenerator/send_angles" => true,
    "CommandGenerator/send_coord" => true,
    "CommandGenerator/send_coords" => true,
    "CommandGenerator/set_basic_output" => true,
    "CommandGenerator/set_color" => true,
    "CommandGenerator/set_digital_output" => true,
    "CommandGenerator/set_encoder" => true,
    "CommandGenerator/set_encoders" => true,
    "CommandGenerator/set_encoders_drag" => true,
    "CommandGenerator/set_gripper_calibration" => true,
    "CommandGenerator/set_gripper_state" => true,
    "CommandGenerator/set_gripper_value" => true,
    "CommandGenerator/set_server_port" => true,
    "CommandGenerator/set_servo_calibration" => true,
    "CommandGenerator/set_servo_data" => true,
    "CommandGenerator/set_ssid_pwd" => true,
    "CommandGenerator/stop" => true,
    "ConveyorAPI/close" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "vendor_native" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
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
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
