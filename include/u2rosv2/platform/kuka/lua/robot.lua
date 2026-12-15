-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for kuka.
local obs = require("uwrosv2/platform/kuka/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1"
M.DEFAULT_VERSION = 131072
M.DEFAULT_PROFILE_ID = 1645821729
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 104
M.WIRE_TYPE_COUNT = 67
M.OFFICIAL_RECORD_COUNT = 67
M.OFFICIAL_CONSTANT_COUNT = 76
M.ROUTE_COUNT = 3575
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 1850
M.COMMAND_ROUTE_COUNT = 1725
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 24
M.OPERATIONS = {
    "kuka.version", "kuka.profile", "kuka.wire.decode", "kuka.wire.encode",
    "kuka.feedback.submit", "kuka.feedback.take", "kuka.command.submit", "kuka.command.result"
}
M.PROFILES = {
    PROFILE_EAC_HEAD_2_0_0 = 1769215551,
    PROFILE_EAC_1_3_0 = 2434008114,
    PROFILE_EAC_1_3_1 = 2450785733,
    PROFILE_EAC_1_4_0 = 2722190991,
    PROFILE_EAC_1_4_1 = 2705413372,
    PROFILE_EAC_2_0_0 = 4204571414,
    PROFILE_FRI_1_11_0 = 2677494039,
    PROFILE_FRI_1_13_0 = 1234734253,
    PROFILE_FRI_1_14_0 = 3837293828,
    PROFILE_FRI_1_15_0 = 3405135787,
    PROFILE_FRI_1_16_0 = 2389311162,
    PROFILE_FRI_1_17_0 = 4125476705,
    PROFILE_FRI_2_5_0 = 513508745,
    PROFILE_FRI_2_6_0 = 240891340,
    PROFILE_FRI_2_7_0 = 1956268531,
    PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201,
    PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452,
    PROFILE_IIQKA_OS2_2_0_0 = 1645821729,
    PROFILE_IIWA_MOVEIT_1_4_0 = 260836321,
    PROFILE_IIWA_1_1_0 = 2635446719,
    PROFILE_IIWA_1_2_0 = 3756711566,
    PROFILE_IIWA_1_2_5 = 3840599661,
    PROFILE_IIWA_1_3_0 = 1187464053,
    PROFILE_IIWA_2_3_1 = 51942631,
    PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860,
    PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567,
    PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338,
    PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448,
    PROFILE_KROSHU_0_0_1 = 2108413734,
    PROFILE_KROSHU_0_0_2 = 2091636115,
    PROFILE_KROSHU_0_0_3 = 2074858496,
    PROFILE_KROSHU_0_0_4 = 2192301829,
    PROFILE_KROSHU_0_0_5 = 2175524210,
    PROFILE_KROSHU_0_0_6 = 2158746591,
    PROFILE_KROSHU_0_0_7 = 2141968972,
    PROFILE_KROSHU_0_9_0 = 2402084634,
    PROFILE_KROSHU_0_9_1 = 2418862253,
    PROFILE_KROSHU_0_9_2 = 2368529396,
    PROFILE_KROSHU_1_0_0 = 1859239526,
    PROFILE_KROSHU_1_1_0 = 1974411053,
    PROFILE_KROSHU_2_0_0 = 3283853459,
    PROFILE_KSS_EKI_2_0_0 = 3967730588,
    PROFILE_KSS_MXA_2_0_0 = 573768899,
    PROFILE_KSS_RSI_2_0_0 = 589044077,
    PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930,
    PROFILE_LBR_FOXY_1_1_3 = 2059532327,
    PROFILE_LBR_FOXY_1_1_5 = 2025977089,
    PROFILE_LBR_GALACTIC_1_0_0 = 1249361429,
    PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039,
    PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059,
    PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440,
    PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746,
    PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854,
    PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473,
    PROFILE_LBR_HUMBLE_1_2_0 = 2269821660,
    PROFILE_LBR_HUMBLE_1_2_1 = 2286599279,
    PROFILE_LBR_HUMBLE_1_2_2 = 2303376898,
    PROFILE_LBR_HUMBLE_1_2_3 = 2320154517,
    PROFILE_LBR_HUMBLE_1_2_4 = 2202711184,
    PROFILE_LBR_HUMBLE_1_2_5 = 2219488803,
    PROFILE_LBR_HUMBLE_1_3_0 = 3995541443,
    PROFILE_LBR_HUMBLE_1_3_1 = 3978763824,
    PROFILE_LBR_HUMBLE_1_4_0 = 2246852190,
    PROFILE_LBR_HUMBLE_1_4_1 = 2263629809,
    PROFILE_LBR_HUMBLE_1_4_2 = 2213296952,
    PROFILE_LBR_HUMBLE_1_4_3 = 2230074571,
    PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616,
    PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459,
    PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541,
    PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764,
    PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383,
    PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002,
    PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621,
    PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483,
    PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543,
    PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334,
    PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212,
    PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285,
    PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666,
    PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047,
    PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428,
    PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270,
    PROFILE_LBR_MELODIC_0_0_0 = 3308160899,
    PROFILE_LBR_NOETIC_0_0_0 = 2698457472,
    PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497,
    PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589,
    PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702,
    PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798,
    PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664,
    PROFILE_YOUBOT_1_0_0 = 3468441526,
    PROFILE_YOUBOT_1_1_0 = 3573167293,
    PROFILE_YOUBOT_1_1_1 = 3556389674,
    PROFILE_YOUBOT_1_1_2 = 3539612055,
    PROFILE_YOUBOT_1_1_3 = 3522834436,
}
M.WIRE_TYPES = {
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083,
    WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428,
    WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992,
    WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680,
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424,
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4,
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2,
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15,
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
    "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/eac/MotionStateExternal"] = 'feedback',
    ["/joint_trajectory_controller/follow_joint_trajectory/_action/get_result"] = 'command',
    ["/robot_manager/get_available_states"] = 'command',
    ["/robot_manager/get_available_transitions"] = 'command',
    ["/robot_manager/get_state"] = 'command',
    ["/robot_manager/get_transition_graph"] = 'command',
    ["/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState"] = 'command',
    ["/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel"] = 'command',
    ["/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile"] = 'command',
    ["/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring"] = 'command',
    ["/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "cycle_time", num = 1, idx = 0, off = 6, w = 1, big = false, sample = { 2 } },
    { name = "drives_powered", num = 2, idx = 0, off = 7, w = 1, big = false, sample = { 1 } },
    { name = "guard_stop", num = 4, idx = 0, off = 9, w = 1, big = false, sample = { 0 } },
    { name = "operation_mode", num = 7, idx = 0, off = 12, w = 1, big = false, sample = { 3 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("kuka.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("kuka.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("kuka.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("kuka.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("kuka.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("kuka.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("kuka.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("kuka.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 7
M.DOMAIN_CONTROL_HZ = 1000
M.DOMAIN_ENUMS = {
    KUKA_FRI_SESSION_IDLE = 1,
    KUKA_FRI_MONITORING_READY = 2,
    KUKA_FRI_COMMANDING_WAIT = 3,
    KUKA_FRI_COMMANDING_ACTIVE = 4,
    KUKA_CTRL_POSITION = 10,
    KUKA_CTRL_JOINT_IMPEDANCE = 20,
    KUKA_SAFETY_NORMAL = 0,
    KUKA_DRIVES_ENABLE = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.kuka_fri_session_mode_cmd_sample()
    return { session_state_req = 4, ctrl_mode_code = 20, drives_enable_bit = 1, safety_ack_bit = 1, sample_rate_ms = 1 }
end
function M.kuka_fri_session_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.session_state_req, 1, 5) then return false end
    if not is_int_in(r.ctrl_mode_code, 10, 30) then return false end
    if not is_int_in(r.drives_enable_bit, 0, 1) then return false end
    if not is_int_in(r.safety_ack_bit, 0, 1) then return false end
    if not is_int_in(r.sample_rate_ms, 1, 20) then return false end
    return true
end
function M.kuka_fri_session_mode_cmd_encode(r)
    if not M.kuka_fri_session_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996097)
    push_i32_le(out, r.session_state_req)
    push_i32_le(out, r.ctrl_mode_code)
    push_i32_le(out, r.drives_enable_bit)
    push_i32_le(out, r.safety_ack_bit)
    push_i32_le(out, r.sample_rate_ms)
    return out
end
function M.kuka_fri_session_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996097 then return nil end
    local r = { session_state_req = read_i32_le(b, 5), ctrl_mode_code = read_i32_le(b, 9), drives_enable_bit = read_i32_le(b, 13), safety_ack_bit = read_i32_le(b, 17), sample_rate_ms = read_i32_le(b, 21) }
    if M.kuka_fri_session_mode_cmd_validate(r) then return r end
    return nil
end
M.KukaFriSessionModeCmd = { sample = M.kuka_fri_session_mode_cmd_sample, validate = M.kuka_fri_session_mode_cmd_validate, encode = M.kuka_fri_session_mode_cmd_encode, decode = M.kuka_fri_session_mode_cmd_decode }
function M.kuka_fri_joint_torque_cmd_sample()
    return { axis_index = 3, pos_q_mrad = 500, stiffness_nm_rad = 450, damping_permille = 700, torque_overlay_mnm = 8000 }
end
function M.kuka_fri_joint_torque_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.axis_index, 0, 6) then return false end
    if not is_int_in(r.pos_q_mrad, -2967, 2967) then return false end
    if not is_int_in(r.stiffness_nm_rad, 0, 3000) then return false end
    if not is_int_in(r.damping_permille, 0, 1000) then return false end
    if not is_int_in(r.torque_overlay_mnm, -176000, 176000) then return false end
    return true
end
function M.kuka_fri_joint_torque_cmd_encode(r)
    if not M.kuka_fri_joint_torque_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996098)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.pos_q_mrad)
    push_i32_le(out, r.stiffness_nm_rad)
    push_i32_le(out, r.damping_permille)
    push_i32_le(out, r.torque_overlay_mnm)
    return out
end
function M.kuka_fri_joint_torque_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996098 then return nil end
    local r = { axis_index = read_i32_le(b, 5), pos_q_mrad = read_i32_le(b, 9), stiffness_nm_rad = read_i32_le(b, 13), damping_permille = read_i32_le(b, 17), torque_overlay_mnm = read_i32_le(b, 21) }
    if M.kuka_fri_joint_torque_cmd_validate(r) then return r end
    return nil
end
M.KukaFriJointTorqueCmd = { sample = M.kuka_fri_joint_torque_cmd_sample, validate = M.kuka_fri_joint_torque_cmd_validate, encode = M.kuka_fri_joint_torque_cmd_encode, decode = M.kuka_fri_joint_torque_cmd_decode }
function M.kuka_rsi_cartesian_cmd_sample()
    return { rsi_frame_id = 42, dx_um = 1200, dy_um = -500, dz_um = 800, krc_dout_mask = 1 }
end
function M.kuka_rsi_cartesian_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.rsi_frame_id, 1, 99999) then return false end
    if not is_int_in(r.dx_um, -50000, 50000) then return false end
    if not is_int_in(r.dy_um, -50000, 50000) then return false end
    if not is_int_in(r.dz_um, -50000, 50000) then return false end
    if not is_int_in(r.krc_dout_mask, 0, 255) then return false end
    return true
end
function M.kuka_rsi_cartesian_cmd_encode(r)
    if not M.kuka_rsi_cartesian_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996099)
    push_i32_le(out, r.rsi_frame_id)
    push_i32_le(out, r.dx_um)
    push_i32_le(out, r.dy_um)
    push_i32_le(out, r.dz_um)
    push_i32_le(out, r.krc_dout_mask)
    return out
end
function M.kuka_rsi_cartesian_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996099 then return nil end
    local r = { rsi_frame_id = read_i32_le(b, 5), dx_um = read_i32_le(b, 9), dy_um = read_i32_le(b, 13), dz_um = read_i32_le(b, 17), krc_dout_mask = read_i32_le(b, 21) }
    if M.kuka_rsi_cartesian_cmd_validate(r) then return r end
    return nil
end
M.KukaRsiCartesianCmd = { sample = M.kuka_rsi_cartesian_cmd_sample, validate = M.kuka_rsi_cartesian_cmd_validate, encode = M.kuka_rsi_cartesian_cmd_encode, decode = M.kuka_rsi_cartesian_cmd_decode }
function M.kuka_fri_monitor_telemetry_sample()
    return { session_state_code = 4, tracking_perf_pct = 98, meas_q_mrad = 499, ext_tau_mnm = 650, kss_drives_on_bit = 1 }
end
function M.kuka_fri_monitor_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.session_state_code, 1, 5) then return false end
    if not is_int_in(r.tracking_perf_pct, 0, 100) then return false end
    if not is_int_in(r.meas_q_mrad, -2967, 2967) then return false end
    if not is_int_in(r.ext_tau_mnm, -176000, 176000) then return false end
    if not is_int_in(r.kss_drives_on_bit, 0, 1) then return false end
    return true
end
function M.kuka_fri_monitor_telemetry_encode(r)
    if not M.kuka_fri_monitor_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996100)
    push_i32_le(out, r.session_state_code)
    push_i32_le(out, r.tracking_perf_pct)
    push_i32_le(out, r.meas_q_mrad)
    push_i32_le(out, r.ext_tau_mnm)
    push_i32_le(out, r.kss_drives_on_bit)
    return out
