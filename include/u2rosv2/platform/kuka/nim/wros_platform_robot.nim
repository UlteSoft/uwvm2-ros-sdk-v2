# Complete kuka Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.kuka.v1"
const DefaultVersion* = 131072'u32
const DefaultProfileId* = 1645821729'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 67
const ProfileCount* = 104
const OfficialRecordCount* = 67
const OfficialConstantCount* = 76
const RouteCount* = 3575
const RouteSampleCount* = 16
const FeedbackRouteCount* = 1850
const CommandRouteCount* = 1725
const RtOpCount* = 0
const NativeMethodCount* = 24

const PROFILE_EAC_HEAD_2_0_0* = 1769215551'u32
const PROFILE_EAC_1_3_0* = 2434008114'u32
const PROFILE_EAC_1_3_1* = 2450785733'u32
const PROFILE_EAC_1_4_0* = 2722190991'u32
const PROFILE_EAC_1_4_1* = 2705413372'u32
const PROFILE_EAC_2_0_0* = 4204571414'u32
const PROFILE_FRI_1_11_0* = 2677494039'u32
const PROFILE_FRI_1_13_0* = 1234734253'u32
const PROFILE_FRI_1_14_0* = 3837293828'u32
const PROFILE_FRI_1_15_0* = 3405135787'u32
const PROFILE_FRI_1_16_0* = 2389311162'u32
const PROFILE_FRI_1_17_0* = 4125476705'u32
const PROFILE_FRI_2_5_0* = 513508745'u32
const PROFILE_FRI_2_6_0* = 240891340'u32
const PROFILE_FRI_2_7_0* = 1956268531'u32
const PROFILE_IIQKA_OS2_HUMBLE_1_1_0* = 2919605201'u32
const PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0* = 1798136452'u32
const PROFILE_IIQKA_OS2_2_0_0* = 1645821729'u32
const PROFILE_IIWA_MOVEIT_1_4_0* = 260836321'u32
const PROFILE_IIWA_1_1_0* = 2635446719'u32
const PROFILE_IIWA_1_2_0* = 3756711566'u32
const PROFILE_IIWA_1_2_5* = 3840599661'u32
const PROFILE_IIWA_1_3_0* = 1187464053'u32
const PROFILE_IIWA_2_3_1* = 51942631'u32
const PROFILE_KROSHU_2_0_0_2_0_0* = 2628871860'u32
const PROFILE_KROSHU_HUMBLE_1_1_0* = 1551120567'u32
const PROFILE_KROSHU_ROLLING_0_9_0* = 2296793338'u32
const PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0* = 943347448'u32
const PROFILE_KROSHU_0_0_1* = 2108413734'u32
const PROFILE_KROSHU_0_0_2* = 2091636115'u32
const PROFILE_KROSHU_0_0_3* = 2074858496'u32
const PROFILE_KROSHU_0_0_4* = 2192301829'u32
const PROFILE_KROSHU_0_0_5* = 2175524210'u32
const PROFILE_KROSHU_0_0_6* = 2158746591'u32
const PROFILE_KROSHU_0_0_7* = 2141968972'u32
const PROFILE_KROSHU_0_9_0* = 2402084634'u32
const PROFILE_KROSHU_0_9_1* = 2418862253'u32
const PROFILE_KROSHU_0_9_2* = 2368529396'u32
const PROFILE_KROSHU_1_0_0* = 1859239526'u32
const PROFILE_KROSHU_1_1_0* = 1974411053'u32
const PROFILE_KROSHU_2_0_0* = 3283853459'u32
const PROFILE_KSS_EKI_2_0_0* = 3967730588'u32
const PROFILE_KSS_MXA_2_0_0* = 573768899'u32
const PROFILE_KSS_RSI_2_0_0* = 589044077'u32
const PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5* = 3816900930'u32
const PROFILE_LBR_FOXY_1_1_3* = 2059532327'u32
const PROFILE_LBR_FOXY_1_1_5* = 2025977089'u32
const PROFILE_LBR_GALACTIC_1_0_0* = 1249361429'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_0_0* = 2174109963'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_1_0* = 437944420'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_1_1* = 454722039'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_1_2* = 471499658'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_2_0* = 726127297'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_2_1* = 709349678'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_2_2* = 692572059'u32
const PROFILE_LBR_HUMBLE_FRI_1_2_2_3* = 675794440'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_0_0* = 3790340246'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_1_0* = 3915854365'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_1_1* = 3899076746'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_1_2* = 3882299127'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_2_0* = 943355616'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_2_1* = 960133235'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_2_2* = 976910854'u32
const PROFILE_LBR_HUMBLE_FRI_2_2_2_3* = 993688473'u32
const PROFILE_LBR_HUMBLE_1_2_0* = 2269821660'u32
const PROFILE_LBR_HUMBLE_1_2_1* = 2286599279'u32
const PROFILE_LBR_HUMBLE_1_2_2* = 2303376898'u32
const PROFILE_LBR_HUMBLE_1_2_3* = 2320154517'u32
const PROFILE_LBR_HUMBLE_1_2_4* = 2202711184'u32
const PROFILE_LBR_HUMBLE_1_2_5* = 2219488803'u32
const PROFILE_LBR_HUMBLE_1_3_0* = 3995541443'u32
const PROFILE_LBR_HUMBLE_1_3_1* = 3978763824'u32
const PROFILE_LBR_HUMBLE_1_4_0* = 2246852190'u32
const PROFILE_LBR_HUMBLE_1_4_1* = 2263629809'u32
const PROFILE_LBR_HUMBLE_1_4_2* = 2213296952'u32
const PROFILE_LBR_HUMBLE_1_4_3* = 2230074571'u32
const PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0* = 1870294616'u32
const PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0* = 105816459'u32
const PROFILE_LBR_JAZZY_FRI_1_2_3_0* = 763813541'u32
const PROFILE_LBR_JAZZY_FRI_1_2_4_0* = 3345584764'u32
const PROFILE_LBR_JAZZY_FRI_1_2_4_1* = 3362362383'u32
const PROFILE_LBR_JAZZY_FRI_1_2_4_2* = 3379140002'u32
const PROFILE_LBR_JAZZY_FRI_1_2_4_3* = 3395917621'u32
const PROFILE_LBR_JAZZY_FRI_1_2_5_0* = 2923872483'u32
const PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0* = 3920909543'u32
const PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0* = 2569487334'u32
const PROFILE_LBR_JAZZY_FRI_2_2_3_0* = 2320831212'u32
const PROFILE_LBR_JAZZY_FRI_2_2_4_0* = 4034027285'u32
const PROFILE_LBR_JAZZY_FRI_2_2_4_1* = 4017249666'u32
const PROFILE_LBR_JAZZY_FRI_2_2_4_2* = 4000472047'u32
const PROFILE_LBR_JAZZY_FRI_2_2_4_3* = 3983694428'u32
const PROFILE_LBR_JAZZY_FRI_2_2_5_0* = 160772270'u32
const PROFILE_LBR_MELODIC_0_0_0* = 3308160899'u32
const PROFILE_LBR_NOETIC_0_0_0* = 2698457472'u32
const PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1* = 2703669497'u32
const PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0* = 3422665589'u32
const PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0* = 878580702'u32
const PROFILE_YOUBOT_HYDRO_1_1_0* = 1783703798'u32
const PROFILE_YOUBOT_INDIGO_1_1_2* = 1277631664'u32
const PROFILE_YOUBOT_1_0_0* = 3468441526'u32
const PROFILE_YOUBOT_1_1_0* = 3573167293'u32
const PROFILE_YOUBOT_1_1_1* = 3556389674'u32
const PROFILE_YOUBOT_1_1_2* = 3539612055'u32
const PROFILE_YOUBOT_1_1_3* = 3522834436'u32
const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST* = 10692987'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS* = 291740885'u32
const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION* = 329757886'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_STD_MSGS_MSG_FLOAT64* = 429464344'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE* = 444847766'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY* = 470553110'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE* = 640635596'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_STD_MSGS_MSG_STRING* = 1195749121'u32
const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY* = 1303890382'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT* = 1460987083'u32
const WIRE_TYPE_STD_MSGS_MSG_UINT8* = 1462880640'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT* = 1481005428'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE* = 1522127028'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION* = 1634692807'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE* = 1731710282'u32
const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE* = 1928177903'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST* = 2003436992'u32
const WIRE_TYPE_STD_MSGS_MSG_UINT32* = 2004587353'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION* = 2007778622'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE* = 2115202616'u32
const WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE* = 2124629306'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE* = 2224074000'u32
const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST* = 2434480433'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST* = 2478991880'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST* = 2503681276'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE* = 2777044750'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE* = 2793640100'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_STD_MSGS_MSG_BOOL* = 2889004680'u32
const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY* = 2970347861'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER* = 3050940005'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT* = 3073711352'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE* = 3079258384'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST* = 3404056546'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST* = 3411689724'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION* = 3590859424'u32
const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE* = 3591148025'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST* = 3595526178'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES* = 3962115201'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE* = 4274181070'u32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED* = 1'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED* = 3'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED* = 1'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID* = 2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL* = -1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS* = -2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL* = 0'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION* = 5'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION* = 4'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS* = 1'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS* = 2'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS* = 3'i32
const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO* = 3'i32
const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT* = 1'i32
const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO* = 4'i32
const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT* = 2'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT* = 3'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL* = 5'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT* = 4'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL* = 1'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS* = 2'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS* = 1'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1* = 1'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2* = 2'i32
const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED* = 0'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE* = 3'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED* = 4'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE* = 2'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED* = 1'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN* = 0'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING* = 13'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP* = 11'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING* = 10'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING* = 14'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING* = 15'i32
const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN* = 12'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE* = 3'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN* = 7'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR* = 99'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE* = 98'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS* = 97'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP* = 2'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE* = 1'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE* = 0'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE* = 4'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY* = 8'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN* = 6'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR* = 32'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE* = 31'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS* = 30'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR* = 22'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE* = 21'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS* = 20'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR* = 12'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE* = 11'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS* = 10'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR* = 42'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE* = 41'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS* = 40'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR* = 62'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE* = 61'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS* = 60'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR* = 52'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE* = 51'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS* = 50'i32
const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN* = 5'i32

