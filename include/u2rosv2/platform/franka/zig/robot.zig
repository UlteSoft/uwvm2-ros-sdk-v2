//! Complete franka Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.franka.v1";
pub const default_version: u32 = 198145;
pub const default_profile_id: u32 = 2696821091;
pub const has_profile: bool = true;
pub const has_rt: bool = true;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 172;
pub const profile_count: usize = 121;
pub const official_record_count: usize = 200;
pub const official_constant_count: usize = 89;
pub const route_count: usize = 13431;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 2039;
pub const command_route_count: usize = 11392;
pub const rt_op_count: usize = 14;
pub const native_method_count: usize = 122;

pub const profiles = struct {
    pub const PROFILE_LIBFRANKA_0_1_0: u32 = 3150428748;
    pub const PROFILE_LIBFRANKA_0_10_0: u32 = 2160523800;
    pub const PROFILE_LIBFRANKA_0_11_0: u32 = 1738811519;
    pub const PROFILE_LIBFRANKA_0_12_0: u32 = 2860076366;
    pub const PROFILE_LIBFRANKA_0_12_1: u32 = 2876853985;
    pub const PROFILE_LIBFRANKA_0_13_0: u32 = 290828853;
    pub const PROFILE_LIBFRANKA_0_13_1: u32 = 274051234;
    pub const PROFILE_LIBFRANKA_0_13_2: u32 = 257273615;
    pub const PROFILE_LIBFRANKA_0_13_3: u32 = 240495996;
    pub const PROFILE_LIBFRANKA_0_13_4: u32 = 223718377;
    pub const PROFILE_LIBFRANKA_0_13_5: u32 = 206940758;
    pub const PROFILE_LIBFRANKA_0_13_6: u32 = 190163139;
    pub const PROFILE_LIBFRANKA_0_14_0: u32 = 2893388428;
    pub const PROFILE_LIBFRANKA_0_14_1: u32 = 2910166047;
    pub const PROFILE_LIBFRANKA_0_14_2: u32 = 2926943666;
    pub const PROFILE_LIBFRANKA_0_15_0: u32 = 313798323;
    pub const PROFILE_LIBFRANKA_0_15_1: u32 = 297020704;
    pub const PROFILE_LIBFRANKA_0_15_2: u32 = 347353561;
    pub const PROFILE_LIBFRANKA_0_15_3: u32 = 330575942;
    pub const PROFILE_LIBFRANKA_0_16_0: u32 = 3587718114;
    pub const PROFILE_LIBFRANKA_0_16_1: u32 = 3604495733;
    pub const PROFILE_LIBFRANKA_0_17_0: u32 = 3166005833;
    pub const PROFILE_LIBFRANKA_0_18_0: u32 = 1473598112;
    pub const PROFILE_LIBFRANKA_0_18_1: u32 = 1490375731;
    pub const PROFILE_LIBFRANKA_0_18_2: u32 = 1507153350;
    pub const PROFILE_LIBFRANKA_0_19_0: u32 = 1583546759;
    pub const PROFILE_LIBFRANKA_0_2_0: u32 = 3423046153;
    pub const PROFILE_LIBFRANKA_0_20_0: u32 = 248562299;
    pub const PROFILE_LIBFRANKA_0_20_1: u32 = 231784680;
    pub const PROFILE_LIBFRANKA_0_20_2: u32 = 282117537;
    pub const PROFILE_LIBFRANKA_0_20_3: u32 = 265339918;
    pub const PROFILE_LIBFRANKA_0_20_4: u32 = 315672775;
    pub const PROFILE_LIBFRANKA_0_20_5: u32 = 298895156;
    pub const PROFILE_LIBFRANKA_0_21_0: u32 = 670274580;
    pub const PROFILE_LIBFRANKA_0_21_1: u32 = 687052199;
    pub const PROFILE_LIBFRANKA_0_21_2: u32 = 703829818;
    pub const PROFILE_LIBFRANKA_0_21_3: u32 = 720607437;
    pub const PROFILE_LIBFRANKA_0_3_0: u32 = 3844758434;
    pub const PROFILE_LIBFRANKA_0_4_0: u32 = 1995851839;
    pub const PROFILE_LIBFRANKA_0_5_0: u32 = 2417564120;
    pub const PROFILE_LIBFRANKA_0_6_0: u32 = 547869173;
    pub const PROFILE_LIBFRANKA_0_7_0: u32 = 3117116686;
    pub const PROFILE_LIBFRANKA_0_7_1: u32 = 3133894305;
    pub const PROFILE_LIBFRANKA_0_8_0: u32 = 2568228827;
    pub const PROFILE_LIBFRANKA_0_9_0: u32 = 842509044;
    pub const PROFILE_LIBFRANKA_0_9_1: u32 = 859286663;
    pub const PROFILE_LIBFRANKA_0_9_2: u32 = 876064282;
    pub const PROFILE_PYLIBFRANKA_0_20_2: u32 = 338020798;
    pub const PROFILE_PYLIBFRANKA_0_20_3: u32 = 354798417;
    pub const PROFILE_PYLIBFRANKA_0_20_4: u32 = 371576036;
    pub const PROFILE_PYLIBFRANKA_0_20_5: u32 = 388353655;
    pub const PROFILE_PYLIBFRANKA_0_21_1: u32 = 4160942956;
    pub const PROFILE_PYLIBFRANKA_0_21_2: u32 = 4211275813;
    pub const PROFILE_PYLIBFRANKA_0_21_3: u32 = 4194498194;
    pub const PROFILE_ROS1_0_1_0: u32 = 207590073;
    pub const PROFILE_ROS1_0_1_1: u32 = 190812454;
    pub const PROFILE_ROS1_0_1_2: u32 = 174034835;
    pub const PROFILE_ROS1_0_10_0: u32 = 1183551211;
    pub const PROFILE_ROS1_0_10_1: u32 = 1166773592;
    pub const PROFILE_ROS1_0_10_2: u32 = 1217106449;
    pub const PROFILE_ROS1_0_2_0: u32 = 2061719548;
    pub const PROFILE_ROS1_0_2_1: u32 = 2078497167;
    pub const PROFILE_ROS1_0_2_2: u32 = 2095274786;
    pub const PROFILE_ROS1_0_3_0: u32 = 1640007267;
    pub const PROFILE_ROS1_0_4_0: u32 = 2038750078;
    pub const PROFILE_ROS1_0_4_1: u32 = 2055527697;
    pub const PROFILE_ROS1_0_5_0: u32 = 3774915621;
    pub const PROFILE_ROS1_0_6_0: u32 = 3486732744;
    pub const PROFILE_ROS1_0_7_0: u32 = 907142639;
    pub const PROFILE_ROS1_0_7_1: u32 = 890365020;
    pub const PROFILE_ROS1_0_8_0: u32 = 484483354;
    pub const PROFILE_ROS1_0_8_1: u32 = 501260973;
    pub const PROFILE_ROS1_0_8_2: u32 = 450928116;
    pub const PROFILE_ROS1_0_9_0: u32 = 52325313;
    pub const PROFILE_ROS1_0_9_1: u32 = 35547694;
    pub const PROFILE_ROS2_0_1_0: u32 = 1271179488;
    pub const PROFILE_ROS2_0_1_10: u32 = 479725433;
    pub const PROFILE_ROS2_0_1_11: u32 = 462947814;
    pub const PROFILE_ROS2_0_1_12: u32 = 446170195;
    pub const PROFILE_ROS2_0_1_13: u32 = 429392576;
    pub const PROFILE_ROS2_0_1_15: u32 = 530058290;
    pub const PROFILE_ROS2_0_1_3: u32 = 1321512345;
    pub const PROFILE_ROS2_0_1_4: u32 = 1338289964;
    pub const PROFILE_ROS2_0_1_5: u32 = 1355067583;
    pub const PROFILE_ROS2_0_1_6: u32 = 1371845202;
    pub const PROFILE_ROS2_0_1_7: u32 = 1388622821;
    pub const PROFILE_ROS2_0_1_8: u32 = 1405400440;
    pub const PROFILE_ROS2_0_1_9: u32 = 1422178059;
    pub const PROFILE_ROS2_1_0_0: u32 = 3676036820;
    pub const PROFILE_ROS2_1_0_1: u32 = 3692814439;
    pub const PROFILE_ROS2_1_0_2: u32 = 3709592058;
    pub const PROFILE_ROS2_1_1_0: u32 = 3254324539;
    pub const PROFILE_ROS2_2_0_0: u32 = 222466029;
    pub const PROFILE_ROS2_2_0_1: u32 = 205688410;
    pub const PROFILE_ROS2_2_0_2: u32 = 188910791;
    pub const PROFILE_ROS2_2_0_3: u32 = 172133172;
    pub const PROFILE_ROS2_2_0_4: u32 = 155355553;
    pub const PROFILE_ROS2_2_1_0: u32 = 107294502;
    pub const PROFILE_ROS2_2_2_0: u32 = 1665225815;
    pub const PROFILE_ROS2_2_3_0: u32 = 1555277168;
    pub const PROFILE_ROS2_2_4_0: u32 = 3113208481;
    pub const PROFILE_ROS2_2_5_0: u32 = 1377042938;
    pub const PROFILE_ROS2_2_5_1: u32 = 1393820557;
    pub const PROFILE_ROS2_2_6_0: u32 = 2392867563;
    pub const PROFILE_ROS2_2_7_0: u32 = 2825025604;
    pub const PROFILE_ROS2_2_7_1: u32 = 2841803223;
    pub const PROFILE_ROS2_3_0_0: u32 = 2522597594;
    pub const PROFILE_ROS2_3_1_0: u32 = 2090439553;
    pub const PROFILE_ROS2_3_1_1: u32 = 2073661934;
    pub const PROFILE_ROS2_3_2_0: u32 = 1802256676;
    pub const PROFILE_ROS2_3_2_1: u32 = 1819034295;
    pub const PROFILE_ROS2_3_2_2: u32 = 1835811914;
    pub const PROFILE_ROS2_3_3_0: u32 = 3538422219;
    pub const PROFILE_ROS2_3_4_0: u32 = 1252849158;
    pub const PROFILE_ROS2_3_4_1: u32 = 1269626777;
    pub const PROFILE_ROS2_3_5_0: u32 = 3515452749;
    pub const PROFILE_ROS2_3_5_1: u32 = 3498675130;
    pub const PROFILE_ROS2_3_5_2: u32 = 3481897511;
    pub const PROFILE_ROS2_3_5_3: u32 = 3465119892;
    pub const PROFILE_ROS2_3_6_0: u32 = 2680043472;
    pub const PROFILE_ROS2_3_6_1: u32 = 2696821091;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST: u32 = 26861737;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST: u32 = 28580658;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: u32 = 92045115;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT: u32 = 169612047;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE: u32 = 174931075;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST: u32 = 179576370;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE: u32 = 202607566;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE: u32 = 222037854;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE: u32 = 229149636;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE: u32 = 233314272;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST: u32 = 235347292;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT: u32 = 277953604;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE: u32 = 280592501;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE: u32 = 380105111;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND: u32 = 386927652;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST: u32 = 404153913;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL: u32 = 406361709;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST: u32 = 448457499;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE: u32 = 481395734;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE: u32 = 504552599;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST: u32 = 542806126;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST: u32 = 614564063;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK: u32 = 627255842;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE: u32 = 703391163;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE: u32 = 757954533;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST: u32 = 765262326;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE: u32 = 771025729;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST: u32 = 810821551;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE: u32 = 844970356;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST: u32 = 1025597306;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL: u32 = 1039016086;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST: u32 = 1103391130;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT: u32 = 1139690655;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST: u32 = 1169489373;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE: u32 = 1170734897;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE: u32 = 1225660329;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT: u32 = 1226830404;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE: u32 = 1246216812;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST: u32 = 1315100854;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST: u32 = 1320202076;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST: u32 = 1327966933;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST: u32 = 1334204997;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE: u32 = 1352355064;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST: u32 = 1370595381;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST: u32 = 1413612435;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL: u32 = 1445393477;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE: u32 = 1461439035;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST: u32 = 1468558181;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST: u32 = 1497749012;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST: u32 = 1553841429;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA: u32 = 1593484027;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT: u32 = 1621096399;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS: u32 = 1625496971;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE: u32 = 1628919209;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST: u32 = 1706587520;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST: u32 = 1721025914;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST: u32 = 1727757592;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST: u32 = 1759063465;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST: u32 = 1782591349;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST: u32 = 1805987810;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST: u32 = 1862482225;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL: u32 = 1888508601;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW: u32 = 1941384227;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS: u32 = 1968888547;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST: u32 = 1970925239;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE: u32 = 2016114201;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE: u32 = 2055112269;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE: u32 = 2064257995;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT: u32 = 2159287147;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST: u32 = 2164356777;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK: u32 = 2217820413;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE: u32 = 2232704643;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE: u32 = 2284089328;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE: u32 = 2287607014;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST: u32 = 2355596921;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE: u32 = 2382477975;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST: u32 = 2407245185;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK: u32 = 2443909577;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST: u32 = 2481692989;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS: u32 = 2499705607;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK: u32 = 2508624141;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED: u32 = 2560675523;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK: u32 = 2564137944;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED: u32 = 2583135253;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE: u32 = 2612483939;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST: u32 = 2783876061;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE: u32 = 2792830924;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED: u32 = 2824307337;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS: u32 = 2867622930;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE: u32 = 2967587723;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE: u32 = 2972935882;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL: u32 = 2979292822;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT: u32 = 3038253594;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST: u32 = 3062975735;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE: u32 = 3092262346;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST: u32 = 3102730890;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL: u32 = 3110734428;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE: u32 = 3171409643;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE: u32 = 3174275568;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE: u32 = 3196941331;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS: u32 = 3214075491;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK: u32 = 3332886562;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE: u32 = 3341134063;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST: u32 = 3351620800;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE: u32 = 3354987035;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST: u32 = 3363372077;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL: u32 = 3366687993;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE: u32 = 3459683853;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON: u32 = 3494655707;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE: u32 = 3536423228;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE: u32 = 3679247612;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE: u32 = 3691508246;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE: u32 = 3748546959;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST: u32 = 3750995219;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE: u32 = 3795275358;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL: u32 = 3835670089;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE: u32 = 3840813490;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST: u32 = 3852387557;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK: u32 = 3910217405;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE: u32 = 3988577023;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE: u32 = 4016294070;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE: u32 = 4024462732;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY: u32 = 4048259678;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE: u32 = 4127604903;
    pub const WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE: u32 = 4154321835;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION: u32 = 4232383136;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST: u32 = 4236421635;
    pub const WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE: u32 = 4247756938;
    pub const WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE: u32 = 4248762343;
    pub const WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE: u32 = 4285933505;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT: i32 = 0;
    pub const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED: i32 = 1;
    pub const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT: i32 = 2;
    pub const CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE: i32 = 0;
    pub const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING: i32 = 1;
    pub const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED: i32 = 2;
    pub const CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED: i32 = 3;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER: i32 = 0;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE: i32 = 1;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE: i32 = 2;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING: i32 = 3;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX: i32 = 4;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED: i32 = 5;
    pub const CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY: i32 = 6;
    pub const CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE: i32 = 1;
    pub const CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE: i32 = 0;
    pub const CONST_FRANKA_FRAME_KENDEFFECTOR: i32 = 8;
    pub const CONST_FRANKA_FRAME_KFLANGE: i32 = 7;
    pub const CONST_FRANKA_FRAME_KJOINT1: i32 = 0;
    pub const CONST_FRANKA_FRAME_KJOINT2: i32 = 1;
    pub const CONST_FRANKA_FRAME_KJOINT3: i32 = 2;
    pub const CONST_FRANKA_FRAME_KJOINT4: i32 = 3;
    pub const CONST_FRANKA_FRAME_KJOINT5: i32 = 4;
    pub const CONST_FRANKA_FRAME_KJOINT6: i32 = 5;
    pub const CONST_FRANKA_FRAME_KJOINT7: i32 = 6;
    pub const CONST_FRANKA_FRAME_KSTIFFNESS: i32 = 9;
    pub const CONST_FRANKA_REALTIMECONFIG_KENFORCE: i32 = 0;
    pub const CONST_FRANKA_REALTIMECONFIG_KIGNORE: i32 = 1;
    pub const CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY: i32 = 6;
    pub const CONST_FRANKA_ROBOTMODE_KGUIDING: i32 = 3;
    pub const CONST_FRANKA_ROBOTMODE_KIDLE: i32 = 1;
    pub const CONST_FRANKA_ROBOTMODE_KMOVE: i32 = 2;
    pub const CONST_FRANKA_ROBOTMODE_KOTHER: i32 = 0;
    pub const CONST_FRANKA_ROBOTMODE_KREFLEX: i32 = 4;
    pub const CONST_FRANKA_ROBOTMODE_KUSERSTOPPED: i32 = 5;
    pub const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0: i32 = 0;
    pub const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1: i32 = 1;
    pub const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2: i32 = 2;
    pub const CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3: i32 = 3;
    pub const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN: i32 = 0;
    pub const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE: i32 = 2;
    pub const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED: i32 = 3;
    pub const CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW: i32 = 1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: i32 = 8;
};

