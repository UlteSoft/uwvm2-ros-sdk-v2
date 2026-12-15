//! Complete kuka Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.kuka.v1";
pub const default_version: u32 = 131072;
pub const default_profile_id: u32 = 1645821729;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 67;
pub const profile_count: usize = 104;
pub const official_record_count: usize = 67;
pub const official_constant_count: usize = 76;
pub const route_count: usize = 3575;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 1850;
pub const command_route_count: usize = 1725;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 24;

pub const profiles = struct {
    pub const PROFILE_EAC_HEAD_2_0_0: u32 = 1769215551;
    pub const PROFILE_EAC_1_3_0: u32 = 2434008114;
    pub const PROFILE_EAC_1_3_1: u32 = 2450785733;
    pub const PROFILE_EAC_1_4_0: u32 = 2722190991;
    pub const PROFILE_EAC_1_4_1: u32 = 2705413372;
    pub const PROFILE_EAC_2_0_0: u32 = 4204571414;
    pub const PROFILE_FRI_1_11_0: u32 = 2677494039;
    pub const PROFILE_FRI_1_13_0: u32 = 1234734253;
    pub const PROFILE_FRI_1_14_0: u32 = 3837293828;
    pub const PROFILE_FRI_1_15_0: u32 = 3405135787;
    pub const PROFILE_FRI_1_16_0: u32 = 2389311162;
    pub const PROFILE_FRI_1_17_0: u32 = 4125476705;
    pub const PROFILE_FRI_2_5_0: u32 = 513508745;
    pub const PROFILE_FRI_2_6_0: u32 = 240891340;
    pub const PROFILE_FRI_2_7_0: u32 = 1956268531;
    pub const PROFILE_IIQKA_OS2_HUMBLE_1_1_0: u32 = 2919605201;
    pub const PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0: u32 = 1798136452;
    pub const PROFILE_IIQKA_OS2_2_0_0: u32 = 1645821729;
    pub const PROFILE_IIWA_MOVEIT_1_4_0: u32 = 260836321;
    pub const PROFILE_IIWA_1_1_0: u32 = 2635446719;
    pub const PROFILE_IIWA_1_2_0: u32 = 3756711566;
    pub const PROFILE_IIWA_1_2_5: u32 = 3840599661;
    pub const PROFILE_IIWA_1_3_0: u32 = 1187464053;
    pub const PROFILE_IIWA_2_3_1: u32 = 51942631;
    pub const PROFILE_KROSHU_2_0_0_2_0_0: u32 = 2628871860;
    pub const PROFILE_KROSHU_HUMBLE_1_1_0: u32 = 1551120567;
    pub const PROFILE_KROSHU_ROLLING_0_9_0: u32 = 2296793338;
    pub const PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0: u32 = 943347448;
    pub const PROFILE_KROSHU_0_0_1: u32 = 2108413734;
    pub const PROFILE_KROSHU_0_0_2: u32 = 2091636115;
    pub const PROFILE_KROSHU_0_0_3: u32 = 2074858496;
    pub const PROFILE_KROSHU_0_0_4: u32 = 2192301829;
    pub const PROFILE_KROSHU_0_0_5: u32 = 2175524210;
    pub const PROFILE_KROSHU_0_0_6: u32 = 2158746591;
    pub const PROFILE_KROSHU_0_0_7: u32 = 2141968972;
    pub const PROFILE_KROSHU_0_9_0: u32 = 2402084634;
    pub const PROFILE_KROSHU_0_9_1: u32 = 2418862253;
    pub const PROFILE_KROSHU_0_9_2: u32 = 2368529396;
    pub const PROFILE_KROSHU_1_0_0: u32 = 1859239526;
    pub const PROFILE_KROSHU_1_1_0: u32 = 1974411053;
    pub const PROFILE_KROSHU_2_0_0: u32 = 3283853459;
    pub const PROFILE_KSS_EKI_2_0_0: u32 = 3967730588;
    pub const PROFILE_KSS_MXA_2_0_0: u32 = 573768899;
    pub const PROFILE_KSS_RSI_2_0_0: u32 = 589044077;
    pub const PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5: u32 = 3816900930;
    pub const PROFILE_LBR_FOXY_1_1_3: u32 = 2059532327;
    pub const PROFILE_LBR_FOXY_1_1_5: u32 = 2025977089;
    pub const PROFILE_LBR_GALACTIC_1_0_0: u32 = 1249361429;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_0_0: u32 = 2174109963;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_0: u32 = 437944420;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_1: u32 = 454722039;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_2: u32 = 471499658;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_0: u32 = 726127297;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_1: u32 = 709349678;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_2: u32 = 692572059;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_3: u32 = 675794440;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_0_0: u32 = 3790340246;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_0: u32 = 3915854365;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_1: u32 = 3899076746;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_2: u32 = 3882299127;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_0: u32 = 943355616;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_1: u32 = 960133235;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_2: u32 = 976910854;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_3: u32 = 993688473;
    pub const PROFILE_LBR_HUMBLE_1_2_0: u32 = 2269821660;
    pub const PROFILE_LBR_HUMBLE_1_2_1: u32 = 2286599279;
    pub const PROFILE_LBR_HUMBLE_1_2_2: u32 = 2303376898;
    pub const PROFILE_LBR_HUMBLE_1_2_3: u32 = 2320154517;
    pub const PROFILE_LBR_HUMBLE_1_2_4: u32 = 2202711184;
    pub const PROFILE_LBR_HUMBLE_1_2_5: u32 = 2219488803;
    pub const PROFILE_LBR_HUMBLE_1_3_0: u32 = 3995541443;
    pub const PROFILE_LBR_HUMBLE_1_3_1: u32 = 3978763824;
    pub const PROFILE_LBR_HUMBLE_1_4_0: u32 = 2246852190;
    pub const PROFILE_LBR_HUMBLE_1_4_1: u32 = 2263629809;
    pub const PROFILE_LBR_HUMBLE_1_4_2: u32 = 2213296952;
    pub const PROFILE_LBR_HUMBLE_1_4_3: u32 = 2230074571;
    pub const PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0: u32 = 1870294616;
    pub const PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0: u32 = 105816459;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_3_0: u32 = 763813541;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_0: u32 = 3345584764;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_1: u32 = 3362362383;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_2: u32 = 3379140002;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_3: u32 = 3395917621;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_5_0: u32 = 2923872483;
    pub const PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0: u32 = 3920909543;
    pub const PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0: u32 = 2569487334;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_3_0: u32 = 2320831212;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_0: u32 = 4034027285;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_1: u32 = 4017249666;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_2: u32 = 4000472047;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_3: u32 = 3983694428;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_5_0: u32 = 160772270;
    pub const PROFILE_LBR_MELODIC_0_0_0: u32 = 3308160899;
    pub const PROFILE_LBR_NOETIC_0_0_0: u32 = 2698457472;
    pub const PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1: u32 = 2703669497;
    pub const PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0: u32 = 3422665589;
    pub const PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0: u32 = 878580702;
    pub const PROFILE_YOUBOT_HYDRO_1_1_0: u32 = 1783703798;
    pub const PROFILE_YOUBOT_INDIGO_1_1_2: u32 = 1277631664;
    pub const PROFILE_YOUBOT_1_0_0: u32 = 3468441526;
    pub const PROFILE_YOUBOT_1_1_0: u32 = 3573167293;
    pub const PROFILE_YOUBOT_1_1_1: u32 = 3556389674;
    pub const PROFILE_YOUBOT_1_1_2: u32 = 3539612055;
    pub const PROFILE_YOUBOT_1_1_3: u32 = 3522834436;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST: u32 = 10692987;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS: u32 = 291740885;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION: u32 = 329757886;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64: u32 = 429464344;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY: u32 = 470553110;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE: u32 = 640635596;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083;
    pub const WIRE_TYPE_STD_MSGS_MSG_UINT8: u32 = 1462880640;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT: u32 = 1481005428;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE: u32 = 1522127028;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION: u32 = 1634692807;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE: u32 = 1928177903;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST: u32 = 2003436992;
    pub const WIRE_TYPE_STD_MSGS_MSG_UINT32: u32 = 2004587353;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE: u32 = 2115202616;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE: u32 = 2124629306;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST: u32 = 2434480433;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE: u32 = 2777044750;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY: u32 = 2970347861;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE: u32 = 3079258384;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST: u32 = 3404056546;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST: u32 = 3411689724;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION: u32 = 3590859424;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE: u32 = 3591148025;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST: u32 = 3595526178;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES: u32 = 3962115201;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE: u32 = 4274181070;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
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
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO: i32 = 3;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT: i32 = 1;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO: i32 = 4;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT: i32 = 2;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT: i32 = 3;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL: i32 = 5;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT: i32 = 4;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL: i32 = 1;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS: i32 = 2;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS: i32 = 1;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1: i32 = 1;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2: i32 = 2;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED: i32 = 0;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: i32 = 3;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: i32 = 4;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: i32 = 2;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: i32 = 1;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN: i32 = 0;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING: i32 = 13;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP: i32 = 11;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING: i32 = 10;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING: i32 = 14;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING: i32 = 15;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN: i32 = 12;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: i32 = 3;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN: i32 = 7;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR: i32 = 99;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE: i32 = 98;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS: i32 = 97;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: i32 = 2;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: i32 = 1;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE: i32 = 0;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: i32 = 4;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY: i32 = 8;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN: i32 = 6;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR: i32 = 32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE: i32 = 31;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS: i32 = 30;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR: i32 = 22;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE: i32 = 21;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS: i32 = 20;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR: i32 = 12;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE: i32 = 11;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS: i32 = 10;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR: i32 = 42;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE: i32 = 41;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS: i32 = 40;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR: i32 = 62;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE: i32 = 61;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS: i32 = 60;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR: i32 = 52;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE: i32 = 51;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS: i32 = 50;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: i32 = 5;
};

