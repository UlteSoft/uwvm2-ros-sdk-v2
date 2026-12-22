/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for franka. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.franka.v1";
export const DEFAULT_VERSION: u32 = 198145;
export const DEFAULT_PROFILE_ID: u32 = 2696821091;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = true;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 121;
export const WIRE_TYPE_COUNT: i32 = 172;
export const OFFICIAL_RECORD_COUNT: i32 = 200;
export const OFFICIAL_CONSTANT_COUNT: i32 = 89;
export const ROUTE_COUNT: i32 = 13431;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 2039;
export const COMMAND_ROUTE_COUNT: i32 = 11392;
export const RT_OP_COUNT: i32 = 14;
export const NATIVE_METHOD_COUNT: i32 = 122;
export const PROFILE_LIBFRANKA_0_1_0: u32 = 3150428748;
export const PROFILE_LIBFRANKA_0_10_0: u32 = 2160523800;
export const PROFILE_LIBFRANKA_0_11_0: u32 = 1738811519;
export const PROFILE_LIBFRANKA_0_12_0: u32 = 2860076366;
export const PROFILE_LIBFRANKA_0_12_1: u32 = 2876853985;
export const PROFILE_LIBFRANKA_0_13_0: u32 = 290828853;
export const PROFILE_LIBFRANKA_0_13_1: u32 = 274051234;
export const PROFILE_LIBFRANKA_0_13_2: u32 = 257273615;
export const PROFILE_LIBFRANKA_0_13_3: u32 = 240495996;
export const PROFILE_LIBFRANKA_0_13_4: u32 = 223718377;
export const PROFILE_LIBFRANKA_0_13_5: u32 = 206940758;
export const PROFILE_LIBFRANKA_0_13_6: u32 = 190163139;
export const PROFILE_LIBFRANKA_0_14_0: u32 = 2893388428;
export const PROFILE_LIBFRANKA_0_14_1: u32 = 2910166047;
export const PROFILE_LIBFRANKA_0_14_2: u32 = 2926943666;
export const PROFILE_LIBFRANKA_0_15_0: u32 = 313798323;
export const PROFILE_LIBFRANKA_0_15_1: u32 = 297020704;
export const PROFILE_LIBFRANKA_0_15_2: u32 = 347353561;
export const PROFILE_LIBFRANKA_0_15_3: u32 = 330575942;
export const PROFILE_LIBFRANKA_0_16_0: u32 = 3587718114;
export const PROFILE_LIBFRANKA_0_16_1: u32 = 3604495733;
export const PROFILE_LIBFRANKA_0_17_0: u32 = 3166005833;
export const PROFILE_LIBFRANKA_0_18_0: u32 = 1473598112;
export const PROFILE_LIBFRANKA_0_18_1: u32 = 1490375731;
export const PROFILE_LIBFRANKA_0_18_2: u32 = 1507153350;
export const PROFILE_LIBFRANKA_0_19_0: u32 = 1583546759;
export const PROFILE_LIBFRANKA_0_2_0: u32 = 3423046153;
export const PROFILE_LIBFRANKA_0_20_0: u32 = 248562299;
export const PROFILE_LIBFRANKA_0_20_1: u32 = 231784680;
export const PROFILE_LIBFRANKA_0_20_2: u32 = 282117537;
export const PROFILE_LIBFRANKA_0_20_3: u32 = 265339918;
export const PROFILE_LIBFRANKA_0_20_4: u32 = 315672775;
export const PROFILE_LIBFRANKA_0_20_5: u32 = 298895156;
export const PROFILE_LIBFRANKA_0_21_0: u32 = 670274580;
export const PROFILE_LIBFRANKA_0_21_1: u32 = 687052199;
export const PROFILE_LIBFRANKA_0_21_2: u32 = 703829818;
export const PROFILE_LIBFRANKA_0_21_3: u32 = 720607437;
export const PROFILE_LIBFRANKA_0_3_0: u32 = 3844758434;
export const PROFILE_LIBFRANKA_0_4_0: u32 = 1995851839;
export const PROFILE_LIBFRANKA_0_5_0: u32 = 2417564120;
export const PROFILE_LIBFRANKA_0_6_0: u32 = 547869173;
export const PROFILE_LIBFRANKA_0_7_0: u32 = 3117116686;
export const PROFILE_LIBFRANKA_0_7_1: u32 = 3133894305;
export const PROFILE_LIBFRANKA_0_8_0: u32 = 2568228827;
export const PROFILE_LIBFRANKA_0_9_0: u32 = 842509044;
export const PROFILE_LIBFRANKA_0_9_1: u32 = 859286663;
export const PROFILE_LIBFRANKA_0_9_2: u32 = 876064282;
export const PROFILE_PYLIBFRANKA_0_20_2: u32 = 338020798;
export const PROFILE_PYLIBFRANKA_0_20_3: u32 = 354798417;
export const PROFILE_PYLIBFRANKA_0_20_4: u32 = 371576036;
export const PROFILE_PYLIBFRANKA_0_20_5: u32 = 388353655;
export const PROFILE_PYLIBFRANKA_0_21_1: u32 = 4160942956;
export const PROFILE_PYLIBFRANKA_0_21_2: u32 = 4211275813;
export const PROFILE_PYLIBFRANKA_0_21_3: u32 = 4194498194;
export const PROFILE_ROS1_0_1_0: u32 = 207590073;
export const PROFILE_ROS1_0_1_1: u32 = 190812454;
export const PROFILE_ROS1_0_1_2: u32 = 174034835;
export const PROFILE_ROS1_0_10_0: u32 = 1183551211;
export const PROFILE_ROS1_0_10_1: u32 = 1166773592;
export const PROFILE_ROS1_0_10_2: u32 = 1217106449;
export const PROFILE_ROS1_0_2_0: u32 = 2061719548;
export const PROFILE_ROS1_0_2_1: u32 = 2078497167;
export const PROFILE_ROS1_0_2_2: u32 = 2095274786;
export const PROFILE_ROS1_0_3_0: u32 = 1640007267;
export const PROFILE_ROS1_0_4_0: u32 = 2038750078;
export const PROFILE_ROS1_0_4_1: u32 = 2055527697;
export const PROFILE_ROS1_0_5_0: u32 = 3774915621;
export const PROFILE_ROS1_0_6_0: u32 = 3486732744;
export const PROFILE_ROS1_0_7_0: u32 = 907142639;
export const PROFILE_ROS1_0_7_1: u32 = 890365020;
export const PROFILE_ROS1_0_8_0: u32 = 484483354;
export const PROFILE_ROS1_0_8_1: u32 = 501260973;
export const PROFILE_ROS1_0_8_2: u32 = 450928116;
export const PROFILE_ROS1_0_9_0: u32 = 52325313;
export const PROFILE_ROS1_0_9_1: u32 = 35547694;
export const PROFILE_ROS2_0_1_0: u32 = 1271179488;
export const PROFILE_ROS2_0_1_10: u32 = 479725433;
export const PROFILE_ROS2_0_1_11: u32 = 462947814;
export const PROFILE_ROS2_0_1_12: u32 = 446170195;
export const PROFILE_ROS2_0_1_13: u32 = 429392576;
export const PROFILE_ROS2_0_1_15: u32 = 530058290;
export const PROFILE_ROS2_0_1_3: u32 = 1321512345;
export const PROFILE_ROS2_0_1_4: u32 = 1338289964;
export const PROFILE_ROS2_0_1_5: u32 = 1355067583;
export const PROFILE_ROS2_0_1_6: u32 = 1371845202;
export const PROFILE_ROS2_0_1_7: u32 = 1388622821;
export const PROFILE_ROS2_0_1_8: u32 = 1405400440;
export const PROFILE_ROS2_0_1_9: u32 = 1422178059;
export const PROFILE_ROS2_1_0_0: u32 = 3676036820;
export const PROFILE_ROS2_1_0_1: u32 = 3692814439;
export const PROFILE_ROS2_1_0_2: u32 = 3709592058;
export const PROFILE_ROS2_1_1_0: u32 = 3254324539;
export const PROFILE_ROS2_2_0_0: u32 = 222466029;
export const PROFILE_ROS2_2_0_1: u32 = 205688410;
export const PROFILE_ROS2_2_0_2: u32 = 188910791;
export const PROFILE_ROS2_2_0_3: u32 = 172133172;
export const PROFILE_ROS2_2_0_4: u32 = 155355553;
export const PROFILE_ROS2_2_1_0: u32 = 107294502;
export const PROFILE_ROS2_2_2_0: u32 = 1665225815;
export const PROFILE_ROS2_2_3_0: u32 = 1555277168;
export const PROFILE_ROS2_2_4_0: u32 = 3113208481;
export const PROFILE_ROS2_2_5_0: u32 = 1377042938;
export const PROFILE_ROS2_2_5_1: u32 = 1393820557;
export const PROFILE_ROS2_2_6_0: u32 = 2392867563;
export const PROFILE_ROS2_2_7_0: u32 = 2825025604;
export const PROFILE_ROS2_2_7_1: u32 = 2841803223;
export const PROFILE_ROS2_3_0_0: u32 = 2522597594;
export const PROFILE_ROS2_3_1_0: u32 = 2090439553;
export const PROFILE_ROS2_3_1_1: u32 = 2073661934;
export const PROFILE_ROS2_3_2_0: u32 = 1802256676;
export const PROFILE_ROS2_3_2_1: u32 = 1819034295;
export const PROFILE_ROS2_3_2_2: u32 = 1835811914;
export const PROFILE_ROS2_3_3_0: u32 = 3538422219;
export const PROFILE_ROS2_3_4_0: u32 = 1252849158;
export const PROFILE_ROS2_3_4_1: u32 = 1269626777;
export const PROFILE_ROS2_3_5_0: u32 = 3515452749;
export const PROFILE_ROS2_3_5_1: u32 = 3498675130;
export const PROFILE_ROS2_3_5_2: u32 = 3481897511;
export const PROFILE_ROS2_3_5_3: u32 = 3465119892;
export const PROFILE_ROS2_3_6_0: u32 = 2680043472;
export const PROFILE_ROS2_3_6_1: u32 = 2696821091;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST: u32 = 26861737;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST: u32 = 28580658;
export const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: u32 = 92045115;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT: u32 = 169612047;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE: u32 = 174931075;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST: u32 = 179576370;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE: u32 = 202607566;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE: u32 = 222037854;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE: u32 = 229149636;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: u32 = 233314272;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST: u32 = 235347292;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT: u32 = 277953604;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE: u32 = 280592501;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE: u32 = 380105111;
export const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: u32 = 386927652;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST: u32 = 404153913;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: u32 = 406361709;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST: u32 = 448457499;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: u32 = 481395734;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: u32 = 504552599;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST: u32 = 542806126;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST: u32 = 614564063;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK: u32 = 627255842;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE: u32 = 703391163;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE: u32 = 757954533;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST: u32 = 765262326;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE: u32 = 771025729;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST: u32 = 810821551;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE: u32 = 844970356;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: u32 = 1025597306;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL: u32 = 1039016086;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST: u32 = 1103391130;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT: u32 = 1139690655;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST: u32 = 1169489373;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE: u32 = 1170734897;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: u32 = 1225660329;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT: u32 = 1226830404;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE: u32 = 1246216812;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST: u32 = 1315100854;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST: u32 = 1320202076;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST: u32 = 1327966933;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST: u32 = 1334204997;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE: u32 = 1352355064;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST: u32 = 1370595381;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST: u32 = 1413612435;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL: u32 = 1445393477;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE: u32 = 1461439035;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST: u32 = 1468558181;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST: u32 = 1497749012;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST: u32 = 1553841429;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA: u32 = 1593484027;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT: u32 = 1621096399;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS: u32 = 1625496971;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: u32 = 1628919209;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST: u32 = 1706587520;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: u32 = 1721025914;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST: u32 = 1727757592;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST: u32 = 1759063465;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST: u32 = 1782591349;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST: u32 = 1805987810;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST: u32 = 1862482225;
export const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL: u32 = 1888508601;
export const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
export const WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW: u32 = 1941384227;
export const WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS: u32 = 1968888547;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST: u32 = 1970925239;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE: u32 = 2016114201;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE: u32 = 2055112269;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE: u32 = 2064257995;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: u32 = 2159287147;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: u32 = 2164356777;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK: u32 = 2217820413;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE: u32 = 2232704643;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: u32 = 2284089328;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE: u32 = 2287607014;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST: u32 = 2355596921;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE: u32 = 2382477975;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST: u32 = 2407245185;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: u32 = 2443909577;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: u32 = 2481692989;
export const WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS: u32 = 2499705607;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK: u32 = 2508624141;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED: u32 = 2560675523;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK: u32 = 2564137944;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED: u32 = 2583135253;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: u32 = 2612483939;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST: u32 = 2783876061;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE: u32 = 2792830924;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED: u32 = 2824307337;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800;
export const WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS: u32 = 2867622930;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576;
export const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE: u32 = 2967587723;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE: u32 = 2972935882;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL: u32 = 2979292822;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT: u32 = 3038253594;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST: u32 = 3062975735;
export const WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE: u32 = 3092262346;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST: u32 = 3102730890;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL: u32 = 3110734428;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE: u32 = 3171409643;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: u32 = 3174275568;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE: u32 = 3196941331;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS: u32 = 3214075491;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK: u32 = 3332886562;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE: u32 = 3341134063;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST: u32 = 3351620800;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE: u32 = 3354987035;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST: u32 = 3363372077;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL: u32 = 3366687993;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE: u32 = 3459683853;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
export const WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON: u32 = 3494655707;
export const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE: u32 = 3536423228;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE: u32 = 3679247612;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: u32 = 3691508246;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE: u32 = 3748546959;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST: u32 = 3750995219;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE: u32 = 3795275358;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL: u32 = 3835670089;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE: u32 = 3840813490;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST: u32 = 3852387557;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK: u32 = 3910217405;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE: u32 = 3988577023;
export const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE: u32 = 4016294070;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE: u32 = 4024462732;
export const WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY: u32 = 4048259678;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
export const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE: u32 = 4127604903;
export const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE: u32 = 4154321835;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION: u32 = 4232383136;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST: u32 = 4236421635;
export const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE: u32 = 4247756938;
export const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE: u32 = 4248762343;
export const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE: u32 = 4285933505;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
export const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT: i32 = 0;
export const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED: i32 = 1;
export const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT: i32 = 2;
export const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED: i32 = 3;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
export const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE: i32 = 0;
export const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING: i32 = 1;
export const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED: i32 = 2;
export const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED: i32 = 3;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER: i32 = 0;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE: i32 = 1;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE: i32 = 2;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING: i32 = 3;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX: i32 = 4;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED: i32 = 5;
export const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY: i32 = 6;
export const CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE: i32 = 1;
export const CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE: i32 = 0;
export const CONST_FRANKA_FRAME_KENDEFFECTOR: i32 = 8;
export const CONST_FRANKA_FRAME_KFLANGE: i32 = 7;
export const CONST_FRANKA_FRAME_KJOINT1: i32 = 0;
export const CONST_FRANKA_FRAME_KJOINT2: i32 = 1;
export const CONST_FRANKA_FRAME_KJOINT3: i32 = 2;
export const CONST_FRANKA_FRAME_KJOINT4: i32 = 3;
export const CONST_FRANKA_FRAME_KJOINT5: i32 = 4;
export const CONST_FRANKA_FRAME_KJOINT6: i32 = 5;
export const CONST_FRANKA_FRAME_KJOINT7: i32 = 6;
export const CONST_FRANKA_FRAME_KSTIFFNESS: i32 = 9;
export const CONST_FRANKA_REALTIMECONFIG_KENFORCE: i32 = 0;
export const CONST_FRANKA_REALTIMECONFIG_KIGNORE: i32 = 1;
export const CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY: i32 = 6;
export const CONST_FRANKA_ROBOTMODE_KGUIDING: i32 = 3;
export const CONST_FRANKA_ROBOTMODE_KIDLE: i32 = 1;
export const CONST_FRANKA_ROBOTMODE_KMOVE: i32 = 2;
export const CONST_FRANKA_ROBOTMODE_KOTHER: i32 = 0;
export const CONST_FRANKA_ROBOTMODE_KREFLEX: i32 = 4;
export const CONST_FRANKA_ROBOTMODE_KUSERSTOPPED: i32 = 5;
export const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0: i32 = 0;
export const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1: i32 = 1;
export const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2: i32 = 2;
export const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3: i32 = 3;
export const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN: i32 = 0;
export const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE: i32 = 2;
export const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED: i32 = 3;
export const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW: i32 = 1;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: i32 = 8;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,";
        case 1: return ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,";
        case 2: return ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,";
        case 3: return ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,";
        case 4: return ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,";
        case 5: return ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 6; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    switch (typeId) {
        case 1232880649: return "gripper_motion_latch";
        case 2109818221: return "gripper_motion_latch";
        case 3009754277: return "gripper_motion_latch";
        case 4260184489: return "gripper_motion_latch";
        case 2718100971: return "gripper_motion_latch";
        case 1522955617: return "gripper_motion_latch";
        case 3072569626: return "gripper_motion_latch";
        case 3217916999: return "gripper_motion_latch";
        case 888183795: return "gripper_motion_latch";
        case 1540695730: return "gripper_motion_latch";
        case 1348431311: return "homogeneous_pose_validate";
        case 3155763269: return "elbow_sign_validate";
        case 2641506101: return "rate_limit_7dof";
        case 1874912192: return "lowpass_filter";
        default: return "";
    }
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.franka.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "rt.compute")
export declare function rawRtCompute(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "rt.validate")
export declare function rawRtValidate(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.franka.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [8, 8, 8, 8, 8];
const LAYOUT_R: StaticArray<i32> = [2, 2, 2, 2, 2];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(5);
    position: f64 = <f64>0.0;
    desired_position: f64 = <f64>0.0;
    commanded_position: f64 = <f64>0.0;
    commanded_velocity: f64 = <f64>0.0;
    commanded_acceleration: f64 = <f64>0.0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.position = <f64>(-1.0);
        rec.desired_position = <f64>(1.0);
        rec.commanded_position = <f64>(-1.0);
        rec.commanded_velocity = <f64>(-0.0625);
        rec.commanded_acceleration = <f64>(-0.25);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 1)) return null;
        rec.positions[0] = lastPosition;
        rec.position = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 1, 1)) return null;
        rec.positions[1] = lastPosition;
        rec.desired_position = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 2, 1)) return null;
        rec.positions[2] = lastPosition;
        rec.commanded_position = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 3, 1)) return null;
        rec.positions[3] = lastPosition;
        rec.commanded_velocity = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 4, 1)) return null;
        rec.positions[4] = lastPosition;
        rec.commanded_acceleration = reinterpret<f64>(lastProjectedBits);
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 12;
        { const bw: u64 = reinterpret<u64>(this.position);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
          out[at0 + 4] = <u8>((bw >> 32) & 0xff);
          out[at0 + 5] = <u8>((bw >> 40) & 0xff);
          out[at0 + 6] = <u8>((bw >> 48) & 0xff);
          out[at0 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at0, b = at0 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at1 = frame ? this.positions[1] : 28;
        { const bw: u64 = reinterpret<u64>(this.desired_position);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
          out[at1 + 4] = <u8>((bw >> 32) & 0xff);
          out[at1 + 5] = <u8>((bw >> 40) & 0xff);
          out[at1 + 6] = <u8>((bw >> 48) & 0xff);
          out[at1 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at1, b = at1 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at2 = frame ? this.positions[2] : 44;
        { const bw: u64 = reinterpret<u64>(this.commanded_position);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
          out[at2 + 4] = <u8>((bw >> 32) & 0xff);
          out[at2 + 5] = <u8>((bw >> 40) & 0xff);
          out[at2 + 6] = <u8>((bw >> 48) & 0xff);
          out[at2 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at2, b = at2 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at3 = frame ? this.positions[3] : 60;
        { const bw: u64 = reinterpret<u64>(this.commanded_velocity);
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
          out[at3 + 2] = <u8>((bw >> 16) & 0xff);
          out[at3 + 3] = <u8>((bw >> 24) & 0xff);
          out[at3 + 4] = <u8>((bw >> 32) & 0xff);
          out[at3 + 5] = <u8>((bw >> 40) & 0xff);
          out[at3 + 6] = <u8>((bw >> 48) & 0xff);
          out[at3 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at3, b = at3 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at4 = frame ? this.positions[4] : 76;
        { const bw: u64 = reinterpret<u64>(this.commanded_acceleration);
          out[at4 + 0] = <u8>((bw >> 0) & 0xff);
          out[at4 + 1] = <u8>((bw >> 8) & 0xff);
          out[at4 + 2] = <u8>((bw >> 16) & 0xff);
          out[at4 + 3] = <u8>((bw >> 24) & 0xff);
          out[at4 + 4] = <u8>((bw >> 32) & 0xff);
          out[at4 + 5] = <u8>((bw >> 40) & 0xff);
          out[at4 + 6] = <u8>((bw >> 48) & 0xff);
          out[at4 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at4, b = at4 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    rtCompute(sel: u64, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawRtCompute(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    rtValidate(sel: u64, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawRtValidate(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 7;
export const DOMAIN_CONTROL_HZ: i32 = 1000;
export const FRANKA_MODE_OTHER: i32 = 0;
export const FRANKA_MODE_IDLE: i32 = 1;
export const FRANKA_MODE_MOVE: i32 = 2;
export const FRANKA_MODE_GUIDING: i32 = 3;
export const FRANKA_MODE_REFLEX: i32 = 4;
export const FRANKA_MODE_RECOVERY: i32 = 6;
export const FRANKA_CTRL_JOINT_IMPEDANCE: i32 = 0;
export const FRANKA_CTRL_CARTESIAN_IMPEDANCE: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class FrankaModeCmd {
    static readonly MAGIC: i32 = 1464995329;
    robotModeReq: i32 = 2;
    controllerMode: i32 = 0;
    errorRecoveryFlag: i32 = 1;
    rtEnforceFlag: i32 = 1;
    collisionTorqueMnm: i32 = 20000;
    static sample(): FrankaModeCmd { return new FrankaModeCmd(); }
    validate(): bool {
        if (this.robotModeReq < 0 || this.robotModeReq > 6) return false;
        if (this.controllerMode < 0 || this.controllerMode > 3) return false;
        if (this.errorRecoveryFlag < 0 || this.errorRecoveryFlag > 1) return false;
        if (this.rtEnforceFlag < 0 || this.rtEnforceFlag > 1) return false;
        if (this.collisionTorqueMnm < 1000 || this.collisionTorqueMnm > 100000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FrankaModeCmd.MAGIC);
        writeI32Le(out, 4, this.robotModeReq);
        writeI32Le(out, 8, this.controllerMode);
        writeI32Le(out, 12, this.errorRecoveryFlag);
        writeI32Le(out, 16, this.rtEnforceFlag);
        writeI32Le(out, 20, this.collisionTorqueMnm);
        return 24;
    }
    static decode(data: Uint8Array): FrankaModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FrankaModeCmd.MAGIC) return null;
        const r = new FrankaModeCmd();
        r.robotModeReq = readI32Le(data, 4);
        r.controllerMode = readI32Le(data, 8);
        r.errorRecoveryFlag = readI32Le(data, 12);
        r.rtEnforceFlag = readI32Le(data, 16);
        r.collisionTorqueMnm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FrankaJointMotionCmd {
    static readonly MAGIC: i32 = 1464995330;
    motionTypeCode: i32 = 1;
    jointIndex: i32 = 2;
    posQMrad: i32 = 450;
    velDqMradS: i32 = 600;
    torqueTauMnm: i32 = 12000;
    static sample(): FrankaJointMotionCmd { return new FrankaJointMotionCmd(); }
    validate(): bool {
        if (this.motionTypeCode < 0 || this.motionTypeCode > 3) return false;
        if (this.jointIndex < 0 || this.jointIndex > 6) return false;
        if (this.posQMrad < -2897 || this.posQMrad > 2897) return false;
        if (this.velDqMradS < -2175 || this.velDqMradS > 2175) return false;
        if (this.torqueTauMnm < -87000 || this.torqueTauMnm > 87000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FrankaJointMotionCmd.MAGIC);
        writeI32Le(out, 4, this.motionTypeCode);
        writeI32Le(out, 8, this.jointIndex);
        writeI32Le(out, 12, this.posQMrad);
        writeI32Le(out, 16, this.velDqMradS);
        writeI32Le(out, 20, this.torqueTauMnm);
        return 24;
    }
    static decode(data: Uint8Array): FrankaJointMotionCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FrankaJointMotionCmd.MAGIC) return null;
        const r = new FrankaJointMotionCmd();
        r.motionTypeCode = readI32Le(data, 4);
        r.jointIndex = readI32Le(data, 8);
        r.posQMrad = readI32Le(data, 12);
        r.velDqMradS = readI32Le(data, 16);
        r.torqueTauMnm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FrankaGripperGraspCmd {
    static readonly MAGIC: i32 = 1464995331;
    gripperOpCode: i32 = 2;
    targetWidthUm: i32 = 40000;
    speedUmS: i32 = 35000;
    graspForceMn: i32 = 25000;
    epsOuterUm: i32 = 2000;
    static sample(): FrankaGripperGraspCmd { return new FrankaGripperGraspCmd(); }
    validate(): bool {
        if (this.gripperOpCode < 0 || this.gripperOpCode > 3) return false;
        if (this.targetWidthUm < 0 || this.targetWidthUm > 80000) return false;
        if (this.speedUmS < 1000 || this.speedUmS > 100000) return false;
        if (this.graspForceMn < 1000 || this.graspForceMn > 140000) return false;
        if (this.epsOuterUm < 0 || this.epsOuterUm > 10000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FrankaGripperGraspCmd.MAGIC);
        writeI32Le(out, 4, this.gripperOpCode);
        writeI32Le(out, 8, this.targetWidthUm);
        writeI32Le(out, 12, this.speedUmS);
        writeI32Le(out, 16, this.graspForceMn);
        writeI32Le(out, 20, this.epsOuterUm);
        return 24;
    }
    static decode(data: Uint8Array): FrankaGripperGraspCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FrankaGripperGraspCmd.MAGIC) return null;
        const r = new FrankaGripperGraspCmd();
        r.gripperOpCode = readI32Le(data, 4);
        r.targetWidthUm = readI32Le(data, 8);
        r.speedUmS = readI32Le(data, 12);
        r.graspForceMn = readI32Le(data, 16);
        r.epsOuterUm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FrankaModelTelemetry {
    static readonly MAGIC: i32 = 1464995332;
    robotModeState: i32 = 2;
    controlRatePct: i32 = 99;
    measQMrad: i32 = 448;
    extTauMnm: i32 = 850;
    contactFlagMask: i32 = 0;
    static sample(): FrankaModelTelemetry { return new FrankaModelTelemetry(); }
    validate(): bool {
        if (this.robotModeState < 0 || this.robotModeState > 6) return false;
        if (this.controlRatePct < 0 || this.controlRatePct > 100) return false;
        if (this.measQMrad < -2897 || this.measQMrad > 2897) return false;
        if (this.extTauMnm < -87000 || this.extTauMnm > 87000) return false;
        if (this.contactFlagMask < 0 || this.contactFlagMask > 127) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FrankaModelTelemetry.MAGIC);
        writeI32Le(out, 4, this.robotModeState);
        writeI32Le(out, 8, this.controlRatePct);
        writeI32Le(out, 12, this.measQMrad);
        writeI32Le(out, 16, this.extTauMnm);
        writeI32Le(out, 20, this.contactFlagMask);
        return 24;
    }
    static decode(data: Uint8Array): FrankaModelTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != FrankaModelTelemetry.MAGIC) return null;
        const r = new FrankaModelTelemetry();
        r.robotModeState = readI32Le(data, 4);
        r.controlRatePct = readI32Le(data, 8);
        r.measQMrad = readI32Le(data, 12);
        r.extTauMnm = readI32Le(data, 16);
        r.contactFlagMask = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FrankaModeRecoveryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    recoverAndSetCollisionIo(cmd: FrankaModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    recoverAndSetCollision(cmd: FrankaModeCmd, dst: Uint8Array): i32 {
        const r = this.recoverAndSetCollisionIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FrankaArmMotionClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendRtJointCommandIo(cmd: FrankaJointMotionCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendRtJointCommand(cmd: FrankaJointMotionCmd, dst: Uint8Array): i32 {
        const r = this.sendRtJointCommandIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FrankaGripperClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    executeGraspActionIo(cmd: FrankaGripperGraspCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    executeGraspAction(cmd: FrankaGripperGraspCmd, dst: Uint8Array): i32 {
        const r = this.executeGraspActionIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FrankaModelTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeRobotStateAndElbowIo(cmd: FrankaModelTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeRobotStateAndElbow(cmd: FrankaModelTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeRobotStateAndElbowIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 9;
export const MUJOCO_NV: i32 = 9;
export const MUJOCO_NU: i32 = 8;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,";
    if (idx == 1) return ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,";
    if (idx == 2) return ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
