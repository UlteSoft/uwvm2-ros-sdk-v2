/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for kuka. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1";
export const DEFAULT_VERSION = 131072;
export const DEFAULT_PROFILE_ID = 1645821729;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 104;
export const WIRE_TYPE_COUNT = 67;
export const OFFICIAL_RECORD_COUNT = 67;
export const OFFICIAL_CONSTANT_COUNT = 76;
export const ROUTE_COUNT = 3575;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 1850;
export const COMMAND_ROUTE_COUNT = 1725;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 24;

export const Profiles = Object.freeze({
    PROFILE_EAC_HEAD_2_0_0: 1769215551,
    PROFILE_EAC_1_3_0: 2434008114,
    PROFILE_EAC_1_3_1: 2450785733,
    PROFILE_EAC_1_4_0: 2722190991,
    PROFILE_EAC_1_4_1: 2705413372,
    PROFILE_EAC_2_0_0: 4204571414,
    PROFILE_FRI_1_11_0: 2677494039,
    PROFILE_FRI_1_13_0: 1234734253,
    PROFILE_FRI_1_14_0: 3837293828,
    PROFILE_FRI_1_15_0: 3405135787,
    PROFILE_FRI_1_16_0: 2389311162,
    PROFILE_FRI_1_17_0: 4125476705,
    PROFILE_FRI_2_5_0: 513508745,
    PROFILE_FRI_2_6_0: 240891340,
    PROFILE_FRI_2_7_0: 1956268531,
    PROFILE_IIQKA_OS2_HUMBLE_1_1_0: 2919605201,
    PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0: 1798136452,
    PROFILE_IIQKA_OS2_2_0_0: 1645821729,
    PROFILE_IIWA_MOVEIT_1_4_0: 260836321,
    PROFILE_IIWA_1_1_0: 2635446719,
    PROFILE_IIWA_1_2_0: 3756711566,
    PROFILE_IIWA_1_2_5: 3840599661,
    PROFILE_IIWA_1_3_0: 1187464053,
    PROFILE_IIWA_2_3_1: 51942631,
    PROFILE_KROSHU_2_0_0_2_0_0: 2628871860,
    PROFILE_KROSHU_HUMBLE_1_1_0: 1551120567,
    PROFILE_KROSHU_ROLLING_0_9_0: 2296793338,
    PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0: 943347448,
    PROFILE_KROSHU_0_0_1: 2108413734,
    PROFILE_KROSHU_0_0_2: 2091636115,
    PROFILE_KROSHU_0_0_3: 2074858496,
    PROFILE_KROSHU_0_0_4: 2192301829,
    PROFILE_KROSHU_0_0_5: 2175524210,
    PROFILE_KROSHU_0_0_6: 2158746591,
    PROFILE_KROSHU_0_0_7: 2141968972,
    PROFILE_KROSHU_0_9_0: 2402084634,
    PROFILE_KROSHU_0_9_1: 2418862253,
    PROFILE_KROSHU_0_9_2: 2368529396,
    PROFILE_KROSHU_1_0_0: 1859239526,
    PROFILE_KROSHU_1_1_0: 1974411053,
    PROFILE_KROSHU_2_0_0: 3283853459,
    PROFILE_KSS_EKI_2_0_0: 3967730588,
    PROFILE_KSS_MXA_2_0_0: 573768899,
    PROFILE_KSS_RSI_2_0_0: 589044077,
    PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5: 3816900930,
    PROFILE_LBR_FOXY_1_1_3: 2059532327,
    PROFILE_LBR_FOXY_1_1_5: 2025977089,
    PROFILE_LBR_GALACTIC_1_0_0: 1249361429,
    PROFILE_LBR_HUMBLE_FRI_1_2_0_0: 2174109963,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_0: 437944420,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_1: 454722039,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_2: 471499658,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_0: 726127297,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_1: 709349678,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_2: 692572059,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_3: 675794440,
    PROFILE_LBR_HUMBLE_FRI_2_2_0_0: 3790340246,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_0: 3915854365,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_1: 3899076746,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_2: 3882299127,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_0: 943355616,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_1: 960133235,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_2: 976910854,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_3: 993688473,
    PROFILE_LBR_HUMBLE_1_2_0: 2269821660,
    PROFILE_LBR_HUMBLE_1_2_1: 2286599279,
    PROFILE_LBR_HUMBLE_1_2_2: 2303376898,
    PROFILE_LBR_HUMBLE_1_2_3: 2320154517,
    PROFILE_LBR_HUMBLE_1_2_4: 2202711184,
    PROFILE_LBR_HUMBLE_1_2_5: 2219488803,
    PROFILE_LBR_HUMBLE_1_3_0: 3995541443,
    PROFILE_LBR_HUMBLE_1_3_1: 3978763824,
    PROFILE_LBR_HUMBLE_1_4_0: 2246852190,
    PROFILE_LBR_HUMBLE_1_4_1: 2263629809,
    PROFILE_LBR_HUMBLE_1_4_2: 2213296952,
    PROFILE_LBR_HUMBLE_1_4_3: 2230074571,
    PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0: 1870294616,
    PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0: 105816459,
    PROFILE_LBR_JAZZY_FRI_1_2_3_0: 763813541,
    PROFILE_LBR_JAZZY_FRI_1_2_4_0: 3345584764,
    PROFILE_LBR_JAZZY_FRI_1_2_4_1: 3362362383,
    PROFILE_LBR_JAZZY_FRI_1_2_4_2: 3379140002,
    PROFILE_LBR_JAZZY_FRI_1_2_4_3: 3395917621,
    PROFILE_LBR_JAZZY_FRI_1_2_5_0: 2923872483,
    PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0: 3920909543,
    PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0: 2569487334,
    PROFILE_LBR_JAZZY_FRI_2_2_3_0: 2320831212,
    PROFILE_LBR_JAZZY_FRI_2_2_4_0: 4034027285,
    PROFILE_LBR_JAZZY_FRI_2_2_4_1: 4017249666,
    PROFILE_LBR_JAZZY_FRI_2_2_4_2: 4000472047,
    PROFILE_LBR_JAZZY_FRI_2_2_4_3: 3983694428,
    PROFILE_LBR_JAZZY_FRI_2_2_5_0: 160772270,
    PROFILE_LBR_MELODIC_0_0_0: 3308160899,
    PROFILE_LBR_NOETIC_0_0_0: 2698457472,
    PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1: 2703669497,
    PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0: 3422665589,
    PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0: 878580702,
    PROFILE_YOUBOT_HYDRO_1_1_0: 1783703798,
    PROFILE_YOUBOT_INDIGO_1_1_2: 1277631664,
    PROFILE_YOUBOT_1_0_0: 3468441526,
    PROFILE_YOUBOT_1_1_0: 3573167293,
    PROFILE_YOUBOT_1_1_1: 3556389674,
    PROFILE_YOUBOT_1_1_2: 3539612055,
    PROFILE_YOUBOT_1_1_3: 3522834436,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST: 10692987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS: 291740885,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION: 329757886,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64: 429464344,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: 444847766,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY: 470553110,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE: 640635596,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_STD_MSGS_MSG_STRING: 1195749121,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: 1303890382,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: 1460987083,
    WIRE_TYPE_STD_MSGS_MSG_UINT8: 1462880640,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT: 1481005428,
    WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE: 1522127028,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION: 1634692807,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: 1731710282,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE: 1928177903,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST: 2003436992,
    WIRE_TYPE_STD_MSGS_MSG_UINT32: 2004587353,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: 2007778622,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE: 2115202616,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE: 2124629306,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: 2224074000,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST: 2434480433,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: 2478991880,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: 2503681276,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE: 2777044750,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: 2793640100,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_STD_MSGS_MSG_BOOL: 2889004680,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY: 2970347861,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: 3050940005,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: 3073711352,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE: 3079258384,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST: 3404056546,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST: 3411689724,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION: 3590859424,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE: 3591148025,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST: 3595526178,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES: 3962115201,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE: 4274181070,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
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
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO: 3,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT: 1,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO: 4,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT: 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT: 3,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL: 5,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT: 4,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL: 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS: 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS: 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1: 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2: 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED: 0,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: 3,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: 4,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: 2,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: 1,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN: 0,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING: 13,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP: 11,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING: 10,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING: 14,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING: 15,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN: 12,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: 3,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN: 7,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR: 99,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE: 98,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS: 97,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: 2,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: 1,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE: 0,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: 4,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY: 8,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN: 6,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR: 32,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE: 31,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS: 30,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR: 22,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE: 21,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS: 20,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR: 12,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE: 11,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS: 10,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR: 42,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE: 41,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS: 40,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR: 62,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE: 61,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS: 60,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR: 52,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE: 51,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS: 50,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: 5,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/DynamicInterfaceGroupValues",
    "control_msgs/msg/InterfaceValue", "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState",
    "control_msgs/srv/QueryTrajectoryState_Request", "control_msgs/srv/QueryTrajectoryState_Response", "controller_manager_msgs/srv/SetHardwareComponentState_Request", "controller_manager_msgs/srv/SetHardwareComponentState_Response",
    "controller_manager_msgs/srv/SwitchController_Request", "controller_manager_msgs/srv/SwitchController_Response", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform",
    "geometry_msgs/msg/Twist", "geometry_msgs/msg/Vector3", "kuka_driver_interfaces/msg/FRIState", "kuka_driver_interfaces/msg/FRIStateArray",
    "kuka_driver_interfaces/msg/FriConfiguration", "kuka_driver_interfaces/msg/HardwareEvent", "kuka_driver_interfaces/msg/KssStatus", "kuka_driver_interfaces/msg/KssStatusArray",
    "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/msg/TransitionDescription", "lifecycle_msgs/srv/ChangeState_Request",
    "lifecycle_msgs/srv/ChangeState_Response", "lifecycle_msgs/srv/GetAvailableStates_Request", "lifecycle_msgs/srv/GetAvailableStates_Response", "lifecycle_msgs/srv/GetAvailableTransitions_Request",
    "lifecycle_msgs/srv/GetAvailableTransitions_Response", "lifecycle_msgs/srv/GetState_Request", "lifecycle_msgs/srv/GetState_Response", "rcl_interfaces/msg/Parameter",
    "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/msg/SetParametersResult", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
    "sensor_msgs/msg/JointState", "std_msgs/msg/Bool", "std_msgs/msg/Float64", "std_msgs/msg/Float64MultiArray",
    "std_msgs/msg/Header", "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "std_msgs/msg/String",
    "std_msgs/msg/UInt32", "std_msgs/msg/UInt8", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
    "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
]);
export const ROUTES = Object.freeze([
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
    "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/eac/MotionStateExternal"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states", "/robot_manager/get_available_transitions", "/robot_manager/get_state",
    "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState", "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile",
    "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
]);
export const RT_OPERATIONS = Object.freeze({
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

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00]);
const _OBS_REQS = [[1, 0], [2, 0], [4, 0], [7, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.cycle_time = init.cycle_time !== undefined ? init.cycle_time : 2;
        this.drives_powered = init.drives_powered !== undefined ? init.drives_powered : true;
        this.guard_stop = init.guard_stop !== undefined ? init.guard_stop : false;
        this.operation_mode = init.operation_mode !== undefined ? init.operation_mode : 3;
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
        rec.cycle_time = res[0];
        rec.drives_powered = res[1];
        rec.guard_stop = res[2];
        rec.operation_mode = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [5, true];
        view.setUint8(pos0, this.cycle_time, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [6, true];
        view.setUint8(pos1, this.drives_powered ? 1 : 0, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [8, true];
        view.setUint8(pos2, this.guard_stop ? 1 : 0, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [11, true];
        view.setUint8(pos3, this.operation_mode, le3);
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

const indexedOps = new Set(["kuka.wire.encode", "kuka.wire.decode", "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"]);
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

    version() { return globalThis.wros.raw["kuka.version"](); }
    profile() { return globalThis.wros.raw["kuka.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("kuka.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("kuka.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("kuka.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("kuka.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("kuka.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("kuka.command.result", this.capability, this.memoryIndex, req, dst); }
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
    KUKA_FRI_SESSION_IDLE: 1,
    KUKA_FRI_MONITORING_READY: 2,
    KUKA_FRI_COMMANDING_WAIT: 3,
    KUKA_FRI_COMMANDING_ACTIVE: 4,
    KUKA_CTRL_POSITION: 10,
    KUKA_CTRL_JOINT_IMPEDANCE: 20,
    KUKA_SAFETY_NORMAL: 0,
    KUKA_DRIVES_ENABLE: 1,
});

export class KukaFriSessionModeCmd {
    constructor(init = {}) {
        this.sessionStateReq = init.sessionStateReq !== undefined ? init.sessionStateReq : 4;
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 20;
        this.drivesEnableBit = init.drivesEnableBit !== undefined ? init.drivesEnableBit : 1;
        this.safetyAckBit = init.safetyAckBit !== undefined ? init.safetyAckBit : 1;
        this.sampleRateMs = init.sampleRateMs !== undefined ? init.sampleRateMs : 1;
    }
    static sample() { return new KukaFriSessionModeCmd(); }
    validate() {
        if (!Number.isInteger(this.sessionStateReq) || this.sessionStateReq < 1 || this.sessionStateReq > 5) return false;
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 10 || this.ctrlModeCode > 30) return false;
        if (!Number.isInteger(this.drivesEnableBit) || this.drivesEnableBit < 0 || this.drivesEnableBit > 1) return false;
        if (!Number.isInteger(this.safetyAckBit) || this.safetyAckBit < 0 || this.safetyAckBit > 1) return false;
        if (!Number.isInteger(this.sampleRateMs) || this.sampleRateMs < 1 || this.sampleRateMs > 20) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 17; out[2] = 82; out[3] = 87;
        const v0 = this.sessionStateReq | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.ctrlModeCode | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.drivesEnableBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.safetyAckBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.sampleRateMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996097) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 10 || v1 > 30) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 20) return null;
        const r = Object.create(KukaFriSessionModeCmd.prototype);
        r.sessionStateReq = v0;
        r.ctrlModeCode = v1;
        r.drivesEnableBit = v2;
        r.safetyAckBit = v3;
        r.sampleRateMs = v4;
        return r;
    }
}

export class KukaFriJointTorqueCmd {
    constructor(init = {}) {
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 3;
        this.posQMrad = init.posQMrad !== undefined ? init.posQMrad : 500;
        this.stiffnessNmRad = init.stiffnessNmRad !== undefined ? init.stiffnessNmRad : 450;
        this.dampingPermille = init.dampingPermille !== undefined ? init.dampingPermille : 700;
        this.torqueOverlayMnm = init.torqueOverlayMnm !== undefined ? init.torqueOverlayMnm : 8000;
    }
    static sample() { return new KukaFriJointTorqueCmd(); }
    validate() {
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 6) return false;
        if (!Number.isInteger(this.posQMrad) || this.posQMrad < -2967 || this.posQMrad > 2967) return false;
        if (!Number.isInteger(this.stiffnessNmRad) || this.stiffnessNmRad < 0 || this.stiffnessNmRad > 3000) return false;
        if (!Number.isInteger(this.dampingPermille) || this.dampingPermille < 0 || this.dampingPermille > 1000) return false;
        if (!Number.isInteger(this.torqueOverlayMnm) || this.torqueOverlayMnm < -176000 || this.torqueOverlayMnm > 176000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 17; out[2] = 82; out[3] = 87;
        const v0 = this.axisIndex | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.posQMrad | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.stiffnessNmRad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.dampingPermille | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.torqueOverlayMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996098) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 6) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -2967 || v1 > 2967) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 3000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -176000 || v4 > 176000) return null;
        const r = Object.create(KukaFriJointTorqueCmd.prototype);
        r.axisIndex = v0;
        r.posQMrad = v1;
        r.stiffnessNmRad = v2;
        r.dampingPermille = v3;
        r.torqueOverlayMnm = v4;
        return r;
    }
}

