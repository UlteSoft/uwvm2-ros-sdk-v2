<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1";
    public const DEFAULT_VERSION = 131072;
    public const DEFAULT_PROFILE_ID = 1645821729;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 104;
    public const WIRE_TYPE_COUNT = 67;
    public const OFFICIAL_RECORD_COUNT = 67;
    public const OFFICIAL_CONSTANT_COUNT = 76;
    public const ROUTE_COUNT = 3575;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 1850;
    public const COMMAND_ROUTE_COUNT = 1725;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 24;
    public const OPERATIONS = [
        "kuka.version", "kuka.profile", "kuka.wire.decode", "kuka.wire.encode",
        "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"
    ];
    public const PROFILES = [
        "PROFILE_EAC_HEAD_2_0_0" => 1769215551, "PROFILE_EAC_1_3_0" => 2434008114, "PROFILE_EAC_1_3_1" => 2450785733, "PROFILE_EAC_1_4_0" => 2722190991,
        "PROFILE_EAC_1_4_1" => 2705413372, "PROFILE_EAC_2_0_0" => 4204571414, "PROFILE_FRI_1_11_0" => 2677494039, "PROFILE_FRI_1_13_0" => 1234734253,
        "PROFILE_FRI_1_14_0" => 3837293828, "PROFILE_FRI_1_15_0" => 3405135787, "PROFILE_FRI_1_16_0" => 2389311162, "PROFILE_FRI_1_17_0" => 4125476705,
        "PROFILE_FRI_2_5_0" => 513508745, "PROFILE_FRI_2_6_0" => 240891340, "PROFILE_FRI_2_7_0" => 1956268531, "PROFILE_IIQKA_OS2_HUMBLE_1_1_0" => 2919605201,
        "PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0" => 1798136452, "PROFILE_IIQKA_OS2_2_0_0" => 1645821729, "PROFILE_IIWA_MOVEIT_1_4_0" => 260836321, "PROFILE_IIWA_1_1_0" => 2635446719,
        "PROFILE_IIWA_1_2_0" => 3756711566, "PROFILE_IIWA_1_2_5" => 3840599661, "PROFILE_IIWA_1_3_0" => 1187464053, "PROFILE_IIWA_2_3_1" => 51942631,
        "PROFILE_KROSHU_2_0_0_2_0_0" => 2628871860, "PROFILE_KROSHU_HUMBLE_1_1_0" => 1551120567, "PROFILE_KROSHU_ROLLING_0_9_0" => 2296793338, "PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0" => 943347448,
        "PROFILE_KROSHU_0_0_1" => 2108413734, "PROFILE_KROSHU_0_0_2" => 2091636115, "PROFILE_KROSHU_0_0_3" => 2074858496, "PROFILE_KROSHU_0_0_4" => 2192301829,
        "PROFILE_KROSHU_0_0_5" => 2175524210, "PROFILE_KROSHU_0_0_6" => 2158746591, "PROFILE_KROSHU_0_0_7" => 2141968972, "PROFILE_KROSHU_0_9_0" => 2402084634,
        "PROFILE_KROSHU_0_9_1" => 2418862253, "PROFILE_KROSHU_0_9_2" => 2368529396, "PROFILE_KROSHU_1_0_0" => 1859239526, "PROFILE_KROSHU_1_1_0" => 1974411053,
        "PROFILE_KROSHU_2_0_0" => 3283853459, "PROFILE_KSS_EKI_2_0_0" => 3967730588, "PROFILE_KSS_MXA_2_0_0" => 573768899, "PROFILE_KSS_RSI_2_0_0" => 589044077,
        "PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5" => 3816900930, "PROFILE_LBR_FOXY_1_1_3" => 2059532327, "PROFILE_LBR_FOXY_1_1_5" => 2025977089, "PROFILE_LBR_GALACTIC_1_0_0" => 1249361429,
        "PROFILE_LBR_HUMBLE_FRI_1_2_0_0" => 2174109963, "PROFILE_LBR_HUMBLE_FRI_1_2_1_0" => 437944420, "PROFILE_LBR_HUMBLE_FRI_1_2_1_1" => 454722039, "PROFILE_LBR_HUMBLE_FRI_1_2_1_2" => 471499658,
        "PROFILE_LBR_HUMBLE_FRI_1_2_2_0" => 726127297, "PROFILE_LBR_HUMBLE_FRI_1_2_2_1" => 709349678, "PROFILE_LBR_HUMBLE_FRI_1_2_2_2" => 692572059, "PROFILE_LBR_HUMBLE_FRI_1_2_2_3" => 675794440,
        "PROFILE_LBR_HUMBLE_FRI_2_2_0_0" => 3790340246, "PROFILE_LBR_HUMBLE_FRI_2_2_1_0" => 3915854365, "PROFILE_LBR_HUMBLE_FRI_2_2_1_1" => 3899076746, "PROFILE_LBR_HUMBLE_FRI_2_2_1_2" => 3882299127,
        "PROFILE_LBR_HUMBLE_FRI_2_2_2_0" => 943355616, "PROFILE_LBR_HUMBLE_FRI_2_2_2_1" => 960133235, "PROFILE_LBR_HUMBLE_FRI_2_2_2_2" => 976910854, "PROFILE_LBR_HUMBLE_FRI_2_2_2_3" => 993688473,
        "PROFILE_LBR_HUMBLE_1_2_0" => 2269821660, "PROFILE_LBR_HUMBLE_1_2_1" => 2286599279, "PROFILE_LBR_HUMBLE_1_2_2" => 2303376898, "PROFILE_LBR_HUMBLE_1_2_3" => 2320154517,
        "PROFILE_LBR_HUMBLE_1_2_4" => 2202711184, "PROFILE_LBR_HUMBLE_1_2_5" => 2219488803, "PROFILE_LBR_HUMBLE_1_3_0" => 3995541443, "PROFILE_LBR_HUMBLE_1_3_1" => 3978763824,
        "PROFILE_LBR_HUMBLE_1_4_0" => 2246852190, "PROFILE_LBR_HUMBLE_1_4_1" => 2263629809, "PROFILE_LBR_HUMBLE_1_4_2" => 2213296952, "PROFILE_LBR_HUMBLE_1_4_3" => 2230074571,
        "PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0" => 1870294616, "PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0" => 105816459, "PROFILE_LBR_JAZZY_FRI_1_2_3_0" => 763813541, "PROFILE_LBR_JAZZY_FRI_1_2_4_0" => 3345584764,
        "PROFILE_LBR_JAZZY_FRI_1_2_4_1" => 3362362383, "PROFILE_LBR_JAZZY_FRI_1_2_4_2" => 3379140002, "PROFILE_LBR_JAZZY_FRI_1_2_4_3" => 3395917621, "PROFILE_LBR_JAZZY_FRI_1_2_5_0" => 2923872483,
        "PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0" => 3920909543, "PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0" => 2569487334, "PROFILE_LBR_JAZZY_FRI_2_2_3_0" => 2320831212, "PROFILE_LBR_JAZZY_FRI_2_2_4_0" => 4034027285,
        "PROFILE_LBR_JAZZY_FRI_2_2_4_1" => 4017249666, "PROFILE_LBR_JAZZY_FRI_2_2_4_2" => 4000472047, "PROFILE_LBR_JAZZY_FRI_2_2_4_3" => 3983694428, "PROFILE_LBR_JAZZY_FRI_2_2_5_0" => 160772270,
        "PROFILE_LBR_MELODIC_0_0_0" => 3308160899, "PROFILE_LBR_NOETIC_0_0_0" => 2698457472, "PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1" => 2703669497, "PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0" => 3422665589,
        "PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0" => 878580702, "PROFILE_YOUBOT_HYDRO_1_1_0" => 1783703798, "PROFILE_YOUBOT_INDIGO_1_1_2" => 1277631664, "PROFILE_YOUBOT_1_0_0" => 3468441526,
        "PROFILE_YOUBOT_1_1_0" => 3573167293, "PROFILE_YOUBOT_1_1_1" => 3556389674, "PROFILE_YOUBOT_1_1_2" => 3539612055, "PROFILE_YOUBOT_1_1_3" => 3522834436
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST" => 10692987, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS" => 291740885,
        "WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION" => 329757886, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_STD_MSGS_MSG_FLOAT64" => 429464344, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" => 444847766,
        "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY" => 470553110, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE" => 640635596, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846,
        "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121,
        "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT" => 1460987083, "WIRE_TYPE_STD_MSGS_MSG_UINT8" => 1462880640,
        "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT" => 1481005428, "WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE" => 1522127028, "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION" => 1634692807,
        "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" => 1731710282, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE" => 1928177903, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST" => 2003436992, "WIRE_TYPE_STD_MSGS_MSG_UINT32" => 2004587353,
        "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193,
        "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE" => 2115202616, "WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE" => 2124629306, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE" => 2224074000,
        "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST" => 2434480433, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" => 2478991880, "WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST" => 2503681276, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE" => 2777044750, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" => 2793640100,
        "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY" => 2970347861, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862,
        "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER" => 3050940005, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE" => 3079258384, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST" => 3404056546,
        "WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST" => 3411689724, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION" => 3590859424,
        "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE" => 3591148025, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST" => 3595526178, "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES" => 3962115201,
        "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345, "WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE" => 4274181070
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO" => 3, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT" => 1,
        "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO" => 4, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT" => 2, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT" => 3, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL" => 5,
        "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT" => 4, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL" => 1, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS" => 2, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS" => 1,
        "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1" => 1, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2" => 2, "CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED" => 0, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" => 3,
        "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" => 4, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" => 2, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" => 1, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN" => 0,
        "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING" => 13, "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP" => 11, "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING" => 10, "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING" => 14,
        "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING" => 15, "CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN" => 12, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" => 3, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN" => 7,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR" => 99, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE" => 98, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS" => 97, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" => 2,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" => 1, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE" => 0, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" => 4, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY" => 8,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN" => 6, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR" => 32, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE" => 31, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS" => 30,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR" => 22, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE" => 21, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS" => 20, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR" => 12,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE" => 11, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS" => 10, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR" => 42, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE" => 41,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS" => 40, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR" => 62, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE" => 61, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS" => 60,
        "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR" => 52, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE" => 51, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS" => 50, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" => 5
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
        "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
        "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
        "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/eac/MotionStateExternal" => 'feedback',
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" => 'command',
        "/robot_manager/get_available_states" => 'command',
        "/robot_manager/get_available_transitions" => 'command',
        "/robot_manager/get_state" => 'command',
        "/robot_manager/get_transition_graph" => 'command',
        "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState" => 'command',
        "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" => 'command',
        "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile" => 'command',
        "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" => 'command',
        "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/msg/DynamicInterfaceGroupValues" => true,
        "control_msgs/msg/InterfaceValue" => true, "control_msgs/msg/JointComponentTolerance" => true, "control_msgs/msg/JointTolerance" => true, "control_msgs/msg/JointTrajectoryControllerState" => true,
        "control_msgs/srv/QueryTrajectoryState_Request" => true, "control_msgs/srv/QueryTrajectoryState_Response" => true, "controller_manager_msgs/srv/SetHardwareComponentState_Request" => true, "controller_manager_msgs/srv/SetHardwareComponentState_Response" => true,
        "controller_manager_msgs/srv/SwitchController_Request" => true, "controller_manager_msgs/srv/SwitchController_Response" => true, "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true,
        "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/Vector3" => true, "kuka_driver_interfaces/msg/FRIState" => true, "kuka_driver_interfaces/msg/FRIStateArray" => true,
        "kuka_driver_interfaces/msg/FriConfiguration" => true, "kuka_driver_interfaces/msg/HardwareEvent" => true, "kuka_driver_interfaces/msg/KssStatus" => true, "kuka_driver_interfaces/msg/KssStatusArray" => true,
        "lifecycle_msgs/msg/State" => true, "lifecycle_msgs/msg/Transition" => true, "lifecycle_msgs/msg/TransitionDescription" => true, "lifecycle_msgs/srv/ChangeState_Request" => true,
        "lifecycle_msgs/srv/ChangeState_Response" => true, "lifecycle_msgs/srv/GetAvailableStates_Request" => true, "lifecycle_msgs/srv/GetAvailableStates_Response" => true, "lifecycle_msgs/srv/GetAvailableTransitions_Request" => true,
        "lifecycle_msgs/srv/GetAvailableTransitions_Response" => true, "lifecycle_msgs/srv/GetState_Request" => true, "lifecycle_msgs/srv/GetState_Response" => true, "rcl_interfaces/msg/Parameter" => true,
        "rcl_interfaces/msg/ParameterValue" => true, "rcl_interfaces/msg/SetParametersResult" => true, "rcl_interfaces/srv/SetParameters_Request" => true, "rcl_interfaces/srv/SetParameters_Response" => true,
        "sensor_msgs/msg/JointState" => true, "std_msgs/msg/Bool" => true, "std_msgs/msg/Float64" => true, "std_msgs/msg/Float64MultiArray" => true,
        "std_msgs/msg/Header" => true, "std_msgs/msg/MultiArrayDimension" => true, "std_msgs/msg/MultiArrayLayout" => true, "std_msgs/msg/String" => true,
        "std_msgs/msg/UInt32" => true, "std_msgs/msg/UInt8" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/eac/MotionStateExternal" => true, "/eac/MotionStateExternal" => true, "/eac/MotionStateExternal" => true, "/eac/MotionStateExternal" => true,
        "/eac/MotionStateExternal" => true, "/eac/MotionStateExternal" => true, "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" => true, "/robot_manager/get_available_states" => true,
        "/robot_manager/get_available_transitions" => true, "/robot_manager/get_state" => true, "/robot_manager/get_transition_graph" => true, "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState" => true,
        "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" => true, "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile" => true, "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" => true, "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0];
    private const RECORD_FIELDS = [
        ["name" => "cycle_time", "num" => 1, "idx" => 0, "off" => 5, "w" => 1, "big" => false, "sample" => [2]],
        ["name" => "drives_powered", "num" => 2, "idx" => 0, "off" => 6, "w" => 1, "big" => false, "sample" => [1]],
        ["name" => "guard_stop", "num" => 4, "idx" => 0, "off" => 8, "w" => 1, "big" => false, "sample" => [0]],
        ["name" => "operation_mode", "num" => 7, "idx" => 0, "off" => 11, "w" => 1, "big" => false, "sample" => [3]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("kuka.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("kuka.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("kuka.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("kuka.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("kuka.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("kuka.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("kuka.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("kuka.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const KUKA_FRI_SESSION_IDLE = 1;
    public const KUKA_FRI_MONITORING_READY = 2;
    public const KUKA_FRI_COMMANDING_WAIT = 3;
    public const KUKA_FRI_COMMANDING_ACTIVE = 4;
    public const KUKA_CTRL_POSITION = 10;
    public const KUKA_CTRL_JOINT_IMPEDANCE = 20;
    public const KUKA_SAFETY_NORMAL = 0;
    public const KUKA_DRIVES_ENABLE = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 7;
    public const MUJOCO_NV = 7;
    public const MUJOCO_NU = 7;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "kuka.fri.CartesianVector" => true,
        "kuka.fri.ConnectionInfo" => true,
        "kuka.fri.FRICommandMessage" => true,
        "kuka.fri.FRIMonitoringMessage" => true,
        "kuka.fri.FriIOValue" => true,
        "kuka.fri.JointValues" => true,
        "kuka.fri.MessageCommandData" => true,
        "kuka.fri.MessageHeader" => true,
        "kuka.fri.MessageIpoData" => true,
        "kuka.fri.MessageMonitorData" => true,
        "kuka.fri.QuaternionTransformation" => true,
        "kuka.fri.RedundancyInformation" => true,
        "kuka.fri.RobotInfo" => true,
        "kuka.fri.TimeStamp" => true,
        "kuka/fri_wire/FRICommandMessage" => true,
        "kuka/fri_wire/FRIMonitoringMessage" => true,
        "kuka::fri::ClientApplication::connect" => true,
        "kuka::fri::ClientApplication::step" => true,
        "kuka::fri::ClientApplication::disconnect" => true,
        "kuka::fri::LBRClient::waitForCommand" => true,
        "kuka::fri::LBRClient::command" => true,
        "kuka::fri::LBRClient::monitor" => true,
        "kuka::fri::LBRState::getMeasuredJointPosition" => true,
        "kuka::fri::LBRCommand::setJointPosition" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "vendor_native" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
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
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class KukaFriSessionModeCmd {
    public const MAGIC = 1464996097;
    public int $sessionStateReq;
    public int $ctrlModeCode;
    public int $drivesEnableBit;
    public int $safetyAckBit;
    public int $sampleRateMs;
    public function __construct(int $sessionStateReq = 4, int $ctrlModeCode = 20, int $drivesEnableBit = 1, int $safetyAckBit = 1, int $sampleRateMs = 1) {
        $this->sessionStateReq = $sessionStateReq; $this->ctrlModeCode = $ctrlModeCode; $this->drivesEnableBit = $drivesEnableBit; $this->safetyAckBit = $safetyAckBit; $this->sampleRateMs = $sampleRateMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->sessionStateReq >= 1 && $this->sessionStateReq <= 5 && $this->ctrlModeCode >= 10 && $this->ctrlModeCode <= 30 && $this->drivesEnableBit >= 0 && $this->drivesEnableBit <= 1 && $this->safetyAckBit >= 0 && $this->safetyAckBit <= 1 && $this->sampleRateMs >= 1 && $this->sampleRateMs <= 20;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->sessionStateReq), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->drivesEnableBit), Robot::writeI32Le($this->safetyAckBit), Robot::writeI32Le($this->sampleRateMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KukaFriJointTorqueCmd {
    public const MAGIC = 1464996098;
    public int $axisIndex;
    public int $posQMrad;
    public int $stiffnessNmRad;
    public int $dampingPermille;
    public int $torqueOverlayMnm;
    public function __construct(int $axisIndex = 3, int $posQMrad = 500, int $stiffnessNmRad = 450, int $dampingPermille = 700, int $torqueOverlayMnm = 8000) {
        $this->axisIndex = $axisIndex; $this->posQMrad = $posQMrad; $this->stiffnessNmRad = $stiffnessNmRad; $this->dampingPermille = $dampingPermille; $this->torqueOverlayMnm = $torqueOverlayMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->axisIndex >= 0 && $this->axisIndex <= 6 && $this->posQMrad >= -2967 && $this->posQMrad <= 2967 && $this->stiffnessNmRad >= 0 && $this->stiffnessNmRad <= 3000 && $this->dampingPermille >= 0 && $this->dampingPermille <= 1000 && $this->torqueOverlayMnm >= -176000 && $this->torqueOverlayMnm <= 176000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->stiffnessNmRad), Robot::writeI32Le($this->dampingPermille), Robot::writeI32Le($this->torqueOverlayMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KukaRsiCartesianCmd {
    public const MAGIC = 1464996099;
    public int $rsiFrameId;
    public int $dxUm;
    public int $dyUm;
    public int $dzUm;
    public int $krcDoutMask;
    public function __construct(int $rsiFrameId = 42, int $dxUm = 1200, int $dyUm = -500, int $dzUm = 800, int $krcDoutMask = 1) {
        $this->rsiFrameId = $rsiFrameId; $this->dxUm = $dxUm; $this->dyUm = $dyUm; $this->dzUm = $dzUm; $this->krcDoutMask = $krcDoutMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->rsiFrameId >= 1 && $this->rsiFrameId <= 99999 && $this->dxUm >= -50000 && $this->dxUm <= 50000 && $this->dyUm >= -50000 && $this->dyUm <= 50000 && $this->dzUm >= -50000 && $this->dzUm <= 50000 && $this->krcDoutMask >= 0 && $this->krcDoutMask <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->rsiFrameId), Robot::writeI32Le($this->dxUm), Robot::writeI32Le($this->dyUm), Robot::writeI32Le($this->dzUm), Robot::writeI32Le($this->krcDoutMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KukaFriMonitorTelemetry {
    public const MAGIC = 1464996100;
    public int $sessionStateCode;
    public int $trackingPerfPct;
    public int $measQMrad;
    public int $extTauMnm;
    public int $kssDrivesOnBit;
    public function __construct(int $sessionStateCode = 4, int $trackingPerfPct = 98, int $measQMrad = 499, int $extTauMnm = 650, int $kssDrivesOnBit = 1) {
        $this->sessionStateCode = $sessionStateCode; $this->trackingPerfPct = $trackingPerfPct; $this->measQMrad = $measQMrad; $this->extTauMnm = $extTauMnm; $this->kssDrivesOnBit = $kssDrivesOnBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->sessionStateCode >= 1 && $this->sessionStateCode <= 5 && $this->trackingPerfPct >= 0 && $this->trackingPerfPct <= 100 && $this->measQMrad >= -2967 && $this->measQMrad <= 2967 && $this->extTauMnm >= -176000 && $this->extTauMnm <= 176000 && $this->kssDrivesOnBit >= 0 && $this->kssDrivesOnBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->sessionStateCode), Robot::writeI32Le($this->trackingPerfPct), Robot::writeI32Le($this->measQMrad), Robot::writeI32Le($this->extTauMnm), Robot::writeI32Le($this->kssDrivesOnBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KukaFriSessionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureFriSessionMode(KukaFriSessionModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KukaFriJointOverlayClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendFriJointImpedanceCmd(KukaFriJointTorqueCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KukaRsiCartesianIoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendRsiCartesianCorr(KukaRsiCartesianCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KukaFriMonitorClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readKssAndFriTelemetry(KukaFriMonitorTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
