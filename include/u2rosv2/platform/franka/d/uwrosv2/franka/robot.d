module uwrosv2.franka.robot;
public import uwrosv2.franka.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1";
enum uint DEFAULT_VERSION = 198145u;
enum uint DEFAULT_PROFILE_ID = 2696821091u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = true;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 172;
enum size_t PROFILE_COUNT = 121;
enum size_t OFFICIAL_RECORD_COUNT = 200;
enum size_t OFFICIAL_CONSTANT_COUNT = 89;
enum size_t ROUTE_COUNT = 13431;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 2039;
enum size_t COMMAND_ROUTE_COUNT = 11392;
enum size_t RT_OP_COUNT = 14;
enum size_t NATIVE_METHOD_COUNT = 122;
enum uint PROFILE_LIBFRANKA_0_1_0 = 3150428748u;
enum uint PROFILE_LIBFRANKA_0_10_0 = 2160523800u;
enum uint PROFILE_LIBFRANKA_0_11_0 = 1738811519u;
enum uint PROFILE_LIBFRANKA_0_12_0 = 2860076366u;
enum uint PROFILE_LIBFRANKA_0_12_1 = 2876853985u;
enum uint PROFILE_LIBFRANKA_0_13_0 = 290828853u;
enum uint PROFILE_LIBFRANKA_0_13_1 = 274051234u;
enum uint PROFILE_LIBFRANKA_0_13_2 = 257273615u;
enum uint PROFILE_LIBFRANKA_0_13_3 = 240495996u;
enum uint PROFILE_LIBFRANKA_0_13_4 = 223718377u;
enum uint PROFILE_LIBFRANKA_0_13_5 = 206940758u;
enum uint PROFILE_LIBFRANKA_0_13_6 = 190163139u;
enum uint PROFILE_LIBFRANKA_0_14_0 = 2893388428u;
enum uint PROFILE_LIBFRANKA_0_14_1 = 2910166047u;
enum uint PROFILE_LIBFRANKA_0_14_2 = 2926943666u;
enum uint PROFILE_LIBFRANKA_0_15_0 = 313798323u;
enum uint PROFILE_LIBFRANKA_0_15_1 = 297020704u;
enum uint PROFILE_LIBFRANKA_0_15_2 = 347353561u;
enum uint PROFILE_LIBFRANKA_0_15_3 = 330575942u;
enum uint PROFILE_LIBFRANKA_0_16_0 = 3587718114u;
enum uint PROFILE_LIBFRANKA_0_16_1 = 3604495733u;
enum uint PROFILE_LIBFRANKA_0_17_0 = 3166005833u;
enum uint PROFILE_LIBFRANKA_0_18_0 = 1473598112u;
enum uint PROFILE_LIBFRANKA_0_18_1 = 1490375731u;
enum uint PROFILE_LIBFRANKA_0_18_2 = 1507153350u;
enum uint PROFILE_LIBFRANKA_0_19_0 = 1583546759u;
enum uint PROFILE_LIBFRANKA_0_2_0 = 3423046153u;
enum uint PROFILE_LIBFRANKA_0_20_0 = 248562299u;
enum uint PROFILE_LIBFRANKA_0_20_1 = 231784680u;
enum uint PROFILE_LIBFRANKA_0_20_2 = 282117537u;
enum uint PROFILE_LIBFRANKA_0_20_3 = 265339918u;
enum uint PROFILE_LIBFRANKA_0_20_4 = 315672775u;
enum uint PROFILE_LIBFRANKA_0_20_5 = 298895156u;
enum uint PROFILE_LIBFRANKA_0_21_0 = 670274580u;
enum uint PROFILE_LIBFRANKA_0_21_1 = 687052199u;
enum uint PROFILE_LIBFRANKA_0_21_2 = 703829818u;
enum uint PROFILE_LIBFRANKA_0_21_3 = 720607437u;
enum uint PROFILE_LIBFRANKA_0_3_0 = 3844758434u;
enum uint PROFILE_LIBFRANKA_0_4_0 = 1995851839u;
enum uint PROFILE_LIBFRANKA_0_5_0 = 2417564120u;
enum uint PROFILE_LIBFRANKA_0_6_0 = 547869173u;
enum uint PROFILE_LIBFRANKA_0_7_0 = 3117116686u;
enum uint PROFILE_LIBFRANKA_0_7_1 = 3133894305u;
enum uint PROFILE_LIBFRANKA_0_8_0 = 2568228827u;
enum uint PROFILE_LIBFRANKA_0_9_0 = 842509044u;
enum uint PROFILE_LIBFRANKA_0_9_1 = 859286663u;
enum uint PROFILE_LIBFRANKA_0_9_2 = 876064282u;
enum uint PROFILE_PYLIBFRANKA_0_20_2 = 338020798u;
enum uint PROFILE_PYLIBFRANKA_0_20_3 = 354798417u;
enum uint PROFILE_PYLIBFRANKA_0_20_4 = 371576036u;
enum uint PROFILE_PYLIBFRANKA_0_20_5 = 388353655u;
enum uint PROFILE_PYLIBFRANKA_0_21_1 = 4160942956u;
enum uint PROFILE_PYLIBFRANKA_0_21_2 = 4211275813u;
enum uint PROFILE_PYLIBFRANKA_0_21_3 = 4194498194u;
enum uint PROFILE_ROS1_0_1_0 = 207590073u;
enum uint PROFILE_ROS1_0_1_1 = 190812454u;
enum uint PROFILE_ROS1_0_1_2 = 174034835u;
enum uint PROFILE_ROS1_0_10_0 = 1183551211u;
enum uint PROFILE_ROS1_0_10_1 = 1166773592u;
enum uint PROFILE_ROS1_0_10_2 = 1217106449u;
enum uint PROFILE_ROS1_0_2_0 = 2061719548u;
enum uint PROFILE_ROS1_0_2_1 = 2078497167u;
enum uint PROFILE_ROS1_0_2_2 = 2095274786u;
enum uint PROFILE_ROS1_0_3_0 = 1640007267u;
enum uint PROFILE_ROS1_0_4_0 = 2038750078u;
enum uint PROFILE_ROS1_0_4_1 = 2055527697u;
enum uint PROFILE_ROS1_0_5_0 = 3774915621u;
enum uint PROFILE_ROS1_0_6_0 = 3486732744u;
enum uint PROFILE_ROS1_0_7_0 = 907142639u;
enum uint PROFILE_ROS1_0_7_1 = 890365020u;
enum uint PROFILE_ROS1_0_8_0 = 484483354u;
enum uint PROFILE_ROS1_0_8_1 = 501260973u;
enum uint PROFILE_ROS1_0_8_2 = 450928116u;
enum uint PROFILE_ROS1_0_9_0 = 52325313u;
enum uint PROFILE_ROS1_0_9_1 = 35547694u;
enum uint PROFILE_ROS2_0_1_0 = 1271179488u;
enum uint PROFILE_ROS2_0_1_10 = 479725433u;
enum uint PROFILE_ROS2_0_1_11 = 462947814u;
enum uint PROFILE_ROS2_0_1_12 = 446170195u;
enum uint PROFILE_ROS2_0_1_13 = 429392576u;
enum uint PROFILE_ROS2_0_1_15 = 530058290u;
enum uint PROFILE_ROS2_0_1_3 = 1321512345u;
enum uint PROFILE_ROS2_0_1_4 = 1338289964u;
enum uint PROFILE_ROS2_0_1_5 = 1355067583u;
enum uint PROFILE_ROS2_0_1_6 = 1371845202u;
enum uint PROFILE_ROS2_0_1_7 = 1388622821u;
enum uint PROFILE_ROS2_0_1_8 = 1405400440u;
enum uint PROFILE_ROS2_0_1_9 = 1422178059u;
enum uint PROFILE_ROS2_1_0_0 = 3676036820u;
enum uint PROFILE_ROS2_1_0_1 = 3692814439u;
enum uint PROFILE_ROS2_1_0_2 = 3709592058u;
enum uint PROFILE_ROS2_1_1_0 = 3254324539u;
enum uint PROFILE_ROS2_2_0_0 = 222466029u;
enum uint PROFILE_ROS2_2_0_1 = 205688410u;
enum uint PROFILE_ROS2_2_0_2 = 188910791u;
enum uint PROFILE_ROS2_2_0_3 = 172133172u;
enum uint PROFILE_ROS2_2_0_4 = 155355553u;
enum uint PROFILE_ROS2_2_1_0 = 107294502u;
enum uint PROFILE_ROS2_2_2_0 = 1665225815u;
enum uint PROFILE_ROS2_2_3_0 = 1555277168u;
enum uint PROFILE_ROS2_2_4_0 = 3113208481u;
enum uint PROFILE_ROS2_2_5_0 = 1377042938u;
enum uint PROFILE_ROS2_2_5_1 = 1393820557u;
enum uint PROFILE_ROS2_2_6_0 = 2392867563u;
enum uint PROFILE_ROS2_2_7_0 = 2825025604u;
enum uint PROFILE_ROS2_2_7_1 = 2841803223u;
enum uint PROFILE_ROS2_3_0_0 = 2522597594u;
enum uint PROFILE_ROS2_3_1_0 = 2090439553u;
enum uint PROFILE_ROS2_3_1_1 = 2073661934u;
enum uint PROFILE_ROS2_3_2_0 = 1802256676u;
enum uint PROFILE_ROS2_3_2_1 = 1819034295u;
enum uint PROFILE_ROS2_3_2_2 = 1835811914u;
enum uint PROFILE_ROS2_3_3_0 = 3538422219u;
enum uint PROFILE_ROS2_3_4_0 = 1252849158u;
enum uint PROFILE_ROS2_3_4_1 = 1269626777u;
enum uint PROFILE_ROS2_3_5_0 = 3515452749u;
enum uint PROFILE_ROS2_3_5_1 = 3498675130u;
enum uint PROFILE_ROS2_3_5_2 = 3481897511u;
enum uint PROFILE_ROS2_3_5_3 = 3465119892u;
enum uint PROFILE_ROS2_3_6_0 = 2680043472u;
enum uint PROFILE_ROS2_3_6_1 = 2696821091u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225u;
enum uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
enum uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903u;
enum uint WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635u;
enum uint WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938u;
enum uint WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343u;
enum uint WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0;
enum int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1;
enum int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2;
enum int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0;
enum int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1;
enum int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2;
enum int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5;
enum int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6;
enum int CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1;
enum int CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0;
enum int CONST_FRANKA_FRAME_KENDEFFECTOR = 8;
enum int CONST_FRANKA_FRAME_KFLANGE = 7;
enum int CONST_FRANKA_FRAME_KJOINT1 = 0;
enum int CONST_FRANKA_FRAME_KJOINT2 = 1;
enum int CONST_FRANKA_FRAME_KJOINT3 = 2;
enum int CONST_FRANKA_FRAME_KJOINT4 = 3;
enum int CONST_FRANKA_FRAME_KJOINT5 = 4;
enum int CONST_FRANKA_FRAME_KJOINT6 = 5;
enum int CONST_FRANKA_FRAME_KJOINT7 = 6;
enum int CONST_FRANKA_FRAME_KSTIFFNESS = 9;
enum int CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0;
enum int CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1;
enum int CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6;
enum int CONST_FRANKA_ROBOTMODE_KGUIDING = 3;
enum int CONST_FRANKA_ROBOTMODE_KIDLE = 1;
enum int CONST_FRANKA_ROBOTMODE_KMOVE = 2;
enum int CONST_FRANKA_ROBOTMODE_KOTHER = 0;
enum int CONST_FRANKA_ROBOTMODE_KREFLEX = 4;
enum int CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5;
enum int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0;
enum int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1;
enum int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2;
enum int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3;
enum int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0;
enum int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2;
enum int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3;
enum int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[6] chunks = [
        ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,",
        ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,",
        ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,",
        ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,",
        ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,",
        ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,"
    ];
    static immutable string[1] cmd = [
        ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    switch (typeId) {
        case 1232880649u: return "gripper_motion_latch";
        case 2109818221u: return "gripper_motion_latch";
        case 3009754277u: return "gripper_motion_latch";
        case 4260184489u: return "gripper_motion_latch";
        case 2718100971u: return "gripper_motion_latch";
        case 1522955617u: return "gripper_motion_latch";
        case 3072569626u: return "gripper_motion_latch";
        case 3217916999u: return "gripper_motion_latch";
        case 888183795u: return "gripper_motion_latch";
        case 1540695730u: return "gripper_motion_latch";
        case 1348431311u: return "homogeneous_pose_validate";
        case 3155763269u: return "elbow_sign_validate";
        case 2641506101u: return "rate_limit_7dof";
        case 1874912192u: return "lowpass_filter";
        default: return "";
    }
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_franka_version();
    uint uwrosv2_d_plat_franka_profile();
    uint uwrosv2_d_plat_franka_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_franka_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_franka_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_franka_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_franka_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_franka_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_franka_rt_compute(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_franka_rt_validate(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
}

struct ObservationRecord {
    private ubyte[87] wire;
    private size_t[5] positions;
    private size_t wireSize;
    double position;
    double desired_position;
    double commanded_position;
    double commanded_velocity;
    double commanded_acceleration;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.position = -1.0;
        rec.desired_position = 1.0;
        rec.commanded_position = -1.0;
        rec.commanded_velocity = -0.0625;
        rec.commanded_acceleration = -0.25;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_position(data, 1, rec.position, &rec.positions[0])) return false;
        if (!read_desired_position(data, 1, rec.desired_position, &rec.positions[1])) return false;
        if (!read_commanded_position(data, 1, rec.commanded_position, &rec.positions[2])) return false;
        if (!read_commanded_velocity(data, 1, rec.commanded_velocity, &rec.positions[3])) return false;
        if (!read_commanded_acceleration(data, 1, rec.commanded_acceleration, &rec.positions[4])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 12;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = position; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at0 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at0 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at0 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at0 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+7-k]; outBuf[at0+7-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 28;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = desired_position; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at1 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at1 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at1 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at1 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+7-k]; outBuf[at1+7-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 44;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = commanded_position; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at2 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at2 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at2 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at2 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+7-k]; outBuf[at2+7-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 60;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = commanded_velocity; ulong rawB = cv.u;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at3 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at3 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at3 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at3 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+7-k]; outBuf[at3+7-k] = t;
        }
        size_t at4 = wireSize ? positions[4] : 76;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = commanded_acceleration; ulong rawB = cv.u;
            outBuf[at4 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at4 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at4 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at4 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at4 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at4 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at4 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at4 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at4+k]; outBuf[at4+k] = outBuf[at4+7-k]; outBuf[at4+7-k] = t;
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_franka_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_franka_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint rtCompute(ulong sel, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_rt_compute(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint rtValidate(ulong sel, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_rt_validate(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_franka_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[87] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 7;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int FRANKA_MODE_OTHER = 0;
enum int FRANKA_MODE_IDLE = 1;
enum int FRANKA_MODE_MOVE = 2;
enum int FRANKA_MODE_GUIDING = 3;
enum int FRANKA_MODE_REFLEX = 4;
enum int FRANKA_MODE_RECOVERY = 6;
enum int FRANKA_CTRL_JOINT_IMPEDANCE = 0;
enum int FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct FrankaModeCmd {
    enum int MAGIC = 1464995329;
    int robotModeReq;
    int controllerMode;
    int errorRecoveryFlag;
    int rtEnforceFlag;
    int collisionTorqueMnm;
    @nogc nothrow static FrankaModeCmd sample() {
        FrankaModeCmd r;
        r.robotModeReq = 2;
        r.controllerMode = 0;
        r.errorRecoveryFlag = 1;
        r.rtEnforceFlag = 1;
        r.collisionTorqueMnm = 20000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeReq < 0 || robotModeReq > 6) return false;
        if (controllerMode < 0 || controllerMode > 3) return false;
        if (errorRecoveryFlag < 0 || errorRecoveryFlag > 1) return false;
        if (rtEnforceFlag < 0 || rtEnforceFlag > 1) return false;
        if (collisionTorqueMnm < 1000 || collisionTorqueMnm > 100000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeReq);
        wrosWriteI32Le(outBuf, 8, controllerMode);
        wrosWriteI32Le(outBuf, 12, errorRecoveryFlag);
        wrosWriteI32Le(outBuf, 16, rtEnforceFlag);
        wrosWriteI32Le(outBuf, 20, collisionTorqueMnm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FrankaModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeReq = wrosReadI32Le(data, 4);
        outRec.controllerMode = wrosReadI32Le(data, 8);
        outRec.errorRecoveryFlag = wrosReadI32Le(data, 12);
        outRec.rtEnforceFlag = wrosReadI32Le(data, 16);
        outRec.collisionTorqueMnm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FrankaJointMotionCmd {
    enum int MAGIC = 1464995330;
    int motionTypeCode;
    int jointIndex;
    int posQMrad;
    int velDqMradS;
    int torqueTauMnm;
    @nogc nothrow static FrankaJointMotionCmd sample() {
        FrankaJointMotionCmd r;
        r.motionTypeCode = 1;
        r.jointIndex = 2;
        r.posQMrad = 450;
        r.velDqMradS = 600;
        r.torqueTauMnm = 12000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motionTypeCode < 0 || motionTypeCode > 3) return false;
        if (jointIndex < 0 || jointIndex > 6) return false;
        if (posQMrad < -2897 || posQMrad > 2897) return false;
        if (velDqMradS < -2175 || velDqMradS > 2175) return false;
        if (torqueTauMnm < -87000 || torqueTauMnm > 87000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motionTypeCode);
        wrosWriteI32Le(outBuf, 8, jointIndex);
        wrosWriteI32Le(outBuf, 12, posQMrad);
        wrosWriteI32Le(outBuf, 16, velDqMradS);
        wrosWriteI32Le(outBuf, 20, torqueTauMnm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FrankaJointMotionCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motionTypeCode = wrosReadI32Le(data, 4);
        outRec.jointIndex = wrosReadI32Le(data, 8);
        outRec.posQMrad = wrosReadI32Le(data, 12);
        outRec.velDqMradS = wrosReadI32Le(data, 16);
        outRec.torqueTauMnm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FrankaGripperGraspCmd {
    enum int MAGIC = 1464995331;
    int gripperOpCode;
    int targetWidthUm;
    int speedUmS;
    int graspForceMn;
    int epsOuterUm;
    @nogc nothrow static FrankaGripperGraspCmd sample() {
        FrankaGripperGraspCmd r;
        r.gripperOpCode = 2;
        r.targetWidthUm = 40000;
        r.speedUmS = 35000;
        r.graspForceMn = 25000;
        r.epsOuterUm = 2000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (gripperOpCode < 0 || gripperOpCode > 3) return false;
        if (targetWidthUm < 0 || targetWidthUm > 80000) return false;
        if (speedUmS < 1000 || speedUmS > 100000) return false;
        if (graspForceMn < 1000 || graspForceMn > 140000) return false;
        if (epsOuterUm < 0 || epsOuterUm > 10000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, gripperOpCode);
        wrosWriteI32Le(outBuf, 8, targetWidthUm);
        wrosWriteI32Le(outBuf, 12, speedUmS);
        wrosWriteI32Le(outBuf, 16, graspForceMn);
        wrosWriteI32Le(outBuf, 20, epsOuterUm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FrankaGripperGraspCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.gripperOpCode = wrosReadI32Le(data, 4);
        outRec.targetWidthUm = wrosReadI32Le(data, 8);
        outRec.speedUmS = wrosReadI32Le(data, 12);
        outRec.graspForceMn = wrosReadI32Le(data, 16);
        outRec.epsOuterUm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FrankaModelTelemetry {
    enum int MAGIC = 1464995332;
    int robotModeState;
    int controlRatePct;
    int measQMrad;
    int extTauMnm;
    int contactFlagMask;
    @nogc nothrow static FrankaModelTelemetry sample() {
        FrankaModelTelemetry r;
        r.robotModeState = 2;
        r.controlRatePct = 99;
        r.measQMrad = 448;
        r.extTauMnm = 850;
        r.contactFlagMask = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeState < 0 || robotModeState > 6) return false;
        if (controlRatePct < 0 || controlRatePct > 100) return false;
        if (measQMrad < -2897 || measQMrad > 2897) return false;
        if (extTauMnm < -87000 || extTauMnm > 87000) return false;
        if (contactFlagMask < 0 || contactFlagMask > 127) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeState);
        wrosWriteI32Le(outBuf, 8, controlRatePct);
        wrosWriteI32Le(outBuf, 12, measQMrad);
        wrosWriteI32Le(outBuf, 16, extTauMnm);
        wrosWriteI32Le(outBuf, 20, contactFlagMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FrankaModelTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeState = wrosReadI32Le(data, 4);
        outRec.controlRatePct = wrosReadI32Le(data, 8);
        outRec.measQMrad = wrosReadI32Le(data, 12);
        outRec.extTauMnm = wrosReadI32Le(data, 16);
        outRec.contactFlagMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FrankaModeRecoveryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint recoverAndSetCollision(ref const FrankaModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FrankaArmMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendRtJointCommand(ref const FrankaJointMotionCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FrankaGripperClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint executeGraspAction(ref const FrankaGripperGraspCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FrankaModelTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeRobotStateAndElbow(ref const FrankaModelTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "actuator1";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 9;
enum size_t MUJOCO_NV = 9;
enum size_t MUJOCO_NU = 8;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
        ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
        ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