export class KukaRsiCartesianCmd {
    constructor(init = {}) {
        this.rsiFrameId = init.rsiFrameId !== undefined ? init.rsiFrameId : 42;
        this.dxUm = init.dxUm !== undefined ? init.dxUm : 1200;
        this.dyUm = init.dyUm !== undefined ? init.dyUm : -500;
        this.dzUm = init.dzUm !== undefined ? init.dzUm : 800;
        this.krcDoutMask = init.krcDoutMask !== undefined ? init.krcDoutMask : 1;
    }
    static sample() { return new KukaRsiCartesianCmd(); }
    validate() {
        if (!Number.isInteger(this.rsiFrameId) || this.rsiFrameId < 1 || this.rsiFrameId > 99999) return false;
        if (!Number.isInteger(this.dxUm) || this.dxUm < -50000 || this.dxUm > 50000) return false;
        if (!Number.isInteger(this.dyUm) || this.dyUm < -50000 || this.dyUm > 50000) return false;
        if (!Number.isInteger(this.dzUm) || this.dzUm < -50000 || this.dzUm > 50000) return false;
        if (!Number.isInteger(this.krcDoutMask) || this.krcDoutMask < 0 || this.krcDoutMask > 255) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 17; out[2] = 82; out[3] = 87;
        const v0 = this.rsiFrameId | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.dxUm | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.dyUm | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.dzUm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.krcDoutMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996099) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 99999) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -50000 || v1 > 50000) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -50000 || v2 > 50000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -50000 || v3 > 50000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 255) return null;
        const r = Object.create(KukaRsiCartesianCmd.prototype);
        r.rsiFrameId = v0;
        r.dxUm = v1;
        r.dyUm = v2;
        r.dzUm = v3;
        r.krcDoutMask = v4;
        return r;
    }
}

