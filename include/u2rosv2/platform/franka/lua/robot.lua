-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for franka.
local obs = require("uwrosv2/platform/franka/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1"
M.DEFAULT_VERSION = 198145
M.DEFAULT_PROFILE_ID = 2696821091
M.HAS_PROFILE = true
M.HAS_RT = true
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 121
M.WIRE_TYPE_COUNT = 172
M.OFFICIAL_RECORD_COUNT = 200
M.OFFICIAL_CONSTANT_COUNT = 89
M.ROUTE_COUNT = 13431
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 2039
M.COMMAND_ROUTE_COUNT = 11392
M.RT_OP_COUNT = 14
M.NATIVE_METHOD_COUNT = 122
M.OPERATIONS = {
    "franka.version", "franka.profile", "franka.wire.decode", "franka.wire.encode",
    "franka.rt.compute", "franka.rt.validate", "franka.feedback.submit", "franka.feedback.take",
    "franka.command.submit", "franka.command.result"
}
M.PROFILES = {
    PROFILE_LIBFRANKA_0_1_0 = 3150428748,
    PROFILE_LIBFRANKA_0_10_0 = 2160523800,
    PROFILE_LIBFRANKA_0_11_0 = 1738811519,
    PROFILE_LIBFRANKA_0_12_0 = 2860076366,
    PROFILE_LIBFRANKA_0_12_1 = 2876853985,
    PROFILE_LIBFRANKA_0_13_0 = 290828853,
    PROFILE_LIBFRANKA_0_13_1 = 274051234,
    PROFILE_LIBFRANKA_0_13_2 = 257273615,
    PROFILE_LIBFRANKA_0_13_3 = 240495996,
    PROFILE_LIBFRANKA_0_13_4 = 223718377,
    PROFILE_LIBFRANKA_0_13_5 = 206940758,
    PROFILE_LIBFRANKA_0_13_6 = 190163139,
    PROFILE_LIBFRANKA_0_14_0 = 2893388428,
    PROFILE_LIBFRANKA_0_14_1 = 2910166047,
    PROFILE_LIBFRANKA_0_14_2 = 2926943666,
    PROFILE_LIBFRANKA_0_15_0 = 313798323,
    PROFILE_LIBFRANKA_0_15_1 = 297020704,
    PROFILE_LIBFRANKA_0_15_2 = 347353561,
    PROFILE_LIBFRANKA_0_15_3 = 330575942,
    PROFILE_LIBFRANKA_0_16_0 = 3587718114,
    PROFILE_LIBFRANKA_0_16_1 = 3604495733,
    PROFILE_LIBFRANKA_0_17_0 = 3166005833,
    PROFILE_LIBFRANKA_0_18_0 = 1473598112,
    PROFILE_LIBFRANKA_0_18_1 = 1490375731,
    PROFILE_LIBFRANKA_0_18_2 = 1507153350,
    PROFILE_LIBFRANKA_0_19_0 = 1583546759,
    PROFILE_LIBFRANKA_0_2_0 = 3423046153,
    PROFILE_LIBFRANKA_0_20_0 = 248562299,
    PROFILE_LIBFRANKA_0_20_1 = 231784680,
    PROFILE_LIBFRANKA_0_20_2 = 282117537,
    PROFILE_LIBFRANKA_0_20_3 = 265339918,
    PROFILE_LIBFRANKA_0_20_4 = 315672775,
    PROFILE_LIBFRANKA_0_20_5 = 298895156,
    PROFILE_LIBFRANKA_0_21_0 = 670274580,
    PROFILE_LIBFRANKA_0_21_1 = 687052199,
    PROFILE_LIBFRANKA_0_21_2 = 703829818,
    PROFILE_LIBFRANKA_0_21_3 = 720607437,
    PROFILE_LIBFRANKA_0_3_0 = 3844758434,
    PROFILE_LIBFRANKA_0_4_0 = 1995851839,
    PROFILE_LIBFRANKA_0_5_0 = 2417564120,
    PROFILE_LIBFRANKA_0_6_0 = 547869173,
    PROFILE_LIBFRANKA_0_7_0 = 3117116686,
    PROFILE_LIBFRANKA_0_7_1 = 3133894305,
    PROFILE_LIBFRANKA_0_8_0 = 2568228827,
    PROFILE_LIBFRANKA_0_9_0 = 842509044,
    PROFILE_LIBFRANKA_0_9_1 = 859286663,
    PROFILE_LIBFRANKA_0_9_2 = 876064282,
    PROFILE_PYLIBFRANKA_0_20_2 = 338020798,
    PROFILE_PYLIBFRANKA_0_20_3 = 354798417,
    PROFILE_PYLIBFRANKA_0_20_4 = 371576036,
    PROFILE_PYLIBFRANKA_0_20_5 = 388353655,
    PROFILE_PYLIBFRANKA_0_21_1 = 4160942956,
    PROFILE_PYLIBFRANKA_0_21_2 = 4211275813,
    PROFILE_PYLIBFRANKA_0_21_3 = 4194498194,
    PROFILE_ROS1_0_1_0 = 207590073,
    PROFILE_ROS1_0_1_1 = 190812454,
    PROFILE_ROS1_0_1_2 = 174034835,
    PROFILE_ROS1_0_10_0 = 1183551211,
    PROFILE_ROS1_0_10_1 = 1166773592,
    PROFILE_ROS1_0_10_2 = 1217106449,
    PROFILE_ROS1_0_2_0 = 2061719548,
    PROFILE_ROS1_0_2_1 = 2078497167,
    PROFILE_ROS1_0_2_2 = 2095274786,
    PROFILE_ROS1_0_3_0 = 1640007267,
    PROFILE_ROS1_0_4_0 = 2038750078,
    PROFILE_ROS1_0_4_1 = 2055527697,
    PROFILE_ROS1_0_5_0 = 3774915621,
    PROFILE_ROS1_0_6_0 = 3486732744,
    PROFILE_ROS1_0_7_0 = 907142639,
    PROFILE_ROS1_0_7_1 = 890365020,
    PROFILE_ROS1_0_8_0 = 484483354,
    PROFILE_ROS1_0_8_1 = 501260973,
    PROFILE_ROS1_0_8_2 = 450928116,
    PROFILE_ROS1_0_9_0 = 52325313,
    PROFILE_ROS1_0_9_1 = 35547694,
    PROFILE_ROS2_0_1_0 = 1271179488,
    PROFILE_ROS2_0_1_10 = 479725433,
    PROFILE_ROS2_0_1_11 = 462947814,
    PROFILE_ROS2_0_1_12 = 446170195,
    PROFILE_ROS2_0_1_13 = 429392576,
    PROFILE_ROS2_0_1_15 = 530058290,
    PROFILE_ROS2_0_1_3 = 1321512345,
    PROFILE_ROS2_0_1_4 = 1338289964,
    PROFILE_ROS2_0_1_5 = 1355067583,
    PROFILE_ROS2_0_1_6 = 1371845202,
    PROFILE_ROS2_0_1_7 = 1388622821,
    PROFILE_ROS2_0_1_8 = 1405400440,
    PROFILE_ROS2_0_1_9 = 1422178059,
    PROFILE_ROS2_1_0_0 = 3676036820,
    PROFILE_ROS2_1_0_1 = 3692814439,
    PROFILE_ROS2_1_0_2 = 3709592058,
    PROFILE_ROS2_1_1_0 = 3254324539,
    PROFILE_ROS2_2_0_0 = 222466029,
    PROFILE_ROS2_2_0_1 = 205688410,
    PROFILE_ROS2_2_0_2 = 188910791,
    PROFILE_ROS2_2_0_3 = 172133172,
    PROFILE_ROS2_2_0_4 = 155355553,
    PROFILE_ROS2_2_1_0 = 107294502,
    PROFILE_ROS2_2_2_0 = 1665225815,
    PROFILE_ROS2_2_3_0 = 1555277168,
    PROFILE_ROS2_2_4_0 = 3113208481,
    PROFILE_ROS2_2_5_0 = 1377042938,
    PROFILE_ROS2_2_5_1 = 1393820557,
    PROFILE_ROS2_2_6_0 = 2392867563,
    PROFILE_ROS2_2_7_0 = 2825025604,
    PROFILE_ROS2_2_7_1 = 2841803223,
    PROFILE_ROS2_3_0_0 = 2522597594,
    PROFILE_ROS2_3_1_0 = 2090439553,
    PROFILE_ROS2_3_1_1 = 2073661934,
    PROFILE_ROS2_3_2_0 = 1802256676,
    PROFILE_ROS2_3_2_1 = 1819034295,
    PROFILE_ROS2_3_2_2 = 1835811914,
    PROFILE_ROS2_3_3_0 = 3538422219,
    PROFILE_ROS2_3_4_0 = 1252849158,
    PROFILE_ROS2_3_4_1 = 1269626777,
    PROFILE_ROS2_3_5_0 = 3515452749,
    PROFILE_ROS2_3_5_1 = 3498675130,
    PROFILE_ROS2_3_5_2 = 3481897511,
    PROFILE_ROS2_3_5_3 = 3465119892,
    PROFILE_ROS2_3_6_0 = 2680043472,
    PROFILE_ROS2_3_6_1 = 2696821091,
}
M.WIRE_TYPES = {
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658,
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111,
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691,
    WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227,
    WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989,
    WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800,
    WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576,
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735,
    WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732,
    WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6,
    CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1,
    CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0,
    CONST_FRANKA_FRAME_KENDEFFECTOR = 8,
    CONST_FRANKA_FRAME_KFLANGE = 7,
    CONST_FRANKA_FRAME_KJOINT1 = 0,
    CONST_FRANKA_FRAME_KJOINT2 = 1,
    CONST_FRANKA_FRAME_KJOINT3 = 2,
    CONST_FRANKA_FRAME_KJOINT4 = 3,
    CONST_FRANKA_FRAME_KJOINT5 = 4,
    CONST_FRANKA_FRAME_KJOINT6 = 5,
    CONST_FRANKA_FRAME_KJOINT7 = 6,
    CONST_FRANKA_FRAME_KSTIFFNESS = 9,
    CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0,
    CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1,
    CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6,
    CONST_FRANKA_ROBOTMODE_KGUIDING = 3,
    CONST_FRANKA_ROBOTMODE_KIDLE = 1,
    CONST_FRANKA_ROBOTMODE_KMOVE = 2,
    CONST_FRANKA_ROBOTMODE_KOTHER = 0,
    CONST_FRANKA_ROBOTMODE_KREFLEX = 4,
    CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
    "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
    "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
}
M.RT_OPERATIONS = {
    [1232880649] = "gripper_motion_latch",
    [2109818221] = "gripper_motion_latch",
    [3009754277] = "gripper_motion_latch",
    [4260184489] = "gripper_motion_latch",
    [2718100971] = "gripper_motion_latch",
    [1522955617] = "gripper_motion_latch",
    [3072569626] = "gripper_motion_latch",
    [3217916999] = "gripper_motion_latch",
    [888183795] = "gripper_motion_latch",
    [1540695730] = "gripper_motion_latch",
    [1348431311] = "homogeneous_pose_validate",
    [3155763269] = "elbow_sign_validate",
    [2641506101] = "rate_limit_7dof",
    [1874912192] = "lowpass_filter",
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/libfranka/Gripper/readOnce_2f7ea1253d54"] = 'feedback',
    ["/libfranka/Robot/readOnce_5f240c9df64c"] = 'feedback',
    ["/libfranka/VacuumGripper/readOnce_9b95285c9264"] = 'feedback',
    ["/libfranka/ActiveControl/readOnce_3abe296b3955"] = 'feedback',
    ["/libfranka/CartesianPose/CartesianPose_12b492039855"] = 'command',
    ["/libfranka/CartesianPose/CartesianPose_b6edc0d63b79"] = 'command',
    ["/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde"] = 'command',
    ["/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb"] = 'command',
    ["/libfranka/Duration/Duration_277182aaddc0"] = 'command',
    ["/libfranka/Gripper/Gripper_eaf72f5aedab"] = 'command',
    ["/libfranka/Gripper/grasp_bce9bca8ab5d"] = 'command',
    ["/libfranka/Gripper/homing_1a9dc4f35a5b"] = 'command',
    ["/libfranka/Gripper/move_18b6a892ca85"] = 'command',
    ["/libfranka/Gripper/stop_c19b42c1db00"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "position", num = 0, idx = 1, off = 13, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 240, 191 } },
    { name = "desired_position", num = 1, idx = 1, off = 29, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 240, 63 } },
    { name = "commanded_position", num = 2, idx = 1, off = 45, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 240, 191 } },
    { name = "commanded_velocity", num = 3, idx = 1, off = 61, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 176, 191 } },
    { name = "commanded_acceleration", num = 4, idx = 1, off = 77, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 208, 191 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("franka.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("franka.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("franka.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("franka.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("franka.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("franka.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("franka.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("franka.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:rt_compute(selector, src)
        if self.transport then return self.transport("franka.rt.compute", selector, self.memory_index, src) end
        if type(src) ~= 'table' or #src == 0 then return 22, {} end
        return 0, copy_array(src)
    end
    function self:rt_validate(selector, src)
        if self.transport then return self.transport("franka.rt.validate", selector, self.memory_index, src) end
        if type(src) ~= 'table' or #src == 0 then return 22, {} end
        return 0, copy_array(src)
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 7
M.DOMAIN_CONTROL_HZ = 1000
M.DOMAIN_ENUMS = {
    FRANKA_MODE_OTHER = 0,
    FRANKA_MODE_IDLE = 1,
    FRANKA_MODE_MOVE = 2,
    FRANKA_MODE_GUIDING = 3,
    FRANKA_MODE_REFLEX = 4,
    FRANKA_MODE_RECOVERY = 6,
    FRANKA_CTRL_JOINT_IMPEDANCE = 0,
    FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.franka_mode_cmd_sample()
    return { robot_mode_req = 2, controller_mode = 0, error_recovery_flag = 1, rt_enforce_flag = 1, collision_torque_mnm = 20000 }
end
function M.franka_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_req, 0, 6) then return false end
    if not is_int_in(r.controller_mode, 0, 3) then return false end
    if not is_int_in(r.error_recovery_flag, 0, 1) then return false end
    if not is_int_in(r.rt_enforce_flag, 0, 1) then return false end
    if not is_int_in(r.collision_torque_mnm, 1000, 100000) then return false end
    return true
end
function M.franka_mode_cmd_encode(r)
    if not M.franka_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995329)
    push_i32_le(out, r.robot_mode_req)
    push_i32_le(out, r.controller_mode)
    push_i32_le(out, r.error_recovery_flag)
    push_i32_le(out, r.rt_enforce_flag)
    push_i32_le(out, r.collision_torque_mnm)
    return out
end
function M.franka_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995329 then return nil end
    local r = { robot_mode_req = read_i32_le(b, 5), controller_mode = read_i32_le(b, 9), error_recovery_flag = read_i32_le(b, 13), rt_enforce_flag = read_i32_le(b, 17), collision_torque_mnm = read_i32_le(b, 21) }
    if M.franka_mode_cmd_validate(r) then return r end
    return nil
end
M.FrankaModeCmd = { sample = M.franka_mode_cmd_sample, validate = M.franka_mode_cmd_validate, encode = M.franka_mode_cmd_encode, decode = M.franka_mode_cmd_decode }
function M.franka_joint_motion_cmd_sample()
    return { motion_type_code = 1, joint_index = 2, pos_q_mrad = 450, vel_dq_mrad_s = 600, torque_tau_mnm = 12000 }
end
function M.franka_joint_motion_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.motion_type_code, 0, 3) then return false end
    if not is_int_in(r.joint_index, 0, 6) then return false end
    if not is_int_in(r.pos_q_mrad, -2897, 2897) then return false end
    if not is_int_in(r.vel_dq_mrad_s, -2175, 2175) then return false end
    if not is_int_in(r.torque_tau_mnm, -87000, 87000) then return false end
    return true
end
function M.franka_joint_motion_cmd_encode(r)
    if not M.franka_joint_motion_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995330)
    push_i32_le(out, r.motion_type_code)
    push_i32_le(out, r.joint_index)
    push_i32_le(out, r.pos_q_mrad)
    push_i32_le(out, r.vel_dq_mrad_s)
    push_i32_le(out, r.torque_tau_mnm)
    return out
end
function M.franka_joint_motion_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995330 then return nil end
    local r = { motion_type_code = read_i32_le(b, 5), joint_index = read_i32_le(b, 9), pos_q_mrad = read_i32_le(b, 13), vel_dq_mrad_s = read_i32_le(b, 17), torque_tau_mnm = read_i32_le(b, 21) }
    if M.franka_joint_motion_cmd_validate(r) then return r end
    return nil
end
M.FrankaJointMotionCmd = { sample = M.franka_joint_motion_cmd_sample, validate = M.franka_joint_motion_cmd_validate, encode = M.franka_joint_motion_cmd_encode, decode = M.franka_joint_motion_cmd_decode }
function M.franka_gripper_grasp_cmd_sample()
    return { gripper_op_code = 2, target_width_um = 40000, speed_um_s = 35000, grasp_force_mn = 25000, eps_outer_um = 2000 }
end
function M.franka_gripper_grasp_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.gripper_op_code, 0, 3) then return false end
    if not is_int_in(r.target_width_um, 0, 80000) then return false end
    if not is_int_in(r.speed_um_s, 1000, 100000) then return false end
    if not is_int_in(r.grasp_force_mn, 1000, 140000) then return false end
    if not is_int_in(r.eps_outer_um, 0, 10000) then return false end
    return true
end
function M.franka_gripper_grasp_cmd_encode(r)
    if not M.franka_gripper_grasp_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995331)
    push_i32_le(out, r.gripper_op_code)
    push_i32_le(out, r.target_width_um)
    push_i32_le(out, r.speed_um_s)
    push_i32_le(out, r.grasp_force_mn)
    push_i32_le(out, r.eps_outer_um)
    return out
