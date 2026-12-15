# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for elephant.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/elephant/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.elephant.v1"
wros_default_version <- 0
wros_default_profile_id <- 4148910398
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 43L
wros_wire_type_count <- 196L
wros_official_record_count <- 196L
wros_official_constant_count <- 130L
wros_route_count <- 12161L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 2489L
wros_command_route_count <- 9672L
wros_rt_op_count <- 0L
wros_native_method_count <- 5187L
wros_operations <- c(
  "elephant.version", "elephant.profile", "elephant.wire.decode", "elephant.wire.encode",
  "elephant.feedback.submit", "elephant.feedback.take", "elephant.command.submit", "elephant.command.result"
)
wros_profiles <- list(
  PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8 = 782925785, PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8 = 3563145123, PROFILE_FOXY_0_0_0 = 3304424573, PROFILE_GALACTIC_0_0_0 = 1225428449,
  PROFILE_HUMBLE_0_0_0 = 4148910398, PROFILE_KINETIC_0_1_0 = 1374060347, PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0 = 2753158050, PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0 = 2809703971,
  PROFILE_MELODIC_0_1_0 = 1459073557, PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0 = 148827975, PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0 = 3305684269, PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0 = 2289636462,
  PROFILE_MERCURY_ROS_B3_URDF_0_1_0 = 875340020, PROFILE_MERCURY_ROS_NOETIC_0_1_0 = 4077659809, PROFILE_MERCURY_ROS2_GALACTIC_0_4_0 = 4051266936, PROFILE_MERCURY_ROS2_HUMBLE_0_4_0 = 3464990267,
  PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0 = 602633830, PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0 = 1480564859, PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0 = 299372540, PROFILE_MERCURY_X1_ROS_MAIN_0_0_0 = 2622385943,
  PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0 = 1583069327, PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0 = 443897365, PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0 = 3393296063, PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0 = 260174315,
  PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0 = 2807653249, PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0 = 3482657466, PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0 = 2967575275, PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0 = 399070286,
  PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0 = 935576441, PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0 = 546306549, PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0 = 3918935422, PROFILE_MYCOBOT_ROS_MAIN_0_1_0 = 3617122478,
  PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0 = 1888427280, PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0 = 879517379, PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0 = 1417966139, PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0 = 1926881405,
  PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0 = 3790711514, PROFILE_MYCOBOTCPP_0_1_0 = 1639922216, PROFILE_MYCOBOTCPPLIB_0_1_0 = 2147288709, PROFILE_NOETIC_0_1_0 = 2368934880,
  PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0 = 212718355, PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0 = 229950999, PROFILE_PYMYCOBOT_4_0_8 = 1033834955
)
wros_wire_types <- list(
  WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE = 5037111, WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 55792468, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 109156463,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS = 145367230, WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS = 157271548, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE = 168723548,
  WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST = 176616262, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST = 214978139, WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162,
  WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE = 261204871, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS = 308118490, WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS = 327691582, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
  WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST = 416174258, WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE = 440929000, WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE = 450967154, WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839,
  WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT = 479875479, WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL = 506028302, WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK = 535818194, WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS = 555584940,
  WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE = 579217124, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 580424234, WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE = 580881132, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 596435974,
  WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST = 637163484, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851, WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES = 700372822, WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST = 721356334,
  WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST = 847181767, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS = 922071188, WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE = 967100605,
  WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE = 969946829, WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE = 1016417540, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES = 1032338600, WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123,
  WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT = 1046650220, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 1071209689, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE = 1162984669, WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS = 1182040095, WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
  WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE = 1220869993, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 1226658743, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST = 1246978503, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1274783880,
  WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1286097572, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST = 1300397763, WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382, WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST = 1307126391,
  WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST = 1322957997, WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 1360475183, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1409825137, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST = 1439191275, WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION = 1455395032,
  WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES = 1460201143, WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT = 1462963354, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE = 1527306314,
  WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST = 1542884315, WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE = 1560982298, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST = 1576972918,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE = 1689970867, WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS = 1725199954,
  WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST = 1874193474, WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 1876347320, WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS = 1886886619,
  WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903, WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD = 1954036294, WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST = 1954815329, WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600,
  WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST = 1966688278, WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST = 1982816841, WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR = 1995036703,
  WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP = 1997750961, WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE = 2051093813, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
  WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS = 2096198265, WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 2139638007,
  WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE = 2153295648, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS = 2179536925, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST = 2207300121,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202, WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE = 2311254100, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS = 2321069758, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES = 2355810268,
  WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833, WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST = 2383249296, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST = 2393101565,
  WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433, WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE = 2434527927, WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING = 2452646660, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE = 2510118489,
  WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES = 2516481625, WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS = 2647259087, WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE = 2684665432, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME = 2744139905, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990,
  WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE = 2797724334, WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE = 2809439338, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS = 2820294552,
  WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE = 2829282394, WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES = 2832608085, WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST = 2847822176, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800,
  WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969, WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES = 2858166427, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST = 2865629755, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE = 2867151386,
  WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST = 2922973129, WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE = 2932879065, WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862, WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773, WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST = 3040239174, WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537,
  WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352, WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064, WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES = 3208041128, WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE = 3229189854,
  WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE = 3253657309, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3285729848, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE = 3312670193, WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS = 3326974057,
  WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 3327095647, WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX = 3386229266, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE = 3396304275, WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636,
  WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT = 3480724124, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
  WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS = 3558315859, WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3563937236, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST = 3602290253, WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES = 3604868255,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY = 3626744857, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
  WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST = 3678509857, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE = 3723650349, WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445, WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS = 3746500269, WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY = 3753745686,
  WIRE_TYPE_STD_MSGS_MSG_EMPTY = 3773208729, WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST = 3781210670, WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST = 3788024103, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST = 3849109079,
  WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION = 3915608917, WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS = 3957317228, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST = 3961850521, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST = 3969836324,
  WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE = 3994481159, WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049, WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES = 4044597332, WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE = 4044927344,
  WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST = 4051798020, WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST = 4097660428, WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
  WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE = 4113859415, WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES = 4164861030, WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE = 4191487779, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE = 4194697145,
  WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT = 4195229743, WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER = 4203326197, WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE = 4207309064, WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE = 4280250994
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1L, CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2L,
  CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1L,
  CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED = 2L, CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK = 0L, CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT = 1L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT = -30L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE = -22L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE = -25L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED = -4L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH = -29L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE = 99999L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE = -21L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED = -14L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION = -12L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID = -27L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS = -13L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS = -16L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME = -15L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME = -18L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN = -2L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME = -19L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE = -17L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE = -3L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION = -31L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED = -1L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED = -7L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE = -23L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE = -24L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID = -26L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION = -10L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS = -11L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS = 1L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT = -6L, CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA = -5L,
  CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE = -28L, CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR = 1L, CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES = 0L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX = 128L,
  CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING = 256L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS = 512L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP = 32L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE = 2L,
  CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS = 4L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS = 1L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS = 64L, CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY = 16L,
  CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES = 8L, CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X = 2L, CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y = 1L, CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z = 0L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON = 2L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED = 1L,
  CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT = 0L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU = 1L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D = 7L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS = 3L,
  CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE = 4L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE = 6L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D = 9L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE = 0L,
  CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D = 8L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS = 5L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING = 2L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK = 3L,
  CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE = 0L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT = 2L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN = 4L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP = 5L,
  CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE = 1L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE = 0L, CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE = 1L, CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0L,
  CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0L, CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1L, CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6L, CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3L,
  CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2L, CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3L, CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5L, CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4L,
  CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10L, CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0L, CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8L, CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2L,
  CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7L, CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9L, CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11L, CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK = 0L,
  CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH = 2L, CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN = 1L
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/battery_status", "/binding/agv_pro_msgs_msg_AGVProStatus", "/binding/agv_pro_msgs_msg_FollowerPoint", "/binding/cartographer_ros_msgs_msg_BagfileProgress",
  "/binding/cartographer_ros_msgs_msg_HistogramBucket", "/binding/cartographer_ros_msgs_msg_LandmarkEntry", "/get_digital_input", "/navigate_to_pose/_action/get_result",
  "/robot1/navigate_through_poses/_action/get_result", "/get_digital_input", "/get_angles", "/binding/agv_pro_msgs_srv_GetDigitalInput",
  "/binding/agv_pro_msgs_srv_SetDigitalOutput", "/binding/agv_pro_msgs_srv_SetLedColor", "/binding/agv_pro_msgs_srv_SetLedMode", "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
)
wros_feedback_routes <- c(
  "/battery_status", "/binding/agv_pro_msgs_msg_AGVProStatus", "/binding/agv_pro_msgs_msg_FollowerPoint", "/binding/cartographer_ros_msgs_msg_BagfileProgress",
  "/binding/cartographer_ros_msgs_msg_HistogramBucket", "/binding/cartographer_ros_msgs_msg_LandmarkEntry"
)
wros_command_routes <- c(
  "/get_digital_input", "/navigate_to_pose/_action/get_result", "/robot1/navigate_through_poses/_action/get_result", "/get_angles",
  "/binding/agv_pro_msgs_srv_GetDigitalInput", "/binding/agv_pro_msgs_srv_SetDigitalOutput", "/binding/agv_pro_msgs_srv_SetLedColor", "/binding/agv_pro_msgs_srv_SetLedMode",
  "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
)
wros_rt_operations <- list(
)
.wros_make_set_env <- function(keys) { e <- new.env(hash = TRUE, parent = emptyenv()); for (k in keys) assign(k, TRUE, envir = e); e }
.wros_official_records_env <- .wros_make_set_env(wros_official_records)
.wros_routes_env <- .wros_make_set_env(wros_routes)
.wros_route_roles_env <- new.env(hash = TRUE, parent = emptyenv())
for (.k in wros_feedback_routes) assign(.k, 'feedback', envir = .wros_route_roles_env)
for (.k in wros_command_routes) assign(.k, 'command', envir = .wros_route_roles_env)
.wros_rt_op_env <- new.env(hash = TRUE, parent = emptyenv())
for (.nm in names(wros_rt_operations)) assign(.nm, wros_rt_operations[[.nm]], envir = .wros_rt_op_env)
.wros_key_ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
.wros_plat_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
.wros_plat_is_u64 <- function(v) .wros_plat_is_int(v) && v >= 0 && v <= 9007199254740991
.wros_plat_is_bytes <- function(b, min_len) { if (length(b) < min_len) return(FALSE); if (is.raw(b)) return(TRUE); is.numeric(b) && !is.logical(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255) }
wros_has_official_record <- function(name) if (.wros_key_ok(name)) exists(name, envir = .wros_official_records_env, inherits = FALSE) else FALSE
wros_has_route <- function(endpoint) if (.wros_key_ok(endpoint)) exists(endpoint, envir = .wros_routes_env, inherits = FALSE) else FALSE
wros_route_role <- function(endpoint) if (.wros_key_ok(endpoint)) get0(endpoint, envir = .wros_route_roles_env, inherits = FALSE, ifnotfound = NULL) else NULL
wros_agp_page_count <- function(total_len, page_cap) { if (!.wros_plat_is_u64(total_len) || total_len <= 0 || !.wros_plat_is_int(page_cap) || page_cap <= 0 || page_cap > 4294967295) return(0L); q <- trunc((as.numeric(total_len) - 1) / as.numeric(page_cap)) + 1; if (q <= 2147483647) as.integer(q) else q }
wros_rt_op_name <- function(type_id) { if (!.wros_plat_is_int(type_id)) return(NULL); get0(as.character(type_id), envir = .wros_rt_op_env, inherits = FALSE, ifnotfound = NULL) }
wros_agp_encode_page <- function(flags, total_len, page_offset, payload) {
  if (!.wros_plat_is_int(flags) || flags < 0 || flags > 4294967295 || !.wros_plat_is_u64(total_len) || !.wros_plat_is_int(page_offset) || page_offset < 0 || page_offset > 4294967295) return(NULL)
  if (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L)) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  if (as.numeric(page_offset) + as.numeric(plen) > as.numeric(total_len)) return(NULL)
  out <- integer(24L + plen)
  out[1] <- 65L; out[2] <- 71L; out[3] <- 80L; out[4] <- 1L
  v <- as.numeric(flags); for (i in 1:4) { out[4L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(total_len); for (i in 1:8) { out[8L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(page_offset); for (i in 1:4) { out[16L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(plen); for (i in 1:4) { out[20L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  if (plen > 0L) out[25L:(24L + plen)] <- as.integer(payload)
  out
}
wros_agp_decode_page <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 24L) || as.integer(frame[1]) != 65L || as.integer(frame[2]) != 71L || as.integer(frame[3]) != 80L || as.integer(frame[4]) != 1L) return(NULL)
  u32 <- function(idx) {
    s <- 0; m <- 1
    for (i in 0:3) { s <- s + as.numeric(frame[idx + i]) * m; m <- m * 256 }
    s
  }
  fl <- u32(5L); off <- u32(17L); pl <- u32(21L)
  tl <- 0; m <- 1; for (i in 0:7) { tl <- tl + as.numeric(frame[9L + i]) * m; m <- m * 256 }
  if ((24 + pl) != length(frame) || (off + pl) > tl) return(NULL)
  pay <- if (length(frame) > 24L) as.integer(frame[25L:length(frame)]) else integer(0)
  list(flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay)
}
wros_record_fields <- list(
  list(name = "status", num = 0L, idx = 0L, off = 1L, w = 1L, big = FALSE, sample = c(1L)),
  list(name = "pin1", num = 1L, idx = 0L, off = 2L, w = 1L, big = FALSE, sample = c(255L)),
  list(name = "pin2", num = 2L, idx = 0L, off = 3L, w = 1L, big = FALSE, sample = c(2L))
)

wros_sample_observation <- function() {
  rec <- list()
  for (f in wros_record_fields) rec[[f$name]] <- f$sample
  rec
}

wros_decode_observation <- function(data) {
  if (is.null(data)) return(NULL)
  n <- length(data)
  rec <- list()
  attr(rec, "wire") <- as.integer(data)
  for (f in wros_record_fields) {
    loc <- new.env(parent = emptyenv())
    v <- wros_project_bytes(data, n, 0L, f$num, f$idx, loc)
    if (is.null(v)) return(NULL)
    rec[[f$name]] <- v
    attr(rec, "positions")[[f$name]] <- as.list(loc)
  }
  rec
}

wros_encode_observation <- function(rec) {
  if (!is.list(rec)) return(NULL)
  out <- attr(rec, "wire"); if (is.null(out)) out <- as.integer(wros_sample_frame)
  for (f in wros_record_fields) {
    v <- rec[[f$name]]
    if (is.null(v) || length(v) != f$w) return(NULL)
    loc <- attr(rec, "positions")[[f$name]]; if (is.null(loc)) loc <- f
    for (k in seq_len(f$w)) {
      si <- if (loc$big) (f$w - k + 1L) else k
      out[loc$off + k - 1L] <- as.integer(v[si])
    }
  }
  out
}

wros_encode_command_envelope <- function(seq, payload) {
  if (!.wros_plat_is_u64(seq) || (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L))) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  out <- integer(8L + plen)
  s <- as.numeric(seq)
  for (i in 1:8) {
    out[i] <- as.integer(s %% 256)
    s <- floor(s / 256)
  }
  if (plen > 0L) out[9:(8L + plen)] <- as.integer(payload)
  out
}

wros_decode_feedback_envelope <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 8L)) return(NULL)
  seq <- 0
  mul <- 1
  for (i in 1:8) {
    seq <- seq + as.numeric(frame[i]) * mul
    mul <- mul * 256
  }
  payload <- if (length(frame) > 8L) as.integer(frame[9:length(frame)]) else integer(0)
  list(sequence = seq, payload = payload)
}

