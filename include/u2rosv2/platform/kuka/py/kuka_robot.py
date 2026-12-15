"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for kuka."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import kuka_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1"
DEFAULT_VERSION = 131072
DEFAULT_PROFILE_ID = 1645821729
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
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
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0])

class Profiles:
    PROFILE_EAC_HEAD_2_0_0 = 1769215551
    PROFILE_EAC_1_3_0 = 2434008114
    PROFILE_EAC_1_3_1 = 2450785733
    PROFILE_EAC_1_4_0 = 2722190991
    PROFILE_EAC_1_4_1 = 2705413372
    PROFILE_EAC_2_0_0 = 4204571414
    PROFILE_FRI_1_11_0 = 2677494039
    PROFILE_FRI_1_13_0 = 1234734253
    PROFILE_FRI_1_14_0 = 3837293828
    PROFILE_FRI_1_15_0 = 3405135787
    PROFILE_FRI_1_16_0 = 2389311162
    PROFILE_FRI_1_17_0 = 4125476705
    PROFILE_FRI_2_5_0 = 513508745
    PROFILE_FRI_2_6_0 = 240891340
    PROFILE_FRI_2_7_0 = 1956268531
    PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201
    PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452
    PROFILE_IIQKA_OS2_2_0_0 = 1645821729
    PROFILE_IIWA_MOVEIT_1_4_0 = 260836321
    PROFILE_IIWA_1_1_0 = 2635446719
    PROFILE_IIWA_1_2_0 = 3756711566
    PROFILE_IIWA_1_2_5 = 3840599661
    PROFILE_IIWA_1_3_0 = 1187464053
    PROFILE_IIWA_2_3_1 = 51942631
    PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860
    PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567
    PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338
    PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448
    PROFILE_KROSHU_0_0_1 = 2108413734
    PROFILE_KROSHU_0_0_2 = 2091636115
    PROFILE_KROSHU_0_0_3 = 2074858496
    PROFILE_KROSHU_0_0_4 = 2192301829
    PROFILE_KROSHU_0_0_5 = 2175524210
    PROFILE_KROSHU_0_0_6 = 2158746591
    PROFILE_KROSHU_0_0_7 = 2141968972
    PROFILE_KROSHU_0_9_0 = 2402084634
    PROFILE_KROSHU_0_9_1 = 2418862253
    PROFILE_KROSHU_0_9_2 = 2368529396
    PROFILE_KROSHU_1_0_0 = 1859239526
    PROFILE_KROSHU_1_1_0 = 1974411053
    PROFILE_KROSHU_2_0_0 = 3283853459
    PROFILE_KSS_EKI_2_0_0 = 3967730588
    PROFILE_KSS_MXA_2_0_0 = 573768899
    PROFILE_KSS_RSI_2_0_0 = 589044077
    PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930
    PROFILE_LBR_FOXY_1_1_3 = 2059532327
    PROFILE_LBR_FOXY_1_1_5 = 2025977089
    PROFILE_LBR_GALACTIC_1_0_0 = 1249361429
    PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963
    PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420
    PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039
    PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658
    PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297
    PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678
    PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059
    PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440
    PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246
    PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365
    PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746
    PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127
    PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616
    PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235
    PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854
    PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473
    PROFILE_LBR_HUMBLE_1_2_0 = 2269821660
    PROFILE_LBR_HUMBLE_1_2_1 = 2286599279
    PROFILE_LBR_HUMBLE_1_2_2 = 2303376898
    PROFILE_LBR_HUMBLE_1_2_3 = 2320154517
    PROFILE_LBR_HUMBLE_1_2_4 = 2202711184
    PROFILE_LBR_HUMBLE_1_2_5 = 2219488803
    PROFILE_LBR_HUMBLE_1_3_0 = 3995541443
    PROFILE_LBR_HUMBLE_1_3_1 = 3978763824
    PROFILE_LBR_HUMBLE_1_4_0 = 2246852190
    PROFILE_LBR_HUMBLE_1_4_1 = 2263629809
    PROFILE_LBR_HUMBLE_1_4_2 = 2213296952
    PROFILE_LBR_HUMBLE_1_4_3 = 2230074571
    PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616
    PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459
    PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541
    PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764
    PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383
    PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002
    PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621
    PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483
    PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543
    PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334
    PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212
    PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285
    PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666
    PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047
    PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428
    PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270
    PROFILE_LBR_MELODIC_0_0_0 = 3308160899
    PROFILE_LBR_NOETIC_0_0_0 = 2698457472
    PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497
    PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589
    PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702
    PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798
    PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664
    PROFILE_YOUBOT_1_0_0 = 3468441526
    PROFILE_YOUBOT_1_1_0 = 3573167293
    PROFILE_YOUBOT_1_1_1 = 3556389674
    PROFILE_YOUBOT_1_1_2 = 3539612055
    PROFILE_YOUBOT_1_1_3 = 3522834436

