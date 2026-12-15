module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.kuka.v1"
let defaultVersion = 131072u
let defaultProfileId = 1645821729u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 104
let wireTypeCount = 67
let officialRecordCount = 67
let officialConstantCount = 76
let routeCount = 3575
let routeSampleCount = 16
let feedbackRouteCount = 1850
let commandRouteCount = 1725
let rtOpCount = 0
let nativeMethodCount = 24
let PROFILE_EAC_HEAD_2_0_0 = 1769215551u
let PROFILE_EAC_1_3_0 = 2434008114u
let PROFILE_EAC_1_3_1 = 2450785733u
let PROFILE_EAC_1_4_0 = 2722190991u
let PROFILE_EAC_1_4_1 = 2705413372u
let PROFILE_EAC_2_0_0 = 4204571414u
let PROFILE_FRI_1_11_0 = 2677494039u
let PROFILE_FRI_1_13_0 = 1234734253u
let PROFILE_FRI_1_14_0 = 3837293828u
let PROFILE_FRI_1_15_0 = 3405135787u
let PROFILE_FRI_1_16_0 = 2389311162u
let PROFILE_FRI_1_17_0 = 4125476705u
let PROFILE_FRI_2_5_0 = 513508745u
let PROFILE_FRI_2_6_0 = 240891340u
let PROFILE_FRI_2_7_0 = 1956268531u
let PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201u
let PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452u
let PROFILE_IIQKA_OS2_2_0_0 = 1645821729u
let PROFILE_IIWA_MOVEIT_1_4_0 = 260836321u
let PROFILE_IIWA_1_1_0 = 2635446719u
let PROFILE_IIWA_1_2_0 = 3756711566u
let PROFILE_IIWA_1_2_5 = 3840599661u
let PROFILE_IIWA_1_3_0 = 1187464053u
let PROFILE_IIWA_2_3_1 = 51942631u
let PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860u
let PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567u
let PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338u
let PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448u
let PROFILE_KROSHU_0_0_1 = 2108413734u
let PROFILE_KROSHU_0_0_2 = 2091636115u
let PROFILE_KROSHU_0_0_3 = 2074858496u
let PROFILE_KROSHU_0_0_4 = 2192301829u
let PROFILE_KROSHU_0_0_5 = 2175524210u
let PROFILE_KROSHU_0_0_6 = 2158746591u
let PROFILE_KROSHU_0_0_7 = 2141968972u
let PROFILE_KROSHU_0_9_0 = 2402084634u
let PROFILE_KROSHU_0_9_1 = 2418862253u
let PROFILE_KROSHU_0_9_2 = 2368529396u
let PROFILE_KROSHU_1_0_0 = 1859239526u
let PROFILE_KROSHU_1_1_0 = 1974411053u
let PROFILE_KROSHU_2_0_0 = 3283853459u
let PROFILE_KSS_EKI_2_0_0 = 3967730588u
let PROFILE_KSS_MXA_2_0_0 = 573768899u
let PROFILE_KSS_RSI_2_0_0 = 589044077u
let PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930u
let PROFILE_LBR_FOXY_1_1_3 = 2059532327u
let PROFILE_LBR_FOXY_1_1_5 = 2025977089u
let PROFILE_LBR_GALACTIC_1_0_0 = 1249361429u
let PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963u
let PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420u
let PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039u
let PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658u
let PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297u
let PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678u
let PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059u
let PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440u
let PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246u
let PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365u
let PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746u
let PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127u
let PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616u
let PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235u
let PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854u
let PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473u
let PROFILE_LBR_HUMBLE_1_2_0 = 2269821660u
let PROFILE_LBR_HUMBLE_1_2_1 = 2286599279u
let PROFILE_LBR_HUMBLE_1_2_2 = 2303376898u
let PROFILE_LBR_HUMBLE_1_2_3 = 2320154517u
let PROFILE_LBR_HUMBLE_1_2_4 = 2202711184u
let PROFILE_LBR_HUMBLE_1_2_5 = 2219488803u
let PROFILE_LBR_HUMBLE_1_3_0 = 3995541443u
let PROFILE_LBR_HUMBLE_1_3_1 = 3978763824u
let PROFILE_LBR_HUMBLE_1_4_0 = 2246852190u
let PROFILE_LBR_HUMBLE_1_4_1 = 2263629809u
let PROFILE_LBR_HUMBLE_1_4_2 = 2213296952u
let PROFILE_LBR_HUMBLE_1_4_3 = 2230074571u
let PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616u
let PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459u
let PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541u
let PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764u
let PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383u
let PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002u
let PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621u
let PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483u
let PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543u
let PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334u
let PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212u
let PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285u
let PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666u
let PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047u
let PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428u
let PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270u
let PROFILE_LBR_MELODIC_0_0_0 = 3308160899u
let PROFILE_LBR_NOETIC_0_0_0 = 2698457472u
let PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497u
let PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589u
let PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702u
let PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798u
let PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664u
let PROFILE_YOUBOT_1_0_0 = 3468441526u
let PROFILE_YOUBOT_1_1_0 = 3573167293u
let PROFILE_YOUBOT_1_1_1 = 3556389674u
let PROFILE_YOUBOT_1_1_2 = 3539612055u
let PROFILE_YOUBOT_1_1_3 = 3522834436u
let WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885u
let WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u
let WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083u
let WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428u
let WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807u
let WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u
let WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992u
let WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616u
let WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000u
let WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u
let WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u
let WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424u
let WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
let WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070u
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
let CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3
let CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1
let CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4
let CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2
let CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1
let CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15
let CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50
let CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,"
    | 1 -> ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/eac/MotionStateExternal,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 2 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_kuka_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 7
