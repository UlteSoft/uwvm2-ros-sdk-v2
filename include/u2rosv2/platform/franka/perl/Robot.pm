package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/franka/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1";
our $DEFAULT_VERSION = 198145;
our $DEFAULT_PROFILE_ID = 2696821091;
our $HAS_PROFILE = 1;
our $HAS_RT = 1;
our $PROFILE_COUNT = 121;
our $WIRE_TYPE_COUNT = 172;
our $OFFICIAL_RECORD_COUNT = 200;
our $OFFICIAL_CONSTANT_COUNT = 89;
our $ROUTE_COUNT = 13431;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 2039;
our $COMMAND_ROUTE_COUNT = 11392;
our $RT_OP_COUNT = 14;
our $NATIVE_METHOD_COUNT = 122;
our @OPERATIONS = (
    "franka.version", "franka.profile", "franka.wire.decode", "franka.wire.encode",
    "franka.rt.compute", "franka.rt.validate", "franka.feedback.submit", "franka.feedback.take",
    "franka.command.submit", "franka.command.result"
);
our %PROFILES = (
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
);
our %WIRE_TYPES = (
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
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
    "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
    "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
);
our %RT_OPERATIONS = (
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
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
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
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191);
my @RECORD_FIELDS = (
    { name => "position", num => 0, idx => 1, off => 12, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 240, 191] },
    { name => "desired_position", num => 1, idx => 1, off => 28, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 240, 63] },
    { name => "commanded_position", num => 2, idx => 1, off => 44, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 240, 191] },
    { name => "commanded_velocity", num => 3, idx => 1, off => 60, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 176, 191] },
    { name => "commanded_acceleration", num => 4, idx => 1, off => 76, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 208, 191] },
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
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('franka.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('franka.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('franka.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('franka.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('franka.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('franka.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('franka.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('franka.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub rt_compute { my ($s, $sel, $src) = @_; return $s->{transport} ? $s->{transport}->('franka.rt.compute', $sel, $s->{memory_index}, $src) : ((ref($src) ne 'ARRAY' || scalar(@$src) == 0) ? [22, []] : [0, [@$src]]); }
sub rt_validate { my ($s, $sel, $src) = @_; return $s->{transport} ? $s->{transport}->('franka.rt.validate', $sel, $s->{memory_index}, $src) : ((ref($src) ne 'ARRAY' || scalar(@$src) == 0) ? [22, []] : [0, [@$src]]); }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 7;
our $DOMAIN_CONTROL_HZ = 1000;
our $FRANKA_MODE_OTHER = 0;
our $FRANKA_MODE_IDLE = 1;
our $FRANKA_MODE_MOVE = 2;
our $FRANKA_MODE_GUIDING = 3;
our $FRANKA_MODE_REFLEX = 4;
our $FRANKA_MODE_RECOVERY = 6;
our $FRANKA_CTRL_JOINT_IMPEDANCE = 0;
our $FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub franka_mode_cmd_sample { return { robot_mode_req => 2, controller_mode => 0, error_recovery_flag => 1, rt_enforce_flag => 1, collision_torque_mnm => 20000 }; }
sub franka_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_req}, 0, 6); return 0 unless _wros_is_int_in($r->{controller_mode}, 0, 3); return 0 unless _wros_is_int_in($r->{error_recovery_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{rt_enforce_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{collision_torque_mnm}, 1000, 100000); return 1; }
sub franka_mode_cmd_encode { my ($r) = @_; return undef unless franka_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464995329), _wros_i32_le_bytes($r->{robot_mode_req}), _wros_i32_le_bytes($r->{controller_mode}), _wros_i32_le_bytes($r->{error_recovery_flag}), _wros_i32_le_bytes($r->{rt_enforce_flag}), _wros_i32_le_bytes($r->{collision_torque_mnm})]; }
sub franka_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995329; my $r = { robot_mode_req => _wros_read_i32_le($b, 4), controller_mode => _wros_read_i32_le($b, 8), error_recovery_flag => _wros_read_i32_le($b, 12), rt_enforce_flag => _wros_read_i32_le($b, 16), collision_torque_mnm => _wros_read_i32_le($b, 20) }; return franka_mode_cmd_validate($r) ? $r : undef; }
sub FrankaModeCmd { return franka_mode_cmd_sample(); }
sub franka_joint_motion_cmd_sample { return { motion_type_code => 1, joint_index => 2, pos_q_mrad => 450, vel_dq_mrad_s => 600, torque_tau_mnm => 12000 }; }
sub franka_joint_motion_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{motion_type_code}, 0, 3); return 0 unless _wros_is_int_in($r->{joint_index}, 0, 6); return 0 unless _wros_is_int_in($r->{pos_q_mrad}, -2897, 2897); return 0 unless _wros_is_int_in($r->{vel_dq_mrad_s}, -2175, 2175); return 0 unless _wros_is_int_in($r->{torque_tau_mnm}, -87000, 87000); return 1; }
sub franka_joint_motion_cmd_encode { my ($r) = @_; return undef unless franka_joint_motion_cmd_validate($r); return [_wros_i32_le_bytes(1464995330), _wros_i32_le_bytes($r->{motion_type_code}), _wros_i32_le_bytes($r->{joint_index}), _wros_i32_le_bytes($r->{pos_q_mrad}), _wros_i32_le_bytes($r->{vel_dq_mrad_s}), _wros_i32_le_bytes($r->{torque_tau_mnm})]; }
sub franka_joint_motion_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995330; my $r = { motion_type_code => _wros_read_i32_le($b, 4), joint_index => _wros_read_i32_le($b, 8), pos_q_mrad => _wros_read_i32_le($b, 12), vel_dq_mrad_s => _wros_read_i32_le($b, 16), torque_tau_mnm => _wros_read_i32_le($b, 20) }; return franka_joint_motion_cmd_validate($r) ? $r : undef; }
sub FrankaJointMotionCmd { return franka_joint_motion_cmd_sample(); }
sub franka_gripper_grasp_cmd_sample { return { gripper_op_code => 2, target_width_um => 40000, speed_um_s => 35000, grasp_force_mn => 25000, eps_outer_um => 2000 }; }
sub franka_gripper_grasp_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{gripper_op_code}, 0, 3); return 0 unless _wros_is_int_in($r->{target_width_um}, 0, 80000); return 0 unless _wros_is_int_in($r->{speed_um_s}, 1000, 100000); return 0 unless _wros_is_int_in($r->{grasp_force_mn}, 1000, 140000); return 0 unless _wros_is_int_in($r->{eps_outer_um}, 0, 10000); return 1; }
sub franka_gripper_grasp_cmd_encode { my ($r) = @_; return undef unless franka_gripper_grasp_cmd_validate($r); return [_wros_i32_le_bytes(1464995331), _wros_i32_le_bytes($r->{gripper_op_code}), _wros_i32_le_bytes($r->{target_width_um}), _wros_i32_le_bytes($r->{speed_um_s}), _wros_i32_le_bytes($r->{grasp_force_mn}), _wros_i32_le_bytes($r->{eps_outer_um})]; }
sub franka_gripper_grasp_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995331; my $r = { gripper_op_code => _wros_read_i32_le($b, 4), target_width_um => _wros_read_i32_le($b, 8), speed_um_s => _wros_read_i32_le($b, 12), grasp_force_mn => _wros_read_i32_le($b, 16), eps_outer_um => _wros_read_i32_le($b, 20) }; return franka_gripper_grasp_cmd_validate($r) ? $r : undef; }
sub FrankaGripperGraspCmd { return franka_gripper_grasp_cmd_sample(); }
sub franka_model_telemetry_sample { return { robot_mode_state => 2, control_rate_pct => 99, meas_q_mrad => 448, ext_tau_mnm => 850, contact_flag_mask => 0 }; }
sub franka_model_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_state}, 0, 6); return 0 unless _wros_is_int_in($r->{control_rate_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{meas_q_mrad}, -2897, 2897); return 0 unless _wros_is_int_in($r->{ext_tau_mnm}, -87000, 87000); return 0 unless _wros_is_int_in($r->{contact_flag_mask}, 0, 127); return 1; }
sub franka_model_telemetry_encode { my ($r) = @_; return undef unless franka_model_telemetry_validate($r); return [_wros_i32_le_bytes(1464995332), _wros_i32_le_bytes($r->{robot_mode_state}), _wros_i32_le_bytes($r->{control_rate_pct}), _wros_i32_le_bytes($r->{meas_q_mrad}), _wros_i32_le_bytes($r->{ext_tau_mnm}), _wros_i32_le_bytes($r->{contact_flag_mask})]; }
sub franka_model_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995332; my $r = { robot_mode_state => _wros_read_i32_le($b, 4), control_rate_pct => _wros_read_i32_le($b, 8), meas_q_mrad => _wros_read_i32_le($b, 12), ext_tau_mnm => _wros_read_i32_le($b, 16), contact_flag_mask => _wros_read_i32_le($b, 20) }; return franka_model_telemetry_validate($r) ? $r : undef; }
sub FrankaModelTelemetry { return franka_model_telemetry_sample(); }
sub new_franka_mode_recovery_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FrankaModeRecoveryClient'; }
package UwRosV2::PlatformRobot::FrankaModeRecoveryClient;
sub recover_and_set_collision { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::franka_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_franka_arm_motion_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FrankaArmMotionClient'; }
package UwRosV2::PlatformRobot::FrankaArmMotionClient;
sub send_rt_joint_command { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::franka_joint_motion_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_franka_gripper_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FrankaGripperClient'; }
package UwRosV2::PlatformRobot::FrankaGripperClient;
sub execute_grasp_action { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_franka_model_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FrankaModelTelemetryClient'; }
package UwRosV2::PlatformRobot::FrankaModelTelemetryClient;
sub decode_robot_state_and_elbow { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::franka_model_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 9;
our $MUJOCO_NV = 9;
our $MUJOCO_NU = 8;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,',
    ',franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,',
    ',franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,',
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
