# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for kuka.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/kuka/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.kuka.v1"
wros_default_version <- 131072
wros_default_profile_id <- 1645821729
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 104L
wros_wire_type_count <- 67L
wros_official_record_count <- 67L
wros_official_constant_count <- 76L
wros_route_count <- 3575L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 1850L
wros_command_route_count <- 1725L
wros_rt_op_count <- 0L
wros_native_method_count <- 24L
wros_operations <- c(
  "kuka.version", "kuka.profile", "kuka.wire.decode", "kuka.wire.encode",
  "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"
)
wros_profiles <- list(
  PROFILE_EAC_HEAD_2_0_0 = 1769215551, PROFILE_EAC_1_3_0 = 2434008114, PROFILE_EAC_1_3_1 = 2450785733, PROFILE_EAC_1_4_0 = 2722190991,
  PROFILE_EAC_1_4_1 = 2705413372, PROFILE_EAC_2_0_0 = 4204571414, PROFILE_FRI_1_11_0 = 2677494039, PROFILE_FRI_1_13_0 = 1234734253,
  PROFILE_FRI_1_14_0 = 3837293828, PROFILE_FRI_1_15_0 = 3405135787, PROFILE_FRI_1_16_0 = 2389311162, PROFILE_FRI_1_17_0 = 4125476705,
  PROFILE_FRI_2_5_0 = 513508745, PROFILE_FRI_2_6_0 = 240891340, PROFILE_FRI_2_7_0 = 1956268531, PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201,
  PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452, PROFILE_IIQKA_OS2_2_0_0 = 1645821729, PROFILE_IIWA_MOVEIT_1_4_0 = 260836321, PROFILE_IIWA_1_1_0 = 2635446719,
  PROFILE_IIWA_1_2_0 = 3756711566, PROFILE_IIWA_1_2_5 = 3840599661, PROFILE_IIWA_1_3_0 = 1187464053, PROFILE_IIWA_2_3_1 = 51942631,
  PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860, PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567, PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338, PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448,
  PROFILE_KROSHU_0_0_1 = 2108413734, PROFILE_KROSHU_0_0_2 = 2091636115, PROFILE_KROSHU_0_0_3 = 2074858496, PROFILE_KROSHU_0_0_4 = 2192301829,
  PROFILE_KROSHU_0_0_5 = 2175524210, PROFILE_KROSHU_0_0_6 = 2158746591, PROFILE_KROSHU_0_0_7 = 2141968972, PROFILE_KROSHU_0_9_0 = 2402084634,
  PROFILE_KROSHU_0_9_1 = 2418862253, PROFILE_KROSHU_0_9_2 = 2368529396, PROFILE_KROSHU_1_0_0 = 1859239526, PROFILE_KROSHU_1_1_0 = 1974411053,
  PROFILE_KROSHU_2_0_0 = 3283853459, PROFILE_KSS_EKI_2_0_0 = 3967730588, PROFILE_KSS_MXA_2_0_0 = 573768899, PROFILE_KSS_RSI_2_0_0 = 589044077,
  PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930, PROFILE_LBR_FOXY_1_1_3 = 2059532327, PROFILE_LBR_FOXY_1_1_5 = 2025977089, PROFILE_LBR_GALACTIC_1_0_0 = 1249361429,
  PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963, PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420, PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039, PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658,
  PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297, PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678, PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059, PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440,
  PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246, PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365, PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746, PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127,
  PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616, PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235, PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854, PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473,
  PROFILE_LBR_HUMBLE_1_2_0 = 2269821660, PROFILE_LBR_HUMBLE_1_2_1 = 2286599279, PROFILE_LBR_HUMBLE_1_2_2 = 2303376898, PROFILE_LBR_HUMBLE_1_2_3 = 2320154517,
  PROFILE_LBR_HUMBLE_1_2_4 = 2202711184, PROFILE_LBR_HUMBLE_1_2_5 = 2219488803, PROFILE_LBR_HUMBLE_1_3_0 = 3995541443, PROFILE_LBR_HUMBLE_1_3_1 = 3978763824,
  PROFILE_LBR_HUMBLE_1_4_0 = 2246852190, PROFILE_LBR_HUMBLE_1_4_1 = 2263629809, PROFILE_LBR_HUMBLE_1_4_2 = 2213296952, PROFILE_LBR_HUMBLE_1_4_3 = 2230074571,
  PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616, PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459, PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541, PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764,
  PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383, PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002, PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621, PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483,
  PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543, PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334, PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212, PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285,
  PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666, PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047, PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428, PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270,
  PROFILE_LBR_MELODIC_0_0_0 = 3308160899, PROFILE_LBR_NOETIC_0_0_0 = 2698457472, PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497, PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589,
  PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702, PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798, PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664, PROFILE_YOUBOT_1_0_0 = 3468441526,
  PROFILE_YOUBOT_1_1_0 = 3573167293, PROFILE_YOUBOT_1_1_1 = 3556389674, PROFILE_YOUBOT_1_1_2 = 3539612055, PROFILE_YOUBOT_1_1_3 = 3522834436
)
wros_wire_types <- list(
  WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885,
  WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766,
  WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
  WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
  WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083, WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428, WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028, WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807,
  WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282, WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992, WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353,
  WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
  WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616, WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000,
  WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880, WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100,
  WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680, WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
  WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005, WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352, WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546,
  WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424,
  WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178, WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991, WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201,
  WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345, WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3L, CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1L,
  CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4L, CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5L,
  CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1L,
  CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2L, CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0L, CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3L,
  CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4L, CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2L, CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1L, CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0L,
  CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13L, CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11L, CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10L, CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14L,
  CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15L, CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60L,
  CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50L, CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5L
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
  "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
  "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
  "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
)
wros_feedback_routes <- c(
  "/eac/MotionStateExternal"
)
wros_command_routes <- c(
  "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states", "/robot_manager/get_available_transitions", "/robot_manager/get_state",
  "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState", "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile",
  "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
)
wros_rt_operations <- list(
)
.wros_make_set_env <- function(keys) { e <- new.env(hash = TRUE, parent = emptyenv()); for (k in keys) assign(k, TRUE, envir = e); e }
.wros_official_records_env <- .wros_make_set_env(wros_official_records)
.wros_routes_env <- .wros_make_set_env(wros_routes)
.wros_route_roles_env <- new.env(hash = TRUE, parent = emptyenv())
for (.k in wros_feedback_routes) assign(.k, 'feedback', envir = .wros_route_roles_env)
for (.k in wros_command_routes) assign(.k, 'command', envir = .wros_route_roles_env)
.wros_rt_op_env <- new.env(hash = TRUE, parent = emptyenv())
for (.nm in names(wros_rt_operations)) assign(.nm, wros_rt_operations[[.nm]], envir = .wros_rt_op_env)
.wros_key_ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
.wros_plat_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
.wros_plat_is_u64 <- function(v) .wros_plat_is_int(v) && v >= 0 && v <= 9007199254740991
.wros_plat_is_bytes <- function(b, min_len) { if (length(b) < min_len) return(FALSE); if (is.raw(b)) return(TRUE); is.numeric(b) && !is.logical(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255) }
wros_has_official_record <- function(name) if (.wros_key_ok(name)) exists(name, envir = .wros_official_records_env, inherits = FALSE) else FALSE
wros_has_route <- function(endpoint) if (.wros_key_ok(endpoint)) exists(endpoint, envir = .wros_routes_env, inherits = FALSE) else FALSE
wros_route_role <- function(endpoint) if (.wros_key_ok(endpoint)) get0(endpoint, envir = .wros_route_roles_env, inherits = FALSE, ifnotfound = NULL) else NULL
wros_agp_page_count <- function(total_len, page_cap) { if (!.wros_plat_is_u64(total_len) || total_len <= 0 || !.wros_plat_is_int(page_cap) || page_cap <= 0 || page_cap > 4294967295) return(0L); q <- trunc((as.numeric(total_len) - 1) / as.numeric(page_cap)) + 1; if (q <= 2147483647) as.integer(q) else q }
wros_rt_op_name <- function(type_id) { if (!.wros_plat_is_int(type_id)) return(NULL); get0(as.character(type_id), envir = .wros_rt_op_env, inherits = FALSE, ifnotfound = NULL) }
wros_agp_encode_page <- function(flags, total_len, page_offset, payload) {
  if (!.wros_plat_is_int(flags) || flags < 0 || flags > 4294967295 || !.wros_plat_is_u64(total_len) || !.wros_plat_is_int(page_offset) || page_offset < 0 || page_offset > 4294967295) return(NULL)
  if (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L)) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  if (as.numeric(page_offset) + as.numeric(plen) > as.numeric(total_len)) return(NULL)
  out <- integer(24L + plen)
  out[1] <- 65L; out[2] <- 71L; out[3] <- 80L; out[4] <- 1L
  v <- as.numeric(flags); for (i in 1:4) { out[4L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(total_len); for (i in 1:8) { out[8L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(page_offset); for (i in 1:4) { out[16L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(plen); for (i in 1:4) { out[20L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  if (plen > 0L) out[25L:(24L + plen)] <- as.integer(payload)
  out
}
wros_agp_decode_page <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 24L) || as.integer(frame[1]) != 65L || as.integer(frame[2]) != 71L || as.integer(frame[3]) != 80L || as.integer(frame[4]) != 1L) return(NULL)
  u32 <- function(idx) {
    s <- 0; m <- 1
    for (i in 0:3) { s <- s + as.numeric(frame[idx + i]) * m; m <- m * 256 }
    s
  }
  fl <- u32(5L); off <- u32(17L); pl <- u32(21L)
  tl <- 0; m <- 1; for (i in 0:7) { tl <- tl + as.numeric(frame[9L + i]) * m; m <- m * 256 }
  if ((24 + pl) != length(frame) || (off + pl) > tl) return(NULL)
  pay <- if (length(frame) > 24L) as.integer(frame[25L:length(frame)]) else integer(0)
  list(flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay)
}
wros_record_fields <- list(
  list(name = "cycle_time", num = 1L, idx = 0L, off = 6L, w = 1L, big = FALSE, sample = c(2L)),
  list(name = "drives_powered", num = 2L, idx = 0L, off = 7L, w = 1L, big = FALSE, sample = c(1L)),
  list(name = "guard_stop", num = 4L, idx = 0L, off = 9L, w = 1L, big = FALSE, sample = c(0L)),
  list(name = "operation_mode", num = 7L, idx = 0L, off = 12L, w = 1L, big = FALSE, sample = c(3L))
)

wros_sample_observation <- function() {
  rec <- list()
  for (f in wros_record_fields) rec[[f$name]] <- f$sample
  rec
}

wros_decode_observation <- function(data) {
  if (is.null(data)) return(NULL)
  n <- length(data)
  rec <- list()
  attr(rec, "wire") <- as.integer(data)
  for (f in wros_record_fields) {
    loc <- new.env(parent = emptyenv())
    v <- wros_project_bytes(data, n, 1L, f$num, f$idx, loc)
    if (is.null(v)) return(NULL)
    rec[[f$name]] <- v
    attr(rec, "positions")[[f$name]] <- as.list(loc)
  }
  rec
}

wros_encode_observation <- function(rec) {
  if (!is.list(rec)) return(NULL)
  out <- attr(rec, "wire"); if (is.null(out)) out <- as.integer(wros_sample_frame)
  for (f in wros_record_fields) {
    v <- rec[[f$name]]
    if (is.null(v) || length(v) != f$w) return(NULL)
    loc <- attr(rec, "positions")[[f$name]]; if (is.null(loc)) loc <- f
    for (k in seq_len(f$w)) {
      si <- if (loc$big) (f$w - k + 1L) else k
      out[loc$off + k - 1L] <- as.integer(v[si])
    }
  }
  out
}

wros_encode_command_envelope <- function(seq, payload) {
  if (!.wros_plat_is_u64(seq) || (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L))) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  out <- integer(8L + plen)
  s <- as.numeric(seq)
  for (i in 1:8) {
    out[i] <- as.integer(s %% 256)
    s <- floor(s / 256)
  }
  if (plen > 0L) out[9:(8L + plen)] <- as.integer(payload)
  out
}

wros_decode_feedback_envelope <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 8L)) return(NULL)
  seq <- 0
  mul <- 1
  for (i in 1:8) {
    seq <- seq + as.numeric(frame[i]) * mul
    mul <- mul * 256
  }
  payload <- if (length(frame) > 8L) as.integer(frame[9:length(frame)]) else integer(0)
  list(sequence = seq, payload = payload)
}