class WireTypes:
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083
    WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428
    WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992
    WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680
    WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424
    WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991
    WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
    WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070

class OfficialConstants:
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4
    CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2
    CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15
    CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5

OFFICIAL_RECORDS = (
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
ROUTES = (
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/eac/MotionStateExternal",
    "/eac/MotionStateExternal", "/eac/MotionStateExternal", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states",
    "/robot_manager/get_available_transitions", "/robot_manager/get_state", "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState",
    "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile", "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
)
FEEDBACK_ROUTES = (
    "/eac/MotionStateExternal",
)
COMMAND_ROUTES = (
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/robot_manager/get_available_states", "/robot_manager/get_available_transitions", "/robot_manager/get_state",
    "/robot_manager/get_transition_graph", "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState", "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel", "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile",
    "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring", "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((1, 0, _obs._S_cycle_time_LE, _obs._S_cycle_time_BE, False), (2, 0, _obs._S_drives_powered_LE, _obs._S_drives_powered_BE, True), (4, 0, _obs._S_guard_stop_LE, _obs._S_guard_stop_BE, True), (7, 0, _obs._S_operation_mode_LE, _obs._S_operation_mode_BE, False),)
_ENC_ST_0 = struct.Struct('<B')
_ENC_ST_1 = struct.Struct('<?')
_ENC_ST_2 = struct.Struct('<?')
_ENC_ST_3 = struct.Struct('<B')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, cycle_time=2, drives_powered=True, guard_stop=False, operation_mode=3):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.cycle_time = cycle_time
        self.drives_powered = drives_powered
        self.guard_stop = guard_stop
        self.operation_mode = operation_mode

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.cycle_time = vals[0]
        rec.drives_powered = vals[1]
        rec.guard_stop = vals[2]
        rec.operation_mode = vals[3]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (5, False)
        _ENC_ST_0.pack_into(buf, pos, self.cycle_time)
        pos, big = self._positions[1] if self._positions else (6, False)
        _ENC_ST_1.pack_into(buf, pos, self.drives_powered)
        pos, big = self._positions[2] if self._positions else (8, False)
        _ENC_ST_2.pack_into(buf, pos, self.guard_stop)
        pos, big = self._positions[3] if self._positions else (11, False)
        _ENC_ST_3.pack_into(buf, pos, self.operation_mode)
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('kuka.wire.encode', 'kuka.wire.decode', 'kuka.feedback.submit', 'kuka.feedback.take', 'kuka.command.submit', 'kuka.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("kuka.version")
    def profile(self): return _raw("kuka.profile")

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("kuka.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("kuka.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("kuka.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("kuka.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("kuka.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("kuka.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 7
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    KUKA_FRI_SESSION_IDLE = 1
    KUKA_FRI_MONITORING_READY = 2
    KUKA_FRI_COMMANDING_WAIT = 3
    KUKA_FRI_COMMANDING_ACTIVE = 4
    KUKA_CTRL_POSITION = 10
    KUKA_CTRL_JOINT_IMPEDANCE = 20
    KUKA_SAFETY_NORMAL = 0
    KUKA_DRIVES_ENABLE = 1

class KukaFriSessionModeCmd:
    MAGIC = 1464996097
    WIRE_BYTES = 24
    def __init__(self, session_state_req=4, ctrl_mode_code=20, drives_enable_bit=1, safety_ack_bit=1, sample_rate_ms=1):
        self.session_state_req = session_state_req
        self.ctrl_mode_code = ctrl_mode_code
        self.drives_enable_bit = drives_enable_bit
        self.safety_ack_bit = safety_ack_bit
        self.sample_rate_ms = sample_rate_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.session_state_req, int) and not isinstance(self.session_state_req, bool) and 1 <= self.session_state_req <= 5 and isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 10 <= self.ctrl_mode_code <= 30 and isinstance(self.drives_enable_bit, int) and not isinstance(self.drives_enable_bit, bool) and 0 <= self.drives_enable_bit <= 1 and isinstance(self.safety_ack_bit, int) and not isinstance(self.safety_ack_bit, bool) and 0 <= self.safety_ack_bit <= 1 and isinstance(self.sample_rate_ms, int) and not isinstance(self.sample_rate_ms, bool) and 1 <= self.sample_rate_ms <= 20)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.session_state_req, self.ctrl_mode_code, self.drives_enable_bit, self.safety_ack_bit, self.sample_rate_ms)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(session_state_req=v0, ctrl_mode_code=v1, drives_enable_bit=v2, safety_ack_bit=v3, sample_rate_ms=v4)
        return r if r.validate() else None

class KukaFriJointTorqueCmd:
    MAGIC = 1464996098
    WIRE_BYTES = 24
    def __init__(self, axis_index=3, pos_q_mrad=500, stiffness_nm_rad=450, damping_permille=700, torque_overlay_mnm=8000):
        self.axis_index = axis_index
        self.pos_q_mrad = pos_q_mrad
        self.stiffness_nm_rad = stiffness_nm_rad
        self.damping_permille = damping_permille
        self.torque_overlay_mnm = torque_overlay_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 6 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -2967 <= self.pos_q_mrad <= 2967 and isinstance(self.stiffness_nm_rad, int) and not isinstance(self.stiffness_nm_rad, bool) and 0 <= self.stiffness_nm_rad <= 3000 and isinstance(self.damping_permille, int) and not isinstance(self.damping_permille, bool) and 0 <= self.damping_permille <= 1000 and isinstance(self.torque_overlay_mnm, int) and not isinstance(self.torque_overlay_mnm, bool) and -176000 <= self.torque_overlay_mnm <= 176000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.axis_index, self.pos_q_mrad, self.stiffness_nm_rad, self.damping_permille, self.torque_overlay_mnm)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(axis_index=v0, pos_q_mrad=v1, stiffness_nm_rad=v2, damping_permille=v3, torque_overlay_mnm=v4)
        return r if r.validate() else None

class KukaRsiCartesianCmd:
    MAGIC = 1464996099
    WIRE_BYTES = 24
    def __init__(self, rsi_frame_id=42, dx_um=1200, dy_um=-500, dz_um=800, krc_dout_mask=1):
        self.rsi_frame_id = rsi_frame_id
        self.dx_um = dx_um
        self.dy_um = dy_um
        self.dz_um = dz_um
        self.krc_dout_mask = krc_dout_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rsi_frame_id, int) and not isinstance(self.rsi_frame_id, bool) and 1 <= self.rsi_frame_id <= 99999 and isinstance(self.dx_um, int) and not isinstance(self.dx_um, bool) and -50000 <= self.dx_um <= 50000 and isinstance(self.dy_um, int) and not isinstance(self.dy_um, bool) and -50000 <= self.dy_um <= 50000 and isinstance(self.dz_um, int) and not isinstance(self.dz_um, bool) and -50000 <= self.dz_um <= 50000 and isinstance(self.krc_dout_mask, int) and not isinstance(self.krc_dout_mask, bool) and 0 <= self.krc_dout_mask <= 255)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rsi_frame_id, self.dx_um, self.dy_um, self.dz_um, self.krc_dout_mask)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(rsi_frame_id=v0, dx_um=v1, dy_um=v2, dz_um=v3, krc_dout_mask=v4)
        return r if r.validate() else None