end
function M.kuka_fri_monitor_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996100 then return nil end
    local r = { session_state_code = read_i32_le(b, 5), tracking_perf_pct = read_i32_le(b, 9), meas_q_mrad = read_i32_le(b, 13), ext_tau_mnm = read_i32_le(b, 17), kss_drives_on_bit = read_i32_le(b, 21) }
    if M.kuka_fri_monitor_telemetry_validate(r) then return r end
    return nil
end
M.KukaFriMonitorTelemetry = { sample = M.kuka_fri_monitor_telemetry_sample, validate = M.kuka_fri_monitor_telemetry_validate, encode = M.kuka_fri_monitor_telemetry_encode, decode = M.kuka_fri_monitor_telemetry_decode }
function M.new_kuka_fri_session_client(client)
    local s = { client = client, next_seq = 1 }
    function s:configure_fri_session_mode(cmd)
        local wire = M.kuka_fri_session_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KukaFriSessionClient = M.new_kuka_fri_session_client
function M.new_kuka_fri_joint_overlay_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_fri_joint_impedance_cmd(cmd)
        local wire = M.kuka_fri_joint_torque_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KukaFriJointOverlayClient = M.new_kuka_fri_joint_overlay_client
function M.new_kuka_rsi_cartesian_io_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_rsi_cartesian_corr(cmd)
        local wire = M.kuka_rsi_cartesian_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KukaRsiCartesianIoClient = M.new_kuka_rsi_cartesian_io_client
function M.new_kuka_fri_monitor_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_kss_and_fri_telemetry(cmd)
        local wire = M.kuka_fri_monitor_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.KukaFriMonitorClient = M.new_kuka_fri_monitor_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 7
M.MUJOCO_NV = 7
M.MUJOCO_NU = 7
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',vendor_native,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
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
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