wros_robot_client <- function(memory_index = 0L, capability = 0, transport = NULL) {
  list(
    memory_index = memory_index,
    capability = capability,
    version = function() {
      if (!is.null(transport)) transport("kuka.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("kuka.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("kuka.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("kuka.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("kuka.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("kuka.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("kuka.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("kuka.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kuka.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kuka.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("kuka.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 7L
wros_domain_control_hz <- 1000L
wros_domain_enums <- list(
  KUKA_FRI_SESSION_IDLE = 1L, KUKA_FRI_MONITORING_READY = 2L, KUKA_FRI_COMMANDING_WAIT = 3L, KUKA_FRI_COMMANDING_ACTIVE = 4L, KUKA_CTRL_POSITION = 10L, KUKA_CTRL_JOINT_IMPEDANCE = 20L, KUKA_SAFETY_NORMAL = 0L, KUKA_DRIVES_ENABLE = 1L
)
wros_write_i32_le <- function(v) {
  u <- as.numeric(v); if (u < 0) u <- u + 4294967296
  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))
}
wros_read_i32_le <- function(b, off) {
  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216
  if (u >= 2147483648) u <- u - 4294967296
  as.integer(u)
}
wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi
wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L
wros_kuka_fri_session_mode_cmd_sample <- function() list(session_state_req = 4L, ctrl_mode_code = 20L, drives_enable_bit = 1L, safety_ack_bit = 1L, sample_rate_ms = 1L)
wros_kuka_fri_session_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$session_state_req, 1L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$ctrl_mode_code, 10L, 30L)) return(FALSE)
  if (!wros_is_int_in(r$drives_enable_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$safety_ack_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$sample_rate_ms, 1L, 20L)) return(FALSE)
  TRUE
}
wros_kuka_fri_session_mode_cmd_encode <- function(r) {
  if (!wros_kuka_fri_session_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464996097), wros_write_i32_le(r$session_state_req), wros_write_i32_le(r$ctrl_mode_code), wros_write_i32_le(r$drives_enable_bit), wros_write_i32_le(r$safety_ack_bit), wros_write_i32_le(r$sample_rate_ms))
}
wros_kuka_fri_session_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464996097L) return(NULL)
  r <- list(session_state_req = wros_read_i32_le(b, 5L), ctrl_mode_code = wros_read_i32_le(b, 9L), drives_enable_bit = wros_read_i32_le(b, 13L), safety_ack_bit = wros_read_i32_le(b, 17L), sample_rate_ms = wros_read_i32_le(b, 21L))
  if (wros_kuka_fri_session_mode_cmd_validate(r)) r else NULL
}
KukaFriSessionModeCmd <- list(sample = wros_kuka_fri_session_mode_cmd_sample, validate = wros_kuka_fri_session_mode_cmd_validate, encode = wros_kuka_fri_session_mode_cmd_encode, decode = wros_kuka_fri_session_mode_cmd_decode)
wros_kuka_fri_joint_torque_cmd_sample <- function() list(axis_index = 3L, pos_q_mrad = 500L, stiffness_nm_rad = 450L, damping_permille = 700L, torque_overlay_mnm = 8000L)
wros_kuka_fri_joint_torque_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$axis_index, 0L, 6L)) return(FALSE)
  if (!wros_is_int_in(r$pos_q_mrad, -2967L, 2967L)) return(FALSE)
  if (!wros_is_int_in(r$stiffness_nm_rad, 0L, 3000L)) return(FALSE)
  if (!wros_is_int_in(r$damping_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$torque_overlay_mnm, -176000L, 176000L)) return(FALSE)
  TRUE
}
wros_kuka_fri_joint_torque_cmd_encode <- function(r) {
  if (!wros_kuka_fri_joint_torque_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464996098), wros_write_i32_le(r$axis_index), wros_write_i32_le(r$pos_q_mrad), wros_write_i32_le(r$stiffness_nm_rad), wros_write_i32_le(r$damping_permille), wros_write_i32_le(r$torque_overlay_mnm))
}
wros_kuka_fri_joint_torque_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464996098L) return(NULL)
  r <- list(axis_index = wros_read_i32_le(b, 5L), pos_q_mrad = wros_read_i32_le(b, 9L), stiffness_nm_rad = wros_read_i32_le(b, 13L), damping_permille = wros_read_i32_le(b, 17L), torque_overlay_mnm = wros_read_i32_le(b, 21L))
  if (wros_kuka_fri_joint_torque_cmd_validate(r)) r else NULL
}
KukaFriJointTorqueCmd <- list(sample = wros_kuka_fri_joint_torque_cmd_sample, validate = wros_kuka_fri_joint_torque_cmd_validate, encode = wros_kuka_fri_joint_torque_cmd_encode, decode = wros_kuka_fri_joint_torque_cmd_decode)
wros_kuka_rsi_cartesian_cmd_sample <- function() list(rsi_frame_id = 42L, dx_um = 1200L, dy_um = -500L, dz_um = 800L, krc_dout_mask = 1L)
wros_kuka_rsi_cartesian_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$rsi_frame_id, 1L, 99999L)) return(FALSE)
  if (!wros_is_int_in(r$dx_um, -50000L, 50000L)) return(FALSE)
  if (!wros_is_int_in(r$dy_um, -50000L, 50000L)) return(FALSE)
  if (!wros_is_int_in(r$dz_um, -50000L, 50000L)) return(FALSE)
  if (!wros_is_int_in(r$krc_dout_mask, 0L, 255L)) return(FALSE)
  TRUE
}
wros_kuka_rsi_cartesian_cmd_encode <- function(r) {
  if (!wros_kuka_rsi_cartesian_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464996099), wros_write_i32_le(r$rsi_frame_id), wros_write_i32_le(r$dx_um), wros_write_i32_le(r$dy_um), wros_write_i32_le(r$dz_um), wros_write_i32_le(r$krc_dout_mask))
}
wros_kuka_rsi_cartesian_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464996099L) return(NULL)
  r <- list(rsi_frame_id = wros_read_i32_le(b, 5L), dx_um = wros_read_i32_le(b, 9L), dy_um = wros_read_i32_le(b, 13L), dz_um = wros_read_i32_le(b, 17L), krc_dout_mask = wros_read_i32_le(b, 21L))
  if (wros_kuka_rsi_cartesian_cmd_validate(r)) r else NULL
}
KukaRsiCartesianCmd <- list(sample = wros_kuka_rsi_cartesian_cmd_sample, validate = wros_kuka_rsi_cartesian_cmd_validate, encode = wros_kuka_rsi_cartesian_cmd_encode, decode = wros_kuka_rsi_cartesian_cmd_decode)
wros_kuka_fri_monitor_telemetry_sample <- function() list(session_state_code = 4L, tracking_perf_pct = 98L, meas_q_mrad = 499L, ext_tau_mnm = 650L, kss_drives_on_bit = 1L)
wros_kuka_fri_monitor_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$session_state_code, 1L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$tracking_perf_pct, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$meas_q_mrad, -2967L, 2967L)) return(FALSE)
  if (!wros_is_int_in(r$ext_tau_mnm, -176000L, 176000L)) return(FALSE)
  if (!wros_is_int_in(r$kss_drives_on_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_kuka_fri_monitor_telemetry_encode <- function(r) {
  if (!wros_kuka_fri_monitor_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464996100), wros_write_i32_le(r$session_state_code), wros_write_i32_le(r$tracking_perf_pct), wros_write_i32_le(r$meas_q_mrad), wros_write_i32_le(r$ext_tau_mnm), wros_write_i32_le(r$kss_drives_on_bit))
}
wros_kuka_fri_monitor_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464996100L) return(NULL)
  r <- list(session_state_code = wros_read_i32_le(b, 5L), tracking_perf_pct = wros_read_i32_le(b, 9L), meas_q_mrad = wros_read_i32_le(b, 13L), ext_tau_mnm = wros_read_i32_le(b, 17L), kss_drives_on_bit = wros_read_i32_le(b, 21L))
  if (wros_kuka_fri_monitor_telemetry_validate(r)) r else NULL
}
KukaFriMonitorTelemetry <- list(sample = wros_kuka_fri_monitor_telemetry_sample, validate = wros_kuka_fri_monitor_telemetry_validate, encode = wros_kuka_fri_monitor_telemetry_encode, decode = wros_kuka_fri_monitor_telemetry_decode)
wros_new_kuka_fri_session_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$configure_fri_session_mode <- function(cmd) {
    w <- wros_kuka_fri_session_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KukaFriSessionClient <- wros_new_kuka_fri_session_client
wros_new_kuka_fri_joint_overlay_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_fri_joint_impedance_cmd <- function(cmd) {
    w <- wros_kuka_fri_joint_torque_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KukaFriJointOverlayClient <- wros_new_kuka_fri_joint_overlay_client
wros_new_kuka_rsi_cartesian_io_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_rsi_cartesian_corr <- function(cmd) {
    w <- wros_kuka_rsi_cartesian_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
KukaRsiCartesianIoClient <- wros_new_kuka_rsi_cartesian_io_client
wros_new_kuka_fri_monitor_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$read_kss_and_fri_telemetry <- function(cmd) {
    w <- wros_kuka_fri_monitor_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
KukaFriMonitorClient <- wros_new_kuka_fri_monitor_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 7L
wros_mujoco_nv <- 7L
wros_mujoco_nu <- 7L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,'
)
wros_native_group_chunks <- c(
  ',vendor_native,'
)
.wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
.wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
wros_has_native_method <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_method_env, inherits = FALSE)
}
wros_has_native_group <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_group_env, inherits = FALSE)
}
wros_mujoco_submit_template_288 <- c(
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  8L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 19L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 112L, 111L, 115L, 105L, 116L,
  105L, 111L, 110L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 36L, 174L, 149L, 136L, 66L,
  81L, 32L, 232L, 249L, 128L, 106L, 124L, 177L, 103L, 119L, 153L, 177L, 76L, 231L, 217L, 21L,
  232L, 47L, 195L, 59L, 126L, 246L, 177L, 105L, 126L, 188L, 196L, 25L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 114L, 97L,
  100L, 105L, 97L, 110L, 46L, 108L, 111L, 103L, 105L, 99L, 97L, 108L, 32L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 221L, 100L, 142L, 193L, 224L, 11L, 176L, 172L, 99L, 68L, 14L, 33L,
  34L, 201L, 227L, 220L, 155L, 233L, 230L, 53L, 255L, 59L, 178L, 247L, 124L, 138L, 69L, 58L,
  32L, 4L, 170L, 36L, 16L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 115L, 105L, 109L, 117L,
  108L, 97L, 116L, 105L, 111L, 110L, 46L, 106L, 111L, 105L, 110L, 116L, 4L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 108L, 101L, 54L, 52L, 8L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L
)
wros_write_u64_le_into <- function(out, off1, v) {
  cur <- as.numeric(v)
  for (i in 0:7) {
    b <- cur %% 256
    out[off1 + i] <- as.integer(b)
    cur <- floor((cur - b) / 256)
  }
  out
}
wros_read_u64_le <- function(b, off1) {
  r <- 0; p <- 1
  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }
  r
}
wros_mrad_f64_le_bytes <- function(angle_mrad) {
  a <- as.numeric(angle_mrad)
  if (a == 0) return(rep(0L, 8L))
  sign <- if (a < 0) 1 else 0
  n <- abs(a); d <- 1000; e <- 0
  while (n >= d * 2) { d <- d * 2; e <- e + 1 }
  while (n < d) { n <- n * 2; e <- e - 1 }
  n <- n - d
  hi20 <- 0; mid16 <- 0; lo16 <- 0
  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }
  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {
    lo16 <- lo16 + 1
    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }
  }
  hi20_hi4 <- floor(hi20 / 65536)
  b45 <- hi20 %% 65536
  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))
}
wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991
wros_is_bytes_min <- function(b, min_len) {
  if (length(b) < min_len) return(FALSE)
  if (is.raw(b)) return(TRUE)
  if (!is.numeric(b) || is.logical(b)) return(FALSE)
  xs <- b[seq_len(min_len)]
  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)
}
wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)
wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {
  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)
  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)
  q <- trunc(num / 1000)
  if (q > 1000) return(1000L)
  if (q < -1000) return(-1000L)
  as.integer(q)
}
wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {
  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)
  out <- wros_mujoco_submit_template_288
  out <- wros_write_u64_le_into(out, 1L, seq)
  out <- wros_write_u64_le_into(out, 9L, deadline_ns)
  out <- wros_write_u64_le_into(out, 33L, seq)
  fb <- wros_mrad_f64_le_bytes(angle_mrad)
  out[257L:264L] <- fb
  out <- wros_write_u64_le_into(out, 281L, deadline_ns)
  out
}
wros_mujoco_decode_driver_result <- function(frame) {
  if (!wros_is_bytes_min(frame, 24L)) return(NULL)
  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))
}
