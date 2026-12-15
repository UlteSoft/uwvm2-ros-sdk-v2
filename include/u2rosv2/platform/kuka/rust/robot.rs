//! Complete kuka Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.kuka.v1";
pub const DEFAULT_VERSION: u32 = 131072u32;
pub const DEFAULT_PROFILE_ID: u32 = 1645821729u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 67;
pub const PROFILE_COUNT: usize = 104;
pub const OFFICIAL_RECORD_COUNT: usize = 67;
pub const OFFICIAL_CONSTANT_COUNT: usize = 76;
pub const ROUTE_COUNT: usize = 3575;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 1850;
pub const COMMAND_ROUTE_COUNT: usize = 1725;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 24;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_EAC_HEAD_2_0_0: u32 = 1769215551u32;
    pub const PROFILE_EAC_1_3_0: u32 = 2434008114u32;
    pub const PROFILE_EAC_1_3_1: u32 = 2450785733u32;
    pub const PROFILE_EAC_1_4_0: u32 = 2722190991u32;
    pub const PROFILE_EAC_1_4_1: u32 = 2705413372u32;
    pub const PROFILE_EAC_2_0_0: u32 = 4204571414u32;
    pub const PROFILE_FRI_1_11_0: u32 = 2677494039u32;
    pub const PROFILE_FRI_1_13_0: u32 = 1234734253u32;
    pub const PROFILE_FRI_1_14_0: u32 = 3837293828u32;
    pub const PROFILE_FRI_1_15_0: u32 = 3405135787u32;
    pub const PROFILE_FRI_1_16_0: u32 = 2389311162u32;
    pub const PROFILE_FRI_1_17_0: u32 = 4125476705u32;
    pub const PROFILE_FRI_2_5_0: u32 = 513508745u32;
    pub const PROFILE_FRI_2_6_0: u32 = 240891340u32;
    pub const PROFILE_FRI_2_7_0: u32 = 1956268531u32;
    pub const PROFILE_IIQKA_OS2_HUMBLE_1_1_0: u32 = 2919605201u32;
    pub const PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0: u32 = 1798136452u32;
    pub const PROFILE_IIQKA_OS2_2_0_0: u32 = 1645821729u32;
    pub const PROFILE_IIWA_MOVEIT_1_4_0: u32 = 260836321u32;
    pub const PROFILE_IIWA_1_1_0: u32 = 2635446719u32;
    pub const PROFILE_IIWA_1_2_0: u32 = 3756711566u32;
    pub const PROFILE_IIWA_1_2_5: u32 = 3840599661u32;
    pub const PROFILE_IIWA_1_3_0: u32 = 1187464053u32;
    pub const PROFILE_IIWA_2_3_1: u32 = 51942631u32;
    pub const PROFILE_KROSHU_2_0_0_2_0_0: u32 = 2628871860u32;
    pub const PROFILE_KROSHU_HUMBLE_1_1_0: u32 = 1551120567u32;
    pub const PROFILE_KROSHU_ROLLING_0_9_0: u32 = 2296793338u32;
    pub const PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0: u32 = 943347448u32;
    pub const PROFILE_KROSHU_0_0_1: u32 = 2108413734u32;
    pub const PROFILE_KROSHU_0_0_2: u32 = 2091636115u32;
    pub const PROFILE_KROSHU_0_0_3: u32 = 2074858496u32;
    pub const PROFILE_KROSHU_0_0_4: u32 = 2192301829u32;
    pub const PROFILE_KROSHU_0_0_5: u32 = 2175524210u32;
    pub const PROFILE_KROSHU_0_0_6: u32 = 2158746591u32;
    pub const PROFILE_KROSHU_0_0_7: u32 = 2141968972u32;
    pub const PROFILE_KROSHU_0_9_0: u32 = 2402084634u32;
    pub const PROFILE_KROSHU_0_9_1: u32 = 2418862253u32;
    pub const PROFILE_KROSHU_0_9_2: u32 = 2368529396u32;
    pub const PROFILE_KROSHU_1_0_0: u32 = 1859239526u32;
    pub const PROFILE_KROSHU_1_1_0: u32 = 1974411053u32;
    pub const PROFILE_KROSHU_2_0_0: u32 = 3283853459u32;
    pub const PROFILE_KSS_EKI_2_0_0: u32 = 3967730588u32;
    pub const PROFILE_KSS_MXA_2_0_0: u32 = 573768899u32;
    pub const PROFILE_KSS_RSI_2_0_0: u32 = 589044077u32;
    pub const PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5: u32 = 3816900930u32;
    pub const PROFILE_LBR_FOXY_1_1_3: u32 = 2059532327u32;
    pub const PROFILE_LBR_FOXY_1_1_5: u32 = 2025977089u32;
    pub const PROFILE_LBR_GALACTIC_1_0_0: u32 = 1249361429u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_0_0: u32 = 2174109963u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_0: u32 = 437944420u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_1: u32 = 454722039u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_1_2: u32 = 471499658u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_0: u32 = 726127297u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_1: u32 = 709349678u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_2: u32 = 692572059u32;
    pub const PROFILE_LBR_HUMBLE_FRI_1_2_2_3: u32 = 675794440u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_0_0: u32 = 3790340246u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_0: u32 = 3915854365u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_1: u32 = 3899076746u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_1_2: u32 = 3882299127u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_0: u32 = 943355616u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_1: u32 = 960133235u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_2: u32 = 976910854u32;
    pub const PROFILE_LBR_HUMBLE_FRI_2_2_2_3: u32 = 993688473u32;
    pub const PROFILE_LBR_HUMBLE_1_2_0: u32 = 2269821660u32;
    pub const PROFILE_LBR_HUMBLE_1_2_1: u32 = 2286599279u32;
    pub const PROFILE_LBR_HUMBLE_1_2_2: u32 = 2303376898u32;
    pub const PROFILE_LBR_HUMBLE_1_2_3: u32 = 2320154517u32;
    pub const PROFILE_LBR_HUMBLE_1_2_4: u32 = 2202711184u32;
    pub const PROFILE_LBR_HUMBLE_1_2_5: u32 = 2219488803u32;
    pub const PROFILE_LBR_HUMBLE_1_3_0: u32 = 3995541443u32;
    pub const PROFILE_LBR_HUMBLE_1_3_1: u32 = 3978763824u32;
    pub const PROFILE_LBR_HUMBLE_1_4_0: u32 = 2246852190u32;
    pub const PROFILE_LBR_HUMBLE_1_4_1: u32 = 2263629809u32;
    pub const PROFILE_LBR_HUMBLE_1_4_2: u32 = 2213296952u32;
    pub const PROFILE_LBR_HUMBLE_1_4_3: u32 = 2230074571u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0: u32 = 1870294616u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0: u32 = 105816459u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_3_0: u32 = 763813541u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_0: u32 = 3345584764u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_1: u32 = 3362362383u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_2: u32 = 3379140002u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_4_3: u32 = 3395917621u32;
    pub const PROFILE_LBR_JAZZY_FRI_1_2_5_0: u32 = 2923872483u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0: u32 = 3920909543u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0: u32 = 2569487334u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_3_0: u32 = 2320831212u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_0: u32 = 4034027285u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_1: u32 = 4017249666u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_2: u32 = 4000472047u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_4_3: u32 = 3983694428u32;
    pub const PROFILE_LBR_JAZZY_FRI_2_2_5_0: u32 = 160772270u32;
    pub const PROFILE_LBR_MELODIC_0_0_0: u32 = 3308160899u32;
    pub const PROFILE_LBR_NOETIC_0_0_0: u32 = 2698457472u32;
    pub const PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1: u32 = 2703669497u32;
    pub const PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0: u32 = 3422665589u32;
    pub const PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0: u32 = 878580702u32;
    pub const PROFILE_YOUBOT_HYDRO_1_1_0: u32 = 1783703798u32;
    pub const PROFILE_YOUBOT_INDIGO_1_1_2: u32 = 1277631664u32;
    pub const PROFILE_YOUBOT_1_0_0: u32 = 3468441526u32;
    pub const PROFILE_YOUBOT_1_1_0: u32 = 3573167293u32;
    pub const PROFILE_YOUBOT_1_1_1: u32 = 3556389674u32;
    pub const PROFILE_YOUBOT_1_1_2: u32 = 3539612055u32;
    pub const PROFILE_YOUBOT_1_1_3: u32 = 3522834436u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST: u32 = 10692987u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS: u32 = 291740885u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION: u32 = 329757886u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64: u32 = 429464344u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY: u32 = 470553110u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE: u32 = 640635596u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_UINT8: u32 = 1462880640u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT: u32 = 1481005428u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE: u32 = 1522127028u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION: u32 = 1634692807u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282u32;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE: u32 = 1928177903u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST: u32 = 2003436992u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_UINT32: u32 = 2004587353u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE: u32 = 2115202616u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE: u32 = 2124629306u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000u32;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST: u32 = 2434480433u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE: u32 = 2777044750u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680u32;
    pub const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY: u32 = 2970347861u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE: u32 = 3079258384u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST: u32 = 3404056546u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST: u32 = 3411689724u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION: u32 = 3590859424u32;
    pub const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE: u32 = 3591148025u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST: u32 = 3595526178u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES: u32 = 3962115201u32;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345u32;
    pub const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE: u32 = 4274181070u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3i32;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO: i32 = 3i32;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT: i32 = 1i32;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO: i32 = 4i32;
    pub const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT: i32 = 2i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT: i32 = 3i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL: i32 = 5i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT: i32 = 4i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL: i32 = 1i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS: i32 = 2i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS: i32 = 1i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1: i32 = 1i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2: i32 = 2i32;
    pub const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED: i32 = 0i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: i32 = 3i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: i32 = 4i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: i32 = 2i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: i32 = 1i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN: i32 = 0i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING: i32 = 13i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP: i32 = 11i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING: i32 = 10i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING: i32 = 14i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING: i32 = 15i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN: i32 = 12i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: i32 = 3i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN: i32 = 7i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR: i32 = 99i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE: i32 = 98i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS: i32 = 97i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: i32 = 2i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: i32 = 1i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE: i32 = 0i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: i32 = 4i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY: i32 = 8i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN: i32 = 6i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR: i32 = 32i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE: i32 = 31i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS: i32 = 30i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR: i32 = 22i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE: i32 = 21i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS: i32 = 20i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR: i32 = 12i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE: i32 = 11i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS: i32 = 10i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR: i32 = 42i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE: i32 = 41i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS: i32 = 40i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR: i32 = 62i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE: i32 = 61i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS: i32 = 60i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR: i32 = 52i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE: i32 = 51i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS: i32 = 50i32;
    pub const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: i32 = 5i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
    ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/eac/MotionStateExternal,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.kuka.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.kuka.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 13] = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 16],
    positions: [usize; 4],
    wire_len: usize,
    pub cycle_time: u8,
    pub drives_powered: bool,
    pub guard_stop: bool,
    pub operation_mode: u8,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 13;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 16], wire_len: 0, positions: [0; 4],
            cycle_time: 2u8,
            drives_powered: true,
            guard_stop: false,
            operation_mode: 3u8,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (1, 0),
            (2, 0),
            (4, 0),
            (7, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 16];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            cycle_time: bits[0] as u8,
            drives_powered: bits[1] != 0,
            guard_stop: bits[2] != 0,
            operation_mode: bits[3] as u8,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 5 } else { self.positions[0] };
        out[at0..at0 + 1].copy_from_slice(&self.cycle_time.to_le_bytes());
        let at1 = if self.wire_len == 0 { 6 } else { self.positions[1] };
        out[at1] = if self.drives_powered { 1 } else { 0 };
        let at2 = if self.wire_len == 0 { 8 } else { self.positions[2] };
        out[at2] = if self.guard_stop { 1 } else { 0 };
        let at3 = if self.wire_len == 0 { 11 } else { self.positions[3] };
        out[at3..at3 + 1].copy_from_slice(&self.operation_mode.to_le_bytes());
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 16];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 7;
pub const DOMAIN_CONTROL_HZ: u32 = 1000u32;
pub const KUKA_FRI_SESSION_IDLE: i32 = 1;
pub const KUKA_FRI_MONITORING_READY: i32 = 2;
pub const KUKA_FRI_COMMANDING_WAIT: i32 = 3;
pub const KUKA_FRI_COMMANDING_ACTIVE: i32 = 4;
pub const KUKA_CTRL_POSITION: i32 = 10;
pub const KUKA_CTRL_JOINT_IMPEDANCE: i32 = 20;
pub const KUKA_SAFETY_NORMAL: i32 = 0;
pub const KUKA_DRIVES_ENABLE: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct KukaFriSessionModeCmd {
    pub session_state_req: i32,
    pub ctrl_mode_code: i32,
    pub drives_enable_bit: i32,
    pub safety_ack_bit: i32,
    pub sample_rate_ms: i32,
}
impl KukaFriSessionModeCmd {
    pub const MAGIC: i32 = 1464996097;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            session_state_req: 4,
            ctrl_mode_code: 20,
            drives_enable_bit: 1,
            safety_ack_bit: 1,
            sample_rate_ms: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            session_state_req: 88,
            ctrl_mode_code: 20,
            drives_enable_bit: 1,
            safety_ack_bit: 1,
            sample_rate_ms: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.session_state_req < 1 || self.session_state_req > 5 { return false; }
        if self.ctrl_mode_code < 10 || self.ctrl_mode_code > 30 { return false; }
        if self.drives_enable_bit < 0 || self.drives_enable_bit > 1 { return false; }
        if self.safety_ack_bit < 0 || self.safety_ack_bit > 1 { return false; }
        if self.sample_rate_ms < 1 || self.sample_rate_ms > 20 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.session_state_req);
        wros_write_i32_le(out, 8, self.ctrl_mode_code);
        wros_write_i32_le(out, 12, self.drives_enable_bit);
        wros_write_i32_le(out, 16, self.safety_ack_bit);
        wros_write_i32_le(out, 20, self.sample_rate_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            session_state_req: wros_read_i32_le(data, 4),
            ctrl_mode_code: wros_read_i32_le(data, 8),
            drives_enable_bit: wros_read_i32_le(data, 12),
            safety_ack_bit: wros_read_i32_le(data, 16),
            sample_rate_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct KukaFriJointTorqueCmd {
    pub axis_index: i32,
    pub pos_q_mrad: i32,
    pub stiffness_nm_rad: i32,
    pub damping_permille: i32,
    pub torque_overlay_mnm: i32,
}
impl KukaFriJointTorqueCmd {
    pub const MAGIC: i32 = 1464996098;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            axis_index: 3,
            pos_q_mrad: 500,
            stiffness_nm_rad: 450,
            damping_permille: 700,
            torque_overlay_mnm: 8000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            axis_index: 18,
            pos_q_mrad: 500,
            stiffness_nm_rad: 450,
            damping_permille: 700,
            torque_overlay_mnm: 8000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.axis_index < 0 || self.axis_index > 6 { return false; }
        if self.pos_q_mrad < -2967 || self.pos_q_mrad > 2967 { return false; }
        if self.stiffness_nm_rad < 0 || self.stiffness_nm_rad > 3000 { return false; }
        if self.damping_permille < 0 || self.damping_permille > 1000 { return false; }
        if self.torque_overlay_mnm < -176000 || self.torque_overlay_mnm > 176000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.axis_index);
        wros_write_i32_le(out, 8, self.pos_q_mrad);
        wros_write_i32_le(out, 12, self.stiffness_nm_rad);
        wros_write_i32_le(out, 16, self.damping_permille);
        wros_write_i32_le(out, 20, self.torque_overlay_mnm);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            axis_index: wros_read_i32_le(data, 4),
            pos_q_mrad: wros_read_i32_le(data, 8),
            stiffness_nm_rad: wros_read_i32_le(data, 12),
            damping_permille: wros_read_i32_le(data, 16),
            torque_overlay_mnm: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct KukaRsiCartesianCmd {
    pub rsi_frame_id: i32,
    pub dx_um: i32,
    pub dy_um: i32,
    pub dz_um: i32,
    pub krc_dout_mask: i32,
}
impl KukaRsiCartesianCmd {
    pub const MAGIC: i32 = 1464996099;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            rsi_frame_id: 42,
            dx_um: 1200,
            dy_um: -500,
            dz_um: 800,
            krc_dout_mask: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            rsi_frame_id: -3,
            dx_um: 1200,
            dy_um: -500,
            dz_um: 800,
            krc_dout_mask: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.rsi_frame_id < 1 || self.rsi_frame_id > 99999 { return false; }
        if self.dx_um < -50000 || self.dx_um > 50000 { return false; }
        if self.dy_um < -50000 || self.dy_um > 50000 { return false; }
        if self.dz_um < -50000 || self.dz_um > 50000 { return false; }
        if self.krc_dout_mask < 0 || self.krc_dout_mask > 255 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.rsi_frame_id);
        wros_write_i32_le(out, 8, self.dx_um);
        wros_write_i32_le(out, 12, self.dy_um);
        wros_write_i32_le(out, 16, self.dz_um);
        wros_write_i32_le(out, 20, self.krc_dout_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            rsi_frame_id: wros_read_i32_le(data, 4),
            dx_um: wros_read_i32_le(data, 8),
            dy_um: wros_read_i32_le(data, 12),
            dz_um: wros_read_i32_le(data, 16),
            krc_dout_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct KukaFriMonitorTelemetry {
    pub session_state_code: i32,
    pub tracking_perf_pct: i32,
    pub meas_q_mrad: i32,
    pub ext_tau_mnm: i32,
    pub kss_drives_on_bit: i32,
}
impl KukaFriMonitorTelemetry {
    pub const MAGIC: i32 = 1464996100;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            session_state_code: 4,
            tracking_perf_pct: 98,
            meas_q_mrad: 499,
            ext_tau_mnm: 650,
            kss_drives_on_bit: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            session_state_code: 77,
            tracking_perf_pct: 98,
            meas_q_mrad: 499,
            ext_tau_mnm: 650,
            kss_drives_on_bit: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.session_state_code < 1 || self.session_state_code > 5 { return false; }
        if self.tracking_perf_pct < 0 || self.tracking_perf_pct > 100 { return false; }
        if self.meas_q_mrad < -2967 || self.meas_q_mrad > 2967 { return false; }
        if self.ext_tau_mnm < -176000 || self.ext_tau_mnm > 176000 { return false; }
        if self.kss_drives_on_bit < 0 || self.kss_drives_on_bit > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.session_state_code);
        wros_write_i32_le(out, 8, self.tracking_perf_pct);
        wros_write_i32_le(out, 12, self.meas_q_mrad);
        wros_write_i32_le(out, 16, self.ext_tau_mnm);
        wros_write_i32_le(out, 20, self.kss_drives_on_bit);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            session_state_code: wros_read_i32_le(data, 4),
            tracking_perf_pct: wros_read_i32_le(data, 8),
            meas_q_mrad: wros_read_i32_le(data, 12),
            ext_tau_mnm: wros_read_i32_le(data, 16),
            kss_drives_on_bit: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct KukaFriSessionClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl KukaFriSessionClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn configure_fri_session_mode_io(&mut self, cmd: &KukaFriSessionModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn configure_fri_session_mode(&mut self, cmd: &KukaFriSessionModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.configure_fri_session_mode_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct KukaFriJointOverlayClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl KukaFriJointOverlayClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_fri_joint_impedance_cmd_io(&mut self, cmd: &KukaFriJointTorqueCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_fri_joint_impedance_cmd(&mut self, cmd: &KukaFriJointTorqueCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_fri_joint_impedance_cmd_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct KukaRsiCartesianIoClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl KukaRsiCartesianIoClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_rsi_cartesian_corr_io(&mut self, cmd: &KukaRsiCartesianCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_rsi_cartesian_corr(&mut self, cmd: &KukaRsiCartesianCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_rsi_cartesian_corr_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct KukaFriMonitorClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl KukaFriMonitorClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_kss_and_fri_telemetry_io(&mut self, cmd: &KukaFriMonitorTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_kss_and_fri_telemetry(&mut self, cmd: &KukaFriMonitorTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_kss_and_fri_telemetry_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",vendor_native,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 1;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "joint1";
pub const MUJOCO_ACTUATOR: &str = "actuator1";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 7;
pub const MUJOCO_NV: usize = 7;
pub const MUJOCO_NU: usize = 7;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -6819;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
