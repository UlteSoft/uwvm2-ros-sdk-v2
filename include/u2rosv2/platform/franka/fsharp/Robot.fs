module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.franka.v1"
let defaultVersion = 198145u
let defaultProfileId = 2696821091u
let hasProfile = true
let hasRt = true
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 121
let wireTypeCount = 172
let officialRecordCount = 200
let officialConstantCount = 89
let routeCount = 13431
let routeSampleCount = 16
let feedbackRouteCount = 2039
let commandRouteCount = 11392
let rtOpCount = 14
let nativeMethodCount = 122
let PROFILE_LIBFRANKA_0_1_0 = 3150428748u
let PROFILE_LIBFRANKA_0_10_0 = 2160523800u
let PROFILE_LIBFRANKA_0_11_0 = 1738811519u
let PROFILE_LIBFRANKA_0_12_0 = 2860076366u
let PROFILE_LIBFRANKA_0_12_1 = 2876853985u
let PROFILE_LIBFRANKA_0_13_0 = 290828853u
let PROFILE_LIBFRANKA_0_13_1 = 274051234u
let PROFILE_LIBFRANKA_0_13_2 = 257273615u
let PROFILE_LIBFRANKA_0_13_3 = 240495996u
let PROFILE_LIBFRANKA_0_13_4 = 223718377u
let PROFILE_LIBFRANKA_0_13_5 = 206940758u
let PROFILE_LIBFRANKA_0_13_6 = 190163139u
let PROFILE_LIBFRANKA_0_14_0 = 2893388428u
let PROFILE_LIBFRANKA_0_14_1 = 2910166047u
let PROFILE_LIBFRANKA_0_14_2 = 2926943666u
let PROFILE_LIBFRANKA_0_15_0 = 313798323u
let PROFILE_LIBFRANKA_0_15_1 = 297020704u
let PROFILE_LIBFRANKA_0_15_2 = 347353561u
let PROFILE_LIBFRANKA_0_15_3 = 330575942u
let PROFILE_LIBFRANKA_0_16_0 = 3587718114u
let PROFILE_LIBFRANKA_0_16_1 = 3604495733u
let PROFILE_LIBFRANKA_0_17_0 = 3166005833u
let PROFILE_LIBFRANKA_0_18_0 = 1473598112u
let PROFILE_LIBFRANKA_0_18_1 = 1490375731u
let PROFILE_LIBFRANKA_0_18_2 = 1507153350u
let PROFILE_LIBFRANKA_0_19_0 = 1583546759u
let PROFILE_LIBFRANKA_0_2_0 = 3423046153u
let PROFILE_LIBFRANKA_0_20_0 = 248562299u
let PROFILE_LIBFRANKA_0_20_1 = 231784680u
let PROFILE_LIBFRANKA_0_20_2 = 282117537u
let PROFILE_LIBFRANKA_0_20_3 = 265339918u
let PROFILE_LIBFRANKA_0_20_4 = 315672775u
let PROFILE_LIBFRANKA_0_20_5 = 298895156u
let PROFILE_LIBFRANKA_0_21_0 = 670274580u
let PROFILE_LIBFRANKA_0_21_1 = 687052199u
let PROFILE_LIBFRANKA_0_21_2 = 703829818u
let PROFILE_LIBFRANKA_0_21_3 = 720607437u
let PROFILE_LIBFRANKA_0_3_0 = 3844758434u
let PROFILE_LIBFRANKA_0_4_0 = 1995851839u
let PROFILE_LIBFRANKA_0_5_0 = 2417564120u
let PROFILE_LIBFRANKA_0_6_0 = 547869173u
let PROFILE_LIBFRANKA_0_7_0 = 3117116686u
let PROFILE_LIBFRANKA_0_7_1 = 3133894305u
let PROFILE_LIBFRANKA_0_8_0 = 2568228827u
let PROFILE_LIBFRANKA_0_9_0 = 842509044u
let PROFILE_LIBFRANKA_0_9_1 = 859286663u
let PROFILE_LIBFRANKA_0_9_2 = 876064282u
let PROFILE_PYLIBFRANKA_0_20_2 = 338020798u
let PROFILE_PYLIBFRANKA_0_20_3 = 354798417u
let PROFILE_PYLIBFRANKA_0_20_4 = 371576036u
let PROFILE_PYLIBFRANKA_0_20_5 = 388353655u
let PROFILE_PYLIBFRANKA_0_21_1 = 4160942956u
let PROFILE_PYLIBFRANKA_0_21_2 = 4211275813u
let PROFILE_PYLIBFRANKA_0_21_3 = 4194498194u
let PROFILE_ROS1_0_1_0 = 207590073u
let PROFILE_ROS1_0_1_1 = 190812454u
let PROFILE_ROS1_0_1_2 = 174034835u
let PROFILE_ROS1_0_10_0 = 1183551211u
let PROFILE_ROS1_0_10_1 = 1166773592u
let PROFILE_ROS1_0_10_2 = 1217106449u
let PROFILE_ROS1_0_2_0 = 2061719548u
let PROFILE_ROS1_0_2_1 = 2078497167u
let PROFILE_ROS1_0_2_2 = 2095274786u
let PROFILE_ROS1_0_3_0 = 1640007267u
let PROFILE_ROS1_0_4_0 = 2038750078u
let PROFILE_ROS1_0_4_1 = 2055527697u
let PROFILE_ROS1_0_5_0 = 3774915621u
let PROFILE_ROS1_0_6_0 = 3486732744u
let PROFILE_ROS1_0_7_0 = 907142639u
let PROFILE_ROS1_0_7_1 = 890365020u
let PROFILE_ROS1_0_8_0 = 484483354u
let PROFILE_ROS1_0_8_1 = 501260973u
let PROFILE_ROS1_0_8_2 = 450928116u
let PROFILE_ROS1_0_9_0 = 52325313u
let PROFILE_ROS1_0_9_1 = 35547694u
let PROFILE_ROS2_0_1_0 = 1271179488u
let PROFILE_ROS2_0_1_10 = 479725433u
let PROFILE_ROS2_0_1_11 = 462947814u
let PROFILE_ROS2_0_1_12 = 446170195u
let PROFILE_ROS2_0_1_13 = 429392576u
let PROFILE_ROS2_0_1_15 = 530058290u
let PROFILE_ROS2_0_1_3 = 1321512345u
let PROFILE_ROS2_0_1_4 = 1338289964u
let PROFILE_ROS2_0_1_5 = 1355067583u
let PROFILE_ROS2_0_1_6 = 1371845202u
let PROFILE_ROS2_0_1_7 = 1388622821u
let PROFILE_ROS2_0_1_8 = 1405400440u
let PROFILE_ROS2_0_1_9 = 1422178059u
let PROFILE_ROS2_1_0_0 = 3676036820u
let PROFILE_ROS2_1_0_1 = 3692814439u
let PROFILE_ROS2_1_0_2 = 3709592058u
let PROFILE_ROS2_1_1_0 = 3254324539u
let PROFILE_ROS2_2_0_0 = 222466029u
let PROFILE_ROS2_2_0_1 = 205688410u
let PROFILE_ROS2_2_0_2 = 188910791u
let PROFILE_ROS2_2_0_3 = 172133172u
let PROFILE_ROS2_2_0_4 = 155355553u
let PROFILE_ROS2_2_1_0 = 107294502u
let PROFILE_ROS2_2_2_0 = 1665225815u
let PROFILE_ROS2_2_3_0 = 1555277168u
let PROFILE_ROS2_2_4_0 = 3113208481u
let PROFILE_ROS2_2_5_0 = 1377042938u
let PROFILE_ROS2_2_5_1 = 1393820557u
let PROFILE_ROS2_2_6_0 = 2392867563u
let PROFILE_ROS2_2_7_0 = 2825025604u
let PROFILE_ROS2_2_7_1 = 2841803223u
let PROFILE_ROS2_3_0_0 = 2522597594u
let PROFILE_ROS2_3_1_0 = 2090439553u
let PROFILE_ROS2_3_1_1 = 2073661934u
let PROFILE_ROS2_3_2_0 = 1802256676u
let PROFILE_ROS2_3_2_1 = 1819034295u
let PROFILE_ROS2_3_2_2 = 1835811914u
let PROFILE_ROS2_3_3_0 = 3538422219u
let PROFILE_ROS2_3_4_0 = 1252849158u
let PROFILE_ROS2_3_4_1 = 1269626777u
let PROFILE_ROS2_3_5_0 = 3515452749u
let PROFILE_ROS2_3_5_1 = 3498675130u
let PROFILE_ROS2_3_5_2 = 3481897511u
let PROFILE_ROS2_3_5_3 = 3465119892u
let PROFILE_ROS2_3_6_0 = 2680043472u
let PROFILE_ROS2_3_6_1 = 2696821091u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658u
let WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854u
let WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111u
let WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399u
let WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225u
let WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601u
let WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u
let WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227u
let WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u
let WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253u
let WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u
let WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u
let WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735u
let WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331u
let WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491u
let WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707u
let WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358u
let WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089u
let WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732u
let WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
let WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903u
let WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835u
let WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136u
let WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635u
let WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938u
let WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343u
let WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505u
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
let CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0
let CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1
let CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2
let CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
let CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0
let CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1
let CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2
let CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5
let CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6
let CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1
let CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0
let CONST_FRANKA_FRAME_KENDEFFECTOR = 8
let CONST_FRANKA_FRAME_KFLANGE = 7
let CONST_FRANKA_FRAME_KJOINT1 = 0
let CONST_FRANKA_FRAME_KJOINT2 = 1
let CONST_FRANKA_FRAME_KJOINT3 = 2
let CONST_FRANKA_FRAME_KJOINT4 = 3
let CONST_FRANKA_FRAME_KJOINT5 = 4
let CONST_FRANKA_FRAME_KJOINT6 = 5
let CONST_FRANKA_FRAME_KJOINT7 = 6
let CONST_FRANKA_FRAME_KSTIFFNESS = 9
let CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0
let CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1
let CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6
let CONST_FRANKA_ROBOTMODE_KGUIDING = 3
let CONST_FRANKA_ROBOTMODE_KIDLE = 1
let CONST_FRANKA_ROBOTMODE_KMOVE = 2
let CONST_FRANKA_ROBOTMODE_KOTHER = 0
let CONST_FRANKA_ROBOTMODE_KREFLEX = 4
let CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5
let CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0
let CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1
let CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2
let CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3
let CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0
let CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2
let CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3
let CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0
let CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,"
    | 1 -> ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,"
    | 2 -> ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,"
    | 3 -> ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,"
    | 4 -> ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,"
    | 5 -> ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 6 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    match typeId with
    | 1232880649u -> Some "gripper_motion_latch"
    | 2109818221u -> Some "gripper_motion_latch"
    | 3009754277u -> Some "gripper_motion_latch"
    | 4260184489u -> Some "gripper_motion_latch"
    | 2718100971u -> Some "gripper_motion_latch"
    | 1522955617u -> Some "gripper_motion_latch"
    | 3072569626u -> Some "gripper_motion_latch"
    | 3217916999u -> Some "gripper_motion_latch"
    | 888183795u -> Some "gripper_motion_latch"
    | 1540695730u -> Some "gripper_motion_latch"
    | 1348431311u -> Some "homogeneous_pose_validate"
    | 3155763269u -> Some "elbow_sign_validate"
    | 2641506101u -> Some "rate_limit_7dof"
    | 1874912192u -> Some "lowpass_filter"
    | _ -> None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_rt_compute")>]
