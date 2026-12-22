<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1";
    public const DEFAULT_VERSION = 512;
    public const DEFAULT_PROFILE_ID = 2260725097;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 175;
    public const WIRE_TYPE_COUNT = 120;
    public const OFFICIAL_RECORD_COUNT = 120;
    public const OFFICIAL_CONSTANT_COUNT = 103;
    public const ROUTE_COUNT = 9280;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 416;
    public const COMMAND_ROUTE_COUNT = 8864;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 1083;
    public const OPERATIONS = [
        "hello_robot.version", "hello_robot.profile", "hello_robot.wire.decode", "hello_robot.wire.encode",
        "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result"
    ];
    public const PROFILES = [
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
    ];
    public const WIRE_TYPES = [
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
    ];
    public const OFFICIAL_CONSTANTS = [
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
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
        "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
        "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
        "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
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
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/msg/JointComponentTolerance" => true,
        "control_msgs/msg/JointJog" => true, "control_msgs/msg/JointTolerance" => true, "diagnostic_msgs/msg/DiagnosticArray" => true, "diagnostic_msgs/msg/DiagnosticStatus" => true,
        "diagnostic_msgs/msg/KeyValue" => true, "geometry_msgs/msg/Point" => true, "geometry_msgs/msg/Point32" => true, "geometry_msgs/msg/Polygon" => true,
        "geometry_msgs/msg/PolygonStamped" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseStamped" => true, "geometry_msgs/msg/PoseWithCovariance" => true,
        "geometry_msgs/msg/PoseWithCovarianceStamped" => true, "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/TransformStamped" => true,
        "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/TwistStamped" => true, "geometry_msgs/msg/TwistWithCovariance" => true, "geometry_msgs/msg/TwistWithCovarianceStamped" => true,
        "geometry_msgs/msg/Vector3" => true, "hello_robot_serial/msg/UsbFrame" => true, "nav2_msgs/action/ComputePathToPose_Feedback" => true, "nav2_msgs/action/ComputePathToPose_FeedbackMessage" => true,
        "nav2_msgs/action/ComputePathToPose_GetResult_Request" => true, "nav2_msgs/action/ComputePathToPose_GetResult_Response" => true, "nav2_msgs/action/ComputePathToPose_Goal" => true, "nav2_msgs/action/ComputePathToPose_Result" => true,
        "nav2_msgs/action/ComputePathToPose_SendGoal_Request" => true, "nav2_msgs/action/ComputePathToPose_SendGoal_Response" => true, "nav2_msgs/action/DockRobot_Feedback" => true, "nav2_msgs/action/DockRobot_FeedbackMessage" => true,
        "nav2_msgs/action/DockRobot_GetResult_Request" => true, "nav2_msgs/action/DockRobot_GetResult_Response" => true, "nav2_msgs/action/DockRobot_Goal" => true, "nav2_msgs/action/DockRobot_Result" => true,
        "nav2_msgs/action/DockRobot_SendGoal_Request" => true, "nav2_msgs/action/DockRobot_SendGoal_Response" => true, "nav2_msgs/action/NavigateToPose_Feedback" => true, "nav2_msgs/action/NavigateToPose_FeedbackMessage" => true,
        "nav2_msgs/action/NavigateToPose_GetResult_Request" => true, "nav2_msgs/action/NavigateToPose_GetResult_Response" => true, "nav2_msgs/action/NavigateToPose_Goal" => true, "nav2_msgs/action/NavigateToPose_Result" => true,
        "nav2_msgs/action/NavigateToPose_SendGoal_Request" => true, "nav2_msgs/action/NavigateToPose_SendGoal_Response" => true, "nav2_msgs/action/UndockRobot_Feedback" => true, "nav2_msgs/action/UndockRobot_FeedbackMessage" => true,
        "nav2_msgs/action/UndockRobot_GetResult_Request" => true, "nav2_msgs/action/UndockRobot_GetResult_Response" => true, "nav2_msgs/action/UndockRobot_Goal" => true, "nav2_msgs/action/UndockRobot_Result" => true,
        "nav2_msgs/action/UndockRobot_SendGoal_Request" => true, "nav2_msgs/action/UndockRobot_SendGoal_Response" => true, "nav2_msgs/srv/ReloadDockDatabase_Request" => true, "nav2_msgs/srv/ReloadDockDatabase_Response" => true,
        "nav_msgs/msg/Odometry" => true, "nav_msgs/msg/Path" => true, "rcl_interfaces/msg/Parameter" => true, "rcl_interfaces/msg/ParameterValue" => true,
        "rcl_interfaces/msg/SetParametersResult" => true, "rcl_interfaces/srv/GetParameters_Request" => true, "rcl_interfaces/srv/GetParameters_Response" => true, "rcl_interfaces/srv/SetParameters_Request" => true,
        "rcl_interfaces/srv/SetParameters_Response" => true, "rosgraph_msgs/msg/Clock" => true, "sensor_msgs/msg/BatteryState" => true, "sensor_msgs/msg/CameraInfo" => true,
        "sensor_msgs/msg/CompressedImage" => true, "sensor_msgs/msg/Image" => true, "sensor_msgs/msg/Imu" => true, "sensor_msgs/msg/JointState" => true,
        "sensor_msgs/msg/Joy" => true, "sensor_msgs/msg/LaserScan" => true, "sensor_msgs/msg/MagneticField" => true, "sensor_msgs/msg/PointCloud2" => true,
        "sensor_msgs/msg/PointField" => true, "sensor_msgs/msg/RegionOfInterest" => true, "std_msgs/msg/Bool" => true, "std_msgs/msg/ColorRGBA" => true,
        "std_msgs/msg/Float64MultiArray" => true, "std_msgs/msg/Header" => true, "std_msgs/msg/MultiArrayDimension" => true, "std_msgs/msg/MultiArrayLayout" => true,
        "std_msgs/msg/String" => true, "std_srvs/srv/SetBool_Request" => true, "std_srvs/srv/SetBool_Response" => true, "std_srvs/srv/Trigger_Request" => true,
        "std_srvs/srv/Trigger_Response" => true, "tf2_msgs/msg/TFMessage" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true, "vision_msgs/msg/BoundingBox3D" => true,
        "vision_msgs/msg/Detection3D" => true, "vision_msgs/msg/Detection3DArray" => true, "vision_msgs/msg/ObjectHypothesis" => true, "vision_msgs/msg/ObjectHypothesisWithPose" => true,
        "visualization_msgs/msg/Marker" => true, "visualization_msgs/msg/MarkerArray" => true, "visualization_msgs/msg/MeshFile" => true, "visualization_msgs/msg/UVCoordinate" => true
    ];
    private const ROUTE_SET = [
        "/aruco/axes" => true, "/aruco/marker_array" => true, "/aruco/point_cloud2" => true, "/aruco/wrist_inside" => true,
        "/aruco/wrist_top" => true, "/backup/_action/feedback" => true, "/body/agent/query" => true, "/body/core/query" => true,
        "/body/motion/query" => true, "/body/simulation/query" => true, "/body/behavior/query" => true, "/body/agent/execute" => true,
        "/body/core/execute" => true, "/body/motion/execute" => true, "/body/simulation/execute" => true, "/body/behavior/execute" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "ax", "num" => 0, "idx" => 0, "off" => 0, "w" => 4, "big" => false, "sample" => [0, 0, 0, 63]],
        ["name" => "az", "num" => 2, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [0, 0, 24, 65]],
        ["name" => "a0", "num" => 3, "idx" => 0, "off" => 12, "w" => 2, "big" => false, "sample" => [136, 255]],
        ["name" => "single_tap_count", "num" => 8, "idx" => 0, "off" => 18, "w" => 4, "big" => false, "sample" => [1, 2, 0, 0]],
        ["name" => "timestamp", "num" => 10, "idx" => 0, "off" => 26, "w" => 4, "big" => false, "sample" => [120, 86, 52, 18]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 0, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("hello_robot.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("hello_robot.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("hello_robot.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("hello_robot.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("hello_robot.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("hello_robot.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("hello_robot.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("hello_robot.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 5;
    public const DOMAIN_CONTROL_HZ = 100;
    public const STRETCH_RUNSTOP_OFF = 0;
    public const STRETCH_RUNSTOP_ON = 1;
    public const STRETCH_MODE_POSITION = 1;
    public const STRETCH_MODE_NAVIGATION = 2;
    public const STRETCH_MODE_TRAJECTORY = 3;
    public const STRETCH_HOMED_TRUE = 1;
    public const STRETCH_GRIPPER_CLOSE = 0;
    public const STRETCH_GRIPPER_OPEN = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 31;
    public const MUJOCO_NV = 29;
    public const MUJOCO_NU = 8;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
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
    ];
    private const NATIVE_GROUP_SET = [
        "vendor_native" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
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
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class StretchRunstopModeCmd {
    public const MAGIC = 1464995585;
    public int $ctrlModeCode;
    public int $runstopEngageBit;
    public int $homeLiftArmBit;
    public int $waccSafetyFlag;
    public int $watchdogMs;
    public function __construct(int $ctrlModeCode = 1, int $runstopEngageBit = 0, int $homeLiftArmBit = 1, int $waccSafetyFlag = 1, int $watchdogMs = 200) {
        $this->ctrlModeCode = $ctrlModeCode; $this->runstopEngageBit = $runstopEngageBit; $this->homeLiftArmBit = $homeLiftArmBit; $this->waccSafetyFlag = $waccSafetyFlag; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 4 && $this->runstopEngageBit >= 0 && $this->runstopEngageBit <= 1 && $this->homeLiftArmBit >= 0 && $this->homeLiftArmBit <= 1 && $this->waccSafetyFlag >= 0 && $this->waccSafetyFlag <= 1 && $this->watchdogMs >= 20 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->runstopEngageBit), Robot::writeI32Le($this->homeLiftArmBit), Robot::writeI32Le($this->waccSafetyFlag), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class StretchMobileArmCmd {
    public const MAGIC = 1464995586;
    public int $axisGroupCode;
    public int $baseVxMmS;
    public int $liftPosMm;
    public int $armExtMm;
    public int $baseWzMradS;
    public function __construct(int $axisGroupCode = 1, int $baseVxMmS = 220, int $liftPosMm = 620, int $armExtMm = 280, int $baseWzMradS = 0) {
        $this->axisGroupCode = $axisGroupCode; $this->baseVxMmS = $baseVxMmS; $this->liftPosMm = $liftPosMm; $this->armExtMm = $armExtMm; $this->baseWzMradS = $baseWzMradS;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->axisGroupCode >= 0 && $this->axisGroupCode <= 3 && $this->baseVxMmS >= -600 && $this->baseVxMmS <= 600 && $this->liftPosMm >= 0 && $this->liftPosMm <= 1100 && $this->armExtMm >= 0 && $this->armExtMm <= 520 && $this->baseWzMradS >= -1500 && $this->baseWzMradS <= 1500;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->axisGroupCode), Robot::writeI32Le($this->baseVxMmS), Robot::writeI32Le($this->liftPosMm), Robot::writeI32Le($this->armExtMm), Robot::writeI32Le($this->baseWzMradS));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class StretchDexWristGripperCmd {
    public const MAGIC = 1464995587;
    public int $wristYawMrad;
    public int $wristPitchMrad;
    public int $gripperPct;
    public int $headPanMrad;
    public int $headTiltMrad;
    public function __construct(int $wristYawMrad = 120, int $wristPitchMrad = -250, int $gripperPct = 50, int $headPanMrad = 0, int $headTiltMrad = -400) {
        $this->wristYawMrad = $wristYawMrad; $this->wristPitchMrad = $wristPitchMrad; $this->gripperPct = $gripperPct; $this->headPanMrad = $headPanMrad; $this->headTiltMrad = $headTiltMrad;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->wristYawMrad >= -1750 && $this->wristYawMrad <= 3900 && $this->wristPitchMrad >= -1570 && $this->wristPitchMrad <= 560 && $this->gripperPct >= -100 && $this->gripperPct <= 100 && $this->headPanMrad >= -3800 && $this->headPanMrad <= 1600 && $this->headTiltMrad >= -1600 && $this->headTiltMrad <= 450;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->wristYawMrad), Robot::writeI32Le($this->wristPitchMrad), Robot::writeI32Le($this->gripperPct), Robot::writeI32Le($this->headPanMrad), Robot::writeI32Le($this->headTiltMrad));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class StretchRobotTelemetry {
    public const MAGIC = 1464995588;
    public int $runstopActiveBit;
    public int $homedReadyBit;
    public int $packVoltageMv;
    public int $liftMeasMm;
    public int $armMeasMm;
    public function __construct(int $runstopActiveBit = 0, int $homedReadyBit = 1, int $packVoltageMv = 12800, int $liftMeasMm = 618, int $armMeasMm = 279) {
        $this->runstopActiveBit = $runstopActiveBit; $this->homedReadyBit = $homedReadyBit; $this->packVoltageMv = $packVoltageMv; $this->liftMeasMm = $liftMeasMm; $this->armMeasMm = $armMeasMm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->runstopActiveBit >= 0 && $this->runstopActiveBit <= 1 && $this->homedReadyBit >= 0 && $this->homedReadyBit <= 1 && $this->packVoltageMv >= 10500 && $this->packVoltageMv <= 14600 && $this->liftMeasMm >= 0 && $this->liftMeasMm <= 1100 && $this->armMeasMm >= 0 && $this->armMeasMm <= 520;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->runstopActiveBit), Robot::writeI32Le($this->homedReadyBit), Robot::writeI32Le($this->packVoltageMv), Robot::writeI32Le($this->liftMeasMm), Robot::writeI32Le($this->armMeasMm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class StretchHomingModeClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function homeAndSetRunstop(StretchRunstopModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class StretchBaseLiftArmClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function moveBaseLiftAndArm(StretchMobileArmCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class StretchWristGripperHeadClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setDexWristAndGripper(StretchDexWristGripperCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class StretchTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function unpackWaccStatus(StretchRobotTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
