/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for kuka. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.kuka.v1";
export const DEFAULT_VERSION: u32 = 131072;
export const DEFAULT_PROFILE_ID: u32 = 1645821729;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 104;
export const WIRE_TYPE_COUNT: i32 = 67;
export const OFFICIAL_RECORD_COUNT: i32 = 67;
export const OFFICIAL_CONSTANT_COUNT: i32 = 76;
export const ROUTE_COUNT: i32 = 3575;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 1850;
export const COMMAND_ROUTE_COUNT: i32 = 1725;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 24;
export const PROFILE_EAC_HEAD_2_0_0: u32 = 1769215551;
export const PROFILE_EAC_1_3_0: u32 = 2434008114;
export const PROFILE_EAC_1_3_1: u32 = 2450785733;
export const PROFILE_EAC_1_4_0: u32 = 2722190991;
export const PROFILE_EAC_1_4_1: u32 = 2705413372;
export const PROFILE_EAC_2_0_0: u32 = 4204571414;
export const PROFILE_FRI_1_11_0: u32 = 2677494039;
export const PROFILE_FRI_1_13_0: u32 = 1234734253;
export const PROFILE_FRI_1_14_0: u32 = 3837293828;
export const PROFILE_FRI_1_15_0: u32 = 3405135787;
export const PROFILE_FRI_1_16_0: u32 = 2389311162;
export const PROFILE_FRI_1_17_0: u32 = 4125476705;
export const PROFILE_FRI_2_5_0: u32 = 513508745;
export const PROFILE_FRI_2_6_0: u32 = 240891340;
export const PROFILE_FRI_2_7_0: u32 = 1956268531;
export const PROFILE_IIQKA_OS2_HUMBLE_1_1_0: u32 = 2919605201;
export const PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0: u32 = 1798136452;
export const PROFILE_IIQKA_OS2_2_0_0: u32 = 1645821729;
export const PROFILE_IIWA_MOVEIT_1_4_0: u32 = 260836321;
export const PROFILE_IIWA_1_1_0: u32 = 2635446719;
export const PROFILE_IIWA_1_2_0: u32 = 3756711566;
export const PROFILE_IIWA_1_2_5: u32 = 3840599661;
export const PROFILE_IIWA_1_3_0: u32 = 1187464053;
export const PROFILE_IIWA_2_3_1: u32 = 51942631;
export const PROFILE_KROSHU_2_0_0_2_0_0: u32 = 2628871860;
export const PROFILE_KROSHU_HUMBLE_1_1_0: u32 = 1551120567;
export const PROFILE_KROSHU_ROLLING_0_9_0: u32 = 2296793338;
export const PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0: u32 = 943347448;
export const PROFILE_KROSHU_0_0_1: u32 = 2108413734;
export const PROFILE_KROSHU_0_0_2: u32 = 2091636115;
export const PROFILE_KROSHU_0_0_3: u32 = 2074858496;
export const PROFILE_KROSHU_0_0_4: u32 = 2192301829;
export const PROFILE_KROSHU_0_0_5: u32 = 2175524210;
export const PROFILE_KROSHU_0_0_6: u32 = 2158746591;
export const PROFILE_KROSHU_0_0_7: u32 = 2141968972;
export const PROFILE_KROSHU_0_9_0: u32 = 2402084634;
export const PROFILE_KROSHU_0_9_1: u32 = 2418862253;
export const PROFILE_KROSHU_0_9_2: u32 = 2368529396;
export const PROFILE_KROSHU_1_0_0: u32 = 1859239526;
export const PROFILE_KROSHU_1_1_0: u32 = 1974411053;
export const PROFILE_KROSHU_2_0_0: u32 = 3283853459;
export const PROFILE_KSS_EKI_2_0_0: u32 = 3967730588;
export const PROFILE_KSS_MXA_2_0_0: u32 = 573768899;
export const PROFILE_KSS_RSI_2_0_0: u32 = 589044077;
export const PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5: u32 = 3816900930;
export const PROFILE_LBR_FOXY_1_1_3: u32 = 2059532327;
export const PROFILE_LBR_FOXY_1_1_5: u32 = 2025977089;
export const PROFILE_LBR_GALACTIC_1_0_0: u32 = 1249361429;
export const PROFILE_LBR_HUMBLE_FRI_1_2_0_0: u32 = 2174109963;
export const PROFILE_LBR_HUMBLE_FRI_1_2_1_0: u32 = 437944420;
export const PROFILE_LBR_HUMBLE_FRI_1_2_1_1: u32 = 454722039;
export const PROFILE_LBR_HUMBLE_FRI_1_2_1_2: u32 = 471499658;
export const PROFILE_LBR_HUMBLE_FRI_1_2_2_0: u32 = 726127297;
export const PROFILE_LBR_HUMBLE_FRI_1_2_2_1: u32 = 709349678;
export const PROFILE_LBR_HUMBLE_FRI_1_2_2_2: u32 = 692572059;
export const PROFILE_LBR_HUMBLE_FRI_1_2_2_3: u32 = 675794440;
export const PROFILE_LBR_HUMBLE_FRI_2_2_0_0: u32 = 3790340246;
export const PROFILE_LBR_HUMBLE_FRI_2_2_1_0: u32 = 3915854365;
export const PROFILE_LBR_HUMBLE_FRI_2_2_1_1: u32 = 3899076746;
export const PROFILE_LBR_HUMBLE_FRI_2_2_1_2: u32 = 3882299127;
export const PROFILE_LBR_HUMBLE_FRI_2_2_2_0: u32 = 943355616;
export const PROFILE_LBR_HUMBLE_FRI_2_2_2_1: u32 = 960133235;
export const PROFILE_LBR_HUMBLE_FRI_2_2_2_2: u32 = 976910854;
export const PROFILE_LBR_HUMBLE_FRI_2_2_2_3: u32 = 993688473;
export const PROFILE_LBR_HUMBLE_1_2_0: u32 = 2269821660;
export const PROFILE_LBR_HUMBLE_1_2_1: u32 = 2286599279;
export const PROFILE_LBR_HUMBLE_1_2_2: u32 = 2303376898;
export const PROFILE_LBR_HUMBLE_1_2_3: u32 = 2320154517;
export const PROFILE_LBR_HUMBLE_1_2_4: u32 = 2202711184;
export const PROFILE_LBR_HUMBLE_1_2_5: u32 = 2219488803;
export const PROFILE_LBR_HUMBLE_1_3_0: u32 = 3995541443;
export const PROFILE_LBR_HUMBLE_1_3_1: u32 = 3978763824;
export const PROFILE_LBR_HUMBLE_1_4_0: u32 = 2246852190;
export const PROFILE_LBR_HUMBLE_1_4_1: u32 = 2263629809;
export const PROFILE_LBR_HUMBLE_1_4_2: u32 = 2213296952;
export const PROFILE_LBR_HUMBLE_1_4_3: u32 = 2230074571;
export const PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0: u32 = 1870294616;
export const PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0: u32 = 105816459;
export const PROFILE_LBR_JAZZY_FRI_1_2_3_0: u32 = 763813541;
export const PROFILE_LBR_JAZZY_FRI_1_2_4_0: u32 = 3345584764;
export const PROFILE_LBR_JAZZY_FRI_1_2_4_1: u32 = 3362362383;
export const PROFILE_LBR_JAZZY_FRI_1_2_4_2: u32 = 3379140002;
export const PROFILE_LBR_JAZZY_FRI_1_2_4_3: u32 = 3395917621;
export const PROFILE_LBR_JAZZY_FRI_1_2_5_0: u32 = 2923872483;
export const PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0: u32 = 3920909543;
export const PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0: u32 = 2569487334;
export const PROFILE_LBR_JAZZY_FRI_2_2_3_0: u32 = 2320831212;
export const PROFILE_LBR_JAZZY_FRI_2_2_4_0: u32 = 4034027285;
export const PROFILE_LBR_JAZZY_FRI_2_2_4_1: u32 = 4017249666;
export const PROFILE_LBR_JAZZY_FRI_2_2_4_2: u32 = 4000472047;
export const PROFILE_LBR_JAZZY_FRI_2_2_4_3: u32 = 3983694428;
export const PROFILE_LBR_JAZZY_FRI_2_2_5_0: u32 = 160772270;
export const PROFILE_LBR_MELODIC_0_0_0: u32 = 3308160899;
export const PROFILE_LBR_NOETIC_0_0_0: u32 = 2698457472;
export const PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1: u32 = 2703669497;
export const PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0: u32 = 3422665589;
export const PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0: u32 = 878580702;
export const PROFILE_YOUBOT_HYDRO_1_1_0: u32 = 1783703798;
export const PROFILE_YOUBOT_INDIGO_1_1_2: u32 = 1277631664;
export const PROFILE_YOUBOT_1_0_0: u32 = 3468441526;
export const PROFILE_YOUBOT_1_1_0: u32 = 3573167293;
export const PROFILE_YOUBOT_1_1_1: u32 = 3556389674;
export const PROFILE_YOUBOT_1_1_2: u32 = 3539612055;
export const PROFILE_YOUBOT_1_1_3: u32 = 3522834436;
export const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST: u32 = 10692987;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS: u32 = 291740885;
export const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION: u32 = 329757886;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_STD_MSGS_MSG_FLOAT64: u32 = 429464344;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY: u32 = 470553110;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE: u32 = 640635596;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
export const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
export const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
export const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083;
export const WIRE_TYPE_STD_MSGS_MSG_UINT8: u32 = 1462880640;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT: u32 = 1481005428;
export const WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE: u32 = 1522127028;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION: u32 = 1634692807;
export const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282;
export const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE: u32 = 1928177903;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST: u32 = 2003436992;
export const WIRE_TYPE_STD_MSGS_MSG_UINT32: u32 = 2004587353;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE: u32 = 2115202616;
export const WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE: u32 = 2124629306;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
export const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000;
export const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST: u32 = 2434480433;
export const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880;
export const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE: u32 = 2777044750;
export const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
export const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY: u32 = 2970347861;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
export const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE: u32 = 3079258384;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST: u32 = 3404056546;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST: u32 = 3411689724;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION: u32 = 3590859424;
export const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE: u32 = 3591148025;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST: u32 = 3595526178;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
export const WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES: u32 = 3962115201;
export const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
export const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE: u32 = 4274181070;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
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
export const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO: i32 = 3;
export const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT: i32 = 1;
export const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO: i32 = 4;
export const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT: i32 = 2;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT: i32 = 3;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL: i32 = 5;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT: i32 = 4;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL: i32 = 1;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS: i32 = 2;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS: i32 = 1;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1: i32 = 1;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2: i32 = 2;
export const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED: i32 = 0;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: i32 = 3;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: i32 = 4;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: i32 = 2;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: i32 = 1;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN: i32 = 0;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING: i32 = 13;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP: i32 = 11;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING: i32 = 10;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING: i32 = 14;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING: i32 = 15;
export const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN: i32 = 12;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: i32 = 3;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN: i32 = 7;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR: i32 = 99;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE: i32 = 98;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS: i32 = 97;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: i32 = 2;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: i32 = 1;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE: i32 = 0;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: i32 = 4;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY: i32 = 8;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN: i32 = 6;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR: i32 = 32;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE: i32 = 31;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS: i32 = 30;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR: i32 = 22;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE: i32 = 21;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS: i32 = 20;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR: i32 = 12;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE: i32 = 11;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS: i32 = 10;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR: i32 = 42;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE: i32 = 41;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS: i32 = 40;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR: i32 = 62;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE: i32 = 61;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS: i32 = 60;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR: i32 = 52;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE: i32 = 51;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS: i32 = 50;
export const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: i32 = 5;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,";
        case 1: return ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/eac/MotionStateExternal,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 2; ++i) if (officialRecordChunk(i).includes(needle)) return true;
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
    return "";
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