extern uint32 rawRtCompute(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_rt_validate")>]
extern uint32 rawRtValidate(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_franka_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 1000
let FRANKA_MODE_OTHER = 0
let FRANKA_MODE_IDLE = 1
let FRANKA_MODE_MOVE = 2
let FRANKA_MODE_GUIDING = 3
let FRANKA_MODE_REFLEX = 4
let FRANKA_MODE_RECOVERY = 6
let FRANKA_CTRL_JOINT_IMPEDANCE = 0
let FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type FrankaModeCmd = {
    RobotModeReq: int
    ControllerMode: int
    ErrorRecoveryFlag: int
    RtEnforceFlag: int
    CollisionTorqueMnm: int
} with
    member this.Validate() : bool =
        this.RobotModeReq >= 0 && this.RobotModeReq <= 6 && this.ControllerMode >= 0 && this.ControllerMode <= 3 && this.ErrorRecoveryFlag >= 0 && this.ErrorRecoveryFlag <= 1 && this.RtEnforceFlag >= 0 && this.RtEnforceFlag <= 1 && this.CollisionTorqueMnm >= 1000 && this.CollisionTorqueMnm <= 100000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995329
        writeI32Le outBuf 4 this.RobotModeReq
        writeI32Le outBuf 8 this.ControllerMode
        writeI32Le outBuf 12 this.ErrorRecoveryFlag
        writeI32Le outBuf 16 this.RtEnforceFlag
        writeI32Le outBuf 20 this.CollisionTorqueMnm
        24
    static member Sample() : FrankaModeCmd = {
        RobotModeReq = 2
        ControllerMode = 0
        ErrorRecoveryFlag = 1
        RtEnforceFlag = 1
        CollisionTorqueMnm = 20000
    }
    static member Decode(data: byte array) : FrankaModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995329 then None else
        let r = {
            RobotModeReq = readI32Le data 4
            ControllerMode = readI32Le data 8
            ErrorRecoveryFlag = readI32Le data 12
            RtEnforceFlag = readI32Le data 16
            CollisionTorqueMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FrankaJointMotionCmd = {
    MotionTypeCode: int
    JointIndex: int
    PosQMrad: int
    VelDqMradS: int
    TorqueTauMnm: int
} with
    member this.Validate() : bool =
        this.MotionTypeCode >= 0 && this.MotionTypeCode <= 3 && this.JointIndex >= 0 && this.JointIndex <= 6 && this.PosQMrad >= -2897 && this.PosQMrad <= 2897 && this.VelDqMradS >= -2175 && this.VelDqMradS <= 2175 && this.TorqueTauMnm >= -87000 && this.TorqueTauMnm <= 87000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995330
        writeI32Le outBuf 4 this.MotionTypeCode
        writeI32Le outBuf 8 this.JointIndex
        writeI32Le outBuf 12 this.PosQMrad
        writeI32Le outBuf 16 this.VelDqMradS
        writeI32Le outBuf 20 this.TorqueTauMnm
        24
    static member Sample() : FrankaJointMotionCmd = {
        MotionTypeCode = 1
        JointIndex = 2
        PosQMrad = 450
        VelDqMradS = 600
        TorqueTauMnm = 12000
    }
    static member Decode(data: byte array) : FrankaJointMotionCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995330 then None else
        let r = {
            MotionTypeCode = readI32Le data 4
            JointIndex = readI32Le data 8
            PosQMrad = readI32Le data 12
            VelDqMradS = readI32Le data 16
            TorqueTauMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FrankaGripperGraspCmd = {
    GripperOpCode: int
    TargetWidthUm: int
    SpeedUmS: int
    GraspForceMn: int
    EpsOuterUm: int
} with
    member this.Validate() : bool =
        this.GripperOpCode >= 0 && this.GripperOpCode <= 3 && this.TargetWidthUm >= 0 && this.TargetWidthUm <= 80000 && this.SpeedUmS >= 1000 && this.SpeedUmS <= 100000 && this.GraspForceMn >= 1000 && this.GraspForceMn <= 140000 && this.EpsOuterUm >= 0 && this.EpsOuterUm <= 10000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995331
        writeI32Le outBuf 4 this.GripperOpCode
        writeI32Le outBuf 8 this.TargetWidthUm
        writeI32Le outBuf 12 this.SpeedUmS
        writeI32Le outBuf 16 this.GraspForceMn
        writeI32Le outBuf 20 this.EpsOuterUm
        24
    static member Sample() : FrankaGripperGraspCmd = {
        GripperOpCode = 2
        TargetWidthUm = 40000
        SpeedUmS = 35000
        GraspForceMn = 25000
        EpsOuterUm = 2000
    }
    static member Decode(data: byte array) : FrankaGripperGraspCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995331 then None else
        let r = {
            GripperOpCode = readI32Le data 4
            TargetWidthUm = readI32Le data 8
            SpeedUmS = readI32Le data 12
            GraspForceMn = readI32Le data 16
            EpsOuterUm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FrankaModelTelemetry = {
    RobotModeState: int
    ControlRatePct: int
    MeasQMrad: int
    ExtTauMnm: int
    ContactFlagMask: int
} with
    member this.Validate() : bool =
        this.RobotModeState >= 0 && this.RobotModeState <= 6 && this.ControlRatePct >= 0 && this.ControlRatePct <= 100 && this.MeasQMrad >= -2897 && this.MeasQMrad <= 2897 && this.ExtTauMnm >= -87000 && this.ExtTauMnm <= 87000 && this.ContactFlagMask >= 0 && this.ContactFlagMask <= 127
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464995332
        writeI32Le outBuf 4 this.RobotModeState
        writeI32Le outBuf 8 this.ControlRatePct
        writeI32Le outBuf 12 this.MeasQMrad
        writeI32Le outBuf 16 this.ExtTauMnm
        writeI32Le outBuf 20 this.ContactFlagMask
        24
    static member Sample() : FrankaModelTelemetry = {
        RobotModeState = 2
        ControlRatePct = 99
        MeasQMrad = 448
        ExtTauMnm = 850
        ContactFlagMask = 0
    }
    static member Decode(data: byte array) : FrankaModelTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464995332 then None else
        let r = {
            RobotModeState = readI32Le data 4
            ControlRatePct = readI32Le data 8
            MeasQMrad = readI32Le data 12
            ExtTauMnm = readI32Le data 16
            ContactFlagMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Position: float
    DesiredPosition: float
    CommandedPosition: float
    CommandedVelocity: float
    CommandedAcceleration: float
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 12; 28; 44; 60; 76 |]
    Position = -1.0
    DesiredPosition = 1.0
    CommandedPosition = -1.0
    CommandedVelocity = -0.0625
    CommandedAcceleration = -0.25
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 1 with
    | None -> None
    | Some (b_position, at_position) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 1 with
    | None -> None
    | Some (b_desired_position, at_desired_position) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 1 with
    | None -> None
    | Some (b_commanded_position, at_commanded_position) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 3 1 with
    | None -> None
    | Some (b_commanded_velocity, at_commanded_velocity) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 4 1 with
    | None -> None
    | Some (b_commanded_acceleration, at_commanded_acceleration) ->
    Some {
        WireFrame = data
        Positions = [| at_position; at_desired_position; at_commanded_position; at_commanded_velocity; at_commanded_acceleration |]
        Position = BitConverter.ToDouble(BitConverter.GetBytes(b_position), 0)
        DesiredPosition = BitConverter.ToDouble(BitConverter.GetBytes(b_desired_position), 0)
        CommandedPosition = BitConverter.ToDouble(BitConverter.GetBytes(b_commanded_position), 0)
        CommandedVelocity = BitConverter.ToDouble(BitConverter.GetBytes(b_commanded_velocity), 0)
        CommandedAcceleration = BitConverter.ToDouble(BitConverter.GetBytes(b_commanded_acceleration), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_position = BitConverter.GetBytes(recVal.Position)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_position)
    Array.Copy(fb_position, 0, dst, at0, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 8)
    let at1 = recVal.Positions.[1]
    let fb_desired_position = BitConverter.GetBytes(recVal.DesiredPosition)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_desired_position)
    Array.Copy(fb_desired_position, 0, dst, at1, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 8)
    let at2 = recVal.Positions.[2]
    let fb_commanded_position = BitConverter.GetBytes(recVal.CommandedPosition)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_commanded_position)
    Array.Copy(fb_commanded_position, 0, dst, at2, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 8)
    let at3 = recVal.Positions.[3]
    let fb_commanded_velocity = BitConverter.GetBytes(recVal.CommandedVelocity)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_commanded_velocity)
    Array.Copy(fb_commanded_velocity, 0, dst, at3, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at3, 8)
    let at4 = recVal.Positions.[4]
    let fb_commanded_acceleration = BitConverter.GetBytes(recVal.CommandedAcceleration)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_commanded_acceleration)
    Array.Copy(fb_commanded_acceleration, 0, dst, at4, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at4, 8)
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.RtCompute(sel: uint64, src: byte array, dst: byte array) =
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawRtCompute(a, m, s, sl, d, dl, w))
    member _.RtValidate(sel: uint64, src: byte array, dst: byte array) =
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawRtValidate(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type FrankaModeRecoveryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.RecoverAndSetCollision(cmd: FrankaModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FrankaArmMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendRtJointCommand(cmd: FrankaJointMotionCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FrankaGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ExecuteGraspAction(cmd: FrankaGripperGraspCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FrankaModelTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeRobotStateAndElbow(cmd: FrankaModelTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 9
let mujocoNv = 9
let mujocoNu = 8
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,"
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,"
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,"
|]
let private nativeGroupChunks : string array = [|
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