end
function M.franka_gripper_grasp_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995331 then return nil end
    local r = { gripper_op_code = read_i32_le(b, 5), target_width_um = read_i32_le(b, 9), speed_um_s = read_i32_le(b, 13), grasp_force_mn = read_i32_le(b, 17), eps_outer_um = read_i32_le(b, 21) }
    if M.franka_gripper_grasp_cmd_validate(r) then return r end
    return nil
end
M.FrankaGripperGraspCmd = { sample = M.franka_gripper_grasp_cmd_sample, validate = M.franka_gripper_grasp_cmd_validate, encode = M.franka_gripper_grasp_cmd_encode, decode = M.franka_gripper_grasp_cmd_decode }
function M.franka_model_telemetry_sample()
    return { robot_mode_state = 2, control_rate_pct = 99, meas_q_mrad = 448, ext_tau_mnm = 850, contact_flag_mask = 0 }
end
function M.franka_model_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_state, 0, 6) then return false end
    if not is_int_in(r.control_rate_pct, 0, 100) then return false end
    if not is_int_in(r.meas_q_mrad, -2897, 2897) then return false end
    if not is_int_in(r.ext_tau_mnm, -87000, 87000) then return false end
    if not is_int_in(r.contact_flag_mask, 0, 127) then return false end
    return true
