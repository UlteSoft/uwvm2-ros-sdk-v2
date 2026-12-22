/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for franka. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1";
export const DEFAULT_VERSION = 198145;
export const DEFAULT_PROFILE_ID = 2696821091;
export const HAS_PROFILE = true;
export const HAS_RT = true;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 121;
export const WIRE_TYPE_COUNT = 172;
export const OFFICIAL_RECORD_COUNT = 200;
export const OFFICIAL_CONSTANT_COUNT = 89;
export const ROUTE_COUNT = 13431;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 2039;
export const COMMAND_ROUTE_COUNT = 11392;
export const RT_OP_COUNT = 14;
export const NATIVE_METHOD_COUNT = 122;

export const Profiles = Object.freeze({
    PROFILE_LIBFRANKA_0_1_0: 3150428748,
    PROFILE_LIBFRANKA_0_10_0: 2160523800,
    PROFILE_LIBFRANKA_0_11_0: 1738811519,
    PROFILE_LIBFRANKA_0_12_0: 2860076366,
    PROFILE_LIBFRANKA_0_12_1: 2876853985,
    PROFILE_LIBFRANKA_0_13_0: 290828853,
    PROFILE_LIBFRANKA_0_13_1: 274051234,
    PROFILE_LIBFRANKA_0_13_2: 257273615,
    PROFILE_LIBFRANKA_0_13_3: 240495996,
    PROFILE_LIBFRANKA_0_13_4: 223718377,
    PROFILE_LIBFRANKA_0_13_5: 206940758,
    PROFILE_LIBFRANKA_0_13_6: 190163139,
    PROFILE_LIBFRANKA_0_14_0: 2893388428,
    PROFILE_LIBFRANKA_0_14_1: 2910166047,
    PROFILE_LIBFRANKA_0_14_2: 2926943666,
    PROFILE_LIBFRANKA_0_15_0: 313798323,
    PROFILE_LIBFRANKA_0_15_1: 297020704,
    PROFILE_LIBFRANKA_0_15_2: 347353561,
    PROFILE_LIBFRANKA_0_15_3: 330575942,
    PROFILE_LIBFRANKA_0_16_0: 3587718114,
    PROFILE_LIBFRANKA_0_16_1: 3604495733,
    PROFILE_LIBFRANKA_0_17_0: 3166005833,
    PROFILE_LIBFRANKA_0_18_0: 1473598112,
    PROFILE_LIBFRANKA_0_18_1: 1490375731,
    PROFILE_LIBFRANKA_0_18_2: 1507153350,
    PROFILE_LIBFRANKA_0_19_0: 1583546759,
    PROFILE_LIBFRANKA_0_2_0: 3423046153,
    PROFILE_LIBFRANKA_0_20_0: 248562299,
    PROFILE_LIBFRANKA_0_20_1: 231784680,
    PROFILE_LIBFRANKA_0_20_2: 282117537,
    PROFILE_LIBFRANKA_0_20_3: 265339918,
    PROFILE_LIBFRANKA_0_20_4: 315672775,
    PROFILE_LIBFRANKA_0_20_5: 298895156,
    PROFILE_LIBFRANKA_0_21_0: 670274580,
    PROFILE_LIBFRANKA_0_21_1: 687052199,
    PROFILE_LIBFRANKA_0_21_2: 703829818,
    PROFILE_LIBFRANKA_0_21_3: 720607437,
    PROFILE_LIBFRANKA_0_3_0: 3844758434,
    PROFILE_LIBFRANKA_0_4_0: 1995851839,
    PROFILE_LIBFRANKA_0_5_0: 2417564120,
    PROFILE_LIBFRANKA_0_6_0: 547869173,
    PROFILE_LIBFRANKA_0_7_0: 3117116686,
    PROFILE_LIBFRANKA_0_7_1: 3133894305,
    PROFILE_LIBFRANKA_0_8_0: 2568228827,
    PROFILE_LIBFRANKA_0_9_0: 842509044,
    PROFILE_LIBFRANKA_0_9_1: 859286663,
    PROFILE_LIBFRANKA_0_9_2: 876064282,
    PROFILE_PYLIBFRANKA_0_20_2: 338020798,
    PROFILE_PYLIBFRANKA_0_20_3: 354798417,
    PROFILE_PYLIBFRANKA_0_20_4: 371576036,
    PROFILE_PYLIBFRANKA_0_20_5: 388353655,
    PROFILE_PYLIBFRANKA_0_21_1: 4160942956,
    PROFILE_PYLIBFRANKA_0_21_2: 4211275813,
    PROFILE_PYLIBFRANKA_0_21_3: 4194498194,
    PROFILE_ROS1_0_1_0: 207590073,
    PROFILE_ROS1_0_1_1: 190812454,
    PROFILE_ROS1_0_1_2: 174034835,
    PROFILE_ROS1_0_10_0: 1183551211,
    PROFILE_ROS1_0_10_1: 1166773592,
    PROFILE_ROS1_0_10_2: 1217106449,
    PROFILE_ROS1_0_2_0: 2061719548,
    PROFILE_ROS1_0_2_1: 2078497167,
    PROFILE_ROS1_0_2_2: 2095274786,
    PROFILE_ROS1_0_3_0: 1640007267,
    PROFILE_ROS1_0_4_0: 2038750078,
    PROFILE_ROS1_0_4_1: 2055527697,
    PROFILE_ROS1_0_5_0: 3774915621,
    PROFILE_ROS1_0_6_0: 3486732744,
    PROFILE_ROS1_0_7_0: 907142639,
    PROFILE_ROS1_0_7_1: 890365020,
    PROFILE_ROS1_0_8_0: 484483354,
    PROFILE_ROS1_0_8_1: 501260973,
    PROFILE_ROS1_0_8_2: 450928116,
    PROFILE_ROS1_0_9_0: 52325313,
    PROFILE_ROS1_0_9_1: 35547694,
    PROFILE_ROS2_0_1_0: 1271179488,
    PROFILE_ROS2_0_1_10: 479725433,
    PROFILE_ROS2_0_1_11: 462947814,
    PROFILE_ROS2_0_1_12: 446170195,
    PROFILE_ROS2_0_1_13: 429392576,
    PROFILE_ROS2_0_1_15: 530058290,
    PROFILE_ROS2_0_1_3: 1321512345,
    PROFILE_ROS2_0_1_4: 1338289964,
    PROFILE_ROS2_0_1_5: 1355067583,
    PROFILE_ROS2_0_1_6: 1371845202,
    PROFILE_ROS2_0_1_7: 1388622821,
    PROFILE_ROS2_0_1_8: 1405400440,
    PROFILE_ROS2_0_1_9: 1422178059,
    PROFILE_ROS2_1_0_0: 3676036820,
    PROFILE_ROS2_1_0_1: 3692814439,
    PROFILE_ROS2_1_0_2: 3709592058,
    PROFILE_ROS2_1_1_0: 3254324539,
    PROFILE_ROS2_2_0_0: 222466029,
    PROFILE_ROS2_2_0_1: 205688410,
    PROFILE_ROS2_2_0_2: 188910791,
    PROFILE_ROS2_2_0_3: 172133172,
    PROFILE_ROS2_2_0_4: 155355553,
    PROFILE_ROS2_2_1_0: 107294502,
    PROFILE_ROS2_2_2_0: 1665225815,
    PROFILE_ROS2_2_3_0: 1555277168,
    PROFILE_ROS2_2_4_0: 3113208481,
    PROFILE_ROS2_2_5_0: 1377042938,
    PROFILE_ROS2_2_5_1: 1393820557,
    PROFILE_ROS2_2_6_0: 2392867563,
    PROFILE_ROS2_2_7_0: 2825025604,
    PROFILE_ROS2_2_7_1: 2841803223,
    PROFILE_ROS2_3_0_0: 2522597594,
    PROFILE_ROS2_3_1_0: 2090439553,
    PROFILE_ROS2_3_1_1: 2073661934,
    PROFILE_ROS2_3_2_0: 1802256676,
    PROFILE_ROS2_3_2_1: 1819034295,
    PROFILE_ROS2_3_2_2: 1835811914,
    PROFILE_ROS2_3_3_0: 3538422219,
    PROFILE_ROS2_3_4_0: 1252849158,
    PROFILE_ROS2_3_4_1: 1269626777,
    PROFILE_ROS2_3_5_0: 3515452749,
    PROFILE_ROS2_3_5_1: 3498675130,
    PROFILE_ROS2_3_5_2: 3481897511,
    PROFILE_ROS2_3_5_3: 3465119892,
    PROFILE_ROS2_3_6_0: 2680043472,
    PROFILE_ROS2_3_6_1: 2696821091,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST: 26861737,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST: 28580658,
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: 92045115,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT: 169612047,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE: 174931075,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST: 179576370,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE: 202607566,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE: 222037854,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE: 229149636,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: 233314272,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST: 235347292,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT: 277953604,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE: 280592501,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE: 380105111,
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: 386927652,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: 400168000,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST: 404153913,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: 406361709,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST: 448457499,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: 481395734,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: 504552599,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST: 542806126,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST: 614564063,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK: 627255842,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE: 703391163,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE: 757954533,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST: 765262326,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE: 771025729,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST: 810821551,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE: 844970356,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: 1025597306,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL: 1039016086,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST: 1103391130,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT: 1139690655,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST: 1169489373,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE: 1170734897,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: 1225660329,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT: 1226830404,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE: 1246216812,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST: 1315100854,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST: 1320202076,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST: 1327966933,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST: 1334204997,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE: 1352355064,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST: 1370595381,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST: 1413612435,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL: 1445393477,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE: 1461439035,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST: 1468558181,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST: 1497749012,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST: 1553841429,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA: 1593484027,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT: 1621096399,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS: 1625496971,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: 1628919209,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST: 1706587520,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: 1721025914,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST: 1727757592,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST: 1759063465,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST: 1782591349,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST: 1805987810,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST: 1862482225,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: 1872740098,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL: 1888508601,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: 1939916691,
    WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW: 1941384227,
    WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS: 1968888547,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST: 1970925239,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE: 2016114201,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE: 2055112269,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE: 2064257995,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: 2159287147,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: 2164356777,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK: 2217820413,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE: 2232704643,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: 2284089328,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE: 2287607014,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: 2294980202,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST: 2355596921,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE: 2382477975,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST: 2407245185,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: 2430634955,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: 2443909577,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: 2481692989,
    WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS: 2499705607,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK: 2508624141,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED: 2560675523,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK: 2564137944,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED: 2583135253,
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: 2612483939,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST: 2783876061,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE: 2792830924,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED: 2824307337,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: 2848275800,
    WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS: 2867622930,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: 2868157576,
    WIRE_TYPE_STD_MSGS_MSG_BOOL: 2889004680,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE: 2967587723,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE: 2972935882,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL: 2979292822,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT: 3038253594,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST: 3062975735,
    WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE: 3092262346,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST: 3102730890,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL: 3110734428,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE: 3171409643,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: 3174275568,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE: 3196941331,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS: 3214075491,
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK: 3332886562,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE: 3341134063,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST: 3351620800,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE: 3354987035,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST: 3363372077,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL: 3366687993,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE: 3459683853,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON: 3494655707,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: 3505427558,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE: 3536423228,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE: 3679247612,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: 3691508246,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: 3741478445,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE: 3748546959,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST: 3750995219,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE: 3795275358,
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL: 3835670089,
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE: 3840813490,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST: 3852387557,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK: 3910217405,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE: 3988577023,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE: 4016294070,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE: 4024462732,
    WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY: 4048259678,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: 4123542794,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE: 4127604903,
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE: 4154321835,
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION: 4232383136,
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST: 4236421635,
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE: 4247756938,
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE: 4248762343,
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE: 4285933505,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT: 0,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED: 1,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT: 2,
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE: 0,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING: 1,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED: 2,
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED: 3,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER: 0,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE: 1,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE: 2,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING: 3,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX: 4,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED: 5,
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY: 6,
    CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE: 1,
    CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE: 0,
    CONST_FRANKA_FRAME_KENDEFFECTOR: 8,
    CONST_FRANKA_FRAME_KFLANGE: 7,
    CONST_FRANKA_FRAME_KJOINT1: 0,
    CONST_FRANKA_FRAME_KJOINT2: 1,
    CONST_FRANKA_FRAME_KJOINT3: 2,
    CONST_FRANKA_FRAME_KJOINT4: 3,
    CONST_FRANKA_FRAME_KJOINT5: 4,
    CONST_FRANKA_FRAME_KJOINT6: 5,
    CONST_FRANKA_FRAME_KJOINT7: 6,
    CONST_FRANKA_FRAME_KSTIFFNESS: 9,
    CONST_FRANKA_REALTIMECONFIG_KENFORCE: 0,
    CONST_FRANKA_REALTIMECONFIG_KIGNORE: 1,
    CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY: 6,
    CONST_FRANKA_ROBOTMODE_KGUIDING: 3,
    CONST_FRANKA_ROBOTMODE_KIDLE: 1,
    CONST_FRANKA_ROBOTMODE_KMOVE: 2,
    CONST_FRANKA_ROBOTMODE_KOTHER: 0,
    CONST_FRANKA_ROBOTMODE_KREFLEX: 4,
    CONST_FRANKA_ROBOTMODE_KUSERSTOPPED: 5,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0: 0,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1: 1,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2: 2,
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3: 3,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN: 0,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE: 2,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED: 3,
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW: 1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: 8,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: 8,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
    "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
    "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79", "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb",
    "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab", "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b",
    "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
]);
export const RT_OPERATIONS = Object.freeze({
    1232880649: "gripper_motion_latch",
    2109818221: "gripper_motion_latch",
    3009754277: "gripper_motion_latch",
    4260184489: "gripper_motion_latch",
    2718100971: "gripper_motion_latch",
    1522955617: "gripper_motion_latch",
    3072569626: "gripper_motion_latch",
    3217916999: "gripper_motion_latch",
    888183795: "gripper_motion_latch",
    1540695730: "gripper_motion_latch",
    1348431311: "homogeneous_pose_validate",
    3155763269: "elbow_sign_validate",
    2641506101: "rate_limit_7dof",
    1874912192: "lowpass_filter",
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf]);
const _OBS_REQS = [[0, 1], [1, 1], [2, 1], [3, 1], [4, 1]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.position = init.position !== undefined ? init.position : -1.0;
        this.desired_position = init.desired_position !== undefined ? init.desired_position : 1.0;
        this.commanded_position = init.commanded_position !== undefined ? init.commanded_position : -1.0;
        this.commanded_velocity = init.commanded_velocity !== undefined ? init.commanded_velocity : -0.0625;
        this.commanded_acceleration = init.commanded_acceleration !== undefined ? init.commanded_acceleration : -0.25;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.position = res[0];
        rec.desired_position = res[1];
        rec.commanded_position = res[2];
        rec.commanded_velocity = res[3];
        rec.commanded_acceleration = res[4];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [12, true];
        view.setFloat64(pos0, this.position, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [28, true];
        view.setFloat64(pos1, this.desired_position, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [44, true];
        view.setFloat64(pos2, this.commanded_position, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [60, true];
        view.setFloat64(pos3, this.commanded_velocity, le3);
        const [pos4, le4] = saved ? saved.positions[4] : [76, true];
        view.setFloat64(pos4, this.commanded_acceleration, le4);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["franka.wire.encode", "franka.wire.decode", "franka.feedback.submit", "franka.feedback.take", "franka.command.submit", "franka.command.result", "franka.rt.compute", "franka.rt.validate"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["franka.version"](); }
    profile() { return globalThis.wros.raw["franka.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("franka.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("franka.wire.decode", sel, this.memoryIndex, src, dst);
    }
    rtCompute(selector, src, dst) { return callRawIo("franka.rt.compute", BigInt(selector), this.memoryIndex, src, dst); }
    rtValidate(selector, src, dst) { return callRawIo("franka.rt.validate", BigInt(selector), this.memoryIndex, src, dst); }
    feedbackSubmit(req, dst) { return callRawIo("franka.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("franka.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("franka.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("franka.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 7;
export const DOMAIN_CONTROL_HZ = 1000;
export const DomainEnums = Object.freeze({
    FRANKA_MODE_OTHER: 0,
    FRANKA_MODE_IDLE: 1,
    FRANKA_MODE_MOVE: 2,
    FRANKA_MODE_GUIDING: 3,
    FRANKA_MODE_REFLEX: 4,
    FRANKA_MODE_RECOVERY: 6,
    FRANKA_CTRL_JOINT_IMPEDANCE: 0,
    FRANKA_CTRL_CARTESIAN_IMPEDANCE: 1,
});

export class FrankaModeCmd {
    constructor(init = {}) {
        this.robotModeReq = init.robotModeReq !== undefined ? init.robotModeReq : 2;
        this.controllerMode = init.controllerMode !== undefined ? init.controllerMode : 0;
        this.errorRecoveryFlag = init.errorRecoveryFlag !== undefined ? init.errorRecoveryFlag : 1;
        this.rtEnforceFlag = init.rtEnforceFlag !== undefined ? init.rtEnforceFlag : 1;
        this.collisionTorqueMnm = init.collisionTorqueMnm !== undefined ? init.collisionTorqueMnm : 20000;
    }
    static sample() { return new FrankaModeCmd(); }
    validate() {
        if (!Number.isInteger(this.robotModeReq) || this.robotModeReq < 0 || this.robotModeReq > 6) return false;
        if (!Number.isInteger(this.controllerMode) || this.controllerMode < 0 || this.controllerMode > 3) return false;
        if (!Number.isInteger(this.errorRecoveryFlag) || this.errorRecoveryFlag < 0 || this.errorRecoveryFlag > 1) return false;
        if (!Number.isInteger(this.rtEnforceFlag) || this.rtEnforceFlag < 0 || this.rtEnforceFlag > 1) return false;
        if (!Number.isInteger(this.collisionTorqueMnm) || this.collisionTorqueMnm < 1000 || this.collisionTorqueMnm > 100000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 14; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeReq | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.controllerMode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.errorRecoveryFlag | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.rtEnforceFlag | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.collisionTorqueMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995329) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 3) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1000 || v4 > 100000) return null;
        const r = Object.create(FrankaModeCmd.prototype);
        r.robotModeReq = v0;
        r.controllerMode = v1;
        r.errorRecoveryFlag = v2;
        r.rtEnforceFlag = v3;
        r.collisionTorqueMnm = v4;
        return r;
    }
}

export class FrankaJointMotionCmd {
    constructor(init = {}) {
        this.motionTypeCode = init.motionTypeCode !== undefined ? init.motionTypeCode : 1;
        this.jointIndex = init.jointIndex !== undefined ? init.jointIndex : 2;
        this.posQMrad = init.posQMrad !== undefined ? init.posQMrad : 450;
        this.velDqMradS = init.velDqMradS !== undefined ? init.velDqMradS : 600;
        this.torqueTauMnm = init.torqueTauMnm !== undefined ? init.torqueTauMnm : 12000;
    }
    static sample() { return new FrankaJointMotionCmd(); }
    validate() {
        if (!Number.isInteger(this.motionTypeCode) || this.motionTypeCode < 0 || this.motionTypeCode > 3) return false;
        if (!Number.isInteger(this.jointIndex) || this.jointIndex < 0 || this.jointIndex > 6) return false;
        if (!Number.isInteger(this.posQMrad) || this.posQMrad < -2897 || this.posQMrad > 2897) return false;
        if (!Number.isInteger(this.velDqMradS) || this.velDqMradS < -2175 || this.velDqMradS > 2175) return false;
        if (!Number.isInteger(this.torqueTauMnm) || this.torqueTauMnm < -87000 || this.torqueTauMnm > 87000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 14; out[2] = 82; out[3] = 87;
        const v0 = this.motionTypeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.posQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.velDqMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.torqueTauMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995330) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 6) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -2897 || v2 > 2897) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -2175 || v3 > 2175) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -87000 || v4 > 87000) return null;
        const r = Object.create(FrankaJointMotionCmd.prototype);
        r.motionTypeCode = v0;
        r.jointIndex = v1;
        r.posQMrad = v2;
        r.velDqMradS = v3;
        r.torqueTauMnm = v4;
        return r;
    }
}

export class FrankaGripperGraspCmd {
    constructor(init = {}) {
        this.gripperOpCode = init.gripperOpCode !== undefined ? init.gripperOpCode : 2;
        this.targetWidthUm = init.targetWidthUm !== undefined ? init.targetWidthUm : 40000;
        this.speedUmS = init.speedUmS !== undefined ? init.speedUmS : 35000;
        this.graspForceMn = init.graspForceMn !== undefined ? init.graspForceMn : 25000;
        this.epsOuterUm = init.epsOuterUm !== undefined ? init.epsOuterUm : 2000;
    }
    static sample() { return new FrankaGripperGraspCmd(); }
    validate() {
        if (!Number.isInteger(this.gripperOpCode) || this.gripperOpCode < 0 || this.gripperOpCode > 3) return false;
        if (!Number.isInteger(this.targetWidthUm) || this.targetWidthUm < 0 || this.targetWidthUm > 80000) return false;
        if (!Number.isInteger(this.speedUmS) || this.speedUmS < 1000 || this.speedUmS > 100000) return false;
        if (!Number.isInteger(this.graspForceMn) || this.graspForceMn < 1000 || this.graspForceMn > 140000) return false;
        if (!Number.isInteger(this.epsOuterUm) || this.epsOuterUm < 0 || this.epsOuterUm > 10000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 14; out[2] = 82; out[3] = 87;
        const v0 = this.gripperOpCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.targetWidthUm | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.speedUmS | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.graspForceMn | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.epsOuterUm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995331) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 80000) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 1000 || v2 > 100000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1000 || v3 > 140000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 10000) return null;
        const r = Object.create(FrankaGripperGraspCmd.prototype);
        r.gripperOpCode = v0;
        r.targetWidthUm = v1;
        r.speedUmS = v2;
        r.graspForceMn = v3;
        r.epsOuterUm = v4;
        return r;
    }
}