export class KukaFriMonitorTelemetry {
    constructor(init = {}) {
        this.sessionStateCode = init.sessionStateCode !== undefined ? init.sessionStateCode : 4;
        this.trackingPerfPct = init.trackingPerfPct !== undefined ? init.trackingPerfPct : 98;
        this.measQMrad = init.measQMrad !== undefined ? init.measQMrad : 499;
        this.extTauMnm = init.extTauMnm !== undefined ? init.extTauMnm : 650;
        this.kssDrivesOnBit = init.kssDrivesOnBit !== undefined ? init.kssDrivesOnBit : 1;
    }
    static sample() { return new KukaFriMonitorTelemetry(); }
    validate() {
        if (!Number.isInteger(this.sessionStateCode) || this.sessionStateCode < 1 || this.sessionStateCode > 5) return false;
        if (!Number.isInteger(this.trackingPerfPct) || this.trackingPerfPct < 0 || this.trackingPerfPct > 100) return false;
        if (!Number.isInteger(this.measQMrad) || this.measQMrad < -2967 || this.measQMrad > 2967) return false;
        if (!Number.isInteger(this.extTauMnm) || this.extTauMnm < -176000 || this.extTauMnm > 176000) return false;
        if (!Number.isInteger(this.kssDrivesOnBit) || this.kssDrivesOnBit < 0 || this.kssDrivesOnBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 17; out[2] = 82; out[3] = 87;
        const v0 = this.sessionStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.trackingPerfPct | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.measQMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.extTauMnm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.kssDrivesOnBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464996100) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 100) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -2967 || v2 > 2967) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -176000 || v3 > 176000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(KukaFriMonitorTelemetry.prototype);
        r.sessionStateCode = v0;
        r.trackingPerfPct = v1;
        r.measQMrad = v2;
        r.extTauMnm = v3;
        r.kssDrivesOnBit = v4;
        return r;
    }
}

export class KukaFriSessionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    configureFriSessionMode(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KukaFriJointOverlayClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendFriJointImpedanceCmd(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KukaRsiCartesianIoClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendRsiCartesianCorr(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class KukaFriMonitorClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    readKssAndFriTelemetry(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 7;
export const MUJOCO_NV = 7;
export const MUJOCO_NU = 7;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
];
const NATIVE_GROUP_CHUNKS = [
    ",vendor_native,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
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
