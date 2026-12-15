package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/kuka/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1";
our $DEFAULT_VERSION = 131072;
our $DEFAULT_PROFILE_ID = 1645821729;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 104;
our $WIRE_TYPE_COUNT = 67;
our $OFFICIAL_RECORD_COUNT = 67;
our $OFFICIAL_CONSTANT_COUNT = 76;
our $ROUTE_COUNT = 3575;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 1850;
our $COMMAND_ROUTE_COUNT = 1725;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 24;
our @OPERATIONS = (
    "kuka.version", "kuka.profile", "kuka.wire.decode", "kuka.wire.encode",
    "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"
);
our %PROFILES = (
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
);
our %WIRE_TYPES = (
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
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
    "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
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
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0);
my @RECORD_FIELDS = (
    { name => "cycle_time", num => 1, idx => 0, off => 5, w => 1, big => 0, sample => [2] },
    { name => "drives_powered", num => 2, idx => 0, off => 6, w => 1, big => 0, sample => [1] },
    { name => "guard_stop", num => 4, idx => 0, off => 8, w => 1, big => 0, sample => [0] },
    { name => "operation_mode", num => 7, idx => 0, off => 11, w => 1, big => 0, sample => [3] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('kuka.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('kuka.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('kuka.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('kuka.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('kuka.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('kuka.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('kuka.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('kuka.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 7;
our $DOMAIN_CONTROL_HZ = 1000;
our $KUKA_FRI_SESSION_IDLE = 1;
our $KUKA_FRI_MONITORING_READY = 2;
our $KUKA_FRI_COMMANDING_WAIT = 3;
our $KUKA_FRI_COMMANDING_ACTIVE = 4;
our $KUKA_CTRL_POSITION = 10;
our $KUKA_CTRL_JOINT_IMPEDANCE = 20;
our $KUKA_SAFETY_NORMAL = 0;
our $KUKA_DRIVES_ENABLE = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub kuka_fri_session_mode_cmd_sample { return { session_state_req => 4, ctrl_mode_code => 20, drives_enable_bit => 1, safety_ack_bit => 1, sample_rate_ms => 1 }; }
sub kuka_fri_session_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{session_state_req}, 1, 5); return 0 unless _wros_is_int_in($r->{ctrl_mode_code}, 10, 30); return 0 unless _wros_is_int_in($r->{drives_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{safety_ack_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{sample_rate_ms}, 1, 20); return 1; }
sub kuka_fri_session_mode_cmd_encode { my ($r) = @_; return undef unless kuka_fri_session_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464996097), _wros_i32_le_bytes($r->{session_state_req}), _wros_i32_le_bytes($r->{ctrl_mode_code}), _wros_i32_le_bytes($r->{drives_enable_bit}), _wros_i32_le_bytes($r->{safety_ack_bit}), _wros_i32_le_bytes($r->{sample_rate_ms})]; }
sub kuka_fri_session_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996097; my $r = { session_state_req => _wros_read_i32_le($b, 4), ctrl_mode_code => _wros_read_i32_le($b, 8), drives_enable_bit => _wros_read_i32_le($b, 12), safety_ack_bit => _wros_read_i32_le($b, 16), sample_rate_ms => _wros_read_i32_le($b, 20) }; return kuka_fri_session_mode_cmd_validate($r) ? $r : undef; }
sub KukaFriSessionModeCmd { return kuka_fri_session_mode_cmd_sample(); }
sub kuka_fri_joint_torque_cmd_sample { return { axis_index => 3, pos_q_mrad => 500, stiffness_nm_rad => 450, damping_permille => 700, torque_overlay_mnm => 8000 }; }
sub kuka_fri_joint_torque_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{axis_index}, 0, 6); return 0 unless _wros_is_int_in($r->{pos_q_mrad}, -2967, 2967); return 0 unless _wros_is_int_in($r->{stiffness_nm_rad}, 0, 3000); return 0 unless _wros_is_int_in($r->{damping_permille}, 0, 1000); return 0 unless _wros_is_int_in($r->{torque_overlay_mnm}, -176000, 176000); return 1; }
sub kuka_fri_joint_torque_cmd_encode { my ($r) = @_; return undef unless kuka_fri_joint_torque_cmd_validate($r); return [_wros_i32_le_bytes(1464996098), _wros_i32_le_bytes($r->{axis_index}), _wros_i32_le_bytes($r->{pos_q_mrad}), _wros_i32_le_bytes($r->{stiffness_nm_rad}), _wros_i32_le_bytes($r->{damping_permille}), _wros_i32_le_bytes($r->{torque_overlay_mnm})]; }
sub kuka_fri_joint_torque_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996098; my $r = { axis_index => _wros_read_i32_le($b, 4), pos_q_mrad => _wros_read_i32_le($b, 8), stiffness_nm_rad => _wros_read_i32_le($b, 12), damping_permille => _wros_read_i32_le($b, 16), torque_overlay_mnm => _wros_read_i32_le($b, 20) }; return kuka_fri_joint_torque_cmd_validate($r) ? $r : undef; }
sub KukaFriJointTorqueCmd { return kuka_fri_joint_torque_cmd_sample(); }
sub kuka_rsi_cartesian_cmd_sample { return { rsi_frame_id => 42, dx_um => 1200, dy_um => -500, dz_um => 800, krc_dout_mask => 1 }; }
sub kuka_rsi_cartesian_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{rsi_frame_id}, 1, 99999); return 0 unless _wros_is_int_in($r->{dx_um}, -50000, 50000); return 0 unless _wros_is_int_in($r->{dy_um}, -50000, 50000); return 0 unless _wros_is_int_in($r->{dz_um}, -50000, 50000); return 0 unless _wros_is_int_in($r->{krc_dout_mask}, 0, 255); return 1; }
sub kuka_rsi_cartesian_cmd_encode { my ($r) = @_; return undef unless kuka_rsi_cartesian_cmd_validate($r); return [_wros_i32_le_bytes(1464996099), _wros_i32_le_bytes($r->{rsi_frame_id}), _wros_i32_le_bytes($r->{dx_um}), _wros_i32_le_bytes($r->{dy_um}), _wros_i32_le_bytes($r->{dz_um}), _wros_i32_le_bytes($r->{krc_dout_mask})]; }
sub kuka_rsi_cartesian_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996099; my $r = { rsi_frame_id => _wros_read_i32_le($b, 4), dx_um => _wros_read_i32_le($b, 8), dy_um => _wros_read_i32_le($b, 12), dz_um => _wros_read_i32_le($b, 16), krc_dout_mask => _wros_read_i32_le($b, 20) }; return kuka_rsi_cartesian_cmd_validate($r) ? $r : undef; }
sub KukaRsiCartesianCmd { return kuka_rsi_cartesian_cmd_sample(); }
sub kuka_fri_monitor_telemetry_sample { return { session_state_code => 4, tracking_perf_pct => 98, meas_q_mrad => 499, ext_tau_mnm => 650, kss_drives_on_bit => 1 }; }
sub kuka_fri_monitor_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{session_state_code}, 1, 5); return 0 unless _wros_is_int_in($r->{tracking_perf_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{meas_q_mrad}, -2967, 2967); return 0 unless _wros_is_int_in($r->{ext_tau_mnm}, -176000, 176000); return 0 unless _wros_is_int_in($r->{kss_drives_on_bit}, 0, 1); return 1; }
sub kuka_fri_monitor_telemetry_encode { my ($r) = @_; return undef unless kuka_fri_monitor_telemetry_validate($r); return [_wros_i32_le_bytes(1464996100), _wros_i32_le_bytes($r->{session_state_code}), _wros_i32_le_bytes($r->{tracking_perf_pct}), _wros_i32_le_bytes($r->{meas_q_mrad}), _wros_i32_le_bytes($r->{ext_tau_mnm}), _wros_i32_le_bytes($r->{kss_drives_on_bit})]; }
sub kuka_fri_monitor_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996100; my $r = { session_state_code => _wros_read_i32_le($b, 4), tracking_perf_pct => _wros_read_i32_le($b, 8), meas_q_mrad => _wros_read_i32_le($b, 12), ext_tau_mnm => _wros_read_i32_le($b, 16), kss_drives_on_bit => _wros_read_i32_le($b, 20) }; return kuka_fri_monitor_telemetry_validate($r) ? $r : undef; }
sub KukaFriMonitorTelemetry { return kuka_fri_monitor_telemetry_sample(); }
sub new_kuka_fri_session_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KukaFriSessionClient'; }
package UwRosV2::PlatformRobot::KukaFriSessionClient;
sub configure_fri_session_mode { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuka_fri_joint_overlay_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KukaFriJointOverlayClient'; }
package UwRosV2::PlatformRobot::KukaFriJointOverlayClient;
sub send_fri_joint_impedance_cmd { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuka_rsi_cartesian_io_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KukaRsiCartesianIoClient'; }
package UwRosV2::PlatformRobot::KukaRsiCartesianIoClient;
sub send_rsi_cartesian_corr { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuka_fri_monitor_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KukaFriMonitorClient'; }
package UwRosV2::PlatformRobot::KukaFriMonitorClient;
sub read_kss_and_fri_telemetry { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 7;
our $MUJOCO_NV = 7;
our $MUJOCO_NU = 7;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',vendor_native,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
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
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
