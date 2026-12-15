require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1".freeze
  DEFAULT_VERSION = 131072
  DEFAULT_PROFILE_ID = 1645821729
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 104
  WIRE_TYPE_COUNT = 67
  OFFICIAL_RECORD_COUNT = 67
  OFFICIAL_CONSTANT_COUNT = 76
  ROUTE_COUNT = 3575
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 1850
  COMMAND_ROUTE_COUNT = 1725
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 24
  OPERATIONS = [
    "kuka.version", "kuka.profile", "kuka.wire.decode", "kuka.wire.encode",
    "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"
  ].freeze
  PROFILES = {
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
  }.freeze
  WIRE_TYPES = {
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
  }.freeze
  OFFICIAL_CONSTANTS = {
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
  }.freeze
  OFFICIAL_RECORDS = [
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
  ].freeze
  ROUTES = [
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
    "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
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
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0].freeze
  RECORD_FIELDS = [
    { name: :cycle_time, num: 1, idx: 0, off: 5, w: 1, big: false, sample: [2] },
    { name: :drives_powered, num: 2, idx: 0, off: 6, w: 1, big: false, sample: [1] },
    { name: :guard_stop, num: 4, idx: 0, off: 8, w: 1, big: false, sample: [0] },
    { name: :operation_mode, num: 7, idx: 0, off: 11, w: 1, big: false, sample: [3] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 1, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("kuka.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("kuka.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("kuka.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("kuka.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("kuka.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("kuka.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("kuka.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("kuka.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 7
  DOMAIN_CONTROL_HZ = 1000
  KUKA_FRI_SESSION_IDLE = 1
  KUKA_FRI_MONITORING_READY = 2
  KUKA_FRI_COMMANDING_WAIT = 3
  KUKA_FRI_COMMANDING_ACTIVE = 4
  KUKA_CTRL_POSITION = 10
  KUKA_CTRL_JOINT_IMPEDANCE = 20
  KUKA_SAFETY_NORMAL = 0
  KUKA_DRIVES_ENABLE = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class KukaFriSessionModeCmd
    MAGIC = 1464996097
    attr_accessor :session_state_req, :ctrl_mode_code, :drives_enable_bit, :safety_ack_bit, :sample_rate_ms
    def initialize(session_state_req = 4, ctrl_mode_code = 20, drives_enable_bit = 1, safety_ack_bit = 1, sample_rate_ms = 1)
      @session_state_req = session_state_req; @ctrl_mode_code = ctrl_mode_code; @drives_enable_bit = drives_enable_bit; @safety_ack_bit = safety_ack_bit; @sample_rate_ms = sample_rate_ms
    end
    def self.sample; new; end
    def validate?
      @session_state_req.is_a?(Integer) && @session_state_req >= 1 && @session_state_req <= 5 && @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 10 && @ctrl_mode_code <= 30 && @drives_enable_bit.is_a?(Integer) && @drives_enable_bit >= 0 && @drives_enable_bit <= 1 && @safety_ack_bit.is_a?(Integer) && @safety_ack_bit >= 0 && @safety_ack_bit <= 1 && @sample_rate_ms.is_a?(Integer) && @sample_rate_ms >= 1 && @sample_rate_ms <= 20
    end
    def encode
      return nil unless validate?
      [1, 17, 82, 87, (@session_state_req & 0xff), ((@session_state_req >> 8) & 0xff), ((@session_state_req >> 16) & 0xff), ((@session_state_req >> 24) & 0xff), (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@drives_enable_bit & 0xff), ((@drives_enable_bit >> 8) & 0xff), ((@drives_enable_bit >> 16) & 0xff), ((@drives_enable_bit >> 24) & 0xff), (@safety_ack_bit & 0xff), ((@safety_ack_bit >> 8) & 0xff), ((@safety_ack_bit >> 16) & 0xff), ((@safety_ack_bit >> 24) & 0xff), (@sample_rate_ms & 0xff), ((@sample_rate_ms >> 8) & 0xff), ((@sample_rate_ms >> 16) & 0xff), ((@sample_rate_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KukaFriJointTorqueCmd
    MAGIC = 1464996098
    attr_accessor :axis_index, :pos_q_mrad, :stiffness_nm_rad, :damping_permille, :torque_overlay_mnm
    def initialize(axis_index = 3, pos_q_mrad = 500, stiffness_nm_rad = 450, damping_permille = 700, torque_overlay_mnm = 8000)
      @axis_index = axis_index; @pos_q_mrad = pos_q_mrad; @stiffness_nm_rad = stiffness_nm_rad; @damping_permille = damping_permille; @torque_overlay_mnm = torque_overlay_mnm
    end
    def self.sample; new; end
    def validate?
      @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 6 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -2967 && @pos_q_mrad <= 2967 && @stiffness_nm_rad.is_a?(Integer) && @stiffness_nm_rad >= 0 && @stiffness_nm_rad <= 3000 && @damping_permille.is_a?(Integer) && @damping_permille >= 0 && @damping_permille <= 1000 && @torque_overlay_mnm.is_a?(Integer) && @torque_overlay_mnm >= -176000 && @torque_overlay_mnm <= 176000
    end
    def encode
      return nil unless validate?
      [2, 17, 82, 87, (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@stiffness_nm_rad & 0xff), ((@stiffness_nm_rad >> 8) & 0xff), ((@stiffness_nm_rad >> 16) & 0xff), ((@stiffness_nm_rad >> 24) & 0xff), (@damping_permille & 0xff), ((@damping_permille >> 8) & 0xff), ((@damping_permille >> 16) & 0xff), ((@damping_permille >> 24) & 0xff), (@torque_overlay_mnm & 0xff), ((@torque_overlay_mnm >> 8) & 0xff), ((@torque_overlay_mnm >> 16) & 0xff), ((@torque_overlay_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KukaRsiCartesianCmd
    MAGIC = 1464996099
    attr_accessor :rsi_frame_id, :dx_um, :dy_um, :dz_um, :krc_dout_mask
    def initialize(rsi_frame_id = 42, dx_um = 1200, dy_um = -500, dz_um = 800, krc_dout_mask = 1)
      @rsi_frame_id = rsi_frame_id; @dx_um = dx_um; @dy_um = dy_um; @dz_um = dz_um; @krc_dout_mask = krc_dout_mask
    end
    def self.sample; new; end
    def validate?
      @rsi_frame_id.is_a?(Integer) && @rsi_frame_id >= 1 && @rsi_frame_id <= 99999 && @dx_um.is_a?(Integer) && @dx_um >= -50000 && @dx_um <= 50000 && @dy_um.is_a?(Integer) && @dy_um >= -50000 && @dy_um <= 50000 && @dz_um.is_a?(Integer) && @dz_um >= -50000 && @dz_um <= 50000 && @krc_dout_mask.is_a?(Integer) && @krc_dout_mask >= 0 && @krc_dout_mask <= 255
    end
    def encode
      return nil unless validate?
      [3, 17, 82, 87, (@rsi_frame_id & 0xff), ((@rsi_frame_id >> 8) & 0xff), ((@rsi_frame_id >> 16) & 0xff), ((@rsi_frame_id >> 24) & 0xff), (@dx_um & 0xff), ((@dx_um >> 8) & 0xff), ((@dx_um >> 16) & 0xff), ((@dx_um >> 24) & 0xff), (@dy_um & 0xff), ((@dy_um >> 8) & 0xff), ((@dy_um >> 16) & 0xff), ((@dy_um >> 24) & 0xff), (@dz_um & 0xff), ((@dz_um >> 8) & 0xff), ((@dz_um >> 16) & 0xff), ((@dz_um >> 24) & 0xff), (@krc_dout_mask & 0xff), ((@krc_dout_mask >> 8) & 0xff), ((@krc_dout_mask >> 16) & 0xff), ((@krc_dout_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KukaFriMonitorTelemetry
    MAGIC = 1464996100
    attr_accessor :session_state_code, :tracking_perf_pct, :meas_q_mrad, :ext_tau_mnm, :kss_drives_on_bit
    def initialize(session_state_code = 4, tracking_perf_pct = 98, meas_q_mrad = 499, ext_tau_mnm = 650, kss_drives_on_bit = 1)
      @session_state_code = session_state_code; @tracking_perf_pct = tracking_perf_pct; @meas_q_mrad = meas_q_mrad; @ext_tau_mnm = ext_tau_mnm; @kss_drives_on_bit = kss_drives_on_bit
    end
    def self.sample; new; end
    def validate?
      @session_state_code.is_a?(Integer) && @session_state_code >= 1 && @session_state_code <= 5 && @tracking_perf_pct.is_a?(Integer) && @tracking_perf_pct >= 0 && @tracking_perf_pct <= 100 && @meas_q_mrad.is_a?(Integer) && @meas_q_mrad >= -2967 && @meas_q_mrad <= 2967 && @ext_tau_mnm.is_a?(Integer) && @ext_tau_mnm >= -176000 && @ext_tau_mnm <= 176000 && @kss_drives_on_bit.is_a?(Integer) && @kss_drives_on_bit >= 0 && @kss_drives_on_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 17, 82, 87, (@session_state_code & 0xff), ((@session_state_code >> 8) & 0xff), ((@session_state_code >> 16) & 0xff), ((@session_state_code >> 24) & 0xff), (@tracking_perf_pct & 0xff), ((@tracking_perf_pct >> 8) & 0xff), ((@tracking_perf_pct >> 16) & 0xff), ((@tracking_perf_pct >> 24) & 0xff), (@meas_q_mrad & 0xff), ((@meas_q_mrad >> 8) & 0xff), ((@meas_q_mrad >> 16) & 0xff), ((@meas_q_mrad >> 24) & 0xff), (@ext_tau_mnm & 0xff), ((@ext_tau_mnm >> 8) & 0xff), ((@ext_tau_mnm >> 16) & 0xff), ((@ext_tau_mnm >> 24) & 0xff), (@kss_drives_on_bit & 0xff), ((@kss_drives_on_bit >> 8) & 0xff), ((@kss_drives_on_bit >> 16) & 0xff), ((@kss_drives_on_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KukaFriSessionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_fri_session_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KukaFriJointOverlayClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_fri_joint_impedance_cmd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KukaRsiCartesianIoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_rsi_cartesian_corr(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KukaFriMonitorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_kss_and_fri_telemetry(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 7
  MUJOCO_NV = 7
  MUJOCO_NU = 7
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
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
  }.freeze
  NATIVE_GROUP_SET = {
    "vendor_native" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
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
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
