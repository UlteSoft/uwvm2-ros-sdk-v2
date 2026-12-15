package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/hello_robot/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1";
our $DEFAULT_VERSION = 512;
our $DEFAULT_PROFILE_ID = 2260725097;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 175;
our $WIRE_TYPE_COUNT = 120;
our $OFFICIAL_RECORD_COUNT = 120;
our $OFFICIAL_CONSTANT_COUNT = 103;
our $ROUTE_COUNT = 9280;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 416;
our $COMMAND_ROUTE_COUNT = 8864;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 168;
our @OPERATIONS = (
    "hello_robot.version", "hello_robot.profile", "hello_robot.wire.decode", "hello_robot.wire.encode",
    "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result"
);
our %PROFILES = (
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
);
our %WIRE_TYPES = (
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
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
    "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
    "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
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
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "ax", num => 0, idx => 0, off => 0, w => 4, big => 0, sample => [0, 0, 0, 63] },
    { name => "az", num => 2, idx => 0, off => 8, w => 4, big => 0, sample => [0, 0, 24, 65] },
    { name => "a0", num => 3, idx => 0, off => 12, w => 2, big => 0, sample => [136, 255] },
    { name => "single_tap_count", num => 8, idx => 0, off => 18, w => 4, big => 0, sample => [1, 2, 0, 0] },
    { name => "timestamp", num => 10, idx => 0, off => 26, w => 4, big => 0, sample => [120, 86, 52, 18] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 0, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('hello_robot.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('hello_robot.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 5;
our $DOMAIN_CONTROL_HZ = 100;
our $STRETCH_RUNSTOP_OFF = 0;
our $STRETCH_RUNSTOP_ON = 1;
our $STRETCH_MODE_POSITION = 1;
our $STRETCH_MODE_NAVIGATION = 2;
our $STRETCH_MODE_TRAJECTORY = 3;
our $STRETCH_HOMED_TRUE = 1;
our $STRETCH_GRIPPER_CLOSE = 0;
our $STRETCH_GRIPPER_OPEN = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub stretch_runstop_mode_cmd_sample { return { ctrl_mode_code => 1, runstop_engage_bit => 0, home_lift_arm_bit => 1, wacc_safety_flag => 1, watchdog_ms => 200 }; }
sub stretch_runstop_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{ctrl_mode_code}, 0, 4); return 0 unless _wros_is_int_in($r->{runstop_engage_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{home_lift_arm_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{wacc_safety_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 20, 5000); return 1; }
sub stretch_runstop_mode_cmd_encode { my ($r) = @_; return undef unless stretch_runstop_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464995585), _wros_i32_le_bytes($r->{ctrl_mode_code}), _wros_i32_le_bytes($r->{runstop_engage_bit}), _wros_i32_le_bytes($r->{home_lift_arm_bit}), _wros_i32_le_bytes($r->{wacc_safety_flag}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub stretch_runstop_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995585; my $r = { ctrl_mode_code => _wros_read_i32_le($b, 4), runstop_engage_bit => _wros_read_i32_le($b, 8), home_lift_arm_bit => _wros_read_i32_le($b, 12), wacc_safety_flag => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return stretch_runstop_mode_cmd_validate($r) ? $r : undef; }
sub StretchRunstopModeCmd { return stretch_runstop_mode_cmd_sample(); }
sub stretch_mobile_arm_cmd_sample { return { axis_group_code => 1, base_vx_mm_s => 220, lift_pos_mm => 620, arm_ext_mm => 280, base_wz_mrad_s => 0 }; }
sub stretch_mobile_arm_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{axis_group_code}, 0, 3); return 0 unless _wros_is_int_in($r->{base_vx_mm_s}, -600, 600); return 0 unless _wros_is_int_in($r->{lift_pos_mm}, 0, 1100); return 0 unless _wros_is_int_in($r->{arm_ext_mm}, 0, 520); return 0 unless _wros_is_int_in($r->{base_wz_mrad_s}, -1500, 1500); return 1; }
sub stretch_mobile_arm_cmd_encode { my ($r) = @_; return undef unless stretch_mobile_arm_cmd_validate($r); return [_wros_i32_le_bytes(1464995586), _wros_i32_le_bytes($r->{axis_group_code}), _wros_i32_le_bytes($r->{base_vx_mm_s}), _wros_i32_le_bytes($r->{lift_pos_mm}), _wros_i32_le_bytes($r->{arm_ext_mm}), _wros_i32_le_bytes($r->{base_wz_mrad_s})]; }
sub stretch_mobile_arm_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995586; my $r = { axis_group_code => _wros_read_i32_le($b, 4), base_vx_mm_s => _wros_read_i32_le($b, 8), lift_pos_mm => _wros_read_i32_le($b, 12), arm_ext_mm => _wros_read_i32_le($b, 16), base_wz_mrad_s => _wros_read_i32_le($b, 20) }; return stretch_mobile_arm_cmd_validate($r) ? $r : undef; }
sub StretchMobileArmCmd { return stretch_mobile_arm_cmd_sample(); }
sub stretch_dex_wrist_gripper_cmd_sample { return { wrist_yaw_mrad => 120, wrist_pitch_mrad => -250, gripper_pct => 50, head_pan_mrad => 0, head_tilt_mrad => -400 }; }
sub stretch_dex_wrist_gripper_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{wrist_yaw_mrad}, -1750, 3900); return 0 unless _wros_is_int_in($r->{wrist_pitch_mrad}, -1570, 560); return 0 unless _wros_is_int_in($r->{gripper_pct}, -100, 100); return 0 unless _wros_is_int_in($r->{head_pan_mrad}, -3800, 1600); return 0 unless _wros_is_int_in($r->{head_tilt_mrad}, -1600, 450); return 1; }
sub stretch_dex_wrist_gripper_cmd_encode { my ($r) = @_; return undef unless stretch_dex_wrist_gripper_cmd_validate($r); return [_wros_i32_le_bytes(1464995587), _wros_i32_le_bytes($r->{wrist_yaw_mrad}), _wros_i32_le_bytes($r->{wrist_pitch_mrad}), _wros_i32_le_bytes($r->{gripper_pct}), _wros_i32_le_bytes($r->{head_pan_mrad}), _wros_i32_le_bytes($r->{head_tilt_mrad})]; }
sub stretch_dex_wrist_gripper_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995587; my $r = { wrist_yaw_mrad => _wros_read_i32_le($b, 4), wrist_pitch_mrad => _wros_read_i32_le($b, 8), gripper_pct => _wros_read_i32_le($b, 12), head_pan_mrad => _wros_read_i32_le($b, 16), head_tilt_mrad => _wros_read_i32_le($b, 20) }; return stretch_dex_wrist_gripper_cmd_validate($r) ? $r : undef; }
sub StretchDexWristGripperCmd { return stretch_dex_wrist_gripper_cmd_sample(); }
sub stretch_robot_telemetry_sample { return { runstop_active_bit => 0, homed_ready_bit => 1, pack_voltage_mv => 12800, lift_meas_mm => 618, arm_meas_mm => 279 }; }
sub stretch_robot_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{runstop_active_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{homed_ready_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{pack_voltage_mv}, 10500, 14600); return 0 unless _wros_is_int_in($r->{lift_meas_mm}, 0, 1100); return 0 unless _wros_is_int_in($r->{arm_meas_mm}, 0, 520); return 1; }
sub stretch_robot_telemetry_encode { my ($r) = @_; return undef unless stretch_robot_telemetry_validate($r); return [_wros_i32_le_bytes(1464995588), _wros_i32_le_bytes($r->{runstop_active_bit}), _wros_i32_le_bytes($r->{homed_ready_bit}), _wros_i32_le_bytes($r->{pack_voltage_mv}), _wros_i32_le_bytes($r->{lift_meas_mm}), _wros_i32_le_bytes($r->{arm_meas_mm})]; }
sub stretch_robot_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995588; my $r = { runstop_active_bit => _wros_read_i32_le($b, 4), homed_ready_bit => _wros_read_i32_le($b, 8), pack_voltage_mv => _wros_read_i32_le($b, 12), lift_meas_mm => _wros_read_i32_le($b, 16), arm_meas_mm => _wros_read_i32_le($b, 20) }; return stretch_robot_telemetry_validate($r) ? $r : undef; }
sub StretchRobotTelemetry { return stretch_robot_telemetry_sample(); }
sub new_stretch_homing_mode_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::StretchHomingModeClient'; }
package UwRosV2::PlatformRobot::StretchHomingModeClient;
sub home_and_set_runstop { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::stretch_runstop_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_stretch_base_lift_arm_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::StretchBaseLiftArmClient'; }
package UwRosV2::PlatformRobot::StretchBaseLiftArmClient;
sub move_base_lift_and_arm { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::stretch_mobile_arm_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_stretch_wrist_gripper_head_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::StretchWristGripperHeadClient'; }
package UwRosV2::PlatformRobot::StretchWristGripperHeadClient;
sub set_dex_wrist_and_gripper { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::stretch_dex_wrist_gripper_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_stretch_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::StretchTelemetryClient'; }
package UwRosV2::PlatformRobot::StretchTelemetryClient;
sub unpack_wacc_status { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::stretch_robot_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 31;
our $MUJOCO_NV = 29;
our $MUJOCO_NU = 8;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',vendor_native,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