const official_record_chunks = [_][]const u8{
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
    ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
};
const route_chunks = [_][]const u8{
    ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
};
const feedback_route_chunks = [_][]const u8{
    ",/eac/MotionStateExternal,",
};
const command_route_chunks = [_][]const u8{
    ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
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
    _ = type_id; return null;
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
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.kuka.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 1 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 1 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00 };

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
    wire: [16]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    cycle_time: u8,
    drives_powered: bool,
    guard_stop: bool,
    operation_mode: u8,

    pub fn sample() ObservationRecord {
        return .{
            .cycle_time = 2,
            .drives_powered = true,
            .guard_stop = false,
            .operation_mode = 3,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 1, 0 }, .{ 2, 0 }, .{ 4, 0 }, .{ 7, 0 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [16]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .cycle_time = @as(u8, @truncate(bits[0])),
            .drives_powered = (bits[1] != 0),
            .guard_stop = (bits[2] != 0),
            .operation_mode = @as(u8, @truncate(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 5 else self.positions[0];
        if (at0 > frame.len or 1 > frame.len - at0) return null;
        out[at0] = self.cycle_time;
        const at1: usize = if (self.wire_len == 0) 6 else self.positions[1];
        if (at1 > frame.len or 1 > frame.len - at1) return null;
        out[at1] = if (self.drives_powered) 1 else 0;
        const at2: usize = if (self.wire_len == 0) 8 else self.positions[2];
        if (at2 > frame.len or 1 > frame.len - at2) return null;
        out[at2] = if (self.guard_stop) 1 else 0;
        const at3: usize = if (self.wire_len == 0) 11 else self.positions[3];
        if (at3 > frame.len or 1 > frame.len - at3) return null;
        out[at3] = self.operation_mode;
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
        var raw: [16]u8 = undefined;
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
    pub const KUKA_FRI_SESSION_IDLE: i32 = 1;
    pub const KUKA_FRI_MONITORING_READY: i32 = 2;
    pub const KUKA_FRI_COMMANDING_WAIT: i32 = 3;
    pub const KUKA_FRI_COMMANDING_ACTIVE: i32 = 4;
    pub const KUKA_CTRL_POSITION: i32 = 10;
    pub const KUKA_CTRL_JOINT_IMPEDANCE: i32 = 20;
    pub const KUKA_SAFETY_NORMAL: i32 = 0;
    pub const KUKA_DRIVES_ENABLE: i32 = 1;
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

pub const KukaFriSessionModeCmd = struct {
    pub const magic: i32 = 1464996097;
    pub const wire_bytes: usize = 24;
    session_state_req: i32,
    ctrl_mode_code: i32,
    drives_enable_bit: i32,
    safety_ack_bit: i32,
    sample_rate_ms: i32,

    pub fn sample() KukaFriSessionModeCmd {
        return .{
            .session_state_req = 4,
            .ctrl_mode_code = 20,
            .drives_enable_bit = 1,
            .safety_ack_bit = 1,
            .sample_rate_ms = 1,
        };
    }
    pub fn invalidSample() KukaFriSessionModeCmd {
        return .{
            .session_state_req = 88,
            .ctrl_mode_code = 20,
            .drives_enable_bit = 1,
            .safety_ack_bit = 1,
            .sample_rate_ms = 1,
        };
    }
    pub fn validate(self: KukaFriSessionModeCmd) bool {
        if (self.session_state_req < 1 or self.session_state_req > 5) return false;
        if (self.ctrl_mode_code < 10 or self.ctrl_mode_code > 30) return false;
        if (self.drives_enable_bit < 0 or self.drives_enable_bit > 1) return false;
        if (self.safety_ack_bit < 0 or self.safety_ack_bit > 1) return false;
        if (self.sample_rate_ms < 1 or self.sample_rate_ms > 20) return false;
        return true;
    }
    pub fn encode(self: KukaFriSessionModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.session_state_req);
        writeI32Le(out, 8, self.ctrl_mode_code);
        writeI32Le(out, 12, self.drives_enable_bit);
        writeI32Le(out, 16, self.safety_ack_bit);
        writeI32Le(out, 20, self.sample_rate_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?KukaFriSessionModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = KukaFriSessionModeCmd{
            .session_state_req = readI32Le(data, 4),
            .ctrl_mode_code = readI32Le(data, 8),
            .drives_enable_bit = readI32Le(data, 12),
            .safety_ack_bit = readI32Le(data, 16),
            .sample_rate_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const KukaFriJointTorqueCmd = struct {
    pub const magic: i32 = 1464996098;
    pub const wire_bytes: usize = 24;
    axis_index: i32,
    pos_q_mrad: i32,
    stiffness_nm_rad: i32,
    damping_permille: i32,
    torque_overlay_mnm: i32,

    pub fn sample() KukaFriJointTorqueCmd {
        return .{
            .axis_index = 3,
            .pos_q_mrad = 500,
            .stiffness_nm_rad = 450,
            .damping_permille = 700,
            .torque_overlay_mnm = 8000,
        };
    }
    pub fn invalidSample() KukaFriJointTorqueCmd {
        return .{
            .axis_index = 18,
            .pos_q_mrad = 500,
            .stiffness_nm_rad = 450,
            .damping_permille = 700,
            .torque_overlay_mnm = 8000,
        };
    }
    pub fn validate(self: KukaFriJointTorqueCmd) bool {
        if (self.axis_index < 0 or self.axis_index > 6) return false;
        if (self.pos_q_mrad < -2967 or self.pos_q_mrad > 2967) return false;
        if (self.stiffness_nm_rad < 0 or self.stiffness_nm_rad > 3000) return false;
        if (self.damping_permille < 0 or self.damping_permille > 1000) return false;
        if (self.torque_overlay_mnm < -176000 or self.torque_overlay_mnm > 176000) return false;
        return true;
    }
    pub fn encode(self: KukaFriJointTorqueCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.axis_index);
        writeI32Le(out, 8, self.pos_q_mrad);
        writeI32Le(out, 12, self.stiffness_nm_rad);
        writeI32Le(out, 16, self.damping_permille);
        writeI32Le(out, 20, self.torque_overlay_mnm);
        return 24;
    }
    pub fn decode(data: []const u8) ?KukaFriJointTorqueCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = KukaFriJointTorqueCmd{
            .axis_index = readI32Le(data, 4),
            .pos_q_mrad = readI32Le(data, 8),
            .stiffness_nm_rad = readI32Le(data, 12),
            .damping_permille = readI32Le(data, 16),
            .torque_overlay_mnm = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const KukaRsiCartesianCmd = struct {
    pub const magic: i32 = 1464996099;
    pub const wire_bytes: usize = 24;
    rsi_frame_id: i32,
    dx_um: i32,
    dy_um: i32,
    dz_um: i32,
    krc_dout_mask: i32,

    pub fn sample() KukaRsiCartesianCmd {
        return .{
            .rsi_frame_id = 42,
            .dx_um = 1200,
            .dy_um = -500,
            .dz_um = 800,
            .krc_dout_mask = 1,
        };
    }
    pub fn invalidSample() KukaRsiCartesianCmd {
        return .{
            .rsi_frame_id = -3,
            .dx_um = 1200,
            .dy_um = -500,
            .dz_um = 800,
            .krc_dout_mask = 1,
        };
    }
    pub fn validate(self: KukaRsiCartesianCmd) bool {
        if (self.rsi_frame_id < 1 or self.rsi_frame_id > 99999) return false;
        if (self.dx_um < -50000 or self.dx_um > 50000) return false;
        if (self.dy_um < -50000 or self.dy_um > 50000) return false;
        if (self.dz_um < -50000 or self.dz_um > 50000) return false;
        if (self.krc_dout_mask < 0 or self.krc_dout_mask > 255) return false;
        return true;
    }
    pub fn encode(self: KukaRsiCartesianCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.rsi_frame_id);
        writeI32Le(out, 8, self.dx_um);
        writeI32Le(out, 12, self.dy_um);
        writeI32Le(out, 16, self.dz_um);
        writeI32Le(out, 20, self.krc_dout_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?KukaRsiCartesianCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = KukaRsiCartesianCmd{
            .rsi_frame_id = readI32Le(data, 4),
            .dx_um = readI32Le(data, 8),
            .dy_um = readI32Le(data, 12),
            .dz_um = readI32Le(data, 16),
            .krc_dout_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const KukaFriMonitorTelemetry = struct {
    pub const magic: i32 = 1464996100;
    pub const wire_bytes: usize = 24;
    session_state_code: i32,
    tracking_perf_pct: i32,
    meas_q_mrad: i32,
    ext_tau_mnm: i32,
    kss_drives_on_bit: i32,

    pub fn sample() KukaFriMonitorTelemetry {
        return .{
            .session_state_code = 4,
            .tracking_perf_pct = 98,
            .meas_q_mrad = 499,
            .ext_tau_mnm = 650,
            .kss_drives_on_bit = 1,
        };
    }
    pub fn invalidSample() KukaFriMonitorTelemetry {
        return .{
            .session_state_code = 77,
            .tracking_perf_pct = 98,
            .meas_q_mrad = 499,
            .ext_tau_mnm = 650,
            .kss_drives_on_bit = 1,
        };
    }
    pub fn validate(self: KukaFriMonitorTelemetry) bool {
        if (self.session_state_code < 1 or self.session_state_code > 5) return false;
        if (self.tracking_perf_pct < 0 or self.tracking_perf_pct > 100) return false;
        if (self.meas_q_mrad < -2967 or self.meas_q_mrad > 2967) return false;
        if (self.ext_tau_mnm < -176000 or self.ext_tau_mnm > 176000) return false;
        if (self.kss_drives_on_bit < 0 or self.kss_drives_on_bit > 1) return false;
        return true;
    }
    pub fn encode(self: KukaFriMonitorTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.session_state_code);
        writeI32Le(out, 8, self.tracking_perf_pct);
        writeI32Le(out, 12, self.meas_q_mrad);
        writeI32Le(out, 16, self.ext_tau_mnm);
        writeI32Le(out, 20, self.kss_drives_on_bit);
        return 24;
    }
    pub fn decode(data: []const u8) ?KukaFriMonitorTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = KukaFriMonitorTelemetry{
            .session_state_code = readI32Le(data, 4),
            .tracking_perf_pct = readI32Le(data, 8),
            .meas_q_mrad = readI32Le(data, 12),
            .ext_tau_mnm = readI32Le(data, 16),
            .kss_drives_on_bit = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const KukaFriSessionClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) KukaFriSessionClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn configureFriSessionModeIo(self: *KukaFriSessionClient, cmd: KukaFriSessionModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn configureFriSessionMode(self: *KukaFriSessionClient, cmd: KukaFriSessionModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const KukaFriJointOverlayClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) KukaFriJointOverlayClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendFriJointImpedanceCmdIo(self: *KukaFriJointOverlayClient, cmd: KukaFriJointTorqueCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendFriJointImpedanceCmd(self: *KukaFriJointOverlayClient, cmd: KukaFriJointTorqueCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const KukaRsiCartesianIoClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) KukaRsiCartesianIoClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendRsiCartesianCorrIo(self: *KukaRsiCartesianIoClient, cmd: KukaRsiCartesianCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendRsiCartesianCorr(self: *KukaRsiCartesianIoClient, cmd: KukaRsiCartesianCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const KukaFriMonitorClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) KukaFriMonitorClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn readKssAndFriTelemetryIo(self: *KukaFriMonitorClient, cmd: KukaFriMonitorTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn readKssAndFriTelemetry(self: *KukaFriMonitorClient, cmd: KukaFriMonitorTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
};
const native_group_chunks = [_][]const u8{
    ",vendor_native,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 1;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "joint1";
pub const mujoco_actuator: []const u8 = "actuator1";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 7;
pub const mujoco_nv: usize = 7;
pub const mujoco_nu: usize = 7;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -6819;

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