let domainControlHz = 1000
let KUKA_FRI_SESSION_IDLE = 1
let KUKA_FRI_MONITORING_READY = 2
let KUKA_FRI_COMMANDING_WAIT = 3
let KUKA_FRI_COMMANDING_ACTIVE = 4
let KUKA_CTRL_POSITION = 10
let KUKA_CTRL_JOINT_IMPEDANCE = 20
let KUKA_SAFETY_NORMAL = 0
let KUKA_DRIVES_ENABLE = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type KukaFriSessionModeCmd = {
    SessionStateReq: int
    CtrlModeCode: int
    DrivesEnableBit: int
    SafetyAckBit: int
    SampleRateMs: int
} with
    member this.Validate() : bool =
        this.SessionStateReq >= 1 && this.SessionStateReq <= 5 && this.CtrlModeCode >= 10 && this.CtrlModeCode <= 30 && this.DrivesEnableBit >= 0 && this.DrivesEnableBit <= 1 && this.SafetyAckBit >= 0 && this.SafetyAckBit <= 1 && this.SampleRateMs >= 1 && this.SampleRateMs <= 20
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996097
        writeI32Le outBuf 4 this.SessionStateReq
        writeI32Le outBuf 8 this.CtrlModeCode
        writeI32Le outBuf 12 this.DrivesEnableBit
        writeI32Le outBuf 16 this.SafetyAckBit
        writeI32Le outBuf 20 this.SampleRateMs
        24
    static member Sample() : KukaFriSessionModeCmd = {
        SessionStateReq = 4
        CtrlModeCode = 20
        DrivesEnableBit = 1
        SafetyAckBit = 1
        SampleRateMs = 1
    }
    static member Decode(data: byte array) : KukaFriSessionModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996097 then None else
        let r = {
            SessionStateReq = readI32Le data 4
            CtrlModeCode = readI32Le data 8
            DrivesEnableBit = readI32Le data 12
            SafetyAckBit = readI32Le data 16
            SampleRateMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KukaFriJointTorqueCmd = {
    AxisIndex: int
    PosQMrad: int
    StiffnessNmRad: int
    DampingPermille: int
    TorqueOverlayMnm: int
} with
    member this.Validate() : bool =
        this.AxisIndex >= 0 && this.AxisIndex <= 6 && this.PosQMrad >= -2967 && this.PosQMrad <= 2967 && this.StiffnessNmRad >= 0 && this.StiffnessNmRad <= 3000 && this.DampingPermille >= 0 && this.DampingPermille <= 1000 && this.TorqueOverlayMnm >= -176000 && this.TorqueOverlayMnm <= 176000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996098
        writeI32Le outBuf 4 this.AxisIndex
        writeI32Le outBuf 8 this.PosQMrad
        writeI32Le outBuf 12 this.StiffnessNmRad
        writeI32Le outBuf 16 this.DampingPermille
        writeI32Le outBuf 20 this.TorqueOverlayMnm
        24
    static member Sample() : KukaFriJointTorqueCmd = {
        AxisIndex = 3
        PosQMrad = 500
        StiffnessNmRad = 450
        DampingPermille = 700
        TorqueOverlayMnm = 8000
    }
    static member Decode(data: byte array) : KukaFriJointTorqueCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996098 then None else
        let r = {
            AxisIndex = readI32Le data 4
            PosQMrad = readI32Le data 8
            StiffnessNmRad = readI32Le data 12
            DampingPermille = readI32Le data 16
            TorqueOverlayMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KukaRsiCartesianCmd = {
    RsiFrameId: int
    DxUm: int
    DyUm: int
    DzUm: int
    KrcDoutMask: int
} with
    member this.Validate() : bool =
        this.RsiFrameId >= 1 && this.RsiFrameId <= 99999 && this.DxUm >= -50000 && this.DxUm <= 50000 && this.DyUm >= -50000 && this.DyUm <= 50000 && this.DzUm >= -50000 && this.DzUm <= 50000 && this.KrcDoutMask >= 0 && this.KrcDoutMask <= 255
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996099
        writeI32Le outBuf 4 this.RsiFrameId
        writeI32Le outBuf 8 this.DxUm
        writeI32Le outBuf 12 this.DyUm
        writeI32Le outBuf 16 this.DzUm
        writeI32Le outBuf 20 this.KrcDoutMask
        24
    static member Sample() : KukaRsiCartesianCmd = {
        RsiFrameId = 42
        DxUm = 1200
        DyUm = -500
        DzUm = 800
        KrcDoutMask = 1
    }
    static member Decode(data: byte array) : KukaRsiCartesianCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996099 then None else
        let r = {
            RsiFrameId = readI32Le data 4
            DxUm = readI32Le data 8
            DyUm = readI32Le data 12
            DzUm = readI32Le data 16
            KrcDoutMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type KukaFriMonitorTelemetry = {
    SessionStateCode: int
    TrackingPerfPct: int
    MeasQMrad: int
    ExtTauMnm: int
    KssDrivesOnBit: int
} with
    member this.Validate() : bool =
        this.SessionStateCode >= 1 && this.SessionStateCode <= 5 && this.TrackingPerfPct >= 0 && this.TrackingPerfPct <= 100 && this.MeasQMrad >= -2967 && this.MeasQMrad <= 2967 && this.ExtTauMnm >= -176000 && this.ExtTauMnm <= 176000 && this.KssDrivesOnBit >= 0 && this.KssDrivesOnBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464996100
        writeI32Le outBuf 4 this.SessionStateCode
        writeI32Le outBuf 8 this.TrackingPerfPct
        writeI32Le outBuf 12 this.MeasQMrad
        writeI32Le outBuf 16 this.ExtTauMnm
        writeI32Le outBuf 20 this.KssDrivesOnBit
        24
    static member Sample() : KukaFriMonitorTelemetry = {
        SessionStateCode = 4
        TrackingPerfPct = 98
        MeasQMrad = 499
        ExtTauMnm = 650
        KssDrivesOnBit = 1
    }
    static member Decode(data: byte array) : KukaFriMonitorTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464996100 then None else
        let r = {
            SessionStateCode = readI32Le data 4
            TrackingPerfPct = readI32Le data 8
            MeasQMrad = readI32Le data 12
            ExtTauMnm = readI32Le data 16
            KssDrivesOnBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    CycleTime: uint8
    DrivesPowered: bool
    GuardStop: bool
    OperationMode: uint8
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 5; 6; 8; 11 |]
    CycleTime = uint8 (2)
    DrivesPowered = true
    GuardStop = false
    OperationMode = uint8 (3)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_cycle_time, at_cycle_time) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 0 with
    | None -> None
    | Some (b_drives_powered, at_drives_powered) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 4 0 with
    | None -> None
    | Some (b_guard_stop, at_guard_stop) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 7 0 with
    | None -> None
    | Some (b_operation_mode, at_operation_mode) ->
    Some {
        WireFrame = data
        Positions = [| at_cycle_time; at_drives_powered; at_guard_stop; at_operation_mode |]
        CycleTime = byte (b_cycle_time &&& 0xffUL)
        DrivesPowered = (b_drives_powered <> 0UL)
        GuardStop = (b_guard_stop <> 0UL)
        OperationMode = byte (b_operation_mode &&& 0xffUL)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    dst.[at0] <- byte recVal.CycleTime
    let at1 = recVal.Positions.[1]
    dst.[at1] <- (if recVal.DrivesPowered then 1uy else 0uy)
    let at2 = recVal.Positions.[2]
    dst.[at2] <- (if recVal.GuardStop then 1uy else 0uy)
    let at3 = recVal.Positions.[3]
    dst.[at3] <- byte recVal.OperationMode
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type KukaFriSessionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ConfigureFriSessionMode(cmd: KukaFriSessionModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KukaFriJointOverlayClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendFriJointImpedanceCmd(cmd: KukaFriJointTorqueCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KukaRsiCartesianIoClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendRsiCartesianCorr(cmd: KukaRsiCartesianCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type KukaFriMonitorClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadKssAndFriTelemetry(cmd: KukaFriMonitorTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 7
let mujocoNv = 7
let mujocoNu = 7
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,"
|]
let private nativeGroupChunks : string array = [|
    ",vendor_native,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
