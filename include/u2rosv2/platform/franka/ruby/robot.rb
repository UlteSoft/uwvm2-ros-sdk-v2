require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1".freeze
  DEFAULT_VERSION = 198145
  DEFAULT_PROFILE_ID = 2696821091
  HAS_PROFILE = true
  HAS_RT = true
  PROFILE_COUNT = 121
  WIRE_TYPE_COUNT = 172
  OFFICIAL_RECORD_COUNT = 200
  OFFICIAL_CONSTANT_COUNT = 89
  ROUTE_COUNT = 13431
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 2039
  COMMAND_ROUTE_COUNT = 11392
  RT_OP_COUNT = 14
  NATIVE_METHOD_COUNT = 122
  OPERATIONS = [
    "franka.version", "franka.profile", "franka.wire.decode", "franka.wire.encode",
    "franka.rt.compute", "franka.rt.validate", "franka.feedback.submit", "franka.feedback.take",
    "franka.command.submit", "franka.command.result"
  ].freeze
  PROFILES = {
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
  }.freeze
  WIRE_TYPES = {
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
  }.freeze
  OFFICIAL_CONSTANTS = {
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
  }.freeze
  OFFICIAL_RECORDS = [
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
  ].freeze
  ROUTES = [
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
    "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
    "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
  ].freeze
  RT_OPERATIONS = {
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
  }.freeze
  ROUTE_ROLES = {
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191].freeze
  RECORD_FIELDS = [
    { name: :position, num: 0, idx: 1, off: 12, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 240, 191] },
    { name: :desired_position, num: 1, idx: 1, off: 28, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 240, 63] },
    { name: :commanded_position, num: 2, idx: 1, off: 44, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 240, 191] },
    { name: :commanded_velocity, num: 3, idx: 1, off: 60, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 176, 191] },
    { name: :commanded_acceleration, num: 4, idx: 1, off: 76, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 208, 191] },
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
      v = UwRosV2PlatformObs.project_bytes(data, n, 1, f[:num], f[:idx], loc)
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
    def version; @transport ? @transport.call("franka.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("franka.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("franka.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("franka.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("franka.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("franka.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("franka.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("franka.command.result", @capability, @memory_index, req) : [0, []]; end
    def rt_compute(sel, src); @transport ? @transport.call("franka.rt.compute", sel, @memory_index, src) : ((src.nil? || src.empty?) ? [22, []] : [0, src.dup]); end
    def rt_validate(sel, src); @transport ? @transport.call("franka.rt.validate", sel, @memory_index, src) : ((src.nil? || src.empty?) ? [22, []] : [0, src.dup]); end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 7
  DOMAIN_CONTROL_HZ = 1000
  FRANKA_MODE_OTHER = 0
  FRANKA_MODE_IDLE = 1
  FRANKA_MODE_MOVE = 2
  FRANKA_MODE_GUIDING = 3
  FRANKA_MODE_REFLEX = 4
  FRANKA_MODE_RECOVERY = 6
  FRANKA_CTRL_JOINT_IMPEDANCE = 0
  FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class FrankaModeCmd
    MAGIC = 1464995329
    attr_accessor :robot_mode_req, :controller_mode, :error_recovery_flag, :rt_enforce_flag, :collision_torque_mnm
    def initialize(robot_mode_req = 2, controller_mode = 0, error_recovery_flag = 1, rt_enforce_flag = 1, collision_torque_mnm = 20000)
      @robot_mode_req = robot_mode_req; @controller_mode = controller_mode; @error_recovery_flag = error_recovery_flag; @rt_enforce_flag = rt_enforce_flag; @collision_torque_mnm = collision_torque_mnm
    end
    def self.sample; new; end
    def validate?
      @robot_mode_req.is_a?(Integer) && @robot_mode_req >= 0 && @robot_mode_req <= 6 && @controller_mode.is_a?(Integer) && @controller_mode >= 0 && @controller_mode <= 3 && @error_recovery_flag.is_a?(Integer) && @error_recovery_flag >= 0 && @error_recovery_flag <= 1 && @rt_enforce_flag.is_a?(Integer) && @rt_enforce_flag >= 0 && @rt_enforce_flag <= 1 && @collision_torque_mnm.is_a?(Integer) && @collision_torque_mnm >= 1000 && @collision_torque_mnm <= 100000
    end
    def encode
      return nil unless validate?
      [1, 14, 82, 87, (@robot_mode_req & 0xff), ((@robot_mode_req >> 8) & 0xff), ((@robot_mode_req >> 16) & 0xff), ((@robot_mode_req >> 24) & 0xff), (@controller_mode & 0xff), ((@controller_mode >> 8) & 0xff), ((@controller_mode >> 16) & 0xff), ((@controller_mode >> 24) & 0xff), (@error_recovery_flag & 0xff), ((@error_recovery_flag >> 8) & 0xff), ((@error_recovery_flag >> 16) & 0xff), ((@error_recovery_flag >> 24) & 0xff), (@rt_enforce_flag & 0xff), ((@rt_enforce_flag >> 8) & 0xff), ((@rt_enforce_flag >> 16) & 0xff), ((@rt_enforce_flag >> 24) & 0xff), (@collision_torque_mnm & 0xff), ((@collision_torque_mnm >> 8) & 0xff), ((@collision_torque_mnm >> 16) & 0xff), ((@collision_torque_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FrankaJointMotionCmd
    MAGIC = 1464995330
    attr_accessor :motion_type_code, :joint_index, :pos_q_mrad, :vel_dq_mrad_s, :torque_tau_mnm
    def initialize(motion_type_code = 1, joint_index = 2, pos_q_mrad = 450, vel_dq_mrad_s = 600, torque_tau_mnm = 12000)
      @motion_type_code = motion_type_code; @joint_index = joint_index; @pos_q_mrad = pos_q_mrad; @vel_dq_mrad_s = vel_dq_mrad_s; @torque_tau_mnm = torque_tau_mnm
    end
    def self.sample; new; end
    def validate?
      @motion_type_code.is_a?(Integer) && @motion_type_code >= 0 && @motion_type_code <= 3 && @joint_index.is_a?(Integer) && @joint_index >= 0 && @joint_index <= 6 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -2897 && @pos_q_mrad <= 2897 && @vel_dq_mrad_s.is_a?(Integer) && @vel_dq_mrad_s >= -2175 && @vel_dq_mrad_s <= 2175 && @torque_tau_mnm.is_a?(Integer) && @torque_tau_mnm >= -87000 && @torque_tau_mnm <= 87000
    end
    def encode
      return nil unless validate?
      [2, 14, 82, 87, (@motion_type_code & 0xff), ((@motion_type_code >> 8) & 0xff), ((@motion_type_code >> 16) & 0xff), ((@motion_type_code >> 24) & 0xff), (@joint_index & 0xff), ((@joint_index >> 8) & 0xff), ((@joint_index >> 16) & 0xff), ((@joint_index >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@vel_dq_mrad_s & 0xff), ((@vel_dq_mrad_s >> 8) & 0xff), ((@vel_dq_mrad_s >> 16) & 0xff), ((@vel_dq_mrad_s >> 24) & 0xff), (@torque_tau_mnm & 0xff), ((@torque_tau_mnm >> 8) & 0xff), ((@torque_tau_mnm >> 16) & 0xff), ((@torque_tau_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FrankaGripperGraspCmd
    MAGIC = 1464995331
    attr_accessor :gripper_op_code, :target_width_um, :speed_um_s, :grasp_force_mn, :eps_outer_um
    def initialize(gripper_op_code = 2, target_width_um = 40000, speed_um_s = 35000, grasp_force_mn = 25000, eps_outer_um = 2000)
      @gripper_op_code = gripper_op_code; @target_width_um = target_width_um; @speed_um_s = speed_um_s; @grasp_force_mn = grasp_force_mn; @eps_outer_um = eps_outer_um
    end
    def self.sample; new; end
    def validate?
      @gripper_op_code.is_a?(Integer) && @gripper_op_code >= 0 && @gripper_op_code <= 3 && @target_width_um.is_a?(Integer) && @target_width_um >= 0 && @target_width_um <= 80000 && @speed_um_s.is_a?(Integer) && @speed_um_s >= 1000 && @speed_um_s <= 100000 && @grasp_force_mn.is_a?(Integer) && @grasp_force_mn >= 1000 && @grasp_force_mn <= 140000 && @eps_outer_um.is_a?(Integer) && @eps_outer_um >= 0 && @eps_outer_um <= 10000
    end
    def encode
      return nil unless validate?
      [3, 14, 82, 87, (@gripper_op_code & 0xff), ((@gripper_op_code >> 8) & 0xff), ((@gripper_op_code >> 16) & 0xff), ((@gripper_op_code >> 24) & 0xff), (@target_width_um & 0xff), ((@target_width_um >> 8) & 0xff), ((@target_width_um >> 16) & 0xff), ((@target_width_um >> 24) & 0xff), (@speed_um_s & 0xff), ((@speed_um_s >> 8) & 0xff), ((@speed_um_s >> 16) & 0xff), ((@speed_um_s >> 24) & 0xff), (@grasp_force_mn & 0xff), ((@grasp_force_mn >> 8) & 0xff), ((@grasp_force_mn >> 16) & 0xff), ((@grasp_force_mn >> 24) & 0xff), (@eps_outer_um & 0xff), ((@eps_outer_um >> 8) & 0xff), ((@eps_outer_um >> 16) & 0xff), ((@eps_outer_um >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FrankaModelTelemetry
    MAGIC = 1464995332
    attr_accessor :robot_mode_state, :control_rate_pct, :meas_q_mrad, :ext_tau_mnm, :contact_flag_mask
    def initialize(robot_mode_state = 2, control_rate_pct = 99, meas_q_mrad = 448, ext_tau_mnm = 850, contact_flag_mask = 0)
      @robot_mode_state = robot_mode_state; @control_rate_pct = control_rate_pct; @meas_q_mrad = meas_q_mrad; @ext_tau_mnm = ext_tau_mnm; @contact_flag_mask = contact_flag_mask
    end
    def self.sample; new; end
    def validate?
      @robot_mode_state.is_a?(Integer) && @robot_mode_state >= 0 && @robot_mode_state <= 6 && @control_rate_pct.is_a?(Integer) && @control_rate_pct >= 0 && @control_rate_pct <= 100 && @meas_q_mrad.is_a?(Integer) && @meas_q_mrad >= -2897 && @meas_q_mrad <= 2897 && @ext_tau_mnm.is_a?(Integer) && @ext_tau_mnm >= -87000 && @ext_tau_mnm <= 87000 && @contact_flag_mask.is_a?(Integer) && @contact_flag_mask >= 0 && @contact_flag_mask <= 127
    end
    def encode
      return nil unless validate?
      [4, 14, 82, 87, (@robot_mode_state & 0xff), ((@robot_mode_state >> 8) & 0xff), ((@robot_mode_state >> 16) & 0xff), ((@robot_mode_state >> 24) & 0xff), (@control_rate_pct & 0xff), ((@control_rate_pct >> 8) & 0xff), ((@control_rate_pct >> 16) & 0xff), ((@control_rate_pct >> 24) & 0xff), (@meas_q_mrad & 0xff), ((@meas_q_mrad >> 8) & 0xff), ((@meas_q_mrad >> 16) & 0xff), ((@meas_q_mrad >> 24) & 0xff), (@ext_tau_mnm & 0xff), ((@ext_tau_mnm >> 8) & 0xff), ((@ext_tau_mnm >> 16) & 0xff), ((@ext_tau_mnm >> 24) & 0xff), (@contact_flag_mask & 0xff), ((@contact_flag_mask >> 8) & 0xff), ((@contact_flag_mask >> 16) & 0xff), ((@contact_flag_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FrankaModeRecoveryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def recover_and_set_collision(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FrankaArmMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_rt_joint_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FrankaGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def execute_grasp_action(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FrankaModelTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_robot_state_and_elbow(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 9
  MUJOCO_NV = 9
  MUJOCO_NU = 8
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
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
  }.freeze
  NATIVE_GROUP_SET = {
    "franka::ControllerMode" => true,
    "franka::Frame" => true,
    "franka::RealtimeConfig" => true,
    "franka::RobotMode" => true,
    "franka::VacuumGripper::ProductionSetupProfile" => true,
    "franka::VacuumGripperDeviceStatus" => true,
    "libfranka::Robot" => true,
    "libfranka::Gripper" => true,
    "libfranka::VacuumGripper" => true,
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