const OfficialRecordChunks = [
  ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
  ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
]
const RouteChunks = [
  ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
]
const FeedbackRouteChunks = [
  ",/eac/MotionStateExternal,",
]
const CommandRouteChunks = [
  ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_kuka_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_kuka_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_kuka_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_kuka_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_kuka_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_kuka_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_kuka_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_kuka_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_kuka_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_kuka_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_kuka_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[16, byte]
    positions: array[4, int]
    wireSize: int
    cycle_time*: uint8
    drives_powered*: bool
    guard_stop*: bool
    operation_mode*: uint8
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.cycle_time = uint8(2)
  result.drives_powered = true
  result.guard_stop = false
  result.operation_mode = uint8(3)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_cycle_time: uint8
  if not read_cycle_time(data, v_cycle_time, addr recOut.positions[0]): return false
  recOut.cycle_time = v_cycle_time
  var v_drives_powered: bool
  if not read_drives_powered(data, v_drives_powered, addr recOut.positions[1]): return false
  recOut.drives_powered = v_drives_powered
  var v_guard_stop: bool
  if not read_guard_stop(data, v_guard_stop, addr recOut.positions[2]): return false
  recOut.guard_stop = v_guard_stop
  var v_operation_mode: uint8
  if not read_operation_mode(data, v_operation_mode, addr recOut.positions[3]): return false
  recOut.operation_mode = v_operation_mode
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 5 else: rec.positions[0]
  outBuf[at0] = cast[uint8](rec.cycle_time)
  let at1 = if rec.wireSize == 0: 6 else: rec.positions[1]
  outBuf[at1] = if rec.drives_powered: 1'u8 else: 0'u8
  let at2 = if rec.wireSize == 0: 8 else: rec.positions[2]
  outBuf[at2] = if rec.guard_stop: 1'u8 else: 0'u8
  let at3 = if rec.wireSize == 0: 11 else: rec.positions[3]
  outBuf[at3] = cast[uint8](rec.operation_mode)
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[16, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 7
const DomainControlHz* = 1000'u32
const KUKA_FRI_SESSION_IDLE* = 1'i32
const KUKA_FRI_MONITORING_READY* = 2'i32
const KUKA_FRI_COMMANDING_WAIT* = 3'i32
const KUKA_FRI_COMMANDING_ACTIVE* = 4'i32
const KUKA_CTRL_POSITION* = 10'i32
const KUKA_CTRL_JOINT_IMPEDANCE* = 20'i32
const KUKA_SAFETY_NORMAL* = 0'i32
const KUKA_DRIVES_ENABLE* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  KukaFriSessionModeCmd* = object
    sessionStateReq*: int32
    ctrlModeCode*: int32
    drivesEnableBit*: int32
    safetyAckBit*: int32
    sampleRateMs*: int32
  KukaFriJointTorqueCmd* = object
    axisIndex*: int32
    posQMrad*: int32
    stiffnessNmRad*: int32
    dampingPermille*: int32
    torqueOverlayMnm*: int32
  KukaRsiCartesianCmd* = object
    rsiFrameId*: int32
    dxUm*: int32
    dyUm*: int32
    dzUm*: int32
    krcDoutMask*: int32
  KukaFriMonitorTelemetry* = object
    sessionStateCode*: int32
    trackingPerfPct*: int32
    measQMrad*: int32
    extTauMnm*: int32
    kssDrivesOnBit*: int32
  KukaFriSessionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KukaFriJointOverlayClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KukaRsiCartesianIoClient* = object
    client*: RobotClient
    nextSeq*: uint64
  KukaFriMonitorClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleKukaFriSessionModeCmd*(): KukaFriSessionModeCmd =
  result.sessionStateReq = 4'i32
  result.ctrlModeCode = 20'i32
  result.drivesEnableBit = 1'i32
  result.safetyAckBit = 1'i32
  result.sampleRateMs = 1'i32

proc validate*(r: KukaFriSessionModeCmd): bool =
  if r.sessionStateReq < 1'i32 or r.sessionStateReq > 5'i32: return false
  if r.ctrlModeCode < 10'i32 or r.ctrlModeCode > 30'i32: return false
  if r.drivesEnableBit < 0'i32 or r.drivesEnableBit > 1'i32: return false
  if r.safetyAckBit < 0'i32 or r.safetyAckBit > 1'i32: return false
  if r.sampleRateMs < 1'i32 or r.sampleRateMs > 20'i32: return false
  true

proc encode*(r: KukaFriSessionModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996097'i32)
  wrosWriteI32Le(outBuf, 4, r.sessionStateReq)
  wrosWriteI32Le(outBuf, 8, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 12, r.drivesEnableBit)
  wrosWriteI32Le(outBuf, 16, r.safetyAckBit)
  wrosWriteI32Le(outBuf, 20, r.sampleRateMs)
  24

proc decodeKukaFriSessionModeCmd*(data: openArray[byte], recOut: var KukaFriSessionModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996097'i32: return false
  recOut.sessionStateReq = wrosReadI32Le(data, 4)
  recOut.ctrlModeCode = wrosReadI32Le(data, 8)
  recOut.drivesEnableBit = wrosReadI32Le(data, 12)
  recOut.safetyAckBit = wrosReadI32Le(data, 16)
  recOut.sampleRateMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKukaFriJointTorqueCmd*(): KukaFriJointTorqueCmd =
  result.axisIndex = 3'i32
  result.posQMrad = 500'i32
  result.stiffnessNmRad = 450'i32
  result.dampingPermille = 700'i32
  result.torqueOverlayMnm = 8000'i32

proc validate*(r: KukaFriJointTorqueCmd): bool =
  if r.axisIndex < 0'i32 or r.axisIndex > 6'i32: return false
  if r.posQMrad < -2967'i32 or r.posQMrad > 2967'i32: return false
  if r.stiffnessNmRad < 0'i32 or r.stiffnessNmRad > 3000'i32: return false
  if r.dampingPermille < 0'i32 or r.dampingPermille > 1000'i32: return false
  if r.torqueOverlayMnm < -176000'i32 or r.torqueOverlayMnm > 176000'i32: return false
  true

proc encode*(r: KukaFriJointTorqueCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996098'i32)
  wrosWriteI32Le(outBuf, 4, r.axisIndex)
  wrosWriteI32Le(outBuf, 8, r.posQMrad)
  wrosWriteI32Le(outBuf, 12, r.stiffnessNmRad)
  wrosWriteI32Le(outBuf, 16, r.dampingPermille)
  wrosWriteI32Le(outBuf, 20, r.torqueOverlayMnm)
  24

proc decodeKukaFriJointTorqueCmd*(data: openArray[byte], recOut: var KukaFriJointTorqueCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996098'i32: return false
  recOut.axisIndex = wrosReadI32Le(data, 4)
  recOut.posQMrad = wrosReadI32Le(data, 8)
  recOut.stiffnessNmRad = wrosReadI32Le(data, 12)
  recOut.dampingPermille = wrosReadI32Le(data, 16)
  recOut.torqueOverlayMnm = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKukaRsiCartesianCmd*(): KukaRsiCartesianCmd =
  result.rsiFrameId = 42'i32
  result.dxUm = 1200'i32
  result.dyUm = -500'i32
  result.dzUm = 800'i32
  result.krcDoutMask = 1'i32

proc validate*(r: KukaRsiCartesianCmd): bool =
  if r.rsiFrameId < 1'i32 or r.rsiFrameId > 99999'i32: return false
  if r.dxUm < -50000'i32 or r.dxUm > 50000'i32: return false
  if r.dyUm < -50000'i32 or r.dyUm > 50000'i32: return false
  if r.dzUm < -50000'i32 or r.dzUm > 50000'i32: return false
  if r.krcDoutMask < 0'i32 or r.krcDoutMask > 255'i32: return false
  true

proc encode*(r: KukaRsiCartesianCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996099'i32)
  wrosWriteI32Le(outBuf, 4, r.rsiFrameId)
  wrosWriteI32Le(outBuf, 8, r.dxUm)
  wrosWriteI32Le(outBuf, 12, r.dyUm)
  wrosWriteI32Le(outBuf, 16, r.dzUm)
  wrosWriteI32Le(outBuf, 20, r.krcDoutMask)
  24

proc decodeKukaRsiCartesianCmd*(data: openArray[byte], recOut: var KukaRsiCartesianCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996099'i32: return false
  recOut.rsiFrameId = wrosReadI32Le(data, 4)
  recOut.dxUm = wrosReadI32Le(data, 8)
  recOut.dyUm = wrosReadI32Le(data, 12)
  recOut.dzUm = wrosReadI32Le(data, 16)
  recOut.krcDoutMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleKukaFriMonitorTelemetry*(): KukaFriMonitorTelemetry =
  result.sessionStateCode = 4'i32
  result.trackingPerfPct = 98'i32
  result.measQMrad = 499'i32
  result.extTauMnm = 650'i32
  result.kssDrivesOnBit = 1'i32

proc validate*(r: KukaFriMonitorTelemetry): bool =
  if r.sessionStateCode < 1'i32 or r.sessionStateCode > 5'i32: return false
  if r.trackingPerfPct < 0'i32 or r.trackingPerfPct > 100'i32: return false
  if r.measQMrad < -2967'i32 or r.measQMrad > 2967'i32: return false
  if r.extTauMnm < -176000'i32 or r.extTauMnm > 176000'i32: return false
  if r.kssDrivesOnBit < 0'i32 or r.kssDrivesOnBit > 1'i32: return false
  true

proc encode*(r: KukaFriMonitorTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464996100'i32)
  wrosWriteI32Le(outBuf, 4, r.sessionStateCode)
  wrosWriteI32Le(outBuf, 8, r.trackingPerfPct)
  wrosWriteI32Le(outBuf, 12, r.measQMrad)
  wrosWriteI32Le(outBuf, 16, r.extTauMnm)
  wrosWriteI32Le(outBuf, 20, r.kssDrivesOnBit)
  24

proc decodeKukaFriMonitorTelemetry*(data: openArray[byte], recOut: var KukaFriMonitorTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464996100'i32: return false
  recOut.sessionStateCode = wrosReadI32Le(data, 4)
  recOut.trackingPerfPct = wrosReadI32Le(data, 8)
  recOut.measQMrad = wrosReadI32Le(data, 12)
  recOut.extTauMnm = wrosReadI32Le(data, 16)
  recOut.kssDrivesOnBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc initKukaFriSessionClient*(client: RobotClient): KukaFriSessionClient =
  KukaFriSessionClient(client: client, nextSeq: 1'u64)

proc configureFriSessionMode*(s: var KukaFriSessionClient, cmd: KukaFriSessionModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKukaFriJointOverlayClient*(client: RobotClient): KukaFriJointOverlayClient =
  KukaFriJointOverlayClient(client: client, nextSeq: 1'u64)

proc sendFriJointImpedanceCmd*(s: var KukaFriJointOverlayClient, cmd: KukaFriJointTorqueCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKukaRsiCartesianIoClient*(client: RobotClient): KukaRsiCartesianIoClient =
  KukaRsiCartesianIoClient(client: client, nextSeq: 1'u64)

proc sendRsiCartesianCorr*(s: var KukaRsiCartesianIoClient, cmd: KukaRsiCartesianCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initKukaFriMonitorClient*(client: RobotClient): KukaFriMonitorClient =
  KukaFriMonitorClient(client: client, nextSeq: 1'u64)

proc readKssAndFriTelemetry*(s: var KukaFriMonitorClient, cmd: KukaFriMonitorTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,",
]
const NativeGroupChunks = [
  ",vendor_native,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 7
const MujocoNv* = 7
const MujocoNu* = 7
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