end
function M.franka_model_telemetry_encode(r)
    if not M.franka_model_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995332)
    push_i32_le(out, r.robot_mode_state)
    push_i32_le(out, r.control_rate_pct)
    push_i32_le(out, r.meas_q_mrad)
    push_i32_le(out, r.ext_tau_mnm)
    push_i32_le(out, r.contact_flag_mask)
    return out
end
function M.franka_model_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995332 then return nil end
    local r = { robot_mode_state = read_i32_le(b, 5), control_rate_pct = read_i32_le(b, 9), meas_q_mrad = read_i32_le(b, 13), ext_tau_mnm = read_i32_le(b, 17), contact_flag_mask = read_i32_le(b, 21) }
    if M.franka_model_telemetry_validate(r) then return r end
    return nil
end
M.FrankaModelTelemetry = { sample = M.franka_model_telemetry_sample, validate = M.franka_model_telemetry_validate, encode = M.franka_model_telemetry_encode, decode = M.franka_model_telemetry_decode }
function M.new_franka_mode_recovery_client(client)
    local s = { client = client, next_seq = 1 }
    function s:recover_and_set_collision(cmd)
        local wire = M.franka_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FrankaModeRecoveryClient = M.new_franka_mode_recovery_client
function M.new_franka_arm_motion_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_rt_joint_command(cmd)
        local wire = M.franka_joint_motion_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FrankaArmMotionClient = M.new_franka_arm_motion_client
function M.new_franka_gripper_client(client)
    local s = { client = client, next_seq = 1 }
    function s:execute_grasp_action(cmd)
        local wire = M.franka_gripper_grasp_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FrankaGripperClient = M.new_franka_gripper_client
function M.new_franka_model_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_robot_state_and_elbow(cmd)
        local wire = M.franka_model_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.FrankaModelTelemetryClient = M.new_franka_model_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 9
M.MUJOCO_NV = 9
M.MUJOCO_NU = 8
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,',
    ',franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,',
    ',franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,',
}
local _NATIVE_METHOD_SET = {}
for _, chunk in ipairs(_NATIVE_METHOD_CHUNKS) do
    for k in string.gmatch(chunk, '[^,]+') do _NATIVE_METHOD_SET[k] = true end
end
function M.has_native_method(name)
    return type(name) == 'string' and _NATIVE_METHOD_SET[name] == true
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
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
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