@external("uwvm_ros_v2.platform_extension.kuka.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.kuka.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [1, 1, 1, 1, 1, 1, 1, 1, 1];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1, 1, 1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 1, 1, 1, 1, 1, 0, 1];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00];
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
    private positions: StaticArray<i32> = new StaticArray<i32>(4);
    cycle_time: u8 = <u8>0;
    drives_powered: bool = <bool>false;
    guard_stop: bool = <bool>false;
    operation_mode: u8 = <u8>0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.cycle_time = <u8>(2);
        rec.drives_powered = true;
        rec.guard_stop = false;
        rec.operation_mode = <u8>(3);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 1, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.cycle_time = <u8>lastProjectedBits;
        if (!projectBits(data, 1, 2, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.drives_powered = (lastProjectedBits != 0);
        if (!projectBits(data, 1, 4, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.guard_stop = (lastProjectedBits != 0);
        if (!projectBits(data, 1, 7, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.operation_mode = <u8>lastProjectedBits;
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 5;
        out[at0] = <u8>this.cycle_time;
        const at1 = frame ? this.positions[1] : 6;
        out[at1] = this.drives_powered ? 1 : 0;
        const at2 = frame ? this.positions[2] : 8;
        out[at2] = this.guard_stop ? 1 : 0;
        const at3 = frame ? this.positions[3] : 11;
        out[at3] = <u8>this.operation_mode;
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
export const KUKA_FRI_SESSION_IDLE: i32 = 1;
export const KUKA_FRI_MONITORING_READY: i32 = 2;
export const KUKA_FRI_COMMANDING_WAIT: i32 = 3;
export const KUKA_FRI_COMMANDING_ACTIVE: i32 = 4;
export const KUKA_CTRL_POSITION: i32 = 10;
export const KUKA_CTRL_JOINT_IMPEDANCE: i32 = 20;
export const KUKA_SAFETY_NORMAL: i32 = 0;
export const KUKA_DRIVES_ENABLE: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class KukaFriSessionModeCmd {
    static readonly MAGIC: i32 = 1464996097;
    sessionStateReq: i32 = 4;
    ctrlModeCode: i32 = 20;
    drivesEnableBit: i32 = 1;
    safetyAckBit: i32 = 1;
    sampleRateMs: i32 = 1;
    static sample(): KukaFriSessionModeCmd { return new KukaFriSessionModeCmd(); }
    validate(): bool {
        if (this.sessionStateReq < 1 || this.sessionStateReq > 5) return false;
        if (this.ctrlModeCode < 10 || this.ctrlModeCode > 30) return false;
        if (this.drivesEnableBit < 0 || this.drivesEnableBit > 1) return false;
        if (this.safetyAckBit < 0 || this.safetyAckBit > 1) return false;
        if (this.sampleRateMs < 1 || this.sampleRateMs > 20) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, KukaFriSessionModeCmd.MAGIC);
        writeI32Le(out, 4, this.sessionStateReq);
        writeI32Le(out, 8, this.ctrlModeCode);
        writeI32Le(out, 12, this.drivesEnableBit);
        writeI32Le(out, 16, this.safetyAckBit);
        writeI32Le(out, 20, this.sampleRateMs);
        return 24;
    }
    static decode(data: Uint8Array): KukaFriSessionModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != KukaFriSessionModeCmd.MAGIC) return null;
        const r = new KukaFriSessionModeCmd();
        r.sessionStateReq = readI32Le(data, 4);
        r.ctrlModeCode = readI32Le(data, 8);
        r.drivesEnableBit = readI32Le(data, 12);
        r.safetyAckBit = readI32Le(data, 16);
        r.sampleRateMs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class KukaFriJointTorqueCmd {
    static readonly MAGIC: i32 = 1464996098;
    axisIndex: i32 = 3;
    posQMrad: i32 = 500;
    stiffnessNmRad: i32 = 450;
    dampingPermille: i32 = 700;
    torqueOverlayMnm: i32 = 8000;
    static sample(): KukaFriJointTorqueCmd { return new KukaFriJointTorqueCmd(); }
    validate(): bool {
        if (this.axisIndex < 0 || this.axisIndex > 6) return false;
        if (this.posQMrad < -2967 || this.posQMrad > 2967) return false;
        if (this.stiffnessNmRad < 0 || this.stiffnessNmRad > 3000) return false;
        if (this.dampingPermille < 0 || this.dampingPermille > 1000) return false;
        if (this.torqueOverlayMnm < -176000 || this.torqueOverlayMnm > 176000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, KukaFriJointTorqueCmd.MAGIC);
        writeI32Le(out, 4, this.axisIndex);
        writeI32Le(out, 8, this.posQMrad);
        writeI32Le(out, 12, this.stiffnessNmRad);
        writeI32Le(out, 16, this.dampingPermille);
        writeI32Le(out, 20, this.torqueOverlayMnm);
        return 24;
    }
    static decode(data: Uint8Array): KukaFriJointTorqueCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != KukaFriJointTorqueCmd.MAGIC) return null;
        const r = new KukaFriJointTorqueCmd();
        r.axisIndex = readI32Le(data, 4);
        r.posQMrad = readI32Le(data, 8);
        r.stiffnessNmRad = readI32Le(data, 12);
        r.dampingPermille = readI32Le(data, 16);
        r.torqueOverlayMnm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class KukaRsiCartesianCmd {
    static readonly MAGIC: i32 = 1464996099;
    rsiFrameId: i32 = 42;
    dxUm: i32 = 1200;
    dyUm: i32 = -500;
    dzUm: i32 = 800;
    krcDoutMask: i32 = 1;
    static sample(): KukaRsiCartesianCmd { return new KukaRsiCartesianCmd(); }
    validate(): bool {
        if (this.rsiFrameId < 1 || this.rsiFrameId > 99999) return false;
        if (this.dxUm < -50000 || this.dxUm > 50000) return false;
        if (this.dyUm < -50000 || this.dyUm > 50000) return false;
        if (this.dzUm < -50000 || this.dzUm > 50000) return false;
        if (this.krcDoutMask < 0 || this.krcDoutMask > 255) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, KukaRsiCartesianCmd.MAGIC);
        writeI32Le(out, 4, this.rsiFrameId);
        writeI32Le(out, 8, this.dxUm);
        writeI32Le(out, 12, this.dyUm);
        writeI32Le(out, 16, this.dzUm);
        writeI32Le(out, 20, this.krcDoutMask);
        return 24;
    }
    static decode(data: Uint8Array): KukaRsiCartesianCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != KukaRsiCartesianCmd.MAGIC) return null;
        const r = new KukaRsiCartesianCmd();
        r.rsiFrameId = readI32Le(data, 4);
        r.dxUm = readI32Le(data, 8);
        r.dyUm = readI32Le(data, 12);
        r.dzUm = readI32Le(data, 16);
        r.krcDoutMask = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class KukaFriMonitorTelemetry {
    static readonly MAGIC: i32 = 1464996100;
    sessionStateCode: i32 = 4;
    trackingPerfPct: i32 = 98;
    measQMrad: i32 = 499;
    extTauMnm: i32 = 650;
    kssDrivesOnBit: i32 = 1;
    static sample(): KukaFriMonitorTelemetry { return new KukaFriMonitorTelemetry(); }
    validate(): bool {
        if (this.sessionStateCode < 1 || this.sessionStateCode > 5) return false;
        if (this.trackingPerfPct < 0 || this.trackingPerfPct > 100) return false;
        if (this.measQMrad < -2967 || this.measQMrad > 2967) return false;
        if (this.extTauMnm < -176000 || this.extTauMnm > 176000) return false;
        if (this.kssDrivesOnBit < 0 || this.kssDrivesOnBit > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, KukaFriMonitorTelemetry.MAGIC);
        writeI32Le(out, 4, this.sessionStateCode);
        writeI32Le(out, 8, this.trackingPerfPct);
        writeI32Le(out, 12, this.measQMrad);
        writeI32Le(out, 16, this.extTauMnm);
        writeI32Le(out, 20, this.kssDrivesOnBit);
        return 24;
    }
    static decode(data: Uint8Array): KukaFriMonitorTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != KukaFriMonitorTelemetry.MAGIC) return null;
        const r = new KukaFriMonitorTelemetry();
        r.sessionStateCode = readI32Le(data, 4);
        r.trackingPerfPct = readI32Le(data, 8);
        r.measQMrad = readI32Le(data, 12);
        r.extTauMnm = readI32Le(data, 16);
        r.kssDrivesOnBit = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class KukaFriSessionClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    configureFriSessionModeIo(cmd: KukaFriSessionModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    configureFriSessionMode(cmd: KukaFriSessionModeCmd, dst: Uint8Array): i32 {
        const r = this.configureFriSessionModeIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class KukaFriJointOverlayClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendFriJointImpedanceCmdIo(cmd: KukaFriJointTorqueCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendFriJointImpedanceCmd(cmd: KukaFriJointTorqueCmd, dst: Uint8Array): i32 {
        const r = this.sendFriJointImpedanceCmdIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class KukaRsiCartesianIoClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendRsiCartesianCorrIo(cmd: KukaRsiCartesianCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendRsiCartesianCorr(cmd: KukaRsiCartesianCmd, dst: Uint8Array): i32 {
        const r = this.sendRsiCartesianCorrIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class KukaFriMonitorClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    readKssAndFriTelemetryIo(cmd: KukaFriMonitorTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    readKssAndFriTelemetry(cmd: KukaFriMonitorTelemetry, dst: Uint8Array): i32 {
        const r = this.readKssAndFriTelemetryIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 7;
export const MUJOCO_NV: i32 = 7;
export const MUJOCO_NU: i32 = 7;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",vendor_native,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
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
