<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1";
    public const DEFAULT_VERSION = 198145;
    public const DEFAULT_PROFILE_ID = 2696821091;
    public const HAS_PROFILE = true;
    public const HAS_RT = true;
    public const PROFILE_COUNT = 121;
    public const WIRE_TYPE_COUNT = 172;
    public const OFFICIAL_RECORD_COUNT = 200;
    public const OFFICIAL_CONSTANT_COUNT = 89;
    public const ROUTE_COUNT = 13431;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 2039;
    public const COMMAND_ROUTE_COUNT = 11392;
    public const RT_OP_COUNT = 14;
    public const NATIVE_METHOD_COUNT = 122;
    public const OPERATIONS = [
        "franka.version", "franka.profile", "franka.wire.decode", "franka.wire.encode",
        "franka.rt.compute", "franka.rt.validate", "franka.feedback.submit", "franka.feedback.take",
        "franka.command.submit", "franka.command.result"
    ];
    public const PROFILES = [
        "PROFILE_LIBFRANKA_0_1_0" => 3150428748, "PROFILE_LIBFRANKA_0_10_0" => 2160523800, "PROFILE_LIBFRANKA_0_11_0" => 1738811519, "PROFILE_LIBFRANKA_0_12_0" => 2860076366,
        "PROFILE_LIBFRANKA_0_12_1" => 2876853985, "PROFILE_LIBFRANKA_0_13_0" => 290828853, "PROFILE_LIBFRANKA_0_13_1" => 274051234, "PROFILE_LIBFRANKA_0_13_2" => 257273615,
        "PROFILE_LIBFRANKA_0_13_3" => 240495996, "PROFILE_LIBFRANKA_0_13_4" => 223718377, "PROFILE_LIBFRANKA_0_13_5" => 206940758, "PROFILE_LIBFRANKA_0_13_6" => 190163139,
        "PROFILE_LIBFRANKA_0_14_0" => 2893388428, "PROFILE_LIBFRANKA_0_14_1" => 2910166047, "PROFILE_LIBFRANKA_0_14_2" => 2926943666, "PROFILE_LIBFRANKA_0_15_0" => 313798323,
        "PROFILE_LIBFRANKA_0_15_1" => 297020704, "PROFILE_LIBFRANKA_0_15_2" => 347353561, "PROFILE_LIBFRANKA_0_15_3" => 330575942, "PROFILE_LIBFRANKA_0_16_0" => 3587718114,
        "PROFILE_LIBFRANKA_0_16_1" => 3604495733, "PROFILE_LIBFRANKA_0_17_0" => 3166005833, "PROFILE_LIBFRANKA_0_18_0" => 1473598112, "PROFILE_LIBFRANKA_0_18_1" => 1490375731,
        "PROFILE_LIBFRANKA_0_18_2" => 1507153350, "PROFILE_LIBFRANKA_0_19_0" => 1583546759, "PROFILE_LIBFRANKA_0_2_0" => 3423046153, "PROFILE_LIBFRANKA_0_20_0" => 248562299,
        "PROFILE_LIBFRANKA_0_20_1" => 231784680, "PROFILE_LIBFRANKA_0_20_2" => 282117537, "PROFILE_LIBFRANKA_0_20_3" => 265339918, "PROFILE_LIBFRANKA_0_20_4" => 315672775,
        "PROFILE_LIBFRANKA_0_20_5" => 298895156, "PROFILE_LIBFRANKA_0_21_0" => 670274580, "PROFILE_LIBFRANKA_0_21_1" => 687052199, "PROFILE_LIBFRANKA_0_21_2" => 703829818,
        "PROFILE_LIBFRANKA_0_21_3" => 720607437, "PROFILE_LIBFRANKA_0_3_0" => 3844758434, "PROFILE_LIBFRANKA_0_4_0" => 1995851839, "PROFILE_LIBFRANKA_0_5_0" => 2417564120,
        "PROFILE_LIBFRANKA_0_6_0" => 547869173, "PROFILE_LIBFRANKA_0_7_0" => 3117116686, "PROFILE_LIBFRANKA_0_7_1" => 3133894305, "PROFILE_LIBFRANKA_0_8_0" => 2568228827,
        "PROFILE_LIBFRANKA_0_9_0" => 842509044, "PROFILE_LIBFRANKA_0_9_1" => 859286663, "PROFILE_LIBFRANKA_0_9_2" => 876064282, "PROFILE_PYLIBFRANKA_0_20_2" => 338020798,
        "PROFILE_PYLIBFRANKA_0_20_3" => 354798417, "PROFILE_PYLIBFRANKA_0_20_4" => 371576036, "PROFILE_PYLIBFRANKA_0_20_5" => 388353655, "PROFILE_PYLIBFRANKA_0_21_1" => 4160942956,
        "PROFILE_PYLIBFRANKA_0_21_2" => 4211275813, "PROFILE_PYLIBFRANKA_0_21_3" => 4194498194, "PROFILE_ROS1_0_1_0" => 207590073, "PROFILE_ROS1_0_1_1" => 190812454,
        "PROFILE_ROS1_0_1_2" => 174034835, "PROFILE_ROS1_0_10_0" => 1183551211, "PROFILE_ROS1_0_10_1" => 1166773592, "PROFILE_ROS1_0_10_2" => 1217106449,
        "PROFILE_ROS1_0_2_0" => 2061719548, "PROFILE_ROS1_0_2_1" => 2078497167, "PROFILE_ROS1_0_2_2" => 2095274786, "PROFILE_ROS1_0_3_0" => 1640007267,
        "PROFILE_ROS1_0_4_0" => 2038750078, "PROFILE_ROS1_0_4_1" => 2055527697, "PROFILE_ROS1_0_5_0" => 3774915621, "PROFILE_ROS1_0_6_0" => 3486732744,
        "PROFILE_ROS1_0_7_0" => 907142639, "PROFILE_ROS1_0_7_1" => 890365020, "PROFILE_ROS1_0_8_0" => 484483354, "PROFILE_ROS1_0_8_1" => 501260973,
        "PROFILE_ROS1_0_8_2" => 450928116, "PROFILE_ROS1_0_9_0" => 52325313, "PROFILE_ROS1_0_9_1" => 35547694, "PROFILE_ROS2_0_1_0" => 1271179488,
        "PROFILE_ROS2_0_1_10" => 479725433, "PROFILE_ROS2_0_1_11" => 462947814, "PROFILE_ROS2_0_1_12" => 446170195, "PROFILE_ROS2_0_1_13" => 429392576,
        "PROFILE_ROS2_0_1_15" => 530058290, "PROFILE_ROS2_0_1_3" => 1321512345, "PROFILE_ROS2_0_1_4" => 1338289964, "PROFILE_ROS2_0_1_5" => 1355067583,
        "PROFILE_ROS2_0_1_6" => 1371845202, "PROFILE_ROS2_0_1_7" => 1388622821, "PROFILE_ROS2_0_1_8" => 1405400440, "PROFILE_ROS2_0_1_9" => 1422178059,
        "PROFILE_ROS2_1_0_0" => 3676036820, "PROFILE_ROS2_1_0_1" => 3692814439, "PROFILE_ROS2_1_0_2" => 3709592058, "PROFILE_ROS2_1_1_0" => 3254324539,
        "PROFILE_ROS2_2_0_0" => 222466029, "PROFILE_ROS2_2_0_1" => 205688410, "PROFILE_ROS2_2_0_2" => 188910791, "PROFILE_ROS2_2_0_3" => 172133172,
        "PROFILE_ROS2_2_0_4" => 155355553, "PROFILE_ROS2_2_1_0" => 107294502, "PROFILE_ROS2_2_2_0" => 1665225815, "PROFILE_ROS2_2_3_0" => 1555277168,
        "PROFILE_ROS2_2_4_0" => 3113208481, "PROFILE_ROS2_2_5_0" => 1377042938, "PROFILE_ROS2_2_5_1" => 1393820557, "PROFILE_ROS2_2_6_0" => 2392867563,
        "PROFILE_ROS2_2_7_0" => 2825025604, "PROFILE_ROS2_2_7_1" => 2841803223, "PROFILE_ROS2_3_0_0" => 2522597594, "PROFILE_ROS2_3_1_0" => 2090439553,
        "PROFILE_ROS2_3_1_1" => 2073661934, "PROFILE_ROS2_3_2_0" => 1802256676, "PROFILE_ROS2_3_2_1" => 1819034295, "PROFILE_ROS2_3_2_2" => 1835811914,
        "PROFILE_ROS2_3_3_0" => 3538422219, "PROFILE_ROS2_3_4_0" => 1252849158, "PROFILE_ROS2_3_4_1" => 1269626777, "PROFILE_ROS2_3_5_0" => 3515452749,
        "PROFILE_ROS2_3_5_1" => 3498675130, "PROFILE_ROS2_3_5_2" => 3481897511, "PROFILE_ROS2_3_5_3" => 3465119892, "PROFILE_ROS2_3_6_0" => 2680043472,
        "PROFILE_ROS2_3_6_1" => 2696821091
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST" => 26861737, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST" => 28580658, "WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE" => 92045115, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT" => 169612047, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE" => 174931075, "WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST" => 179576370, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE" => 202607566, "WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE" => 222037854, "WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE" => 229149636, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" => 233314272,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST" => 235347292, "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT" => 277953604, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE" => 280592501, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE" => 380105111, "WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" => 386927652, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" => 400168000, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST" => 404153913,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" => 406361709, "WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST" => 448457499, "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE" => 481395734, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" => 504552599,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST" => 542806126, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST" => 614564063, "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK" => 627255842, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE" => 703391163, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE" => 757954533, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST" => 765262326, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE" => 771025729,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST" => 810821551, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE" => 844970356, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846, "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST" => 1025597306,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL" => 1039016086, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533, "WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST" => 1103391130,
        "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT" => 1139690655, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST" => 1169489373, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE" => 1170734897,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE" => 1225660329, "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT" => 1226830404, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE" => 1246216812, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST" => 1315100854,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST" => 1320202076, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST" => 1327966933, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST" => 1334204997, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE" => 1352355064,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST" => 1370595381, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST" => 1413612435,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL" => 1445393477, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE" => 1461439035, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST" => 1468558181, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST" => 1497749012, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST" => 1553841429, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA" => 1593484027,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT" => 1621096399, "WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS" => 1625496971, "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE" => 1628919209, "WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST" => 1706587520,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST" => 1721025914, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST" => 1727757592, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST" => 1759063465, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST" => 1782591349,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST" => 1805987810, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST" => 1862482225, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL" => 1888508601,
        "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW" => 1941384227, "WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS" => 1968888547, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST" => 1970925239,
        "WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE" => 2016114201, "WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE" => 2055112269, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE" => 2064257995,
        "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" => 2159287147, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" => 2164356777,
        "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK" => 2217820413, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE" => 2232704643, "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE" => 2284089328,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE" => 2287607014, "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST" => 2355596921, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE" => 2382477975,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST" => 2407245185, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" => 2443909577, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" => 2481692989,
        "WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS" => 2499705607, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK" => 2508624141, "WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED" => 2560675523, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK" => 2564137944,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED" => 2583135253, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" => 2612483939, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210,
        "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST" => 2783876061, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE" => 2792830924, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED" => 2824307337, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" => 2848275800, "WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS" => 2867622930, "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" => 2868157576,
        "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE" => 2967587723, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE" => 2972935882, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL" => 2979292822, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT" => 3038253594, "WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST" => 3062975735, "WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE" => 3092262346,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST" => 3102730890, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL" => 3110734428, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE" => 3171409643, "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE" => 3174275568,
        "WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE" => 3196941331, "WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS" => 3214075491, "WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK" => 3332886562, "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE" => 3341134063,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST" => 3351620800, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE" => 3354987035, "WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST" => 3363372077, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL" => 3366687993,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE" => 3459683853, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON" => 3494655707, "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" => 3505427558,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE" => 3536423228, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE" => 3679247612, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273,
        "WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE" => 3691508246, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE" => 3748546959,
        "WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST" => 3750995219, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE" => 3795275358, "WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL" => 3835670089, "WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE" => 3840813490,
        "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST" => 3852387557, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK" => 3910217405, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE" => 3988577023, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049,
        "WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE" => 4016294070, "WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE" => 4024462732, "WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY" => 4048259678, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345,
        "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" => 4123542794, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE" => 4127604903, "WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE" => 4154321835, "WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION" => 4232383136,
        "WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST" => 4236421635, "WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE" => 4247756938, "WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE" => 4248762343, "WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE" => 4285933505
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT" => 0,
        "CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED" => 1, "CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT" => 2, "CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED" => 3, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3, "CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE" => 0,
        "CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING" => 1, "CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED" => 2, "CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED" => 3, "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER" => 0,
        "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE" => 1, "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE" => 2, "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING" => 3, "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX" => 4,
        "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED" => 5, "CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY" => 6, "CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE" => 1, "CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE" => 0,
        "CONST_FRANKA_FRAME_KENDEFFECTOR" => 8, "CONST_FRANKA_FRAME_KFLANGE" => 7, "CONST_FRANKA_FRAME_KJOINT1" => 0, "CONST_FRANKA_FRAME_KJOINT2" => 1,
        "CONST_FRANKA_FRAME_KJOINT3" => 2, "CONST_FRANKA_FRAME_KJOINT4" => 3, "CONST_FRANKA_FRAME_KJOINT5" => 4, "CONST_FRANKA_FRAME_KJOINT6" => 5,
        "CONST_FRANKA_FRAME_KJOINT7" => 6, "CONST_FRANKA_FRAME_KSTIFFNESS" => 9, "CONST_FRANKA_REALTIMECONFIG_KENFORCE" => 0, "CONST_FRANKA_REALTIMECONFIG_KIGNORE" => 1,
        "CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY" => 6, "CONST_FRANKA_ROBOTMODE_KGUIDING" => 3, "CONST_FRANKA_ROBOTMODE_KIDLE" => 1, "CONST_FRANKA_ROBOTMODE_KMOVE" => 2,
        "CONST_FRANKA_ROBOTMODE_KOTHER" => 0, "CONST_FRANKA_ROBOTMODE_KREFLEX" => 4, "CONST_FRANKA_ROBOTMODE_KUSERSTOPPED" => 5, "CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0" => 0,
        "CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1" => 1, "CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2" => 2, "CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3" => 3, "CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN" => 0,
        "CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE" => 2, "CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED" => 3, "CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW" => 1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD" => 6, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD" => 3,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD" => 1, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE" => 4, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE" => 8,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE" => 5, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE" => 7, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" => 1,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" => 4, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING" => 3, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN" => 0,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE" => 4, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN" => 6, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO" => 3,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD" => 5, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH" => 1, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY" => 7, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN" => 0,
        "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA" => 8
    ];
    public const OFFICIAL_RECORDS = [
        "unique_identifier_msgs/msg/UUID", "builtin_interfaces/msg/Time", "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus",
        "action_msgs/msg/GoalStatusArray", "service_msgs/msg/ServiceEventInfo", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
        "action_msgs/srv/CancelGoal_Event", "franka_msgs/action/ErrorRecovery_Feedback", "franka_msgs/action/ErrorRecovery_FeedbackMessage", "franka_msgs/action/ErrorRecovery_GetResult_Request",
        "franka_msgs/action/ErrorRecovery_Result", "franka_msgs/action/ErrorRecovery_GetResult_Response", "franka_msgs/action/ErrorRecovery_GetResult_Event", "franka_msgs/action/ErrorRecovery_Goal",
        "franka_msgs/action/ErrorRecovery_SendGoal_Request", "franka_msgs/action/ErrorRecovery_SendGoal_Response", "franka_msgs/action/ErrorRecovery_SendGoal_Event", "franka_msgs/action/Grasp_Feedback",
        "franka_msgs/action/Grasp_FeedbackMessage", "franka_msgs/action/Grasp_GetResult_Request", "franka_msgs/action/Grasp_Result", "franka_msgs/action/Grasp_GetResult_Response",
        "franka_msgs/action/Grasp_GetResult_Event", "franka_msgs/msg/GraspEpsilon", "franka_msgs/action/Grasp_Goal", "franka_msgs/action/Grasp_SendGoal_Request",
        "franka_msgs/action/Grasp_SendGoal_Response", "franka_msgs/action/Grasp_SendGoal_Event", "franka_msgs/action/Homing_Feedback", "franka_msgs/action/Homing_FeedbackMessage",
        "franka_msgs/action/Homing_GetResult_Request", "franka_msgs/action/Homing_Result", "franka_msgs/action/Homing_GetResult_Response", "franka_msgs/action/Homing_GetResult_Event",
        "franka_msgs/action/Homing_Goal", "franka_msgs/action/Homing_SendGoal_Request", "franka_msgs/action/Homing_SendGoal_Response", "franka_msgs/action/Homing_SendGoal_Event",
        "franka_msgs/action/Move_Feedback", "franka_msgs/action/Move_FeedbackMessage", "franka_msgs/action/Move_GetResult_Request", "franka_msgs/action/Move_Result",
        "franka_msgs/action/Move_GetResult_Response", "franka_msgs/action/Move_GetResult_Event", "franka_msgs/action/Move_Goal", "franka_msgs/action/Move_SendGoal_Request",
        "franka_msgs/action/Move_SendGoal_Response", "franka_msgs/action/Move_SendGoal_Event", "franka_msgs/msg/TargetStatus", "franka_msgs/action/PTPMotion_Feedback",
        "franka_msgs/action/PTPMotion_FeedbackMessage", "franka_msgs/action/PTPMotion_GetResult_Request", "franka_msgs/action/PTPMotion_Result", "franka_msgs/action/PTPMotion_GetResult_Response",
        "franka_msgs/action/PTPMotion_GetResult_Event", "franka_msgs/action/PTPMotion_Goal", "franka_msgs/action/PTPMotion_SendGoal_Request", "franka_msgs/action/PTPMotion_SendGoal_Response",
        "franka_msgs/action/PTPMotion_SendGoal_Event", "geometry_msgs/msg/Vector3", "franka_msgs/msg/CollisionIndicators", "franka_msgs/msg/Elbow",
        "franka_msgs/msg/Errors", "std_msgs/msg/Header", "sensor_msgs/msg/JointState", "geometry_msgs/msg/Wrench",
        "geometry_msgs/msg/WrenchStamped", "geometry_msgs/msg/Inertia", "geometry_msgs/msg/InertiaStamped", "geometry_msgs/msg/Point",
        "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Twist",
        "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/Accel", "geometry_msgs/msg/AccelStamped", "geometry_msgs/msg/Vector3Stamped",
        "franka_msgs/msg/FrankaRobotState", "franka_msgs/srv/SetCartesianStiffness_Request", "franka_msgs/srv/SetCartesianStiffness_Response", "franka_msgs/srv/SetCartesianStiffness_Event",
        "franka_msgs/srv/SetForceTorqueCollisionBehavior_Request", "franka_msgs/srv/SetForceTorqueCollisionBehavior_Response", "franka_msgs/srv/SetForceTorqueCollisionBehavior_Event", "franka_msgs/srv/SetFullCollisionBehavior_Request",
        "franka_msgs/srv/SetFullCollisionBehavior_Response", "franka_msgs/srv/SetFullCollisionBehavior_Event", "franka_msgs/srv/SetJointStiffness_Request", "franka_msgs/srv/SetJointStiffness_Response",
        "franka_msgs/srv/SetJointStiffness_Event", "franka_msgs/srv/SetLoad_Request", "franka_msgs/srv/SetLoad_Response", "franka_msgs/srv/SetLoad_Event",
        "franka_msgs/srv/SetStiffnessFrame_Request", "franka_msgs/srv/SetStiffnessFrame_Response", "franka_msgs/srv/SetStiffnessFrame_Event", "franka_msgs/srv/SetTCPFrame_Request",
        "franka_msgs/srv/SetTCPFrame_Response", "franka_msgs/srv/SetTCPFrame_Event", "franka_spine_msgs/action/MoveAbsolute_Feedback", "franka_spine_msgs/action/MoveAbsolute_FeedbackMessage",
        "franka_spine_msgs/action/MoveAbsolute_GetResult_Request", "franka_spine_msgs/action/MoveAbsolute_Result", "franka_spine_msgs/action/MoveAbsolute_GetResult_Response", "franka_spine_msgs/action/MoveAbsolute_GetResult_Event",
        "franka_spine_msgs/action/MoveAbsolute_Goal", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Request", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Response", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Event",
        "franka_spine_msgs/msg/UserLimits", "franka_spine_msgs/msg/SpineParameters", "franka_spine_msgs/msg/SpinePosition", "franka_spine_msgs/msg/SpineState",
        "franka_spine_msgs/srv/FaultReset_Request", "franka_spine_msgs/srv/FaultReset_Response", "franka_spine_msgs/srv/FaultReset_Event", "franka_spine_msgs/srv/GetParameters_Request",
        "franka_spine_msgs/srv/GetParameters_Response", "franka_spine_msgs/srv/GetParameters_Event", "franka_spine_msgs/srv/GetPosition_Request", "franka_spine_msgs/srv/GetPosition_Response",
        "franka_spine_msgs/srv/GetPosition_Event", "franka_spine_msgs/srv/GetSpineState_Request", "franka_spine_msgs/srv/GetSpineState_Response", "franka_spine_msgs/srv/GetSpineState_Event",
        "franka_spine_msgs/srv/Halt_Request", "franka_spine_msgs/srv/Halt_Response", "franka_spine_msgs/srv/Halt_Event", "franka_spine_msgs/srv/SwitchOff_Request",
        "franka_spine_msgs/srv/SwitchOff_Response", "franka_spine_msgs/srv/SwitchOff_Event", "franka_spine_msgs/srv/SwitchOn_Request", "franka_spine_msgs/srv/SwitchOn_Response",
        "franka_spine_msgs/srv/SwitchOn_Event", "builtin_interfaces/msg/Duration", "control_msgs/action/FollowJointTrajectory_Feedback", "control_msgs/action/FollowJointTrajectory_FeedbackMessage",
        "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal", "control_msgs/action/FollowJointTrajectory_Result",
        "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback", "control_msgs/action/GripperCommand_FeedbackMessage",
        "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal", "control_msgs/action/GripperCommand_Result",
        "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand", "control_msgs/msg/JointComponentTolerance",
        "control_msgs/msg/JointTolerance", "franka_fci/msg/HttpReply", "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response",
        "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response", "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response",
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response", "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request", "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response",
        "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request", "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response", "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request", "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response",
        "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request", "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response", "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request", "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response",
        "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request", "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response", "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request", "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response",
        "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request", "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response", "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request", "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response",
        "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request", "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response", "geometry_msgs/msg/PoseWithCovariance", "geometry_msgs/msg/Transform",
        "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/TwistWithCovariance", "nav_msgs/msg/Odometry", "sensor_msgs/msg/BatteryState",
        "std_msgs/msg/Bool", "std_srvs/srv/Trigger_Request", "std_srvs/srv/Trigger_Response", "tf2_msgs/msg/TFMessage",
        "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint"
    ];
    public const ROUTES = [
        "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
        "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
        "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
        "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
    ];
    public const RT_OPERATIONS = [
        1232880649 => "gripper_motion_latch",
        2109818221 => "gripper_motion_latch",
        3009754277 => "gripper_motion_latch",
        4260184489 => "gripper_motion_latch",
        2718100971 => "gripper_motion_latch",
        1522955617 => "gripper_motion_latch",
        3072569626 => "gripper_motion_latch",
        3217916999 => "gripper_motion_latch",
        888183795 => "gripper_motion_latch",
        1540695730 => "gripper_motion_latch",
        1348431311 => "homogeneous_pose_validate",
        3155763269 => "elbow_sign_validate",
        2641506101 => "rate_limit_7dof",
        1874912192 => "lowpass_filter",
    ];
    public const ROUTE_ROLES = [
        "/libfranka/Gripper/readOnce_2f7ea1253d54" => 'feedback',
        "/libfranka/Robot/readOnce_5f240c9df64c" => 'feedback',
        "/libfranka/VacuumGripper/readOnce_9b95285c9264" => 'feedback',
        "/libfranka/ActiveControl/readOnce_3abe296b3955" => 'feedback',
        "/libfranka/CartesianPose/CartesianPose_12b492039855" => 'command',
        "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79" => 'command',
        "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" => 'command',
        "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb" => 'command',
        "/libfranka/Duration/Duration_277182aaddc0" => 'command',
        "/libfranka/Gripper/Gripper_eaf72f5aedab" => 'command',
        "/libfranka/Gripper/grasp_bce9bca8ab5d" => 'command',
        "/libfranka/Gripper/homing_1a9dc4f35a5b" => 'command',
        "/libfranka/Gripper/move_18b6a892ca85" => 'command',
        "/libfranka/Gripper/stop_c19b42c1db00" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "unique_identifier_msgs/msg/UUID" => true, "builtin_interfaces/msg/Time" => true, "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true,
        "action_msgs/msg/GoalStatusArray" => true, "service_msgs/msg/ServiceEventInfo" => true, "action_msgs/srv/CancelGoal_Request" => true, "action_msgs/srv/CancelGoal_Response" => true,
        "action_msgs/srv/CancelGoal_Event" => true, "franka_msgs/action/ErrorRecovery_Feedback" => true, "franka_msgs/action/ErrorRecovery_FeedbackMessage" => true, "franka_msgs/action/ErrorRecovery_GetResult_Request" => true,
        "franka_msgs/action/ErrorRecovery_Result" => true, "franka_msgs/action/ErrorRecovery_GetResult_Response" => true, "franka_msgs/action/ErrorRecovery_GetResult_Event" => true, "franka_msgs/action/ErrorRecovery_Goal" => true,
        "franka_msgs/action/ErrorRecovery_SendGoal_Request" => true, "franka_msgs/action/ErrorRecovery_SendGoal_Response" => true, "franka_msgs/action/ErrorRecovery_SendGoal_Event" => true, "franka_msgs/action/Grasp_Feedback" => true,
        "franka_msgs/action/Grasp_FeedbackMessage" => true, "franka_msgs/action/Grasp_GetResult_Request" => true, "franka_msgs/action/Grasp_Result" => true, "franka_msgs/action/Grasp_GetResult_Response" => true,
        "franka_msgs/action/Grasp_GetResult_Event" => true, "franka_msgs/msg/GraspEpsilon" => true, "franka_msgs/action/Grasp_Goal" => true, "franka_msgs/action/Grasp_SendGoal_Request" => true,
        "franka_msgs/action/Grasp_SendGoal_Response" => true, "franka_msgs/action/Grasp_SendGoal_Event" => true, "franka_msgs/action/Homing_Feedback" => true, "franka_msgs/action/Homing_FeedbackMessage" => true,
        "franka_msgs/action/Homing_GetResult_Request" => true, "franka_msgs/action/Homing_Result" => true, "franka_msgs/action/Homing_GetResult_Response" => true, "franka_msgs/action/Homing_GetResult_Event" => true,
        "franka_msgs/action/Homing_Goal" => true, "franka_msgs/action/Homing_SendGoal_Request" => true, "franka_msgs/action/Homing_SendGoal_Response" => true, "franka_msgs/action/Homing_SendGoal_Event" => true,
        "franka_msgs/action/Move_Feedback" => true, "franka_msgs/action/Move_FeedbackMessage" => true, "franka_msgs/action/Move_GetResult_Request" => true, "franka_msgs/action/Move_Result" => true,
        "franka_msgs/action/Move_GetResult_Response" => true, "franka_msgs/action/Move_GetResult_Event" => true, "franka_msgs/action/Move_Goal" => true, "franka_msgs/action/Move_SendGoal_Request" => true,
        "franka_msgs/action/Move_SendGoal_Response" => true, "franka_msgs/action/Move_SendGoal_Event" => true, "franka_msgs/msg/TargetStatus" => true, "franka_msgs/action/PTPMotion_Feedback" => true,
        "franka_msgs/action/PTPMotion_FeedbackMessage" => true, "franka_msgs/action/PTPMotion_GetResult_Request" => true, "franka_msgs/action/PTPMotion_Result" => true, "franka_msgs/action/PTPMotion_GetResult_Response" => true,
        "franka_msgs/action/PTPMotion_GetResult_Event" => true, "franka_msgs/action/PTPMotion_Goal" => true, "franka_msgs/action/PTPMotion_SendGoal_Request" => true, "franka_msgs/action/PTPMotion_SendGoal_Response" => true,
        "franka_msgs/action/PTPMotion_SendGoal_Event" => true, "geometry_msgs/msg/Vector3" => true, "franka_msgs/msg/CollisionIndicators" => true, "franka_msgs/msg/Elbow" => true,
        "franka_msgs/msg/Errors" => true, "std_msgs/msg/Header" => true, "sensor_msgs/msg/JointState" => true, "geometry_msgs/msg/Wrench" => true,
        "geometry_msgs/msg/WrenchStamped" => true, "geometry_msgs/msg/Inertia" => true, "geometry_msgs/msg/InertiaStamped" => true, "geometry_msgs/msg/Point" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseStamped" => true, "geometry_msgs/msg/Twist" => true,
        "geometry_msgs/msg/TwistStamped" => true, "geometry_msgs/msg/Accel" => true, "geometry_msgs/msg/AccelStamped" => true, "geometry_msgs/msg/Vector3Stamped" => true,
        "franka_msgs/msg/FrankaRobotState" => true, "franka_msgs/srv/SetCartesianStiffness_Request" => true, "franka_msgs/srv/SetCartesianStiffness_Response" => true, "franka_msgs/srv/SetCartesianStiffness_Event" => true,
        "franka_msgs/srv/SetForceTorqueCollisionBehavior_Request" => true, "franka_msgs/srv/SetForceTorqueCollisionBehavior_Response" => true, "franka_msgs/srv/SetForceTorqueCollisionBehavior_Event" => true, "franka_msgs/srv/SetFullCollisionBehavior_Request" => true,
        "franka_msgs/srv/SetFullCollisionBehavior_Response" => true, "franka_msgs/srv/SetFullCollisionBehavior_Event" => true, "franka_msgs/srv/SetJointStiffness_Request" => true, "franka_msgs/srv/SetJointStiffness_Response" => true,
        "franka_msgs/srv/SetJointStiffness_Event" => true, "franka_msgs/srv/SetLoad_Request" => true, "franka_msgs/srv/SetLoad_Response" => true, "franka_msgs/srv/SetLoad_Event" => true,
        "franka_msgs/srv/SetStiffnessFrame_Request" => true, "franka_msgs/srv/SetStiffnessFrame_Response" => true, "franka_msgs/srv/SetStiffnessFrame_Event" => true, "franka_msgs/srv/SetTCPFrame_Request" => true,
        "franka_msgs/srv/SetTCPFrame_Response" => true, "franka_msgs/srv/SetTCPFrame_Event" => true, "franka_spine_msgs/action/MoveAbsolute_Feedback" => true, "franka_spine_msgs/action/MoveAbsolute_FeedbackMessage" => true,
        "franka_spine_msgs/action/MoveAbsolute_GetResult_Request" => true, "franka_spine_msgs/action/MoveAbsolute_Result" => true, "franka_spine_msgs/action/MoveAbsolute_GetResult_Response" => true, "franka_spine_msgs/action/MoveAbsolute_GetResult_Event" => true,
        "franka_spine_msgs/action/MoveAbsolute_Goal" => true, "franka_spine_msgs/action/MoveAbsolute_SendGoal_Request" => true, "franka_spine_msgs/action/MoveAbsolute_SendGoal_Response" => true, "franka_spine_msgs/action/MoveAbsolute_SendGoal_Event" => true,
        "franka_spine_msgs/msg/UserLimits" => true, "franka_spine_msgs/msg/SpineParameters" => true, "franka_spine_msgs/msg/SpinePosition" => true, "franka_spine_msgs/msg/SpineState" => true,
        "franka_spine_msgs/srv/FaultReset_Request" => true, "franka_spine_msgs/srv/FaultReset_Response" => true, "franka_spine_msgs/srv/FaultReset_Event" => true, "franka_spine_msgs/srv/GetParameters_Request" => true,
        "franka_spine_msgs/srv/GetParameters_Response" => true, "franka_spine_msgs/srv/GetParameters_Event" => true, "franka_spine_msgs/srv/GetPosition_Request" => true, "franka_spine_msgs/srv/GetPosition_Response" => true,
        "franka_spine_msgs/srv/GetPosition_Event" => true, "franka_spine_msgs/srv/GetSpineState_Request" => true, "franka_spine_msgs/srv/GetSpineState_Response" => true, "franka_spine_msgs/srv/GetSpineState_Event" => true,
        "franka_spine_msgs/srv/Halt_Request" => true, "franka_spine_msgs/srv/Halt_Response" => true, "franka_spine_msgs/srv/Halt_Event" => true, "franka_spine_msgs/srv/SwitchOff_Request" => true,
        "franka_spine_msgs/srv/SwitchOff_Response" => true, "franka_spine_msgs/srv/SwitchOff_Event" => true, "franka_spine_msgs/srv/SwitchOn_Request" => true, "franka_spine_msgs/srv/SwitchOn_Response" => true,
        "franka_spine_msgs/srv/SwitchOn_Event" => true, "builtin_interfaces/msg/Duration" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true, "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true,
        "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true, "control_msgs/action/FollowJointTrajectory_Result" => true,
        "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/action/GripperCommand_Feedback" => true, "control_msgs/action/GripperCommand_FeedbackMessage" => true,
        "control_msgs/action/GripperCommand_GetResult_Request" => true, "control_msgs/action/GripperCommand_GetResult_Response" => true, "control_msgs/action/GripperCommand_Goal" => true, "control_msgs/action/GripperCommand_Result" => true,
        "control_msgs/action/GripperCommand_SendGoal_Request" => true, "control_msgs/action/GripperCommand_SendGoal_Response" => true, "control_msgs/msg/GripperCommand" => true, "control_msgs/msg/JointComponentTolerance" => true,
        "control_msgs/msg/JointTolerance" => true, "franka_fci/msg/HttpReply" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response" => true,
        "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response" => true,
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response" => true, "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response" => true,
        "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request" => true, "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response" => true, "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response" => true,
        "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response" => true, "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response" => true,
        "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response" => true, "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response" => true,
        "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response" => true, "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response" => true,
        "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request" => true, "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response" => true, "geometry_msgs/msg/PoseWithCovariance" => true, "geometry_msgs/msg/Transform" => true,
        "geometry_msgs/msg/TransformStamped" => true, "geometry_msgs/msg/TwistWithCovariance" => true, "nav_msgs/msg/Odometry" => true, "sensor_msgs/msg/BatteryState" => true,
        "std_msgs/msg/Bool" => true, "std_srvs/srv/Trigger_Request" => true, "std_srvs/srv/Trigger_Response" => true, "tf2_msgs/msg/TFMessage" => true,
        "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true, "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true
    ];
    private const ROUTE_SET = [
        "/libfranka/Gripper/readOnce_2f7ea1253d54" => true, "/libfranka/Robot/readOnce_5f240c9df64c" => true, "/libfranka/Gripper/readOnce_2f7ea1253d54" => true, "/libfranka/Robot/readOnce_5f240c9df64c" => true,
        "/libfranka/VacuumGripper/readOnce_9b95285c9264" => true, "/libfranka/ActiveControl/readOnce_3abe296b3955" => true, "/libfranka/CartesianPose/CartesianPose_12b492039855" => true, "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79" => true,
        "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" => true, "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb" => true, "/libfranka/Duration/Duration_277182aaddc0" => true, "/libfranka/Gripper/Gripper_eaf72f5aedab" => true,
        "/libfranka/Gripper/grasp_bce9bca8ab5d" => true, "/libfranka/Gripper/homing_1a9dc4f35a5b" => true, "/libfranka/Gripper/move_18b6a892ca85" => true, "/libfranka/Gripper/stop_c19b42c1db00" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191];
    private const RECORD_FIELDS = [
        ["name" => "position", "num" => 0, "idx" => 1, "off" => 12, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 240, 191]],
        ["name" => "desired_position", "num" => 1, "idx" => 1, "off" => 28, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 240, 63]],
        ["name" => "commanded_position", "num" => 2, "idx" => 1, "off" => 44, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 240, 191]],
        ["name" => "commanded_velocity", "num" => 3, "idx" => 1, "off" => 60, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 176, 191]],
        ["name" => "commanded_acceleration", "num" => 4, "idx" => 1, "off" => 76, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 208, 191]],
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
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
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
    public function version(): int { return $this->transport ? ($this->transport)("franka.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("franka.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("franka.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("franka.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("franka.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("franka.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("franka.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("franka.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function rtCompute(int $sel, array $src): array { return $this->transport ? ($this->transport)("franka.rt.compute", $sel, $this->memoryIndex, $src) : (empty($src) ? [22, []] : [0, $src]); }
    public function rtValidate(int $sel, array $src): array { return $this->transport ? ($this->transport)("franka.rt.validate", $sel, $this->memoryIndex, $src) : (empty($src) ? [22, []] : [0, $src]); }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const FRANKA_MODE_OTHER = 0;
    public const FRANKA_MODE_IDLE = 1;
    public const FRANKA_MODE_MOVE = 2;
    public const FRANKA_MODE_GUIDING = 3;
    public const FRANKA_MODE_REFLEX = 4;
    public const FRANKA_MODE_RECOVERY = 6;
    public const FRANKA_CTRL_JOINT_IMPEDANCE = 0;
    public const FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 9;
    public const MUJOCO_NV = 9;
    public const MUJOCO_NU = 8;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "franka::Torques::Torques" => true,
        "franka::JointPositions::JointPositions" => true,
        "franka::JointVelocities::JointVelocities" => true,
        "franka::CartesianPose::CartesianPose" => true,
        "franka::CartesianVelocities::CartesianVelocities" => true,
        "franka::MotionFinished" => true,
        "franka::Duration::Duration" => true,
        "franka::Duration::toSec" => true,
        "franka::Duration::toMSec" => true,
        "franka::Errors::Errors" => true,
        "franka::Gripper::Gripper" => true,
        "franka::Gripper::homing" => true,
        "franka::Gripper::grasp" => true,
        "franka::Gripper::move" => true,
        "franka::Gripper::stop" => true,
        "franka::Gripper::readOnce" => true,
        "franka::Gripper::serverVersion" => true,
        "franka::Robot::Robot" => true,
        "franka::Robot::control" => true,
        "franka::Robot::read" => true,
        "franka::Robot::readOnce" => true,
        "franka::Robot::getVirtualWall" => true,
        "franka::Robot::setCollisionBehavior" => true,
        "franka::Robot::setJointImpedance" => true,
        "franka::Robot::setCartesianImpedance" => true,
        "franka::Robot::setGuidingMode" => true,
        "franka::Robot::setK" => true,
        "franka::Robot::setEE" => true,
        "franka::Robot::setLoad" => true,
        "franka::Robot::automaticErrorRecovery" => true,
        "franka::Robot::stop" => true,
        "franka::Robot::loadModel" => true,
        "franka::Robot::serverVersion" => true,
        "franka::Model::Model" => true,
        "franka::Model::pose" => true,
        "franka::Model::bodyJacobian" => true,
        "franka::Model::zeroJacobian" => true,
        "franka::Model::mass" => true,
        "franka::Model::coriolis" => true,
        "franka::Model::gravity" => true,
        "franka::isValidElbow" => true,
        "franka::isHomogeneousTransformation" => true,
        "franka::hasRealtimeKernel" => true,
        "franka::setCurrentThreadToHighestSchedulerPriority" => true,
        "franka::CartesianPose::hasElbow" => true,
        "franka::CartesianVelocities::hasElbow" => true,
        "franka::logToCSV" => true,
        "franka::IncompatibleVersionException::IncompatibleVersionException" => true,
        "franka::ControlException::ControlException" => true,
        "franka::lowpassFilter" => true,
        "franka::cartesianLowpassFilter" => true,
        "franka::limitRate" => true,
        "franka::VacuumGripper::VacuumGripper" => true,
        "franka::VacuumGripper::vacuum" => true,
        "franka::VacuumGripper::dropOff" => true,
        "franka::VacuumGripper::stop" => true,
        "franka::VacuumGripper::readOnce" => true,
        "franka::VacuumGripper::serverVersion" => true,
        "franka::Robot::startTorqueControl" => true,
        "franka::ActiveControl::writeOnce" => true,
        "franka::ActiveControl::readOnce" => true,
        "franka::computeUpperLimitsJointVelocity" => true,
        "franka::computeLowerLimitsJointVelocity" => true,
        "franka::Robot::startJointPositionControl" => true,
        "franka::Robot::startJointVelocityControl" => true,
        "franka::Robot::startCartesianPositionControl" => true,
        "franka::Robot::startCartesianVelocityControl" => true,
        "franka::ActiveTorqueControl::writeOnce" => true,
        "franka::checkMatrix" => true,
        "franka::checkElbow" => true,
        "franka::ActiveControlBase::readOnce" => true,
        "franka::ActiveControlBase::writeOnce" => true,
        "franka::Robot::startCartesianPoseControl" => true,
        "franka::Robot::getRobotModel" => true,
        "franka::RobotModel::RobotModel" => true,
        "franka::RobotModel::coriolis" => true,
        "franka::RobotModel::gravity" => true,
        "franka::RobotModel::mass" => true,
        "franka::LoggingSinkInterface::getName" => true,
        "franka::LoggingSinkInterface::logInfo" => true,
        "franka::LoggingSinkInterface::logWarn" => true,
        "franka::LoggingSinkInterface::logError" => true,
        "franka::CoutLoggingSink::getName" => true,
        "franka::CoutLoggingSink::logInfo" => true,
        "franka::CoutLoggingSink::logWarn" => true,
        "franka::CoutLoggingSink::logError" => true,
        "franka::logging::addLogger" => true,
        "franka::logging::removeLogger" => true,
        "franka::logging::removeAllLoggers" => true,
        "franka::logging::logInfo" => true,
        "franka::logging::logWarn" => true,
        "franka::logging::logError" => true,
        "franka::Robot::getUpperJointVelocityLimits" => true,
        "franka::Robot::getLowerJointVelocityLimits" => true,
        "franka::Robot::startAsyncJointPositionControl" => true,
        "franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants" => true,
        "franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig" => true,
        "franka::JointVelocityLimitsConfig::getJointParams" => true,
        "franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits" => true,
        "franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits" => true,
        "franka::RobotModel::pose" => true,
        "franka::RobotModel::poseEe" => true,
        "franka::RobotModel::poseFlange" => true,
        "franka::RobotModel::poseStiffness" => true,
        "franka::RobotModel::bodyJacobian" => true,
        "franka::RobotModel::bodyJacobianFlange" => true,
        "franka::RobotModel::bodyJacobianEe" => true,
        "franka::RobotModel::bodyJacobianStiffness" => true,
        "franka::RobotModel::zeroJacobian" => true,
        "franka::RobotModel::zeroJacobianFlange" => true,
        "franka::RobotModel::zeroJacobianEe" => true,
        "franka::RobotModel::zeroJacobianStiffness" => true,
        "franka::AsyncPositionControlHandler::configure" => true,
        "franka::AsyncPositionControlHandler::setJointPositionTarget" => true,
        "franka::AsyncPositionControlHandler::getTargetFeedback" => true,
        "franka::AsyncPositionControlHandler::stopControl" => true,
        "franka::CartesianPose::hasValidElbow" => true,
        "franka::CartesianVelocities::hasValidElbow" => true,
        "franka::Robot::setFilters" => true,
        "franka::Robot::isMobileRobot" => true,
        "franka::MobileModel::MobileModel" => true,
        "franka::MobileModel::pose" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "franka::ControllerMode" => true,
        "franka::Frame" => true,
        "franka::RealtimeConfig" => true,
        "franka::RobotMode" => true,
        "franka::VacuumGripper::ProductionSetupProfile" => true,
        "franka::VacuumGripperDeviceStatus" => true,
        "libfranka::Robot" => true,
        "libfranka::Gripper" => true,
        "libfranka::VacuumGripper" => true,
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

final class FrankaModeCmd {
    public const MAGIC = 1464995329;
    public int $robotModeReq;
    public int $controllerMode;
    public int $errorRecoveryFlag;
    public int $rtEnforceFlag;
    public int $collisionTorqueMnm;
    public function __construct(int $robotModeReq = 2, int $controllerMode = 0, int $errorRecoveryFlag = 1, int $rtEnforceFlag = 1, int $collisionTorqueMnm = 20000) {
        $this->robotModeReq = $robotModeReq; $this->controllerMode = $controllerMode; $this->errorRecoveryFlag = $errorRecoveryFlag; $this->rtEnforceFlag = $rtEnforceFlag; $this->collisionTorqueMnm = $collisionTorqueMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeReq >= 0 && $this->robotModeReq <= 6 && $this->controllerMode >= 0 && $this->controllerMode <= 3 && $this->errorRecoveryFlag >= 0 && $this->errorRecoveryFlag <= 1 && $this->rtEnforceFlag >= 0 && $this->rtEnforceFlag <= 1 && $this->collisionTorqueMnm >= 1000 && $this->collisionTorqueMnm <= 100000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeReq), Robot::writeI32Le($this->controllerMode), Robot::writeI32Le($this->errorRecoveryFlag), Robot::writeI32Le($this->rtEnforceFlag), Robot::writeI32Le($this->collisionTorqueMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FrankaJointMotionCmd {
    public const MAGIC = 1464995330;
    public int $motionTypeCode;
    public int $jointIndex;
    public int $posQMrad;
    public int $velDqMradS;
    public int $torqueTauMnm;
    public function __construct(int $motionTypeCode = 1, int $jointIndex = 2, int $posQMrad = 450, int $velDqMradS = 600, int $torqueTauMnm = 12000) {
        $this->motionTypeCode = $motionTypeCode; $this->jointIndex = $jointIndex; $this->posQMrad = $posQMrad; $this->velDqMradS = $velDqMradS; $this->torqueTauMnm = $torqueTauMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motionTypeCode >= 0 && $this->motionTypeCode <= 3 && $this->jointIndex >= 0 && $this->jointIndex <= 6 && $this->posQMrad >= -2897 && $this->posQMrad <= 2897 && $this->velDqMradS >= -2175 && $this->velDqMradS <= 2175 && $this->torqueTauMnm >= -87000 && $this->torqueTauMnm <= 87000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motionTypeCode), Robot::writeI32Le($this->jointIndex), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->velDqMradS), Robot::writeI32Le($this->torqueTauMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FrankaGripperGraspCmd {
    public const MAGIC = 1464995331;
    public int $gripperOpCode;
    public int $targetWidthUm;
    public int $speedUmS;
    public int $graspForceMn;
    public int $epsOuterUm;
    public function __construct(int $gripperOpCode = 2, int $targetWidthUm = 40000, int $speedUmS = 35000, int $graspForceMn = 25000, int $epsOuterUm = 2000) {
        $this->gripperOpCode = $gripperOpCode; $this->targetWidthUm = $targetWidthUm; $this->speedUmS = $speedUmS; $this->graspForceMn = $graspForceMn; $this->epsOuterUm = $epsOuterUm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperOpCode >= 0 && $this->gripperOpCode <= 3 && $this->targetWidthUm >= 0 && $this->targetWidthUm <= 80000 && $this->speedUmS >= 1000 && $this->speedUmS <= 100000 && $this->graspForceMn >= 1000 && $this->graspForceMn <= 140000 && $this->epsOuterUm >= 0 && $this->epsOuterUm <= 10000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperOpCode), Robot::writeI32Le($this->targetWidthUm), Robot::writeI32Le($this->speedUmS), Robot::writeI32Le($this->graspForceMn), Robot::writeI32Le($this->epsOuterUm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FrankaModelTelemetry {
    public const MAGIC = 1464995332;
    public int $robotModeState;
    public int $controlRatePct;
    public int $measQMrad;
    public int $extTauMnm;
    public int $contactFlagMask;
    public function __construct(int $robotModeState = 2, int $controlRatePct = 99, int $measQMrad = 448, int $extTauMnm = 850, int $contactFlagMask = 0) {
        $this->robotModeState = $robotModeState; $this->controlRatePct = $controlRatePct; $this->measQMrad = $measQMrad; $this->extTauMnm = $extTauMnm; $this->contactFlagMask = $contactFlagMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeState >= 0 && $this->robotModeState <= 6 && $this->controlRatePct >= 0 && $this->controlRatePct <= 100 && $this->measQMrad >= -2897 && $this->measQMrad <= 2897 && $this->extTauMnm >= -87000 && $this->extTauMnm <= 87000 && $this->contactFlagMask >= 0 && $this->contactFlagMask <= 127;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeState), Robot::writeI32Le($this->controlRatePct), Robot::writeI32Le($this->measQMrad), Robot::writeI32Le($this->extTauMnm), Robot::writeI32Le($this->contactFlagMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FrankaModeRecoveryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function recoverAndSetCollision(FrankaModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FrankaArmMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendRtJointCommand(FrankaJointMotionCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FrankaGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function executeGraspAction(FrankaGripperGraspCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FrankaModelTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeRobotStateAndElbow(FrankaModelTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