const official_record_chunks = [_][]const u8{
    ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,",
    ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,",
    ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,",
    ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,",
    ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,",
    ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,",
};
const route_chunks = [_][]const u8{
    ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
};
const feedback_route_chunks = [_][]const u8{
    ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,",
};
const command_route_chunks = [_][]const u8{
    ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    return switch (type_id) {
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
        else => null,
    };
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"rt.compute"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"rt.validate"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const rtCompute = @"rt.compute";
    pub const rtValidate = @"rt.validate";
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.franka.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 8, .r = 2, .k = 0 }, .{ .w = 8, .r = 2, .k = 0 }, .{ .w = 8, .r = 2, .k = 0 }, .{ .w = 8, .r = 2, .k = 0 }, .{ .w = 8, .r = 2, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [87]u8 = @splat(0),
    positions: [5]usize = @splat(0),
    wire_len: usize = 0,
    position: f64,
    desired_position: f64,
    commanded_position: f64,
    commanded_velocity: f64,
    commanded_acceleration: f64,

    pub fn sample() ObservationRecord {
        return .{
            .position = -1.0,
            .desired_position = 1.0,
            .commanded_position = -1.0,
            .commanded_velocity = -0.0625,
            .commanded_acceleration = -0.25,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 1 }, .{ 1, 1 }, .{ 2, 1 }, .{ 3, 1 }, .{ 4, 1 } };
        var bits: [5]u64 = undefined;
        var positions: [5]usize = undefined;
        var wire: [87]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .position = @as(f64, @bitCast(bits[0])),
            .desired_position = @as(f64, @bitCast(bits[1])),
            .commanded_position = @as(f64, @bitCast(bits[2])),
            .commanded_velocity = @as(f64, @bitCast(bits[3])),
            .commanded_acceleration = @as(f64, @bitCast(bits[4])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 12 else self.positions[0];
        if (at0 > frame.len or 8 > frame.len - at0) return null;
        std.mem.writeInt(u64, out[at0..][0..8], @bitCast(self.position), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at0..][0..8]);
        const at1: usize = if (self.wire_len == 0) 28 else self.positions[1];
        if (at1 > frame.len or 8 > frame.len - at1) return null;
        std.mem.writeInt(u64, out[at1..][0..8], @bitCast(self.desired_position), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..8]);
        const at2: usize = if (self.wire_len == 0) 44 else self.positions[2];
        if (at2 > frame.len or 8 > frame.len - at2) return null;
        std.mem.writeInt(u64, out[at2..][0..8], @bitCast(self.commanded_position), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..8]);
        const at3: usize = if (self.wire_len == 0) 60 else self.positions[3];
        if (at3 > frame.len or 8 > frame.len - at3) return null;
        std.mem.writeInt(u64, out[at3..][0..8], @bitCast(self.commanded_velocity), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at3..][0..8]);
        const at4: usize = if (self.wire_len == 0) 76 else self.positions[4];
        if (at4 > frame.len or 8 > frame.len - at4) return null;
        std.mem.writeInt(u64, out[at4..][0..8], @bitCast(self.commanded_acceleration), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at4..][0..8]);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn rtCompute(self: RobotClient, selector: u64, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.rtCompute(selector, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn rtValidate(self: RobotClient, selector: u64, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.rtValidate(selector, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [87]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 7;
pub const domain_control_hz: u32 = 1000;
pub const domain_enums = struct {
    pub const FRANKA_MODE_OTHER: i32 = 0;
    pub const FRANKA_MODE_IDLE: i32 = 1;
    pub const FRANKA_MODE_MOVE: i32 = 2;
    pub const FRANKA_MODE_GUIDING: i32 = 3;
    pub const FRANKA_MODE_REFLEX: i32 = 4;
    pub const FRANKA_MODE_RECOVERY: i32 = 6;
    pub const FRANKA_CTRL_JOINT_IMPEDANCE: i32 = 0;
    pub const FRANKA_CTRL_CARTESIAN_IMPEDANCE: i32 = 1;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const FrankaModeCmd = struct {
    pub const magic: i32 = 1464995329;
    pub const wire_bytes: usize = 24;
    robot_mode_req: i32,
    controller_mode: i32,
    error_recovery_flag: i32,
    rt_enforce_flag: i32,
    collision_torque_mnm: i32,

    pub fn sample() FrankaModeCmd {
        return .{
            .robot_mode_req = 2,
            .controller_mode = 0,
            .error_recovery_flag = 1,
            .rt_enforce_flag = 1,
            .collision_torque_mnm = 20000,
        };
    }
    pub fn invalidSample() FrankaModeCmd {
        return .{
            .robot_mode_req = 99,
            .controller_mode = 0,
            .error_recovery_flag = 1,
            .rt_enforce_flag = 1,
            .collision_torque_mnm = 20000,
        };
    }
    pub fn validate(self: FrankaModeCmd) bool {
        if (self.robot_mode_req < 0 or self.robot_mode_req > 6) return false;
        if (self.controller_mode < 0 or self.controller_mode > 3) return false;
        if (self.error_recovery_flag < 0 or self.error_recovery_flag > 1) return false;
        if (self.rt_enforce_flag < 0 or self.rt_enforce_flag > 1) return false;
        if (self.collision_torque_mnm < 1000 or self.collision_torque_mnm > 100000) return false;
        return true;
    }
    pub fn encode(self: FrankaModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.robot_mode_req);
        writeI32Le(out, 8, self.controller_mode);
        writeI32Le(out, 12, self.error_recovery_flag);
        writeI32Le(out, 16, self.rt_enforce_flag);
        writeI32Le(out, 20, self.collision_torque_mnm);
        return 24;
    }
    pub fn decode(data: []const u8) ?FrankaModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FrankaModeCmd{
            .robot_mode_req = readI32Le(data, 4),
            .controller_mode = readI32Le(data, 8),
            .error_recovery_flag = readI32Le(data, 12),
            .rt_enforce_flag = readI32Le(data, 16),
            .collision_torque_mnm = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FrankaJointMotionCmd = struct {
    pub const magic: i32 = 1464995330;
    pub const wire_bytes: usize = 24;
    motion_type_code: i32,
    joint_index: i32,
    pos_q_mrad: i32,
    vel_dq_mrad_s: i32,
    torque_tau_mnm: i32,

    pub fn sample() FrankaJointMotionCmd {
        return .{
            .motion_type_code = 1,
            .joint_index = 2,
            .pos_q_mrad = 450,
            .vel_dq_mrad_s = 600,
            .torque_tau_mnm = 12000,
        };
    }
    pub fn invalidSample() FrankaJointMotionCmd {
        return .{
            .motion_type_code = 25,
            .joint_index = 2,
            .pos_q_mrad = 450,
            .vel_dq_mrad_s = 600,
            .torque_tau_mnm = 12000,
        };
    }
    pub fn validate(self: FrankaJointMotionCmd) bool {
        if (self.motion_type_code < 0 or self.motion_type_code > 3) return false;
        if (self.joint_index < 0 or self.joint_index > 6) return false;
        if (self.pos_q_mrad < -2897 or self.pos_q_mrad > 2897) return false;
        if (self.vel_dq_mrad_s < -2175 or self.vel_dq_mrad_s > 2175) return false;
        if (self.torque_tau_mnm < -87000 or self.torque_tau_mnm > 87000) return false;
        return true;
    }
    pub fn encode(self: FrankaJointMotionCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.motion_type_code);
        writeI32Le(out, 8, self.joint_index);
        writeI32Le(out, 12, self.pos_q_mrad);
        writeI32Le(out, 16, self.vel_dq_mrad_s);
        writeI32Le(out, 20, self.torque_tau_mnm);
        return 24;
    }
    pub fn decode(data: []const u8) ?FrankaJointMotionCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FrankaJointMotionCmd{
            .motion_type_code = readI32Le(data, 4),
            .joint_index = readI32Le(data, 8),
            .pos_q_mrad = readI32Le(data, 12),
            .vel_dq_mrad_s = readI32Le(data, 16),
            .torque_tau_mnm = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FrankaGripperGraspCmd = struct {
    pub const magic: i32 = 1464995331;
    pub const wire_bytes: usize = 24;
    gripper_op_code: i32,
    target_width_um: i32,
    speed_um_s: i32,
    grasp_force_mn: i32,
    eps_outer_um: i32,

    pub fn sample() FrankaGripperGraspCmd {
        return .{
            .gripper_op_code = 2,
            .target_width_um = 40000,
            .speed_um_s = 35000,
            .grasp_force_mn = 25000,
            .eps_outer_um = 2000,
        };
    }
    pub fn invalidSample() FrankaGripperGraspCmd {
        return .{
            .gripper_op_code = 16,
            .target_width_um = 40000,
            .speed_um_s = 35000,
            .grasp_force_mn = 25000,
            .eps_outer_um = 2000,
        };
    }
    pub fn validate(self: FrankaGripperGraspCmd) bool {
        if (self.gripper_op_code < 0 or self.gripper_op_code > 3) return false;
        if (self.target_width_um < 0 or self.target_width_um > 80000) return false;
        if (self.speed_um_s < 1000 or self.speed_um_s > 100000) return false;
        if (self.grasp_force_mn < 1000 or self.grasp_force_mn > 140000) return false;
        if (self.eps_outer_um < 0 or self.eps_outer_um > 10000) return false;
        return true;
    }
    pub fn encode(self: FrankaGripperGraspCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.gripper_op_code);
        writeI32Le(out, 8, self.target_width_um);
        writeI32Le(out, 12, self.speed_um_s);
        writeI32Le(out, 16, self.grasp_force_mn);
        writeI32Le(out, 20, self.eps_outer_um);
        return 24;
    }
    pub fn decode(data: []const u8) ?FrankaGripperGraspCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FrankaGripperGraspCmd{
            .gripper_op_code = readI32Le(data, 4),
            .target_width_um = readI32Le(data, 8),
            .speed_um_s = readI32Le(data, 12),
            .grasp_force_mn = readI32Le(data, 16),
            .eps_outer_um = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FrankaModelTelemetry = struct {
    pub const magic: i32 = 1464995332;
    pub const wire_bytes: usize = 24;
    robot_mode_state: i32,
    control_rate_pct: i32,
    meas_q_mrad: i32,
    ext_tau_mnm: i32,
    contact_flag_mask: i32,

    pub fn sample() FrankaModelTelemetry {
        return .{
            .robot_mode_state = 2,
            .control_rate_pct = 99,
            .meas_q_mrad = 448,
            .ext_tau_mnm = 850,
            .contact_flag_mask = 0,
        };
    }
    pub fn invalidSample() FrankaModelTelemetry {
        return .{
            .robot_mode_state = 99,
            .control_rate_pct = 99,
            .meas_q_mrad = 448,
            .ext_tau_mnm = 850,
            .contact_flag_mask = 0,
        };
    }
    pub fn validate(self: FrankaModelTelemetry) bool {
        if (self.robot_mode_state < 0 or self.robot_mode_state > 6) return false;
        if (self.control_rate_pct < 0 or self.control_rate_pct > 100) return false;
        if (self.meas_q_mrad < -2897 or self.meas_q_mrad > 2897) return false;
        if (self.ext_tau_mnm < -87000 or self.ext_tau_mnm > 87000) return false;
        if (self.contact_flag_mask < 0 or self.contact_flag_mask > 127) return false;
        return true;
    }
    pub fn encode(self: FrankaModelTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.robot_mode_state);
        writeI32Le(out, 8, self.control_rate_pct);
        writeI32Le(out, 12, self.meas_q_mrad);
        writeI32Le(out, 16, self.ext_tau_mnm);
        writeI32Le(out, 20, self.contact_flag_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?FrankaModelTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FrankaModelTelemetry{
            .robot_mode_state = readI32Le(data, 4),
            .control_rate_pct = readI32Le(data, 8),
            .meas_q_mrad = readI32Le(data, 12),
            .ext_tau_mnm = readI32Le(data, 16),
            .contact_flag_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FrankaModeRecoveryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FrankaModeRecoveryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn recoverAndSetCollisionIo(self: *FrankaModeRecoveryClient, cmd: FrankaModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn recoverAndSetCollision(self: *FrankaModeRecoveryClient, cmd: FrankaModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FrankaArmMotionClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FrankaArmMotionClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendRtJointCommandIo(self: *FrankaArmMotionClient, cmd: FrankaJointMotionCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendRtJointCommand(self: *FrankaArmMotionClient, cmd: FrankaJointMotionCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FrankaGripperClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FrankaGripperClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn executeGraspActionIo(self: *FrankaGripperClient, cmd: FrankaGripperGraspCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn executeGraspAction(self: *FrankaGripperClient, cmd: FrankaGripperGraspCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FrankaModelTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FrankaModelTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeRobotStateAndElbowIo(self: *FrankaModelTelemetryClient, cmd: FrankaModelTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeRobotStateAndElbow(self: *FrankaModelTelemetryClient, cmd: FrankaModelTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,",
};
const native_group_chunks = [_][]const u8{
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 9;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "joint1";
pub const mujoco_actuator: []const u8 = "actuator1";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 9;
pub const mujoco_nv: usize = 9;
pub const mujoco_nu: usize = 8;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 59675;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
