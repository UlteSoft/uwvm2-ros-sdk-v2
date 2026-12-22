require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1".freeze
  DEFAULT_VERSION = 512
  DEFAULT_PROFILE_ID = 2260725097
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 175
  WIRE_TYPE_COUNT = 120
  OFFICIAL_RECORD_COUNT = 120
  OFFICIAL_CONSTANT_COUNT = 103
  ROUTE_COUNT = 9280
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 416
  COMMAND_ROUTE_COUNT = 8864
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 1083
  OPERATIONS = [
    "hello_robot.version", "hello_robot.profile", "hello_robot.wire.decode", "hello_robot.wire.encode",
    "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_AI_CLIENT_0_3_3" => 2405034601, "PROFILE_BODY4_2026_10_21" => 2835648073, "PROFILE_BODY4_2026_10_21_2" => 3616106549, "PROFILE_BODY4_2026_11_2" => 3286626025,
    "PROFILE_BODY4_2026_5_12" => 3379923799, "PROFILE_BODY4_2026_5_14" => 3346368561, "PROFILE_BODY4_2026_5_27" => 3027740895, "PROFILE_BODY4_2026_6_25" => 2380396578,
    "PROFILE_BODY4_2026_7_2" => 1167398460, "PROFILE_BODY4_2026_7_3" => 1184176079, "PROFILE_BODY4_2026_7_31" => 448054490, "PROFILE_BODY4_2026_7_31_2" => 3991481450,
    "PROFILE_BODY4_2026_7_6" => 1100287984, "PROFILE_BODY4_2026_7_8" => 1335174650, "PROFILE_BODY4_2026_8_21" => 3828412948, "PROFILE_BODY4_2026_9_11" => 1713631142,
    "PROFILE_BODY4_2026_9_4" => 3448911468, "PROFILE_BODY_0_0_10" => 1124504142, "PROFILE_BODY_0_0_11" => 1141281761, "PROFILE_BODY_0_0_12" => 1090948904,
    "PROFILE_BODY_0_0_13" => 1107726523, "PROFILE_BODY_0_0_14" => 1191614618, "PROFILE_BODY_0_0_15" => 1208392237, "PROFILE_BODY_0_0_16" => 1158059380,
    "PROFILE_BODY_0_0_17" => 1174836999, "PROFILE_BODY_0_0_18" => 990283190, "PROFILE_BODY_0_0_19" => 1007060809, "PROFILE_BODY_0_0_20" => 3171123397,
    "PROFILE_BODY_0_0_21" => 3154345778, "PROFILE_BODY_0_0_22" => 3137568159, "PROFILE_BODY_0_0_23" => 3120790540, "PROFILE_BODY_0_0_24" => 3104012921,
    "PROFILE_BODY_0_0_25" => 3087235302, "PROFILE_BODY_0_0_26" => 3070457683, "PROFILE_BODY_0_0_4" => 2657044561, "PROFILE_BODY_0_0_5" => 2640266942,
    "PROFILE_BODY_0_0_7" => 2606711704, "PROFILE_BODY_0_0_8" => 2589934085, "PROFILE_BODY_0_0_9" => 2573156466, "PROFILE_BODY_0_1_0" => 2598640918,
    "PROFILE_BODY_0_1_1" => 2615418537, "PROFILE_BODY_0_1_10" => 18623195, "PROFILE_BODY_0_1_11" => 1845576, "PROFILE_BODY_0_1_11_DEV0" => 1017200027,
    "PROFILE_BODY_0_1_12" => 52178433, "PROFILE_BODY_0_1_12_DEV0" => 357549532, "PROFILE_BODY_0_1_12_DEV1" => 374327151, "PROFILE_BODY_0_1_12_DEV2" => 391104770,
    "PROFILE_BODY_0_1_12_DEV3" => 407882389, "PROFILE_BODY_0_1_12_DEV4" => 290439056, "PROFILE_BODY_0_1_12_DEV5" => 307216675, "PROFILE_BODY_0_1_12_DEV6" => 323994294,
    "PROFILE_BODY_0_1_13" => 35400814, "PROFILE_BODY_0_1_13_DEV0" => 2147842357, "PROFILE_BODY_0_1_14" => 85733671, "PROFILE_BODY_0_1_15" => 68956052,
    "PROFILE_BODY_0_1_16" => 119288909, "PROFILE_BODY_0_1_17" => 102511290, "PROFILE_BODY_0_1_18" => 4179369539, "PROFILE_BODY_0_1_19" => 4162591920,
    "PROFILE_BODY_0_1_2" => 2565085680, "PROFILE_BODY_0_1_20" => 1863616832, "PROFILE_BODY_0_1_21" => 1880394451, "PROFILE_BODY_0_1_22" => 1897172070,
    "PROFILE_BODY_0_1_3" => 2581863299, "PROFILE_BODY_0_1_4" => 2665751394, "PROFILE_BODY_0_1_4_DEV0" => 2864685761, "PROFILE_BODY_0_1_5_DEV0" => 1204040616,
    "PROFILE_BODY_0_1_5_DEV1" => 1220818235, "PROFILE_BODY_0_1_6" => 2632196156, "PROFILE_BODY_0_1_7" => 2648973775, "PROFILE_BODY_0_1_8" => 2732861870,
    "PROFILE_BODY_0_1_9" => 2749639489, "PROFILE_BODY_0_2_0" => 4156572231, "PROFILE_BODY_0_2_1" => 4139794612, "PROFILE_BODY_0_2_2" => 4190127469,
    "PROFILE_BODY_0_3_0" => 4046623584, "PROFILE_BODY_0_3_1" => 4063401203, "PROFILE_BODY_0_3_2" => 4080178822, "PROFILE_BODY_0_3_3" => 4096956441,
    "PROFILE_BODY_0_3_4" => 4113734060, "PROFILE_BODY_0_3_5_DEV0" => 2129521270, "PROFILE_BODY_0_3_5_DEV1" => 2146298889, "PROFILE_BODY_0_3_5_DEV2" => 2095966032,
    "PROFILE_BODY_0_4_0_DEV0" => 3325210828, "PROFILE_BODY_0_4_1_DEV0" => 3591179813, "PROFILE_BODY_0_4_10" => 451711434, "PROFILE_BODY_0_4_11" => 468489053,
    "PROFILE_BODY_0_4_12" => 418156196, "PROFILE_BODY_0_4_13" => 434933815, "PROFILE_BODY_0_4_14" => 384600958, "PROFILE_BODY_0_4_15" => 401378577,
    "PROFILE_BODY_0_4_16" => 351045720, "PROFILE_BODY_0_4_17" => 367823339, "PROFILE_BODY_0_4_18" => 317490482, "PROFILE_BODY_0_4_19" => 334268101,
    "PROFILE_BODY_0_4_2_DEV0" => 3842198554, "PROFILE_BODY_0_4_20" => 350898625, "PROFILE_BODY_0_4_21" => 334121006, "PROFILE_BODY_0_4_22" => 317343387,
    "PROFILE_BODY_0_4_23" => 300565768, "PROFILE_BODY_0_4_24" => 418009101, "PROFILE_BODY_0_4_25" => 401231482, "PROFILE_BODY_0_4_26" => 384453863,
    "PROFILE_BODY_0_4_27" => 367676244, "PROFILE_BODY_0_4_28" => 216677673, "PROFILE_BODY_0_4_29" => 199900054, "PROFILE_BODY_0_4_3_DEV0" => 4230998091,
    "PROFILE_BODY_0_4_30" => 250085816, "PROFILE_BODY_0_4_31" => 266863435, "PROFILE_BODY_0_4_32" => 283641054, "PROFILE_BODY_0_4_33" => 300418673,
    "PROFILE_BODY_0_4_4_DEV0" => 3353352464, "PROFILE_BODY_0_4_5_DEV0" => 3112599145, "PROFILE_BODY_0_4_6_DEV0" => 2921933998, "PROFILE_BODY_0_4_7_DEV0" => 3576216207,
    "PROFILE_BODY_0_4_8" => 3322798713, "PROFILE_BODY_0_4_9" => 3306021094, "PROFILE_BODY_0_5_0_DEV0" => 1120732105, "PROFILE_BODY_0_5_1" => 1748077501,
    "PROFILE_BODY_0_5_1_DEV0" => 2766586864, "PROFILE_BODY_0_5_2" => 1697744644, "PROFILE_BODY_0_5_3" => 1714522263, "PROFILE_BODY_0_5_4" => 1664189406,
    "PROFILE_BODY_0_5_5" => 1680967025, "PROFILE_BODY_0_5_6" => 1630634168, "PROFILE_BODY_0_5_7" => 1647411787, "PROFILE_BODY_0_6_0" => 589246683,
    "PROFILE_BODY_0_6_1" => 572469064, "PROFILE_BODY_0_6_2" => 622801921, "PROFILE_BODY_0_6_3" => 606024302, "PROFILE_BODY_0_6_4" => 656357159,
    "PROFILE_BODY_0_6_5" => 639579540, "PROFILE_BODY_0_6_6" => 689912397, "PROFILE_BODY_0_6_7" => 673134778, "PROFILE_BODY_0_6_8" => 455025731,
    "PROFILE_BODY_0_7_0" => 3158494196, "PROFILE_BODY_0_7_1" => 3175271815, "PROFILE_BODY_0_7_10" => 2804537109, "PROFILE_BODY_0_7_11" => 2787759490,
    "PROFILE_BODY_0_7_12" => 2770981871, "PROFILE_BODY_0_7_13" => 2754204252, "PROFILE_BODY_0_7_14" => 2737426633, "PROFILE_BODY_0_7_15" => 2720649014,
    "PROFILE_BODY_0_7_16" => 2703871395, "PROFILE_BODY_0_7_17" => 2687093776, "PROFILE_BODY_0_7_18" => 2938758061, "PROFILE_BODY_0_7_19" => 2921980442,
    "PROFILE_BODY_0_7_2" => 3192049434, "PROFILE_BODY_0_7_20" => 2905349918, "PROFILE_BODY_0_7_21" => 2922127537, "PROFILE_BODY_0_7_22" => 2871794680,
    "PROFILE_BODY_0_7_23" => 2888572299, "PROFILE_BODY_0_7_24" => 2972460394, "PROFILE_BODY_0_7_25" => 2989238013, "PROFILE_BODY_0_7_26" => 2938905156,
    "PROFILE_BODY_0_7_27" => 2955682775, "PROFILE_BODY_0_7_28" => 2771128966, "PROFILE_BODY_0_7_29" => 2787906585, "PROFILE_BODY_0_7_3" => 3208827053,
    "PROFILE_BODY_0_7_30" => 3006162727, "PROFILE_BODY_0_7_31" => 2989385108, "PROFILE_BODY_0_7_4" => 3091383720, "PROFILE_BODY_0_7_6" => 3124938958,
    "PROFILE_BODY_0_7_8" => 3024273244, "PROFILE_BODY_0_7_9" => 3041050863, "PROFILE_GALACTIC_0_2_0" => 505087531, "PROFILE_HUMBLE_0_2_0" => 1301925768,
    "PROFILE_JAZZY_0_2_0" => 1300537497, "PROFILE_MELODIC_0_2_0" => 3307980152, "PROFILE_MUJOCO4_2026_5_7" => 2662064110, "PROFILE_MUJOCO_0_5_0" => 974232077,
    "PROFILE_NOETIC_0_2_0" => 1046466333, "PROFILE_ROS1_MASTER_0_2_0" => 555792169, "PROFILE_STRETCH4_JAZZY_0_2_0" => 2260725097
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED" => 27731427, "WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE" => 92045115, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043,
    "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE" => 209019002, "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST" => 216336934, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE" => 261969784,
    "WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY" => 265191608, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED" => 379056723, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" => 400168000,
    "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST" => 410791881, "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT" => 452671656, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE" => 497220313, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT" => 513572668,
    "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK" => 578427945, "WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME" => 602331535, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846,
    "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST" => 876846328, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER" => 1039484123, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL" => 1176471202, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE" => 1208276023,
    "WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS" => 1229241973, "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST" => 1229721565, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382,
    "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK" => 1364176134, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE" => 1398552394, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT" => 1460987083, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK" => 1500781242, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768,
    "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY" => 1509570000, "WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE" => 1526209352, "WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE" => 1529606835, "WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST" => 1542098331,
    "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST" => 1546736695, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED" => 1549077947, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670,
    "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074, "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" => 1731710282, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG" => 1735752628, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL" => 1756420151,
    "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST" => 1884041620, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE" => 1958916600,
    "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST" => 1969367320, "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE" => 1998823941, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST" => 2017688258,
    "WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK" => 2032789587, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193,
    "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL" => 2126304205, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE" => 2162908813, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE" => 2224074000,
    "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE" => 2242827201, "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE" => 2382950438, "WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST" => 2385052046,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_NAV_MSGS_MSG_PATH" => 2465935183, "WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST" => 2503681276, "WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE" => 2519221657,
    "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE" => 2644063790, "WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY" => 2649450038, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK" => 2704869635, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" => 2848275800,
    "WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" => 2849356969, "WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD" => 2879021989, "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE" => 2973667971,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_STD_MSGS_MSG_COLORRGBA" => 3005912773, "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER" => 3050940005, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352,
    "WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE" => 3082561106, "WIRE_TYPE_SENSOR_MSGS_MSG_JOY" => 3130898549, "WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN" => 3257335253, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST" => 3284668379,
    "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE" => 3386635648, "WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT" => 3461040661, "WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL" => 3482099582, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368,
    "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" => 3505427558, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
    "WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D" => 3577842101, "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE" => 3724410228, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991,
    "WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS" => 3740891698, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D" => 3945943615, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049,
    "WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT" => 4056475851, "WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE" => 4084602068, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345, "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" => 4123542794
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
    "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
    "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR" => 2, "CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK" => 0,
    "CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE" => 3, "CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN" => 1, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED" => 206, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP" => 204,
    "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER" => 201, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE" => 0, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH" => 208, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED" => 205,
    "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP" => 203, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR" => 202, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT" => 207, "CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN" => 200,
    "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING" => 3, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION" => 2, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE" => 1, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE" => 0,
    "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY" => 5, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE" => 4, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB" => 901, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID" => 902,
    "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE" => 906, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL" => 905, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK" => 904, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE" => 903,
    "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE" => 0, "CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN" => 999, "CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE" => 0, "CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID" => 902,
    "CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL" => 905, "CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE" => 0, "CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN" => 999, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD" => 6,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD" => 3, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD" => 1, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE" => 4,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE" => 8, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE" => 5, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE" => 7,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" => 1, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" => 4, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING" => 3,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE" => 4, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN" => 6, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION" => 2,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO" => 3, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD" => 5, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH" => 1, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY" => 7,
    "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA" => 8, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2, "CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW" => 0,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP" => 12, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE" => 1, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST" => 6, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER" => 3,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE" => 2, "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL" => 3, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST" => 5, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP" => 4,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE" => 10, "CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS" => 8, "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE" => 2,
    "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST" => 7, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING" => 9, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST" => 11
  }.freeze
  OFFICIAL_RECORDS = [
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
    "control_msgs/msg/JointJog", "control_msgs/msg/JointTolerance", "diagnostic_msgs/msg/DiagnosticArray", "diagnostic_msgs/msg/DiagnosticStatus",
    "diagnostic_msgs/msg/KeyValue", "geometry_msgs/msg/Point", "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon",
    "geometry_msgs/msg/PolygonStamped", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/PoseWithCovarianceStamped", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped",
    "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/TwistWithCovarianceStamped",
    "geometry_msgs/msg/Vector3", "hello_robot_serial/msg/UsbFrame", "nav2_msgs/action/ComputePathToPose_Feedback", "nav2_msgs/action/ComputePathToPose_FeedbackMessage",
    "nav2_msgs/action/ComputePathToPose_GetResult_Request", "nav2_msgs/action/ComputePathToPose_GetResult_Response", "nav2_msgs/action/ComputePathToPose_Goal", "nav2_msgs/action/ComputePathToPose_Result",
    "nav2_msgs/action/ComputePathToPose_SendGoal_Request", "nav2_msgs/action/ComputePathToPose_SendGoal_Response", "nav2_msgs/action/DockRobot_Feedback", "nav2_msgs/action/DockRobot_FeedbackMessage",
    "nav2_msgs/action/DockRobot_GetResult_Request", "nav2_msgs/action/DockRobot_GetResult_Response", "nav2_msgs/action/DockRobot_Goal", "nav2_msgs/action/DockRobot_Result",
    "nav2_msgs/action/DockRobot_SendGoal_Request", "nav2_msgs/action/DockRobot_SendGoal_Response", "nav2_msgs/action/NavigateToPose_Feedback", "nav2_msgs/action/NavigateToPose_FeedbackMessage",
    "nav2_msgs/action/NavigateToPose_GetResult_Request", "nav2_msgs/action/NavigateToPose_GetResult_Response", "nav2_msgs/action/NavigateToPose_Goal", "nav2_msgs/action/NavigateToPose_Result",
    "nav2_msgs/action/NavigateToPose_SendGoal_Request", "nav2_msgs/action/NavigateToPose_SendGoal_Response", "nav2_msgs/action/UndockRobot_Feedback", "nav2_msgs/action/UndockRobot_FeedbackMessage",
    "nav2_msgs/action/UndockRobot_GetResult_Request", "nav2_msgs/action/UndockRobot_GetResult_Response", "nav2_msgs/action/UndockRobot_Goal", "nav2_msgs/action/UndockRobot_Result",
    "nav2_msgs/action/UndockRobot_SendGoal_Request", "nav2_msgs/action/UndockRobot_SendGoal_Response", "nav2_msgs/srv/ReloadDockDatabase_Request", "nav2_msgs/srv/ReloadDockDatabase_Response",
    "nav_msgs/msg/Odometry", "nav_msgs/msg/Path", "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue",
    "rcl_interfaces/msg/SetParametersResult", "rcl_interfaces/srv/GetParameters_Request", "rcl_interfaces/srv/GetParameters_Response", "rcl_interfaces/srv/SetParameters_Request",
    "rcl_interfaces/srv/SetParameters_Response", "rosgraph_msgs/msg/Clock", "sensor_msgs/msg/BatteryState", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/CompressedImage", "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Joy", "sensor_msgs/msg/LaserScan", "sensor_msgs/msg/MagneticField", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Bool", "std_msgs/msg/ColorRGBA",
    "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header", "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout",
    "std_msgs/msg/String", "std_srvs/srv/SetBool_Request", "std_srvs/srv/SetBool_Response", "std_srvs/srv/Trigger_Request",
    "std_srvs/srv/Trigger_Response", "tf2_msgs/msg/TFMessage", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
    "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID", "vision_msgs/msg/BoundingBox3D",
    "vision_msgs/msg/Detection3D", "vision_msgs/msg/Detection3DArray", "vision_msgs/msg/ObjectHypothesis", "vision_msgs/msg/ObjectHypothesisWithPose",
    "visualization_msgs/msg/Marker", "visualization_msgs/msg/MarkerArray", "visualization_msgs/msg/MeshFile", "visualization_msgs/msg/UVCoordinate"
  ].freeze
  ROUTES = [
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
    "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
    "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/aruco/axes" => 'feedback',
    "/aruco/marker_array" => 'feedback',
    "/aruco/point_cloud2" => 'feedback',
    "/aruco/wrist_inside" => 'feedback',
    "/aruco/wrist_top" => 'feedback',
    "/backup/_action/feedback" => 'feedback',
    "/body/agent/query" => 'command',
    "/body/core/query" => 'command',
    "/body/motion/query" => 'command',
    "/body/simulation/query" => 'command',
    "/body/behavior/query" => 'command',
    "/body/agent/execute" => 'command',
    "/body/core/execute" => 'command',
    "/body/motion/execute" => 'command',
    "/body/simulation/execute" => 'command',
    "/body/behavior/execute" => 'command',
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
  SAMPLE_FRAME = [0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :ax, num: 0, idx: 0, off: 0, w: 4, big: false, sample: [0, 0, 0, 63] },
    { name: :az, num: 2, idx: 0, off: 8, w: 4, big: false, sample: [0, 0, 24, 65] },
    { name: :a0, num: 3, idx: 0, off: 12, w: 2, big: false, sample: [136, 255] },
    { name: :single_tap_count, num: 8, idx: 0, off: 18, w: 4, big: false, sample: [1, 2, 0, 0] },
    { name: :timestamp, num: 10, idx: 0, off: 26, w: 4, big: false, sample: [120, 86, 52, 18] },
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
    def version; @transport ? @transport.call("hello_robot.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("hello_robot.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("hello_robot.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("hello_robot.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("hello_robot.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("hello_robot.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("hello_robot.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("hello_robot.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 5
  DOMAIN_CONTROL_HZ = 100
  STRETCH_RUNSTOP_OFF = 0
  STRETCH_RUNSTOP_ON = 1
  STRETCH_MODE_POSITION = 1
  STRETCH_MODE_NAVIGATION = 2
  STRETCH_MODE_TRAJECTORY = 3
  STRETCH_HOMED_TRUE = 1
  STRETCH_GRIPPER_CLOSE = 0
  STRETCH_GRIPPER_OPEN = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class StretchRunstopModeCmd
    MAGIC = 1464995585
    attr_accessor :ctrl_mode_code, :runstop_engage_bit, :home_lift_arm_bit, :wacc_safety_flag, :watchdog_ms
    def initialize(ctrl_mode_code = 1, runstop_engage_bit = 0, home_lift_arm_bit = 1, wacc_safety_flag = 1, watchdog_ms = 200)
      @ctrl_mode_code = ctrl_mode_code; @runstop_engage_bit = runstop_engage_bit; @home_lift_arm_bit = home_lift_arm_bit; @wacc_safety_flag = wacc_safety_flag; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 0 && @ctrl_mode_code <= 4 && @runstop_engage_bit.is_a?(Integer) && @runstop_engage_bit >= 0 && @runstop_engage_bit <= 1 && @home_lift_arm_bit.is_a?(Integer) && @home_lift_arm_bit >= 0 && @home_lift_arm_bit <= 1 && @wacc_safety_flag.is_a?(Integer) && @wacc_safety_flag >= 0 && @wacc_safety_flag <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 20 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 15, 82, 87, (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@runstop_engage_bit & 0xff), ((@runstop_engage_bit >> 8) & 0xff), ((@runstop_engage_bit >> 16) & 0xff), ((@runstop_engage_bit >> 24) & 0xff), (@home_lift_arm_bit & 0xff), ((@home_lift_arm_bit >> 8) & 0xff), ((@home_lift_arm_bit >> 16) & 0xff), ((@home_lift_arm_bit >> 24) & 0xff), (@wacc_safety_flag & 0xff), ((@wacc_safety_flag >> 8) & 0xff), ((@wacc_safety_flag >> 16) & 0xff), ((@wacc_safety_flag >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class StretchMobileArmCmd
    MAGIC = 1464995586
    attr_accessor :axis_group_code, :base_vx_mm_s, :lift_pos_mm, :arm_ext_mm, :base_wz_mrad_s
    def initialize(axis_group_code = 1, base_vx_mm_s = 220, lift_pos_mm = 620, arm_ext_mm = 280, base_wz_mrad_s = 0)
      @axis_group_code = axis_group_code; @base_vx_mm_s = base_vx_mm_s; @lift_pos_mm = lift_pos_mm; @arm_ext_mm = arm_ext_mm; @base_wz_mrad_s = base_wz_mrad_s
    end
    def self.sample; new; end
    def validate?
      @axis_group_code.is_a?(Integer) && @axis_group_code >= 0 && @axis_group_code <= 3 && @base_vx_mm_s.is_a?(Integer) && @base_vx_mm_s >= -600 && @base_vx_mm_s <= 600 && @lift_pos_mm.is_a?(Integer) && @lift_pos_mm >= 0 && @lift_pos_mm <= 1100 && @arm_ext_mm.is_a?(Integer) && @arm_ext_mm >= 0 && @arm_ext_mm <= 520 && @base_wz_mrad_s.is_a?(Integer) && @base_wz_mrad_s >= -1500 && @base_wz_mrad_s <= 1500
    end
    def encode
      return nil unless validate?
      [2, 15, 82, 87, (@axis_group_code & 0xff), ((@axis_group_code >> 8) & 0xff), ((@axis_group_code >> 16) & 0xff), ((@axis_group_code >> 24) & 0xff), (@base_vx_mm_s & 0xff), ((@base_vx_mm_s >> 8) & 0xff), ((@base_vx_mm_s >> 16) & 0xff), ((@base_vx_mm_s >> 24) & 0xff), (@lift_pos_mm & 0xff), ((@lift_pos_mm >> 8) & 0xff), ((@lift_pos_mm >> 16) & 0xff), ((@lift_pos_mm >> 24) & 0xff), (@arm_ext_mm & 0xff), ((@arm_ext_mm >> 8) & 0xff), ((@arm_ext_mm >> 16) & 0xff), ((@arm_ext_mm >> 24) & 0xff), (@base_wz_mrad_s & 0xff), ((@base_wz_mrad_s >> 8) & 0xff), ((@base_wz_mrad_s >> 16) & 0xff), ((@base_wz_mrad_s >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class StretchDexWristGripperCmd
    MAGIC = 1464995587
    attr_accessor :wrist_yaw_mrad, :wrist_pitch_mrad, :gripper_pct, :head_pan_mrad, :head_tilt_mrad
    def initialize(wrist_yaw_mrad = 120, wrist_pitch_mrad = -250, gripper_pct = 50, head_pan_mrad = 0, head_tilt_mrad = -400)
      @wrist_yaw_mrad = wrist_yaw_mrad; @wrist_pitch_mrad = wrist_pitch_mrad; @gripper_pct = gripper_pct; @head_pan_mrad = head_pan_mrad; @head_tilt_mrad = head_tilt_mrad
    end
    def self.sample; new; end
    def validate?
      @wrist_yaw_mrad.is_a?(Integer) && @wrist_yaw_mrad >= -1750 && @wrist_yaw_mrad <= 3900 && @wrist_pitch_mrad.is_a?(Integer) && @wrist_pitch_mrad >= -1570 && @wrist_pitch_mrad <= 560 && @gripper_pct.is_a?(Integer) && @gripper_pct >= -100 && @gripper_pct <= 100 && @head_pan_mrad.is_a?(Integer) && @head_pan_mrad >= -3800 && @head_pan_mrad <= 1600 && @head_tilt_mrad.is_a?(Integer) && @head_tilt_mrad >= -1600 && @head_tilt_mrad <= 450
    end
    def encode
      return nil unless validate?
      [3, 15, 82, 87, (@wrist_yaw_mrad & 0xff), ((@wrist_yaw_mrad >> 8) & 0xff), ((@wrist_yaw_mrad >> 16) & 0xff), ((@wrist_yaw_mrad >> 24) & 0xff), (@wrist_pitch_mrad & 0xff), ((@wrist_pitch_mrad >> 8) & 0xff), ((@wrist_pitch_mrad >> 16) & 0xff), ((@wrist_pitch_mrad >> 24) & 0xff), (@gripper_pct & 0xff), ((@gripper_pct >> 8) & 0xff), ((@gripper_pct >> 16) & 0xff), ((@gripper_pct >> 24) & 0xff), (@head_pan_mrad & 0xff), ((@head_pan_mrad >> 8) & 0xff), ((@head_pan_mrad >> 16) & 0xff), ((@head_pan_mrad >> 24) & 0xff), (@head_tilt_mrad & 0xff), ((@head_tilt_mrad >> 8) & 0xff), ((@head_tilt_mrad >> 16) & 0xff), ((@head_tilt_mrad >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class StretchRobotTelemetry
    MAGIC = 1464995588
    attr_accessor :runstop_active_bit, :homed_ready_bit, :pack_voltage_mv, :lift_meas_mm, :arm_meas_mm
    def initialize(runstop_active_bit = 0, homed_ready_bit = 1, pack_voltage_mv = 12800, lift_meas_mm = 618, arm_meas_mm = 279)
      @runstop_active_bit = runstop_active_bit; @homed_ready_bit = homed_ready_bit; @pack_voltage_mv = pack_voltage_mv; @lift_meas_mm = lift_meas_mm; @arm_meas_mm = arm_meas_mm
    end
    def self.sample; new; end
    def validate?
      @runstop_active_bit.is_a?(Integer) && @runstop_active_bit >= 0 && @runstop_active_bit <= 1 && @homed_ready_bit.is_a?(Integer) && @homed_ready_bit >= 0 && @homed_ready_bit <= 1 && @pack_voltage_mv.is_a?(Integer) && @pack_voltage_mv >= 10500 && @pack_voltage_mv <= 14600 && @lift_meas_mm.is_a?(Integer) && @lift_meas_mm >= 0 && @lift_meas_mm <= 1100 && @arm_meas_mm.is_a?(Integer) && @arm_meas_mm >= 0 && @arm_meas_mm <= 520
    end
    def encode
      return nil unless validate?
      [4, 15, 82, 87, (@runstop_active_bit & 0xff), ((@runstop_active_bit >> 8) & 0xff), ((@runstop_active_bit >> 16) & 0xff), ((@runstop_active_bit >> 24) & 0xff), (@homed_ready_bit & 0xff), ((@homed_ready_bit >> 8) & 0xff), ((@homed_ready_bit >> 16) & 0xff), ((@homed_ready_bit >> 24) & 0xff), (@pack_voltage_mv & 0xff), ((@pack_voltage_mv >> 8) & 0xff), ((@pack_voltage_mv >> 16) & 0xff), ((@pack_voltage_mv >> 24) & 0xff), (@lift_meas_mm & 0xff), ((@lift_meas_mm >> 8) & 0xff), ((@lift_meas_mm >> 16) & 0xff), ((@lift_meas_mm >> 24) & 0xff), (@arm_meas_mm & 0xff), ((@arm_meas_mm >> 8) & 0xff), ((@arm_meas_mm >> 16) & 0xff), ((@arm_meas_mm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class StretchHomingModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def home_and_set_runstop(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class StretchBaseLiftArmClient
    def initialize(client); @client = client; @next_seq = 1; end
    def move_base_lift_and_arm(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class StretchWristGripperHeadClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_dex_wrist_and_gripper(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class StretchTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def unpack_wacc_status(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 31
  MUJOCO_NV = 29
  MUJOCO_NU = 8
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "AbstractRobotClient.at_goal" => true,
    "AbstractRobotClient.execute_trajectory" => true,
    "AbstractRobotClient.get_base_pose" => true,
    "AbstractRobotClient.get_pose_graph" => true,
    "AbstractRobotClient.get_robot_model" => true,
    "AbstractRobotClient.in_manipulation_mode" => true,
    "AbstractRobotClient.in_navigation_mode" => true,
    "AbstractRobotClient.last_motion_failed" => true,
    "AbstractRobotClient.move_base_to" => true,
    "AbstractRobotClient.move_to_manip_posture" => true,
    "AbstractRobotClient.move_to_nav_posture" => true,
    "AbstractRobotClient.reset" => true,
    "AbstractRobotClient.start" => true,
    "AbstractRobotClient.switch_to_navigation_mode" => true,
    "Arm.follow_trajectory" => true,
    "Arm.get_soft_motion_limits" => true,
    "Arm.get_trajectory_time_remaining" => true,
    "Arm.get_trajectory_ts" => true,
    "Arm.home" => true,
    "Arm.is_trajectory_active" => true,
    "Arm.motor_current_to_translate_force" => true,
    "Arm.motor_rad_to_translate" => true,
    "Arm.motor_rad_to_translate_m" => true,
    "Arm.move_by" => true,
    "Arm.move_to" => true,
    "Arm.pretty_print" => true,
    "Arm.pull_status" => true,
    "Arm.push_command" => true,
    "Arm.set_soft_motion_limit_max" => true,
    "Arm.set_soft_motion_limit_min" => true,
    "Arm.set_soft_motion_limits" => true,
    "Arm.set_velocity" => true,
    "Arm.startup" => true,
    "Arm.step_sentry" => true,
    "Arm.stop" => true,
    "Arm.stop_trajectory" => true,
    "Arm.translate_force_to_motor_current" => true,
    "Arm.translate_m_to_motor_rad" => true,
    "Arm.translate_to_motor_rad" => true,
    "Arm.update_trajectory" => true,
    "Base.check_deprecated_contact_model" => true,
    "Base.contact_thresh_to_motor_current" => true,
    "Base.enable_freewheel_mode" => true,
    "Base.enable_pos_incr_mode" => true,
    "Base.follow_trajectory" => true,
    "Base.get_trajectory_time_remaining" => true,
    "Base.get_trajectory_ts" => true,
    "Base.is_trajectory_active" => true,
    "Base.motor_current_to_rotation_effort_pct" => true,
    "Base.motor_current_to_rotation_pseudo_N" => true,
    "Base.motor_current_to_rotation_torque" => true,
    "Base.motor_current_to_translate_effort_pct" => true,
    "Base.motor_current_to_translation_force" => true,
    "Base.motor_current_to_translation_pseudo_N" => true,
    "Base.motor_rad_to_rotate" => true,
    "Base.motor_rad_to_translate" => true,
    "Base.pretty_print" => true,
    "Base.pull_status" => true,
    "Base.pull_status_async" => true,
    "Base.push_command" => true,
    "Base.reset_odometry" => true,
    "Base.rotate_by" => true,
    "Base.rotate_to_motor_rad" => true,
    "Base.rotation_effort_pct_to_motor_current" => true,
    "Base.rotation_pseudo_N_to_motor_current" => true,
    "Base.rotation_to_translation" => true,
    "Base.rotation_torque_to_motor_current" => true,
    "Base.set_rotational_velocity" => true,
    "Base.set_translate_velocity" => true,
    "Base.set_velocity" => true,
    "Base.startup" => true,
    "Base.step_sentry" => true,
    "Base.stop" => true,
    "Base.stop_trajectory" => true,
    "Base.translate_by" => true,
    "Base.translate_to_motor_rad" => true,
    "Base.translation_effort_pct_to_motor_current" => true,
    "Base.translation_force_to_motor_current" => true,
    "Base.translation_pseudo_N_to_motor_current" => true,
    "Base.translation_to_rotation" => true,
    "Base.update_trajectory" => true,
    "Base.wait_for_contact" => true,
    "Base.wait_until_at_setpoint" => true,
    "Base.wait_while_is_moving" => true,
    "BaseController.base_vel_to_motor_vel" => true,
    "BaseController.compute_motor_acceleration" => true,
    "BaseController.compute_wheel_acceleration" => true,
    "BaseController.get_base_pose" => true,
    "BaseController.handle_move_by" => true,
    "BaseController.motor_vel_to_base_vel" => true,
    "BaseController.push_command" => true,
    "BaseController.update" => true,
    "BaseSubsystem.rotate_by" => true,
    "BaseSubsystem.set_velocity" => true,
    "BaseSubsystem.translate_by" => true,
    "BaseTunning.get_gains" => true,
    "BaseTunning.init" => true,
    "BaseTunning.menu" => true,
    "BaseTunning.plot" => true,
    "BaseTunning.reset" => true,
    "BaseTunning.set_gains" => true,
    "BaseTunning.set_traj" => true,
    "BaseTunning.update" => true,
    "BaseZmqServer.get_control_mode" => true,
    "BaseZmqServer.get_full_observation_message" => true,
    "BaseZmqServer.get_servo_message" => true,
    "BaseZmqServer.get_state_message" => true,
    "BaseZmqServer.handle_action" => true,
    "BaseZmqServer.is_running" => true,
    "BaseZmqServer.spin_recv" => true,
    "BaseZmqServer.spin_send" => true,
    "BaseZmqServer.spin_send_servo" => true,
    "BaseZmqServer.spin_send_state" => true,
    "BaseZmqServer.start" => true,
    "CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse" => true,
    "CalibrateIntrinsicsThreeHeadCameras.do_calibration" => true,
    "CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable" => true,
    "CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending" => true,
    "CalibrateIntrinsicsThreeHeadCameras.log_instructions" => true,
    "CalibrateIntrinsicsThreeHeadCameras.log_message" => true,
    "CalibrateIntrinsicsThreeHeadCameras.print_calibration_results" => true,
    "CalibrateIntrinsicsThreeHeadCameras.process_image_frame" => true,
    "CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame" => true,
    "CalibrateIntrinsicsThreeHeadCameras.request_capture" => true,
    "CalibrateIntrinsicsThreeHeadCameras.reset_stability" => true,
    "CalibrateIntrinsicsThreeHeadCameras.save_calibration" => true,
    "CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame" => true,
    "CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows" => true,
    "CollisionArmCamera.lift_in_danger_zone" => true,
    "CollisionArmCamera.lift_near_danger_zone" => true,
    "CollisionArmCamera.pan_in_danger_zone" => true,
    "CollisionArmCamera.prevent_lift_raise_into_camera" => true,
    "CollisionArmCamera.prevent_pan_camera_into_arm" => true,
    "CollisionArmCamera.prevent_tilt_camera_into_arm" => true,
    "CollisionArmCamera.step" => true,
    "CollisionArmCamera.tilt_in_danger_zone" => true,
    "CollisionStretchGripper.dist_fingertips_forward_of_base" => true,
    "CollisionStretchGripper.dist_fingertips_forward_of_yaw" => true,
    "CollisionStretchGripper.dist_fingertips_side_of_base" => true,
    "CollisionStretchGripper.dist_fingertips_side_of_yaw" => true,
    "CollisionStretchGripper.dist_palm_past_base" => true,
    "CollisionStretchGripper.dist_puller_forward_of_yaw" => true,
    "CollisionStretchGripper.dist_puller_past_base" => true,
    "CollisionStretchGripper.dist_yaw_forward_of_base" => true,
    "CollisionStretchGripper.dist_yaw_side_of_base" => true,
    "CollisionStretchGripper.prevent_fingertips_lower_into_base" => true,
    "CollisionStretchGripper.prevent_fingtips_yaw_into_base" => true,
    "CollisionStretchGripper.prevent_palm_lower_into_base" => true,
    "CollisionStretchGripper.prevent_palm_retract_into_base" => true,
    "CollisionStretchGripper.prevent_puller_lower_into_base" => true,
    "CollisionStretchGripper.prevent_puller_retract_into_base" => true,
    "CollisionStretchGripper.step" => true,
    "CommandArm.command_button_to_motion" => true,
    "CommandArm.command_stick_to_motion" => true,
    "CommandArm.stop_motion" => true,
    "CommandBase.command_button_to_linear_motion" => true,
    "CommandBase.command_button_to_rotation_motion" => true,
    "CommandBase.command_stick_to_motion" => true,
    "CommandBase.is_fastbase_safe" => true,
    "CommandBase.stop_motion" => true,
    "CommandGripperPosition.close_gripper" => true,
    "CommandGripperPosition.open_gripper" => true,
    "CommandGripperPosition.stop_gripper" => true,
    "CommandLift.command_button_to_motion" => true,
    "CommandLift.command_stick_to_motion" => true,
    "CommandLift.stop_motion" => true,
    "CommandParallelGripperPosition.close_gripper" => true,
    "CommandParallelGripperPosition.open_gripper" => true,
    "CommandParallelGripperPosition.stop_gripper" => true,
    "CommandStretchGripperPosition.close_gripper" => true,
    "CommandStretchGripperPosition.open_gripper" => true,
    "CommandStretchGripperPosition.stop_gripper" => true,
    "DXLEndOfArmStatusThread.run" => true,
    "DXLEndOfArmStatusThread.step" => true,
    "DXLHeadStatusThread.run" => true,
    "DXLHeadStatusThread.step" => true,
    "EndOfArm.cancel_homing" => true,
    "EndOfArm.change_handedness" => true,
    "EndOfArm.disable_torque" => true,
    "EndOfArm.enable_torque" => true,
    "EndOfArm.get_joint" => true,
    "EndOfArm.get_joint_configuration" => true,
    "EndOfArm.hold_position" => true,
    "EndOfArm.home" => true,
    "EndOfArm.home_joint" => true,
    "EndOfArm.is_homed" => true,
    "EndOfArm.is_tool_present" => true,
    "EndOfArm.move_by" => true,
    "EndOfArm.move_by_mm" => true,
    "EndOfArm.move_to" => true,
    "EndOfArm.move_to_mm" => true,
    "EndOfArm.pause_sentry" => true,
    "EndOfArm.pose" => true,
    "EndOfArm.pre_stow" => true,
    "EndOfArm.pull_status" => true,
    "EndOfArm.quick_stop" => true,
    "EndOfArm.set_velocity" => true,
    "EndOfArm.startup" => true,
    "EndOfArm.step_collision_avoidance" => true,
    "EndOfArm.stow" => true,
    "EndOfArm.unpause_sentry" => true,
    "EndOfArmClient.TODOwait_on_motion_finish" => true,
    "EndOfArmClient.TODOwait_on_motion_start" => true,
    "EndOfArmClient.change_handedness" => true,
    "EndOfArmClient.disable_torque" => true,
    "EndOfArmClient.do_ping" => true,
    "EndOfArmClient.enable_torque" => true,
    "EndOfArmClient.hold_position" => true,
    "EndOfArmClient.home" => true,
    "EndOfArmClient.is_homed" => true,
    "EndOfArmClient.is_moving" => true,
    "EndOfArmClient.is_tool_present" => true,
    "EndOfArmClient.move_by" => true,
    "EndOfArmClient.move_by_mm" => true,
    "EndOfArmClient.move_to" => true,
    "EndOfArmClient.move_to_mm" => true,
    "EndOfArmClient.pause_sentry" => true,
    "EndOfArmClient.pose" => true,
    "EndOfArmClient.quick_stop" => true,
    "EndOfArmClient.set_velocity" => true,
    "EndOfArmClient.stop" => true,
    "EndOfArmClient.stow" => true,
    "EndOfArmClient.unpause_sentry" => true,
    "EndOfArmClient.wait_on_motion_finish" => true,
    "EndOfArmClient.wait_on_motion_start" => true,
    "EndOfArmForwardKinematics.tool_fk" => true,
    "EndOfArmLoop.enable_rate_logging" => true,
    "EndOfArmLoop.get_rate_log" => true,
    "EndOfArmLoop.is_homed" => true,
    "EndOfArmLoop.pull_status" => true,
    "EndOfArmLoop.push_command" => true,
    "EndOfArmLoop.startup" => true,
    "EndOfArmLoop.step_collision_avoidance" => true,
    "EndOfArmLoop.step_sentry" => true,
    "EndOfArmLoop.stop" => true,
    "EndOfArmStatusThread.run" => true,
    "EndOfArmStatusThread.step" => true,
    "GripperCameraLuxonis.focus_roi" => true,
    "GripperCameraLuxonis.get_frames" => true,
    "GripperCameraLuxonis.get_gripper_intrinsics" => true,
    "GripperCameraLuxonis.is_open" => true,
    "GripperCameraLuxonis.set_auto_exposure" => true,
    "GripperCameraLuxonis.set_auto_white_balance" => true,
    "GripperCameraLuxonis.set_manual_exposure" => true,
    "GripperCameraLuxonis.set_manual_white_balance" => true,
    "GripperCameraLuxonis.stop" => true,
    "GripperConversion.aperture_angle_degrees_to_servo_angle_degrees" => true,
    "GripperConversion.aperture_m_to_aperture_angle_degrees" => true,
    "GripperConversion.aperture_m_to_servo_angle_degrees" => true,
    "GripperConversion.aperture_to_finger_rad" => true,
    "GripperConversion.aperture_to_robotis" => true,
    "GripperConversion.aperture_to_servo" => true,
    "GripperConversion.finger_rad_to_aperture" => true,
    "GripperConversion.finger_to_robotis" => true,
    "GripperConversion.finger_to_servo" => true,
    "GripperConversion.get_status" => true,
    "GripperConversion.robotis_to_aperture" => true,
    "GripperConversion.robotis_to_finger" => true,
    "GripperConversion.servo_angle_degrees_to_aperture_angle_degrees" => true,
    "GripperConversion.servo_angle_degrees_to_aperture_m" => true,
    "GripperConversion.servo_to_aperture" => true,
    "GripperConversion.servo_to_finger" => true,
    "GripperConversion.status_to_all" => true,
    "GripperHandedness.get_joint_targets" => true,
    "GripperHandedness.get_name" => true,
    "GripperHandedness.move_to" => true,
    "GripperHandedness.opposite" => true,
    "GripperHandedness.play_sound_file" => true,
    "GripperSlider.close" => true,
    "GripperSlider.connect" => true,
    "GripperSlider.get_value" => true,
    "Head.get_joint" => true,
    "Head.home" => true,
    "Head.move_by" => true,
    "Head.move_to" => true,
    "Head.pose" => true,
    "Head.set_velocity" => true,
    "Head.startup" => true,
    "HeadAtlas.pixel" => true,
    "HeadAtlas.row_slice" => true,
    "HeadAtlas.uv" => true,
    "HomeRobotZmqClient.arm_to" => true,
    "HomeRobotZmqClient.at_goal" => true,
    "HomeRobotZmqClient.blocking_spin" => true,
    "HomeRobotZmqClient.blocking_spin_rerun" => true,
    "HomeRobotZmqClient.blocking_spin_servo" => true,
    "HomeRobotZmqClient.blocking_spin_state" => true,
    "HomeRobotZmqClient.close_gripper" => true,
    "HomeRobotZmqClient.execute_trajectory" => true,
    "HomeRobotZmqClient.get_base_pose" => true,
    "HomeRobotZmqClient.get_camera_K" => true,
    "HomeRobotZmqClient.get_ee_pose" => true,
    "HomeRobotZmqClient.get_ee_rgbd" => true,
    "HomeRobotZmqClient.get_frame_pose" => true,
    "HomeRobotZmqClient.get_gripper_position" => true,
    "HomeRobotZmqClient.get_head_pose" => true,
    "HomeRobotZmqClient.get_head_rgbd" => true,
    "HomeRobotZmqClient.get_images" => true,
    "HomeRobotZmqClient.get_joint_efforts" => true,
    "HomeRobotZmqClient.get_joint_positions" => true,
    "HomeRobotZmqClient.get_joint_state" => true,
    "HomeRobotZmqClient.get_joint_velocities" => true,
    "HomeRobotZmqClient.get_observation" => true,
    "HomeRobotZmqClient.get_pan_tilt" => true,
    "HomeRobotZmqClient.get_pose_graph" => true,
    "HomeRobotZmqClient.get_robot_model" => true,
    "HomeRobotZmqClient.get_servo_observation" => true,
    "HomeRobotZmqClient.get_six_joints" => true,
    "HomeRobotZmqClient.get_zmq_context" => true,
    "HomeRobotZmqClient.gripper_to" => true,
    "HomeRobotZmqClient.head_to" => true,
    "HomeRobotZmqClient.in_manipulation_mode" => true,
    "HomeRobotZmqClient.in_navigation_mode" => true,
    "HomeRobotZmqClient.is_running" => true,
    "HomeRobotZmqClient.is_up_to_date" => true,
    "HomeRobotZmqClient.last_motion_failed" => true,
    "HomeRobotZmqClient.look_at_ee" => true,
    "HomeRobotZmqClient.look_front" => true,
    "HomeRobotZmqClient.move_base_to" => true,
    "HomeRobotZmqClient.move_to_manip_posture" => true,
    "HomeRobotZmqClient.move_to_nav_posture" => true,
    "HomeRobotZmqClient.open_gripper" => true,
    "HomeRobotZmqClient.out_of_date" => true,
    "HomeRobotZmqClient.reset" => true,
    "HomeRobotZmqClient.robot_to" => true,
    "HomeRobotZmqClient.say" => true,
    "HomeRobotZmqClient.say_sync" => true,
    "HomeRobotZmqClient.send_action" => true,
    "HomeRobotZmqClient.send_message" => true,
    "HomeRobotZmqClient.set_base_velocity" => true,
    "HomeRobotZmqClient.set_velocity" => true,
    "HomeRobotZmqClient.solve_ik" => true,
    "HomeRobotZmqClient.start" => true,
    "HomeRobotZmqClient.stop" => true,
    "HomeRobotZmqClient.switch_to_manipulation_mode" => true,
    "HomeRobotZmqClient.switch_to_navigation_mode" => true,
    "HomeRobotZmqClient.update_servo" => true,
    "HomeRobotZmqClient.wait_for_waypoint" => true,
    "IKSolverBase.compute_fk" => true,
    "IKSolverBase.compute_ik" => true,
    "IKSolverBase.get_dof" => true,
    "IKSolverBase.get_frame_pose" => true,
    "IKSolverBase.get_num_controllable_joints" => true,
    "IMUBase.calculate_tilt_angle" => true,
    "IMUBase.get_quaternion" => true,
    "IMUBase.get_status" => true,
    "IMUBase.pretty_print" => true,
    "IMUBase.quat_to_ypr" => true,
    "IMUBase.unpack_status" => true,
    "Lift.follow_trajectory" => true,
    "Lift.get_soft_motion_limits" => true,
    "Lift.get_trajectory_time_remaining" => true,
    "Lift.get_trajectory_ts" => true,
    "Lift.home" => true,
    "Lift.is_trajectory_active" => true,
    "Lift.motor_current_to_translate_force" => true,
    "Lift.motor_rad_to_translate_m" => true,
    "Lift.move_by" => true,
    "Lift.move_to" => true,
    "Lift.pretty_print" => true,
    "Lift.pull_status" => true,
    "Lift.push_command" => true,
    "Lift.set_i_feedforward_payload" => true,
    "Lift.set_soft_motion_limit_max" => true,
    "Lift.set_soft_motion_limit_min" => true,
    "Lift.set_soft_motion_limits" => true,
    "Lift.set_velocity" => true,
    "Lift.startup" => true,
    "Lift.step_sentry" => true,
    "Lift.stop" => true,
    "Lift.stop_trajectory" => true,
    "Lift.translate_force_to_motor_current" => true,
    "Lift.translate_m_to_motor_rad" => true,
    "Lift.translate_to_motor_rad" => true,
    "Lift.update_trajectory" => true,
    "MobileBaseImuCalibrator.calculate_error" => true,
    "MobileBaseImuCalibrator.calculate_normalization" => true,
    "MobileBaseImuCalibrator.get_calibration_options" => true,
    "MobileBaseImuCalibrator.get_names_of_parameters_to_fit" => true,
    "MobileBaseImuCalibrator.initial_parameters" => true,
    "MobileBaseImuCalibrator.load_data" => true,
    "MobileBaseImuCalibrator.pack_parameters" => true,
    "MobileBaseImuCalibrator.parameter_error_term" => true,
    "MobileBaseImuCalibrator.post_fit_processing" => true,
    "MobileBaseImuCalibrator.print_data" => true,
    "MobileBaseImuCalibrator.qc_draw_geometries" => true,
    "MobileBaseImuCalibrator.set_soft_constraints" => true,
    "MobileBaseImuCalibrator.unpack_parameters" => true,
    "MobileBaseImuCalibrator.visualize_data" => true,
    "MobileBaseImuCalibrator.visualize_fit" => true,
    "OmniBase.base_vel_to_motor_vel" => true,
    "OmniBase.compute_motor_acceleration" => true,
    "OmniBase.compute_wheel_acceleration" => true,
    "OmniBase.disable_guarded_mode" => true,
    "OmniBase.enable_freewheel_mode" => true,
    "OmniBase.enable_guarded_mode" => true,
    "OmniBase.enable_hold_mode" => true,
    "OmniBase.enable_pos_incr_mode" => true,
    "OmniBase.enable_rate_logging" => true,
    "OmniBase.get_odom" => true,
    "OmniBase.get_rate_log" => true,
    "OmniBase.hard_stop" => true,
    "OmniBase.is_homed" => true,
    "OmniBase.is_sync_required" => true,
    "OmniBase.load_rpc_results" => true,
    "OmniBase.motor_vel_to_base_vel" => true,
    "OmniBase.move_by" => true,
    "OmniBase.pause_transport" => true,
    "OmniBase.pretty_print" => true,
    "OmniBase.pull_status" => true,
    "OmniBase.push_command" => true,
    "OmniBase.rotate_by" => true,
    "OmniBase.set_curr_max_accel_w_r" => true,
    "OmniBase.set_curr_max_accel_xy_m" => true,
    "OmniBase.set_curr_max_vel_w_r" => true,
    "OmniBase.set_curr_max_vel_xy_m" => true,
    "OmniBase.set_guarded_contact_sensitivity" => true,
    "OmniBase.set_velocity" => true,
    "OmniBase.startup" => true,
    "OmniBase.step_sentry" => true,
    "OmniBase.stop" => true,
    "OmniBase.translate_by" => true,
    "OmniBase.unpause_transport" => true,
    "OmniBase.wait_until_at_setpoint" => true,
    "OmniBase.wait_while_is_moving" => true,
    "OmniBase.wheel_move_by" => true,
    "OmniBase.wheel_move_to" => true,
    "OmniBaseClient.enable_freewheel_mode" => true,
    "OmniBaseClient.enable_hold_mode" => true,
    "OmniBaseClient.get_guarded_contact_modes" => true,
    "OmniBaseClient.hard_stop" => true,
    "OmniBaseClient.is_moving" => true,
    "OmniBaseClient.rotate_by" => true,
    "OmniBaseClient.set_guarded_contact_sensitivity" => true,
    "OmniBaseClient.set_velocity" => true,
    "OmniBaseClient.stop" => true,
    "OmniBaseClient.translate_by" => true,
    "OmniBaseClient.wheel_move_by" => true,
    "OmniBaseClient.wheel_move_to" => true,
    "ParallelGripper.home" => true,
    "ParallelGripper.mm_to_servo_rad" => true,
    "ParallelGripper.move_by" => true,
    "ParallelGripper.move_by_mm" => true,
    "ParallelGripper.move_to" => true,
    "ParallelGripper.move_to_mm" => true,
    "ParallelGripper.pose" => true,
    "ParallelGripper.pretty_print" => true,
    "ParallelGripper.pull_status" => true,
    "ParallelGripper.servo_rad_to_mm" => true,
    "ParallelGripper.set_velocity" => true,
    "ParallelGripper.startup" => true,
    "ParallelGripper.step_sentry" => true,
    "ParallelGripperClient.move_by_mm" => true,
    "ParallelGripperClient.move_to_mm" => true,
    "ParallelGripperMetadata.actuator_to_aperture" => true,
    "ParallelGripperMetadata.actuator_to_command" => true,
    "ParallelGripperMetadata.aperture_to_actuator" => true,
    "ParallelGripperMetadata.client_class" => true,
    "ParallelGripperMetadata.command_to_actuator" => true,
    "ParallelGripperMetadata.command_to_urdf" => true,
    "ParallelGripperMetadata.status_to_metadata" => true,
    "ParallelGripperMetadata.urdf_to_command" => true,
    "Pimu.board_reset" => true,
    "Pimu.cliff_event_reset" => true,
    "Pimu.get_cpu_temp" => true,
    "Pimu.get_current" => true,
    "Pimu.get_temp" => true,
    "Pimu.get_voltage" => true,
    "Pimu.imu_reset" => true,
    "Pimu.pack_config" => true,
    "Pimu.pack_trigger" => true,
    "Pimu.pretty_print" => true,
    "Pimu.pull_status" => true,
    "Pimu.push_command" => true,
    "Pimu.rpc_board_info_reply" => true,
    "Pimu.rpc_config_reply" => true,
    "Pimu.rpc_motor_sync_reply" => true,
    "Pimu.rpc_status_reply" => true,
    "Pimu.rpc_trigger_reply" => true,
    "Pimu.runstop_event_reset" => true,
    "Pimu.runstop_event_trigger" => true,
    "Pimu.set_buzzer_off" => true,
    "Pimu.set_buzzer_on" => true,
    "Pimu.set_fan_off" => true,
    "Pimu.set_fan_on" => true,
    "Pimu.startup" => true,
    "Pimu.step_sentry" => true,
    "Pimu.stop" => true,
    "Pimu.trigger_beep" => true,
    "Pimu.trigger_motor_sync" => true,
    "Pimu.unpack_board_info" => true,
    "Pimu.unpack_status" => true,
    "PimuBase.board_reset" => true,
    "PimuBase.cliff_event_reset" => true,
    "PimuBase.disable_firmware_trace" => true,
    "PimuBase.enable_firmware_trace" => true,
    "PimuBase.get_cpu_temp" => true,
    "PimuBase.get_current" => true,
    "PimuBase.get_current_charge" => true,
    "PimuBase.get_current_efuse" => true,
    "PimuBase.get_current_shunt" => true,
    "PimuBase.get_temp" => true,
    "PimuBase.get_tilt_type" => true,
    "PimuBase.get_voltage" => true,
    "PimuBase.imu_reset" => true,
    "PimuBase.is_ready_for_sync" => true,
    "PimuBase.pack_config" => true,
    "PimuBase.pack_trigger" => true,
    "PimuBase.pretty_print" => true,
    "PimuBase.pull_load_test" => true,
    "PimuBase.pull_status" => true,
    "PimuBase.pull_status_async" => true,
    "PimuBase.pull_status_aux" => true,
    "PimuBase.push_command" => true,
    "PimuBase.push_command_async" => true,
    "PimuBase.push_load_test" => true,
    "PimuBase.read_firmware_trace" => true,
    "PimuBase.rpc_board_info_reply" => true,
    "PimuBase.rpc_config_reply" => true,
    "PimuBase.rpc_motor_sync_reply" => true,
    "PimuBase.rpc_read_firmware_trace_reply" => true,
    "PimuBase.rpc_status_reply" => true,
    "PimuBase.rpc_trigger_reply" => true,
    "PimuBase.runstop_event_reset" => true,
    "PimuBase.runstop_event_trigger" => true,
    "PimuBase.set_buzzer_off" => true,
    "PimuBase.set_buzzer_on" => true,
    "PimuBase.set_config" => true,
    "PimuBase.set_fan_off" => true,
    "PimuBase.set_fan_on" => true,
    "PimuBase.startup" => true,
    "PimuBase.step_sentry" => true,
    "PimuBase.stop" => true,
    "PimuBase.trigger_beep" => true,
    "PimuBase.trigger_lightbar_test" => true,
    "PimuBase.trigger_motor_sync" => true,
    "PimuBase.unpack_board_info" => true,
    "PimuBase.unpack_status" => true,
    "Pimu_Protocol_P0.unpack_status" => true,
    "Pimu_Protocol_P1.disable_firmware_trace" => true,
    "Pimu_Protocol_P1.enable_firmware_trace" => true,
    "Pimu_Protocol_P1.read_firmware_trace" => true,
    "Pimu_Protocol_P1.rpc_read_firmware_trace_reply" => true,
    "Pimu_Protocol_P1.unpack_status" => true,
    "Pimu_Protocol_P2.disable_firmware_trace" => true,
    "Pimu_Protocol_P2.enable_firmware_trace" => true,
    "Pimu_Protocol_P2.read_firmware_trace" => true,
    "Pimu_Protocol_P2.rpc_read_firmware_trace_reply" => true,
    "Pimu_Protocol_P2.unpack_debug_trace" => true,
    "Pimu_Protocol_P2.unpack_print_trace" => true,
    "Pimu_Protocol_P2.unpack_status" => true,
    "Pimu_Protocol_P3.is_ready_for_sync" => true,
    "Pimu_Protocol_P3.pull_load_test" => true,
    "Pimu_Protocol_P3.pull_status_aux" => true,
    "Pimu_Protocol_P3.push_load_test" => true,
    "Pimu_Protocol_P3.rpc_load_test_pull_reply" => true,
    "Pimu_Protocol_P3.rpc_load_test_push_reply" => true,
    "Pimu_Protocol_P3.rpc_motor_sync_reply" => true,
    "Pimu_Protocol_P3.rpc_status_aux_reply" => true,
    "Pimu_Protocol_P3.trigger_motor_sync" => true,
    "Pimu_Protocol_P3.unpack_motor_sync_reply" => true,
    "Pimu_Protocol_P3.unpack_status_aux" => true,
    "Pimu_Protocol_P4.unpack_status" => true,
    "Pimu_Protocol_P5.unpack_status" => true,
    "Pimu_Protocol_P6.unpack_status" => true,
    "PowerPeriphBase.board_reset" => true,
    "PowerPeriphBase.enable_rate_logging" => true,
    "PowerPeriphBase.get_periph_power_state" => true,
    "PowerPeriphBase.get_rate_log" => true,
    "PowerPeriphBase.get_runstop_cause" => true,
    "PowerPeriphBase.load_rpc_results" => true,
    "PowerPeriphBase.pause_transport" => true,
    "PowerPeriphBase.pretty_print" => true,
    "PowerPeriphBase.pull_status" => true,
    "PowerPeriphBase.push_command" => true,
    "PowerPeriphBase.startup" => true,
    "PowerPeriphBase.step_sentry" => true,
    "PowerPeriphBase.stop" => true,
    "PowerPeriphBase.trigger_motor_sync" => true,
    "PowerPeriphBase.unpause_transport" => true,
    "Robot.custom_excepthook" => true,
    "Robot.disable_collision_mgmt" => true,
    "Robot.enable_collision_mgmt" => true,
    "Robot.follow_trajectory" => true,
    "Robot.get_status" => true,
    "Robot.get_stow_pos" => true,
    "Robot.home" => true,
    "Robot.is_calibrated" => true,
    "Robot.is_homed" => true,
    "Robot.is_trajectory_active" => true,
    "Robot.pretty_print" => true,
    "Robot.push_command" => true,
    "Robot.push_command_coro" => true,
    "Robot.set_guarded_contact_sensitivity" => true,
    "Robot.start_event_loop" => true,
    "Robot.startup" => true,
    "Robot.stop" => true,
    "Robot.stop_event_loop" => true,
    "Robot.stop_trajectory" => true,
    "Robot.stow" => true,
    "Robot.wait_command" => true,
    "RobotClient.clear_runstop" => true,
    "RobotClient.get_guarded_contact_modes" => true,
    "RobotClient.home" => true,
    "RobotClient.is_homed" => true,
    "RobotClient.is_moving" => true,
    "RobotClient.is_runstopped" => true,
    "RobotClient.pause_sentry" => true,
    "RobotClient.run" => true,
    "RobotClient.set_guarded_contact_sensitivity" => true,
    "RobotClient.stow" => true,
    "RobotClient.trigger_motor_sync" => true,
    "RobotClient.trigger_runstop" => true,
    "RobotClient.unpause_sentry" => true,
    "RobotClient.wait_command" => true,
    "RobotClient.wait_on_motion_finish" => true,
    "RobotClient.wait_on_motion_start" => true,
    "RobotClientLineSensorLoop.apply_tare" => true,
    "RobotClientLineSensorLoop.calibrated_sensors" => true,
    "RobotClientLineSensorLoop.is_sensor_updated" => true,
    "RobotClientLineSensorLoop.pull_status" => true,
    "RobotClientLineSensorLoop.stop" => true,
    "RobotClientLineSensorLoop.uncalibrated_sensors" => true,
    "RobotClientLineSensorLoop.wait_on_sensor_updated" => true,
    "RobotCollision.disable_model" => true,
    "RobotCollision.enable_model" => true,
    "RobotCollision.startup" => true,
    "RobotCollision.step" => true,
    "RobotCollisionCompute.alert" => true,
    "RobotCollisionCompute.is_link_in_collsion" => true,
    "RobotCollisionCompute.pretty_print" => true,
    "RobotCollisionCompute.startup" => true,
    "RobotCollisionCompute.step" => true,
    "RobotCollisionCompute.was_link_in_collsion" => true,
    "RobotCollisionMgmt.alert" => true,
    "RobotCollisionMgmt.check_pts_in_cube" => true,
    "RobotCollisionMgmt.disable" => true,
    "RobotCollisionMgmt.enable" => true,
    "RobotCollisionMgmt.get_joint_configuration" => true,
    "RobotCollisionMgmt.get_joint_motor" => true,
    "RobotCollisionMgmt.is_link_in_collsion" => true,
    "RobotCollisionMgmt.pretty_print" => true,
    "RobotCollisionMgmt.startup" => true,
    "RobotCollisionMgmt.step" => true,
    "RobotCollisionMgmt.stop" => true,
    "RobotCollisionMgmt.was_link_in_collsion" => true,
    "RobotCollisionModel.limit" => true,
    "RobotCollisionModel.step" => true,
    "RobotCore.clear_runstop" => true,
    "RobotCore.get_rate_log" => true,
    "RobotCore.get_status" => true,
    "RobotCore.get_status_aux" => true,
    "RobotCore.get_subsystem" => true,
    "RobotCore.home" => true,
    "RobotCore.is_homed" => true,
    "RobotCore.is_runstopped" => true,
    "RobotCore.is_stowed" => true,
    "RobotCore.load_rpc_results" => true,
    "RobotCore.pause_transport" => true,
    "RobotCore.pretty_print" => true,
    "RobotCore.pull_status" => true,
    "RobotCore.pull_status_aux" => true,
    "RobotCore.push_command" => true,
    "RobotCore.startup" => true,
    "RobotCore.stop" => true,
    "RobotCore.stow" => true,
    "RobotCore.trigger_motor_sync" => true,
    "RobotCore.trigger_runstop" => true,
    "RobotCore.unpause_transport" => true,
    "RobotCore.wait_command" => true,
    "RobotDynamixelThread.run" => true,
    "RobotJoints.actuator_to_aperture" => true,
    "RobotJoints.actuator_to_command" => true,
    "RobotJoints.actuator_to_command_velocity" => true,
    "RobotJoints.actuator_to_normalized" => true,
    "RobotJoints.actuator_to_urdf" => true,
    "RobotJoints.actuator_to_urdf_velocity" => true,
    "RobotJoints.aperture_to_actuator" => true,
    "RobotJoints.aperture_to_normalized" => true,
    "RobotJoints.aperture_to_urdf" => true,
    "RobotJoints.command_to_actuator" => true,
    "RobotJoints.command_to_actuator_velocity" => true,
    "RobotJoints.command_to_urdf" => true,
    "RobotJoints.command_to_urdf_velocity" => true,
    "RobotJoints.conversion_gain" => true,
    "RobotJoints.convert_delta" => true,
    "RobotJoints.get_base_params" => true,
    "RobotJoints.get_gripper" => true,
    "RobotJoints.get_gripper_model" => true,
    "RobotJoints.get_joint_params" => true,
    "RobotJoints.gripper_name" => true,
    "RobotJoints.normalized_to_actuator" => true,
    "RobotJoints.normalized_to_aperture" => true,
    "RobotJoints.normalized_to_urdf" => true,
    "RobotJoints.position_independent_velocity_limit" => true,
    "RobotJoints.raise_joint_specific_warning" => true,
    "RobotJoints.to_subsystem_units" => true,
    "RobotJoints.urdf_to_actuator" => true,
    "RobotJoints.urdf_to_actuator_velocity" => true,
    "RobotJoints.urdf_to_aperture" => true,
    "RobotJoints.urdf_to_command" => true,
    "RobotJoints.urdf_to_command_velocity" => true,
    "RobotJoints.urdf_to_normalized" => true,
    "RobotJoints.velocity_limit" => true,
    "RobotModel.get_config" => true,
    "RobotModel.get_dof" => true,
    "RobotModel.get_footprint" => true,
    "RobotModel.set_camera_to_head" => true,
    "RobotModel.set_config" => true,
    "RobotModel.set_head_config" => true,
    "RobotMonitor.monitor_base_bump_event" => true,
    "RobotMonitor.monitor_base_cliff_event" => true,
    "RobotMonitor.monitor_current" => true,
    "RobotMonitor.monitor_dynamixel_flags" => true,
    "RobotMonitor.monitor_guarded_contact" => true,
    "RobotMonitor.monitor_over_tilt_alert" => true,
    "RobotMonitor.monitor_runstop" => true,
    "RobotMonitor.monitor_voltage" => true,
    "RobotMonitor.monitor_wrist_single_tap" => true,
    "RobotMonitor.startup" => true,
    "RobotMonitor.step" => true,
    "RobotMovementController.start_movement" => true,
    "RobotMovementController.stop" => true,
    "RobotPose.to_dict" => true,
    "RobotSentry.startup" => true,
    "RobotSentry.step" => true,
    "RobotServer.cb_routine_update_controller" => true,
    "RobotServer.is_homed" => true,
    "RobotServer.pause_sentry" => true,
    "RobotServer.publish_status_msg" => true,
    "RobotServer.run_controller" => true,
    "RobotServer.startup" => true,
    "RobotServer.stop" => true,
    "RobotServer.unpause_sentry" => true,
    "RobotServer.update_cpu_status" => true,
    "RobotThread.run" => true,
    "RobotTrace.add_trace_callback" => true,
    "RobotTrace.cleanup" => true,
    "RobotTrace.default_trace" => true,
    "RobotTrace.get_trace" => true,
    "RobotTrace.step" => true,
    "RoutineEndOfArmHome.cancel" => true,
    "RoutineRobotHome.cancel" => true,
    "RoutineRobotStow.run" => true,
    "SentryOmniBaseGuardedContact.step" => true,
    "Stepper.board_reset" => true,
    "Stepper.current_to_effort" => true,
    "Stepper.current_to_torque" => true,
    "Stepper.disable_guarded_mode" => true,
    "Stepper.disable_runstop" => true,
    "Stepper.disable_sync_mode" => true,
    "Stepper.effort_to_current" => true,
    "Stepper.enable_current" => true,
    "Stepper.enable_freewheel" => true,
    "Stepper.enable_guarded_mode" => true,
    "Stepper.enable_hold" => true,
    "Stepper.enable_pos_pid" => true,
    "Stepper.enable_pos_traj" => true,
    "Stepper.enable_pos_traj_incr" => true,
    "Stepper.enable_runstop" => true,
    "Stepper.enable_safety" => true,
    "Stepper.enable_sync_mode" => true,
    "Stepper.enable_vel_pid" => true,
    "Stepper.enable_vel_traj" => true,
    "Stepper.expand_protocol_methods" => true,
    "Stepper.get_chip_id" => true,
    "Stepper.mark_position" => true,
    "Stepper.menu_transaction" => true,
    "Stepper.pack_command" => true,
    "Stepper.pack_gains" => true,
    "Stepper.pack_motion_limits" => true,
    "Stepper.pack_trigger" => true,
    "Stepper.pretty_print" => true,
    "Stepper.print_menu" => true,
    "Stepper.pull_status" => true,
    "Stepper.push_command" => true,
    "Stepper.read_encoder_calibration_from_YAML" => true,
    "Stepper.read_encoder_calibration_from_flash" => true,
    "Stepper.read_gains_from_flash" => true,
    "Stepper.reset_motion_gen" => true,
    "Stepper.reset_pos_calibrated" => true,
    "Stepper.rpc_board_info_reply" => true,
    "Stepper.rpc_command_reply" => true,
    "Stepper.rpc_enc_calib_reply" => true,
    "Stepper.rpc_gains_reply" => true,
    "Stepper.rpc_load_test_reply" => true,
    "Stepper.rpc_menu_on_reply" => true,
    "Stepper.rpc_motion_limits_reply" => true,
    "Stepper.rpc_read_gains_from_flash_reply" => true,
    "Stepper.rpc_status_reply" => true,
    "Stepper.rpc_trigger_reply" => true,
    "Stepper.set_command" => true,
    "Stepper.set_gains" => true,
    "Stepper.set_load_test" => true,
    "Stepper.set_motion_limits" => true,
    "Stepper.set_pos_calibrated" => true,
    "Stepper.startup" => true,
    "Stepper.step_sentry" => true,
    "Stepper.stop" => true,
    "Stepper.torque_to_current" => true,
    "Stepper.turn_menu_interface_on" => true,
    "Stepper.turn_rpc_interface_on" => true,
    "Stepper.unpack_board_info" => true,
    "Stepper.unpack_gains" => true,
    "Stepper.unpack_status" => true,
    "Stepper.wait_until_at_setpoint" => true,
    "Stepper.write_encoder_calibration_to_YAML" => true,
    "Stepper.write_encoder_calibration_to_flash" => true,
    "Stepper.write_gains_to_YAML" => true,
    "Stepper.write_gains_to_flash" => true,
    "StepperAux.pull_load_test" => true,
    "StepperAux.pull_status_aux" => true,
    "StepperAux.push_load_test" => true,
    "StepperBase.board_reset" => true,
    "StepperBase.check_nan_value" => true,
    "StepperBase.current_to_effort" => true,
    "StepperBase.current_to_effort_pct" => true,
    "StepperBase.current_to_effort_ticks" => true,
    "StepperBase.current_to_torque" => true,
    "StepperBase.disable_firmware_trace" => true,
    "StepperBase.disable_guarded_mode" => true,
    "StepperBase.disable_runstop" => true,
    "StepperBase.disable_sync_mode" => true,
    "StepperBase.effort_pct_to_current" => true,
    "StepperBase.effort_ticks_to_current" => true,
    "StepperBase.effort_to_current" => true,
    "StepperBase.enable_current" => true,
    "StepperBase.enable_firmware_trace" => true,
    "StepperBase.enable_freewheel" => true,
    "StepperBase.enable_guarded_mode" => true,
    "StepperBase.enable_hold" => true,
    "StepperBase.enable_pos_pid" => true,
    "StepperBase.enable_pos_traj" => true,
    "StepperBase.enable_pos_traj_incr" => true,
    "StepperBase.enable_pos_traj_waypoint" => true,
    "StepperBase.enable_rate_logging" => true,
    "StepperBase.enable_runstop" => true,
    "StepperBase.enable_safety" => true,
    "StepperBase.enable_sync_mode" => true,
    "StepperBase.enable_vel_pid" => true,
    "StepperBase.enable_vel_traj" => true,
    "StepperBase.get_chip_id" => true,
    "StepperBase.get_rate_log" => true,
    "StepperBase.get_stepper_type" => true,
    "StepperBase.is_sync_required" => true,
    "StepperBase.load_rpc_results" => true,
    "StepperBase.mark_position" => true,
    "StepperBase.mark_position_on_contact" => true,
    "StepperBase.menu_transaction" => true,
    "StepperBase.pack_command" => true,
    "StepperBase.pack_gains" => true,
    "StepperBase.pack_motion_limits" => true,
    "StepperBase.pack_trajectory_segment" => true,
    "StepperBase.pack_trigger" => true,
    "StepperBase.pause_transport" => true,
    "StepperBase.pretty_print" => true,
    "StepperBase.print_menu" => true,
    "StepperBase.pull_load_test" => true,
    "StepperBase.pull_status" => true,
    "StepperBase.pull_status_async" => true,
    "StepperBase.pull_status_aux" => true,
    "StepperBase.push_command" => true,
    "StepperBase.push_command_async" => true,
    "StepperBase.push_load_test" => true,
    "StepperBase.read_encoder_calibration_from_YAML" => true,
    "StepperBase.read_encoder_calibration_from_flash" => true,
    "StepperBase.read_gains_from_flash" => true,
    "StepperBase.read_stepper_type_from_flash" => true,
    "StepperBase.reset_mark_position_on_contact" => true,
    "StepperBase.reset_motion_gen" => true,
    "StepperBase.reset_pos_calibrated" => true,
    "StepperBase.rpc_board_info_reply" => true,
    "StepperBase.rpc_command_reply" => true,
    "StepperBase.rpc_enc_calib_reply" => true,
    "StepperBase.rpc_gains_reply" => true,
    "StepperBase.rpc_load_test_reply" => true,
    "StepperBase.rpc_menu_on_reply" => true,
    "StepperBase.rpc_motion_limits_reply" => true,
    "StepperBase.rpc_read_firmware_trace_reply" => true,
    "StepperBase.rpc_read_gains_from_flash_reply" => true,
    "StepperBase.rpc_reset_traj_reply" => true,
    "StepperBase.rpc_set_next_traj_seg_reply" => true,
    "StepperBase.rpc_start_new_traj_reply" => true,
    "StepperBase.rpc_status_reply" => true,
    "StepperBase.rpc_trigger_reply" => true,
    "StepperBase.set_command" => true,
    "StepperBase.set_gains" => true,
    "StepperBase.set_load_test" => true,
    "StepperBase.set_motion_limits" => true,
    "StepperBase.set_next_trajectory_segment" => true,
    "StepperBase.set_pos_calibrated" => true,
    "StepperBase.start_waypoint_trajectory" => true,
    "StepperBase.startup" => true,
    "StepperBase.step_sentry" => true,
    "StepperBase.stop" => true,
    "StepperBase.stop_waypoint_trajectory" => true,
    "StepperBase.torque_to_current" => true,
    "StepperBase.turn_menu_interface_on" => true,
    "StepperBase.turn_rpc_interface_on" => true,
    "StepperBase.unpack_board_info" => true,
    "StepperBase.unpack_gains" => true,
    "StepperBase.unpack_status" => true,
    "StepperBase.unpause_transport" => true,
    "StepperBase.wait_until_at_setpoint" => true,
    "StepperBase.wait_while_is_moving" => true,
    "StepperBase.write_encoder_calibration_to_YAML" => true,
    "StepperBase.write_encoder_calibration_to_flash" => true,
    "StepperBase.write_gains_to_YAML" => true,
    "StepperBase.write_gains_to_flash" => true,
    "StepperBase.write_stepper_type_to_flash" => true,
    "StepperCalibration.get_chip_id" => true,
    "StepperCalibration.menu_transaction" => true,
    "StepperCalibration.print_menu" => true,
    "StepperCalibration.read_encoder_calibration_from_YAML" => true,
    "StepperCalibration.read_encoder_calibration_from_flash" => true,
    "StepperCalibration.turn_menu_interface_on" => true,
    "StepperCalibration.turn_rpc_interface_on" => true,
    "StepperCalibration.write_encoder_calibration_to_YAML" => true,
    "StepperCalibration.write_encoder_calibration_to_flash" => true,
    "StepperHelpers.check_nan_value" => true,
    "StepperHelpers.current_to_effort_pct" => true,
    "StepperHelpers.current_to_effort_ticks" => true,
    "StepperHelpers.effort_pct_to_current" => true,
    "StepperHelpers.effort_ticks_to_current" => true,
    "StepperHelpers.get_decay_mode" => true,
    "StepperHelpers.get_stepper_type" => true,
    "StepperHelpers.get_temperature" => true,
    "StepperHelpers.get_toff_time" => true,
    "StepperHelpers.get_voltage" => true,
    "StepperHelpers.read_stepper_type_from_flash" => true,
    "StepperHelpers.write_stepper_type_to_flash" => true,
    "StepperMotion.disable_guarded_mode" => true,
    "StepperMotion.disable_runstop" => true,
    "StepperMotion.disable_sync_mode" => true,
    "StepperMotion.enable_current" => true,
    "StepperMotion.enable_freewheel" => true,
    "StepperMotion.enable_guarded_mode" => true,
    "StepperMotion.enable_hold" => true,
    "StepperMotion.enable_pos_pid" => true,
    "StepperMotion.enable_pos_traj" => true,
    "StepperMotion.enable_pos_traj_incr" => true,
    "StepperMotion.enable_runstop" => true,
    "StepperMotion.enable_safety" => true,
    "StepperMotion.enable_sync_mode" => true,
    "StepperMotion.enable_vel_pid" => true,
    "StepperMotion.enable_vel_traj" => true,
    "StepperMotion.is_sync_required" => true,
    "StepperMotion.set_command" => true,
    "StepperMotion.set_guarded_contact_sensitivity" => true,
    "StepperMotion.set_motion_limits" => true,
    "StepperMotion.step_sentry" => true,
    "StepperMotion.wait_until_at_setpoint" => true,
    "StepperMotion.wait_while_is_moving" => true,
    "StepperTrace.disable_firmware_trace" => true,
    "StepperTrace.enable_firmware_trace" => true,
    "StepperTrace.read_firmware_trace" => true,
    "Stepper_Protocol_P0.pretty_print" => true,
    "Stepper_Protocol_P0.unpack_status" => true,
    "Stepper_Protocol_P1.disable_firmware_trace" => true,
    "Stepper_Protocol_P1.enable_firmware_trace" => true,
    "Stepper_Protocol_P1.enable_pos_traj_waypoint" => true,
    "Stepper_Protocol_P1.pack_trajectory_segment" => true,
    "Stepper_Protocol_P1.pretty_print" => true,
    "Stepper_Protocol_P1.read_firmware_trace" => true,
    "Stepper_Protocol_P1.rpc_read_firmware_trace_reply" => true,
    "Stepper_Protocol_P1.rpc_reset_traj_reply" => true,
    "Stepper_Protocol_P1.rpc_set_next_traj_seg_reply" => true,
    "Stepper_Protocol_P1.rpc_start_new_traj_reply" => true,
    "Stepper_Protocol_P1.set_next_trajectory_segment" => true,
    "Stepper_Protocol_P1.start_waypoint_trajectory" => true,
    "Stepper_Protocol_P1.stop_waypoint_trajectory" => true,
    "Stepper_Protocol_P1.unpack_debug_trace" => true,
    "Stepper_Protocol_P1.unpack_status" => true,
    "Stepper_Protocol_P2.disable_firmware_trace" => true,
    "Stepper_Protocol_P2.enable_firmware_trace" => true,
    "Stepper_Protocol_P2.read_firmware_trace" => true,
    "Stepper_Protocol_P2.rpc_read_firmware_trace_reply" => true,
    "Stepper_Protocol_P2.unpack_debug_trace" => true,
    "Stepper_Protocol_P2.unpack_print_trace" => true,
    "Stepper_Protocol_P2.unpack_status" => true,
    "Stepper_Protocol_P3.pull_load_test" => true,
    "Stepper_Protocol_P3.pull_status_aux" => true,
    "Stepper_Protocol_P3.push_load_test" => true,
    "Stepper_Protocol_P3.rpc_command_reply" => true,
    "Stepper_Protocol_P3.rpc_load_test_pull_reply" => true,
    "Stepper_Protocol_P3.rpc_load_test_push_reply" => true,
    "Stepper_Protocol_P3.rpc_set_next_traj_seg_reply" => true,
    "Stepper_Protocol_P3.rpc_start_new_traj_reply" => true,
    "Stepper_Protocol_P3.rpc_status_aux_reply" => true,
    "Stepper_Protocol_P3.unpack_command_reply" => true,
    "Stepper_Protocol_P3.unpack_status_aux" => true,
    "Stepper_Protocol_P4.get_voltage" => true,
    "Stepper_Protocol_P4.pack_gains" => true,
    "Stepper_Protocol_P4.unpack_gains" => true,
    "Stepper_Protocol_P4.unpack_status" => true,
    "Stepper_Protocol_P5.read_stepper_type_from_flash" => true,
    "Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply" => true,
    "Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply" => true,
    "Stepper_Protocol_P5.write_stepper_type_to_flash" => true,
    "Stepper_Protocol_P7.foo" => true,
    "Stepper_Protocol_P8.set_command" => true,
    "StretchGripper.home" => true,
    "StretchGripper.move_by" => true,
    "StretchGripper.move_to" => true,
    "StretchGripper.pct_to_world_rad" => true,
    "StretchGripper.pose" => true,
    "StretchGripper.pretty_print" => true,
    "StretchGripper.pull_status" => true,
    "StretchGripper.set_velocity" => true,
    "StretchGripper.startup" => true,
    "StretchGripper.step_sentry" => true,
    "StretchGripper.world_rad_to_pct" => true,
    "StretchGripper3Pro.home" => true,
    "StretchGripper3Pro.pull_status" => true,
    "StretchGripper3Pro.step_sentry" => true,
    "StretchGripperMetadata.actuator_to_aperture" => true,
    "StretchGripperMetadata.actuator_to_command" => true,
    "StretchGripperMetadata.aperture_to_actuator" => true,
    "StretchGripperMetadata.client_class" => true,
    "StretchGripperMetadata.command_to_actuator" => true,
    "StretchGripperMetadata.command_to_urdf" => true,
    "StretchGripperMetadata.status_to_metadata" => true,
    "StretchGripperMetadata.urdf_to_command" => true,
    "ToolStretchGripper.get_joint_configuration" => true,
    "ToolStretchGripper.stow" => true,
    "Wacc.board_reset" => true,
    "Wacc.pack_command" => true,
    "Wacc.pack_config" => true,
    "Wacc.pretty_print" => true,
    "Wacc.pull_status" => true,
    "Wacc.push_command" => true,
    "Wacc.rpc_board_info_reply" => true,
    "Wacc.rpc_command_reply" => true,
    "Wacc.rpc_config_reply" => true,
    "Wacc.rpc_status_reply" => true,
    "Wacc.set_D2" => true,
    "Wacc.set_D3" => true,
    "Wacc.startup" => true,
    "Wacc.stop" => true,
    "Wacc.unpack_board_info" => true,
    "Wacc.unpack_status" => true,
    "WaccBase.board_reset" => true,
    "WaccBase.disable_firmware_trace" => true,
    "WaccBase.enable_firmware_trace" => true,
    "WaccBase.pack_command" => true,
    "WaccBase.pack_config" => true,
    "WaccBase.pretty_print" => true,
    "WaccBase.pull_load_test" => true,
    "WaccBase.pull_status" => true,
    "WaccBase.pull_status_async" => true,
    "WaccBase.push_command" => true,
    "WaccBase.push_command_async" => true,
    "WaccBase.push_load_test" => true,
    "WaccBase.read_firmware_trace" => true,
    "WaccBase.rpc_board_info_reply" => true,
    "WaccBase.rpc_command_reply" => true,
    "WaccBase.rpc_config_reply" => true,
    "WaccBase.rpc_enable_transport_v1_reply" => true,
    "WaccBase.rpc_read_firmware_trace_reply" => true,
    "WaccBase.rpc_status_reply" => true,
    "WaccBase.set_D2" => true,
    "WaccBase.set_D3" => true,
    "WaccBase.startup" => true,
    "WaccBase.stop" => true,
    "WaccBase.unpack_board_info" => true,
    "WaccBase.unpack_status" => true,
    "Wacc_Protocol_P0.unpack_status" => true,
    "Wacc_Protocol_P1.disable_firmware_trace" => true,
    "Wacc_Protocol_P1.enable_firmware_trace" => true,
    "Wacc_Protocol_P1.read_firmware_trace" => true,
    "Wacc_Protocol_P1.rpc_read_firmware_trace_reply" => true,
    "Wacc_Protocol_P1.unpack_status" => true,
    "Wacc_Protocol_P2.disable_firmware_trace" => true,
    "Wacc_Protocol_P2.enable_firmware_trace" => true,
    "Wacc_Protocol_P2.read_firmware_trace" => true,
    "Wacc_Protocol_P2.rpc_read_firmware_trace_reply" => true,
    "Wacc_Protocol_P2.unpack_debug_trace" => true,
    "Wacc_Protocol_P2.unpack_print_trace" => true,
    "Wacc_Protocol_P2.unpack_status" => true,
    "Wacc_Protocol_P3.pull_load_test" => true,
    "Wacc_Protocol_P3.push_load_test" => true,
    "Wacc_Protocol_P3.rpc_load_test_pull_reply" => true,
    "Wacc_Protocol_P3.rpc_load_test_push_reply" => true,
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
