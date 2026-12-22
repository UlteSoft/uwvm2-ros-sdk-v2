# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for franka.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/franka/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.franka.v1"
wros_default_version <- 198145
wros_default_profile_id <- 2696821091
wros_has_profile <- TRUE
wros_has_rt <- TRUE
wros_profile_count <- 121L
wros_wire_type_count <- 172L
wros_official_record_count <- 200L
wros_official_constant_count <- 89L
wros_route_count <- 13431L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 2039L
wros_command_route_count <- 11392L
wros_rt_op_count <- 14L
wros_native_method_count <- 122L
wros_operations <- c(
  "franka.version", "franka.profile", "franka.wire.decode", "franka.wire.encode",
  "franka.rt.compute", "franka.rt.validate", "franka.feedback.submit", "franka.feedback.take",
  "franka.command.submit", "franka.command.result"
)
wros_profiles <- list(
  PROFILE_LIBFRANKA_0_1_0 = 3150428748, PROFILE_LIBFRANKA_0_10_0 = 2160523800, PROFILE_LIBFRANKA_0_11_0 = 1738811519, PROFILE_LIBFRANKA_0_12_0 = 2860076366,
  PROFILE_LIBFRANKA_0_12_1 = 2876853985, PROFILE_LIBFRANKA_0_13_0 = 290828853, PROFILE_LIBFRANKA_0_13_1 = 274051234, PROFILE_LIBFRANKA_0_13_2 = 257273615,
  PROFILE_LIBFRANKA_0_13_3 = 240495996, PROFILE_LIBFRANKA_0_13_4 = 223718377, PROFILE_LIBFRANKA_0_13_5 = 206940758, PROFILE_LIBFRANKA_0_13_6 = 190163139,
  PROFILE_LIBFRANKA_0_14_0 = 2893388428, PROFILE_LIBFRANKA_0_14_1 = 2910166047, PROFILE_LIBFRANKA_0_14_2 = 2926943666, PROFILE_LIBFRANKA_0_15_0 = 313798323,
  PROFILE_LIBFRANKA_0_15_1 = 297020704, PROFILE_LIBFRANKA_0_15_2 = 347353561, PROFILE_LIBFRANKA_0_15_3 = 330575942, PROFILE_LIBFRANKA_0_16_0 = 3587718114,
  PROFILE_LIBFRANKA_0_16_1 = 3604495733, PROFILE_LIBFRANKA_0_17_0 = 3166005833, PROFILE_LIBFRANKA_0_18_0 = 1473598112, PROFILE_LIBFRANKA_0_18_1 = 1490375731,
  PROFILE_LIBFRANKA_0_18_2 = 1507153350, PROFILE_LIBFRANKA_0_19_0 = 1583546759, PROFILE_LIBFRANKA_0_2_0 = 3423046153, PROFILE_LIBFRANKA_0_20_0 = 248562299,
  PROFILE_LIBFRANKA_0_20_1 = 231784680, PROFILE_LIBFRANKA_0_20_2 = 282117537, PROFILE_LIBFRANKA_0_20_3 = 265339918, PROFILE_LIBFRANKA_0_20_4 = 315672775,
  PROFILE_LIBFRANKA_0_20_5 = 298895156, PROFILE_LIBFRANKA_0_21_0 = 670274580, PROFILE_LIBFRANKA_0_21_1 = 687052199, PROFILE_LIBFRANKA_0_21_2 = 703829818,
  PROFILE_LIBFRANKA_0_21_3 = 720607437, PROFILE_LIBFRANKA_0_3_0 = 3844758434, PROFILE_LIBFRANKA_0_4_0 = 1995851839, PROFILE_LIBFRANKA_0_5_0 = 2417564120,
  PROFILE_LIBFRANKA_0_6_0 = 547869173, PROFILE_LIBFRANKA_0_7_0 = 3117116686, PROFILE_LIBFRANKA_0_7_1 = 3133894305, PROFILE_LIBFRANKA_0_8_0 = 2568228827,
  PROFILE_LIBFRANKA_0_9_0 = 842509044, PROFILE_LIBFRANKA_0_9_1 = 859286663, PROFILE_LIBFRANKA_0_9_2 = 876064282, PROFILE_PYLIBFRANKA_0_20_2 = 338020798,
  PROFILE_PYLIBFRANKA_0_20_3 = 354798417, PROFILE_PYLIBFRANKA_0_20_4 = 371576036, PROFILE_PYLIBFRANKA_0_20_5 = 388353655, PROFILE_PYLIBFRANKA_0_21_1 = 4160942956,
  PROFILE_PYLIBFRANKA_0_21_2 = 4211275813, PROFILE_PYLIBFRANKA_0_21_3 = 4194498194, PROFILE_ROS1_0_1_0 = 207590073, PROFILE_ROS1_0_1_1 = 190812454,
  PROFILE_ROS1_0_1_2 = 174034835, PROFILE_ROS1_0_10_0 = 1183551211, PROFILE_ROS1_0_10_1 = 1166773592, PROFILE_ROS1_0_10_2 = 1217106449,
  PROFILE_ROS1_0_2_0 = 2061719548, PROFILE_ROS1_0_2_1 = 2078497167, PROFILE_ROS1_0_2_2 = 2095274786, PROFILE_ROS1_0_3_0 = 1640007267,
  PROFILE_ROS1_0_4_0 = 2038750078, PROFILE_ROS1_0_4_1 = 2055527697, PROFILE_ROS1_0_5_0 = 3774915621, PROFILE_ROS1_0_6_0 = 3486732744,
  PROFILE_ROS1_0_7_0 = 907142639, PROFILE_ROS1_0_7_1 = 890365020, PROFILE_ROS1_0_8_0 = 484483354, PROFILE_ROS1_0_8_1 = 501260973,
  PROFILE_ROS1_0_8_2 = 450928116, PROFILE_ROS1_0_9_0 = 52325313, PROFILE_ROS1_0_9_1 = 35547694, PROFILE_ROS2_0_1_0 = 1271179488,
  PROFILE_ROS2_0_1_10 = 479725433, PROFILE_ROS2_0_1_11 = 462947814, PROFILE_ROS2_0_1_12 = 446170195, PROFILE_ROS2_0_1_13 = 429392576,
  PROFILE_ROS2_0_1_15 = 530058290, PROFILE_ROS2_0_1_3 = 1321512345, PROFILE_ROS2_0_1_4 = 1338289964, PROFILE_ROS2_0_1_5 = 1355067583,
  PROFILE_ROS2_0_1_6 = 1371845202, PROFILE_ROS2_0_1_7 = 1388622821, PROFILE_ROS2_0_1_8 = 1405400440, PROFILE_ROS2_0_1_9 = 1422178059,
  PROFILE_ROS2_1_0_0 = 3676036820, PROFILE_ROS2_1_0_1 = 3692814439, PROFILE_ROS2_1_0_2 = 3709592058, PROFILE_ROS2_1_1_0 = 3254324539,
  PROFILE_ROS2_2_0_0 = 222466029, PROFILE_ROS2_2_0_1 = 205688410, PROFILE_ROS2_2_0_2 = 188910791, PROFILE_ROS2_2_0_3 = 172133172,
  PROFILE_ROS2_2_0_4 = 155355553, PROFILE_ROS2_2_1_0 = 107294502, PROFILE_ROS2_2_2_0 = 1665225815, PROFILE_ROS2_2_3_0 = 1555277168,
  PROFILE_ROS2_2_4_0 = 3113208481, PROFILE_ROS2_2_5_0 = 1377042938, PROFILE_ROS2_2_5_1 = 1393820557, PROFILE_ROS2_2_6_0 = 2392867563,
  PROFILE_ROS2_2_7_0 = 2825025604, PROFILE_ROS2_2_7_1 = 2841803223, PROFILE_ROS2_3_0_0 = 2522597594, PROFILE_ROS2_3_1_0 = 2090439553,
  PROFILE_ROS2_3_1_1 = 2073661934, PROFILE_ROS2_3_2_0 = 1802256676, PROFILE_ROS2_3_2_1 = 1819034295, PROFILE_ROS2_3_2_2 = 1835811914,
  PROFILE_ROS2_3_3_0 = 3538422219, PROFILE_ROS2_3_4_0 = 1252849158, PROFILE_ROS2_3_4_1 = 1269626777, PROFILE_ROS2_3_5_0 = 3515452749,
  PROFILE_ROS2_3_5_1 = 3498675130, PROFILE_ROS2_3_5_2 = 3481897511, PROFILE_ROS2_3_5_3 = 3465119892, PROFILE_ROS2_3_6_0 = 2680043472,
  PROFILE_ROS2_3_6_1 = 2696821091
)
wros_wire_types <- list(
  WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658, WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
  WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075, WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
  WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566, WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854, WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272,
  WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292, WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
  WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111, WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913,
  WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709, WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499, WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599,
  WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063, WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
  WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729,
  WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846, WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306,
  WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533, WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897,
  WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329, WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854,
  WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
  WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027,
  WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399, WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971, WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209, WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520,
  WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349,
  WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225, WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601,
  WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691, WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227, WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239,
  WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201, WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995,
  WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643, WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014, WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989,
  WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141, WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253, WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
  WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800, WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930, WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576,
  WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
  WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594, WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735, WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643, WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568,
  WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331, WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491, WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562, WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035, WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707, WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558,
  WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
  WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959,
  WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358, WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089, WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490,
  WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023, WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
  WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070, WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732, WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
  WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903, WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835, WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136,
  WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635, WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938, WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343, WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0L,
  CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1L, CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2L, CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L, CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0L,
  CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1L, CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2L, CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3L, CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0L,
  CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1L, CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2L, CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3L, CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4L,
  CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5L, CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6L, CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1L, CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0L,
  CONST_FRANKA_FRAME_KENDEFFECTOR = 8L, CONST_FRANKA_FRAME_KFLANGE = 7L, CONST_FRANKA_FRAME_KJOINT1 = 0L, CONST_FRANKA_FRAME_KJOINT2 = 1L,
  CONST_FRANKA_FRAME_KJOINT3 = 2L, CONST_FRANKA_FRAME_KJOINT4 = 3L, CONST_FRANKA_FRAME_KJOINT5 = 4L, CONST_FRANKA_FRAME_KJOINT6 = 5L,
  CONST_FRANKA_FRAME_KJOINT7 = 6L, CONST_FRANKA_FRAME_KSTIFFNESS = 9L, CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0L, CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1L,
  CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6L, CONST_FRANKA_ROBOTMODE_KGUIDING = 3L, CONST_FRANKA_ROBOTMODE_KIDLE = 1L, CONST_FRANKA_ROBOTMODE_KMOVE = 2L,
  CONST_FRANKA_ROBOTMODE_KOTHER = 0L, CONST_FRANKA_ROBOTMODE_KREFLEX = 4L, CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5L, CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0L,
  CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1L, CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2L, CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3L, CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0L,
  CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2L, CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3L, CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7L, CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0L,
  CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8L
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
  "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
  "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
  "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
)
wros_feedback_routes <- c(
  "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955"
)
wros_command_routes <- c(
  "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79", "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb",
  "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab", "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b",
  "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
)
wros_rt_operations <- list(
  `1232880649` = "gripper_motion_latch", `2109818221` = "gripper_motion_latch", `3009754277` = "gripper_motion_latch", `4260184489` = "gripper_motion_latch",
  `2718100971` = "gripper_motion_latch", `1522955617` = "gripper_motion_latch", `3072569626` = "gripper_motion_latch", `3217916999` = "gripper_motion_latch",
  `888183795` = "gripper_motion_latch", `1540695730` = "gripper_motion_latch", `1348431311` = "homogeneous_pose_validate", `3155763269` = "elbow_sign_validate",
  `2641506101` = "rate_limit_7dof", `1874912192` = "lowpass_filter"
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
  list(name = "position", num = 0L, idx = 1L, off = 13L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 240L, 191L)),
  list(name = "desired_position", num = 1L, idx = 1L, off = 29L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 240L, 63L)),
  list(name = "commanded_position", num = 2L, idx = 1L, off = 45L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 240L, 191L)),
  list(name = "commanded_velocity", num = 3L, idx = 1L, off = 61L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 176L, 191L)),
  list(name = "commanded_acceleration", num = 4L, idx = 1L, off = 77L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 208L, 191L))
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
    v <- wros_project_bytes(data, n, 1L, f$num, f$idx, loc)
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
      if (!is.null(transport)) transport("franka.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("franka.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("franka.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("franka.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("franka.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("franka.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("franka.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("franka.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    rt_compute = function(selector, src) {
      if (!is.null(transport)) transport("franka.rt.compute", selector, memory_index, src) else if (length(src) == 0L) list(status = 22L, bytes = integer(0)) else list(status = 0L, bytes = src)
    },
    rt_validate = function(selector, src) {
      if (!is.null(transport)) transport("franka.rt.validate", selector, memory_index, src) else if (length(src) == 0L) list(status = 22L, bytes = integer(0)) else list(status = 0L, bytes = src)
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("franka.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("franka.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("franka.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 7L
wros_domain_control_hz <- 1000L
wros_domain_enums <- list(
  FRANKA_MODE_OTHER = 0L, FRANKA_MODE_IDLE = 1L, FRANKA_MODE_MOVE = 2L, FRANKA_MODE_GUIDING = 3L, FRANKA_MODE_REFLEX = 4L, FRANKA_MODE_RECOVERY = 6L, FRANKA_CTRL_JOINT_IMPEDANCE = 0L, FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1L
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
wros_franka_mode_cmd_sample <- function() list(robot_mode_req = 2L, controller_mode = 0L, error_recovery_flag = 1L, rt_enforce_flag = 1L, collision_torque_mnm = 20000L)
wros_franka_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$robot_mode_req, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$controller_mode, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$error_recovery_flag, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$rt_enforce_flag, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$collision_torque_mnm, 1000L, 100000L)) return(FALSE)
  TRUE
}
wros_franka_mode_cmd_encode <- function(r) {
  if (!wros_franka_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995329), wros_write_i32_le(r$robot_mode_req), wros_write_i32_le(r$controller_mode), wros_write_i32_le(r$error_recovery_flag), wros_write_i32_le(r$rt_enforce_flag), wros_write_i32_le(r$collision_torque_mnm))
}
wros_franka_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995329L) return(NULL)
  r <- list(robot_mode_req = wros_read_i32_le(b, 5L), controller_mode = wros_read_i32_le(b, 9L), error_recovery_flag = wros_read_i32_le(b, 13L), rt_enforce_flag = wros_read_i32_le(b, 17L), collision_torque_mnm = wros_read_i32_le(b, 21L))
  if (wros_franka_mode_cmd_validate(r)) r else NULL
}
FrankaModeCmd <- list(sample = wros_franka_mode_cmd_sample, validate = wros_franka_mode_cmd_validate, encode = wros_franka_mode_cmd_encode, decode = wros_franka_mode_cmd_decode)
wros_franka_joint_motion_cmd_sample <- function() list(motion_type_code = 1L, joint_index = 2L, pos_q_mrad = 450L, vel_dq_mrad_s = 600L, torque_tau_mnm = 12000L)
wros_franka_joint_motion_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$motion_type_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$joint_index, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$pos_q_mrad, -2897L, 2897L)) return(FALSE)
  if (!wros_is_int_in(r$vel_dq_mrad_s, -2175L, 2175L)) return(FALSE)
  if (!wros_is_int_in(r$torque_tau_mnm, -87000L, 87000L)) return(FALSE)
  TRUE
}
wros_franka_joint_motion_cmd_encode <- function(r) {
  if (!wros_franka_joint_motion_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995330), wros_write_i32_le(r$motion_type_code), wros_write_i32_le(r$joint_index), wros_write_i32_le(r$pos_q_mrad), wros_write_i32_le(r$vel_dq_mrad_s), wros_write_i32_le(r$torque_tau_mnm))
}
wros_franka_joint_motion_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995330L) return(NULL)
  r <- list(motion_type_code = wros_read_i32_le(b, 5L), joint_index = wros_read_i32_le(b, 9L), pos_q_mrad = wros_read_i32_le(b, 13L), vel_dq_mrad_s = wros_read_i32_le(b, 17L), torque_tau_mnm = wros_read_i32_le(b, 21L))
  if (wros_franka_joint_motion_cmd_validate(r)) r else NULL
}
FrankaJointMotionCmd <- list(sample = wros_franka_joint_motion_cmd_sample, validate = wros_franka_joint_motion_cmd_validate, encode = wros_franka_joint_motion_cmd_encode, decode = wros_franka_joint_motion_cmd_decode)
wros_franka_gripper_grasp_cmd_sample <- function() list(gripper_op_code = 2L, target_width_um = 40000L, speed_um_s = 35000L, grasp_force_mn = 25000L, eps_outer_um = 2000L)
wros_franka_gripper_grasp_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$gripper_op_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$target_width_um, 0L, 80000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_um_s, 1000L, 100000L)) return(FALSE)
  if (!wros_is_int_in(r$grasp_force_mn, 1000L, 140000L)) return(FALSE)
  if (!wros_is_int_in(r$eps_outer_um, 0L, 10000L)) return(FALSE)
  TRUE
}
wros_franka_gripper_grasp_cmd_encode <- function(r) {
  if (!wros_franka_gripper_grasp_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995331), wros_write_i32_le(r$gripper_op_code), wros_write_i32_le(r$target_width_um), wros_write_i32_le(r$speed_um_s), wros_write_i32_le(r$grasp_force_mn), wros_write_i32_le(r$eps_outer_um))
}
wros_franka_gripper_grasp_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995331L) return(NULL)
  r <- list(gripper_op_code = wros_read_i32_le(b, 5L), target_width_um = wros_read_i32_le(b, 9L), speed_um_s = wros_read_i32_le(b, 13L), grasp_force_mn = wros_read_i32_le(b, 17L), eps_outer_um = wros_read_i32_le(b, 21L))
  if (wros_franka_gripper_grasp_cmd_validate(r)) r else NULL
}
FrankaGripperGraspCmd <- list(sample = wros_franka_gripper_grasp_cmd_sample, validate = wros_franka_gripper_grasp_cmd_validate, encode = wros_franka_gripper_grasp_cmd_encode, decode = wros_franka_gripper_grasp_cmd_decode)
wros_franka_model_telemetry_sample <- function() list(robot_mode_state = 2L, control_rate_pct = 99L, meas_q_mrad = 448L, ext_tau_mnm = 850L, contact_flag_mask = 0L)
wros_franka_model_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$robot_mode_state, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$control_rate_pct, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$meas_q_mrad, -2897L, 2897L)) return(FALSE)
  if (!wros_is_int_in(r$ext_tau_mnm, -87000L, 87000L)) return(FALSE)
  if (!wros_is_int_in(r$contact_flag_mask, 0L, 127L)) return(FALSE)
  TRUE
}
wros_franka_model_telemetry_encode <- function(r) {
  if (!wros_franka_model_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464995332), wros_write_i32_le(r$robot_mode_state), wros_write_i32_le(r$control_rate_pct), wros_write_i32_le(r$meas_q_mrad), wros_write_i32_le(r$ext_tau_mnm), wros_write_i32_le(r$contact_flag_mask))
}
wros_franka_model_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464995332L) return(NULL)
  r <- list(robot_mode_state = wros_read_i32_le(b, 5L), control_rate_pct = wros_read_i32_le(b, 9L), meas_q_mrad = wros_read_i32_le(b, 13L), ext_tau_mnm = wros_read_i32_le(b, 17L), contact_flag_mask = wros_read_i32_le(b, 21L))
  if (wros_franka_model_telemetry_validate(r)) r else NULL
}
FrankaModelTelemetry <- list(sample = wros_franka_model_telemetry_sample, validate = wros_franka_model_telemetry_validate, encode = wros_franka_model_telemetry_encode, decode = wros_franka_model_telemetry_decode)
wros_new_franka_mode_recovery_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$recover_and_set_collision <- function(cmd) {
    w <- wros_franka_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FrankaModeRecoveryClient <- wros_new_franka_mode_recovery_client
wros_new_franka_arm_motion_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_rt_joint_command <- function(cmd) {
    w <- wros_franka_joint_motion_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FrankaArmMotionClient <- wros_new_franka_arm_motion_client
wros_new_franka_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$execute_grasp_action <- function(cmd) {
    w <- wros_franka_gripper_grasp_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FrankaGripperClient <- wros_new_franka_gripper_client
wros_new_franka_model_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_robot_state_and_elbow <- function(cmd) {
    w <- wros_franka_model_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
FrankaModelTelemetryClient <- wros_new_franka_model_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 9L
wros_mujoco_nv <- 9L
wros_mujoco_nu <- 8L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,',
  ',franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,',
  ',franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,'
)
wros_native_group_chunks <- c(
  ',franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,'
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