export class FrankaModelTelemetry {
    constructor(init = {}) {
        this.robotModeState = init.robotModeState !== undefined ? init.robotModeState : 2;
        this.controlRatePct = init.controlRatePct !== undefined ? init.controlRatePct : 99;
        this.measQMrad = init.measQMrad !== undefined ? init.measQMrad : 448;
        this.extTauMnm = init.extTauMnm !== undefined ? init.extTauMnm : 850;
        this.contactFlagMask = init.contactFlagMask !== undefined ? init.contactFlagMask : 0;
    }
    static sample() { return new FrankaModelTelemetry(); }
    validate() {
        if (!Number.isInteger(this.robotModeState) || this.robotModeState < 0 || this.robotModeState > 6) return false;
        if (!Number.isInteger(this.controlRatePct) || this.controlRatePct < 0 || this.controlRatePct > 100) return false;
        if (!Number.isInteger(this.measQMrad) || this.measQMrad < -2897 || this.measQMrad > 2897) return false;
        if (!Number.isInteger(this.extTauMnm) || this.extTauMnm < -87000 || this.extTauMnm > 87000) return false;
        if (!Number.isInteger(this.contactFlagMask) || this.contactFlagMask < 0 || this.contactFlagMask > 127) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 14; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeState | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.controlRatePct | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.measQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.extTauMnm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.contactFlagMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995332) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 100) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -2897 || v2 > 2897) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -87000 || v3 > 87000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 127) return null;
        const r = Object.create(FrankaModelTelemetry.prototype);
        r.robotModeState = v0;
        r.controlRatePct = v1;
        r.measQMrad = v2;
        r.extTauMnm = v3;
        r.contactFlagMask = v4;
        return r;
    }
}

export class FrankaModeRecoveryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    recoverAndSetCollision(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FrankaArmMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendRtJointCommand(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FrankaGripperClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    executeGraspAction(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FrankaModelTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeRobotStateAndElbow(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 9;
export const MUJOCO_NV = 9;
export const MUJOCO_NU = 8;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,",
];
const NATIVE_GROUP_CHUNKS = [
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,",
];
const NATIVE_METHOD_SET = new Set();
for (const chunk of NATIVE_METHOD_CHUNKS) for (const key of chunk.split(',')) if (key) NATIVE_METHOD_SET.add(key);
export function hasNativeMethod(name) { return typeof name === 'string' && NATIVE_METHOD_SET.has(name); }
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