wros_robot_client <- function(memory_index = 0L, capability = 0, transport = NULL) {
  list(
    memory_index = memory_index,
    capability = capability,
    version = function() {
      if (!is.null(transport)) transport("elephant.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("elephant.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("elephant.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("elephant.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("elephant.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("elephant.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("elephant.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("elephant.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("elephant.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("elephant.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("elephant.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 6L
wros_domain_control_hz <- 100L
wros_domain_enums <- list(
  MYCOBOT_POWER_OFF = 0L, MYCOBOT_POWER_ON = 1L, MYCOBOT_SERVO_FOCUS_ALL = 7L, MYCOBOT_GRIPPER_OPEN = 0L, MYCOBOT_GRIPPER_CLOSE = 1L, MYARM_PUMP_OFF = 0L, MYARM_PUMP_ON = 1L, MYCOBOT_FRESH_MODE_RT = 1L
)
wros_write_i32_le <- function(v) {
  u <- as.numeric(v); if (u < 0) u <- u + 4294967296
  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))
}
wros_read_i32_le <- function(b, off) {
  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216
  if (u >= 2147483648) u <- u - 4294967296
  as.integer(u)
}
wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi
wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L
wros_my_cobot_power_mode_cmd_sample <- function() list(power_on_bit = 1L, fresh_mode_code = 1L, servo_focus_bit = 1L, baud_preset_code = 2L, rgb_led_code = 2L)
wros_my_cobot_power_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$power_on_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$fresh_mode_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$servo_focus_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$baud_preset_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$rgb_led_code, 0L, 7L)) return(FALSE)
  TRUE
}
wros_my_cobot_power_mode_cmd_encode <- function(r) {
  if (!wros_my_cobot_power_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994305), wros_write_i32_le(r$power_on_bit), wros_write_i32_le(r$fresh_mode_code), wros_write_i32_le(r$servo_focus_bit), wros_write_i32_le(r$baud_preset_code), wros_write_i32_le(r$rgb_led_code))
}
wros_my_cobot_power_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994305L) return(NULL)
  r <- list(power_on_bit = wros_read_i32_le(b, 5L), fresh_mode_code = wros_read_i32_le(b, 9L), servo_focus_bit = wros_read_i32_le(b, 13L), baud_preset_code = wros_read_i32_le(b, 17L), rgb_led_code = wros_read_i32_le(b, 21L))
  if (wros_my_cobot_power_mode_cmd_validate(r)) r else NULL
}
MyCobotPowerModeCmd <- list(sample = wros_my_cobot_power_mode_cmd_sample, validate = wros_my_cobot_power_mode_cmd_validate, encode = wros_my_cobot_power_mode_cmd_encode, decode = wros_my_cobot_power_mode_cmd_decode)
wros_my_cobot_angles_speed_cmd_sample <- function() list(servo_id = 1L, coord_mode = 0L, angle_mdeg = 30000L, speed_pct = 50L, interp_mode = 0L)
wros_my_cobot_angles_speed_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$servo_id, 1L, 7L)) return(FALSE)
  if (!wros_is_int_in(r$coord_mode, 0L, 2L)) return(FALSE)
  if (!wros_is_int_in(r$angle_mdeg, -175000L, 175000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$interp_mode, 0L, 1L)) return(FALSE)
  TRUE
}
wros_my_cobot_angles_speed_cmd_encode <- function(r) {
  if (!wros_my_cobot_angles_speed_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994306), wros_write_i32_le(r$servo_id), wros_write_i32_le(r$coord_mode), wros_write_i32_le(r$angle_mdeg), wros_write_i32_le(r$speed_pct), wros_write_i32_le(r$interp_mode))
}
wros_my_cobot_angles_speed_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994306L) return(NULL)
  r <- list(servo_id = wros_read_i32_le(b, 5L), coord_mode = wros_read_i32_le(b, 9L), angle_mdeg = wros_read_i32_le(b, 13L), speed_pct = wros_read_i32_le(b, 17L), interp_mode = wros_read_i32_le(b, 21L))
  if (wros_my_cobot_angles_speed_cmd_validate(r)) r else NULL
}
MyCobotAnglesSpeedCmd <- list(sample = wros_my_cobot_angles_speed_cmd_sample, validate = wros_my_cobot_angles_speed_cmd_validate, encode = wros_my_cobot_angles_speed_cmd_encode, decode = wros_my_cobot_angles_speed_cmd_decode)
wros_my_cobot_gripper_io_cmd_sample <- function() list(gripper_state_code = 1L, gripper_value_u8 = 45L, gripper_speed_pct = 60L, pump_enable_bit = 1L, pin_io_mask = 3L)
wros_my_cobot_gripper_io_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$gripper_state_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$gripper_value_u8, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$gripper_speed_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$pump_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$pin_io_mask, 0L, 15L)) return(FALSE)
  TRUE
}
wros_my_cobot_gripper_io_cmd_encode <- function(r) {
  if (!wros_my_cobot_gripper_io_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994307), wros_write_i32_le(r$gripper_state_code), wros_write_i32_le(r$gripper_value_u8), wros_write_i32_le(r$gripper_speed_pct), wros_write_i32_le(r$pump_enable_bit), wros_write_i32_le(r$pin_io_mask))
}
wros_my_cobot_gripper_io_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994307L) return(NULL)
  r <- list(gripper_state_code = wros_read_i32_le(b, 5L), gripper_value_u8 = wros_read_i32_le(b, 9L), gripper_speed_pct = wros_read_i32_le(b, 13L), pump_enable_bit = wros_read_i32_le(b, 17L), pin_io_mask = wros_read_i32_le(b, 21L))
  if (wros_my_cobot_gripper_io_cmd_validate(r)) r else NULL
}
MyCobotGripperIoCmd <- list(sample = wros_my_cobot_gripper_io_cmd_sample, validate = wros_my_cobot_gripper_io_cmd_validate, encode = wros_my_cobot_gripper_io_cmd_encode, decode = wros_my_cobot_gripper_io_cmd_decode)
wros_my_cobot_status_telemetry_sample <- function() list(power_status_bit = 1L, pump_active_bit = 1L, meas_angle_mdeg = 29950L, servo_temp_mc = 36500L, error_flag_word = 0L)
wros_my_cobot_status_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$power_status_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$pump_active_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$meas_angle_mdeg, -175000L, 175000L)) return(FALSE)
  if (!wros_is_int_in(r$servo_temp_mc, 0L, 85000L)) return(FALSE)
  if (!wros_is_int_in(r$error_flag_word, 0L, 255L)) return(FALSE)
  TRUE
}
wros_my_cobot_status_telemetry_encode <- function(r) {
  if (!wros_my_cobot_status_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994308), wros_write_i32_le(r$power_status_bit), wros_write_i32_le(r$pump_active_bit), wros_write_i32_le(r$meas_angle_mdeg), wros_write_i32_le(r$servo_temp_mc), wros_write_i32_le(r$error_flag_word))
}
wros_my_cobot_status_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994308L) return(NULL)
  r <- list(power_status_bit = wros_read_i32_le(b, 5L), pump_active_bit = wros_read_i32_le(b, 9L), meas_angle_mdeg = wros_read_i32_le(b, 13L), servo_temp_mc = wros_read_i32_le(b, 17L), error_flag_word = wros_read_i32_le(b, 21L))
  if (wros_my_cobot_status_telemetry_validate(r)) r else NULL
}
MyCobotStatusTelemetry <- list(sample = wros_my_cobot_status_telemetry_sample, validate = wros_my_cobot_status_telemetry_validate, encode = wros_my_cobot_status_telemetry_encode, decode = wros_my_cobot_status_telemetry_decode)
wros_new_my_cobot_power_servo_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$power_on_and_enable_fresh_mode <- function(cmd) {
    w <- wros_my_cobot_power_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
MyCobotPowerServoClient <- wros_new_my_cobot_power_servo_client
wros_new_my_cobot_joint_angles_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_joint_angles <- function(cmd) {
    w <- wros_my_cobot_angles_speed_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
MyCobotJointAnglesClient <- wros_new_my_cobot_joint_angles_client
wros_new_my_cobot_gripper_pump_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$control_gripper_and_pump <- function(cmd) {
    w <- wros_my_cobot_gripper_io_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
MyCobotGripperPumpClient <- wros_new_my_cobot_gripper_pump_client
wros_new_my_cobot_status_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_pump_and_servo_state <- function(cmd) {
    w <- wros_my_cobot_status_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
MyCobotStatusTelemetryClient <- wros_new_my_cobot_status_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 12L
wros_mujoco_nv <- 12L
wros_mujoco_nu <- 0L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',ChassisControl/close,ChassisControl/get_base_version,ChassisControl/get_power_voltage,ChassisControl/get_ultrasonic_value,ChassisControl/go_back,ChassisControl/go_straight,ChassisControl/open,ChassisControl/set_color,ChassisControl/stop,ChassisControl/turn_left,ChassisControl/turn_right,CommandGenerator/check_python_version,CommandGenerator/crc_check,CommandGenerator/focus_all_servos,CommandGenerator/focus_servo,CommandGenerator/get_angles,CommandGenerator/get_basic_input,CommandGenerator/get_basic_version,CommandGenerator/get_coords,CommandGenerator/get_digital_input,CommandGenerator/get_encoder,CommandGenerator/get_encoders,CommandGenerator/get_error_information,CommandGenerator/get_joint_max_angle,CommandGenerator/get_joint_min_angle,CommandGenerator/get_servo_data,CommandGenerator/get_ssid_pwd,CommandGenerator/get_system_version,CommandGenerator/get_tof_distance,CommandGenerator/is_all_servo_enable,CommandGenerator/is_in_position,CommandGenerator/is_moving,CommandGenerator/is_paused,CommandGenerator/is_power_on,CommandGenerator/is_servo_enable,CommandGenerator/jog_angle,CommandGenerator/jog_coord,CommandGenerator/jog_increment,CommandGenerator/joint_brake,CommandGenerator/pause,CommandGenerator/power_off,CommandGenerator/power_on,CommandGenerator/release_all_servos,CommandGenerator/release_servo,CommandGenerator/resume,CommandGenerator/send_angle,CommandGenerator/send_angles,CommandGenerator/send_coord,CommandGenerator/send_coords,CommandGenerator/set_basic_output,CommandGenerator/set_color,CommandGenerator/set_digital_output,CommandGenerator/set_encoder,CommandGenerator/set_encoders,CommandGenerator/set_encoders_drag,CommandGenerator/set_gripper_calibration,CommandGenerator/set_gripper_state,CommandGenerator/set_gripper_value,CommandGenerator/set_server_port,',
  ',CommandGenerator/set_servo_calibration,CommandGenerator/set_servo_data,CommandGenerator/set_ssid_pwd,CommandGenerator/stop,ConveyorAPI/close,'
)
wros_native_group_chunks <- c(
  ',vendor_native,'
)
.wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
.wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
wros_has_native_method <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_method_env, inherits = FALSE)
}
wros_has_native_group <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_group_env, inherits = FALSE)
}
wros_mujoco_submit_template_288 <- c(
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  8L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 19L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 112L, 111L, 115L, 105L, 116L,
  105L, 111L, 110L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 36L, 174L, 149L, 136L, 66L,
  81L, 32L, 232L, 249L, 128L, 106L, 124L, 177L, 103L, 119L, 153L, 177L, 76L, 231L, 217L, 21L,
  232L, 47L, 195L, 59L, 126L, 246L, 177L, 105L, 126L, 188L, 196L, 25L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 114L, 97L,
  100L, 105L, 97L, 110L, 46L, 108L, 111L, 103L, 105L, 99L, 97L, 108L, 32L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 221L, 100L, 142L, 193L, 224L, 11L, 176L, 172L, 99L, 68L, 14L, 33L,
  34L, 201L, 227L, 220L, 155L, 233L, 230L, 53L, 255L, 59L, 178L, 247L, 124L, 138L, 69L, 58L,
  32L, 4L, 170L, 36L, 16L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 115L, 105L, 109L, 117L,
  108L, 97L, 116L, 105L, 111L, 110L, 46L, 106L, 111L, 105L, 110L, 116L, 4L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 108L, 101L, 54L, 52L, 8L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L
)
wros_write_u64_le_into <- function(out, off1, v) {
  cur <- as.numeric(v)
  for (i in 0:7) {
    b <- cur %% 256
    out[off1 + i] <- as.integer(b)
    cur <- floor((cur - b) / 256)
  }
  out
}
wros_read_u64_le <- function(b, off1) {
  r <- 0; p <- 1
  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }
  r
}
wros_mrad_f64_le_bytes <- function(angle_mrad) {
  a <- as.numeric(angle_mrad)
  if (a == 0) return(rep(0L, 8L))
  sign <- if (a < 0) 1 else 0
  n <- abs(a); d <- 1000; e <- 0
  while (n >= d * 2) { d <- d * 2; e <- e + 1 }
  while (n < d) { n <- n * 2; e <- e - 1 }
  n <- n - d
  hi20 <- 0; mid16 <- 0; lo16 <- 0
  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }
  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {
    lo16 <- lo16 + 1
    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }
  }
  hi20_hi4 <- floor(hi20 / 65536)
  b45 <- hi20 %% 65536
  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))
}
wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991
wros_is_bytes_min <- function(b, min_len) {
  if (length(b) < min_len) return(FALSE)
  if (is.raw(b)) return(TRUE)
  if (!is.numeric(b) || is.logical(b)) return(FALSE)
  xs <- b[seq_len(min_len)]
  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)
}
wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)
wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {
  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)
  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)
  q <- trunc(num / 1000)
  if (q > 1000) return(1000L)
  if (q < -1000) return(-1000L)
  as.integer(q)
}
wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {
  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)
  out <- wros_mujoco_submit_template_288
  out <- wros_write_u64_le_into(out, 1L, seq)
  out <- wros_write_u64_le_into(out, 9L, deadline_ns)
  out <- wros_write_u64_le_into(out, 33L, seq)
  fb <- wros_mrad_f64_le_bytes(angle_mrad)
  out[257L:264L] <- fb
  out <- wros_write_u64_le_into(out, 281L, deadline_ns)
  out
}
wros_mujoco_decode_driver_result <- function(frame) {
  if (!wros_is_bytes_min(frame, 24L)) return(NULL)
  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))
}