class KukaFriMonitorTelemetry:
    MAGIC = 1464996100
    WIRE_BYTES = 24
    def __init__(self, session_state_code=4, tracking_perf_pct=98, meas_q_mrad=499, ext_tau_mnm=650, kss_drives_on_bit=1):
        self.session_state_code = session_state_code
        self.tracking_perf_pct = tracking_perf_pct
        self.meas_q_mrad = meas_q_mrad
        self.ext_tau_mnm = ext_tau_mnm
        self.kss_drives_on_bit = kss_drives_on_bit
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.session_state_code, int) and not isinstance(self.session_state_code, bool) and 1 <= self.session_state_code <= 5 and isinstance(self.tracking_perf_pct, int) and not isinstance(self.tracking_perf_pct, bool) and 0 <= self.tracking_perf_pct <= 100 and isinstance(self.meas_q_mrad, int) and not isinstance(self.meas_q_mrad, bool) and -2967 <= self.meas_q_mrad <= 2967 and isinstance(self.ext_tau_mnm, int) and not isinstance(self.ext_tau_mnm, bool) and -176000 <= self.ext_tau_mnm <= 176000 and isinstance(self.kss_drives_on_bit, int) and not isinstance(self.kss_drives_on_bit, bool) and 0 <= self.kss_drives_on_bit <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.session_state_code, self.tracking_perf_pct, self.meas_q_mrad, self.ext_tau_mnm, self.kss_drives_on_bit)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(session_state_code=v0, tracking_perf_pct=v1, meas_q_mrad=v2, ext_tau_mnm=v3, kss_drives_on_bit=v4)
        return r if r.validate() else None

class KukaFriSessionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def configure_fri_session_mode(self, cmd, *, capacity=256):
        if not isinstance(cmd, KukaFriSessionModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KukaFriJointOverlayClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_fri_joint_impedance_cmd(self, cmd, *, capacity=256):
        if not isinstance(cmd, KukaFriJointTorqueCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KukaRsiCartesianIoClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_rsi_cartesian_corr(self, cmd, *, capacity=256):
        if not isinstance(cmd, KukaRsiCartesianCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class KukaFriMonitorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_kss_and_fri_telemetry(self, cmd, *, capacity=256):
        if not isinstance(cmd, KukaFriMonitorTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 7
MUJOCO_NV = 7
MUJOCO_NU = 7
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
]
_NATIVE_GROUP_CHUNKS = [
    ",vendor_native,",
]
def has_native_method(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_METHOD_CHUNKS)
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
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
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
