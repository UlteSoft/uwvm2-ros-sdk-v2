Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public CycleTime As Byte
    Public DrivesPowered As Boolean
    Public GuardStop As Boolean
    Public OperationMode As Byte
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.kuka.v1"
    Public Const DefaultVersion As UInteger = 131072UI
    Public Const DefaultProfileId As UInteger = 1645821729UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 104
    Public Const WireTypeCount As Integer = 67
    Public Const OfficialRecordCount As Integer = 67
    Public Const OfficialConstantCount As Integer = 76
    Public Const RouteCount As Integer = 3575
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 1850
    Public Const CommandRouteCount As Integer = 1725
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 24
    Public Const PROFILE_EAC_HEAD_2_0_0 As UInteger = 1769215551UI
    Public Const PROFILE_EAC_1_3_0 As UInteger = 2434008114UI
    Public Const PROFILE_EAC_1_3_1 As UInteger = 2450785733UI
    Public Const PROFILE_EAC_1_4_0 As UInteger = 2722190991UI
    Public Const PROFILE_EAC_1_4_1 As UInteger = 2705413372UI
    Public Const PROFILE_EAC_2_0_0 As UInteger = 4204571414UI
    Public Const PROFILE_FRI_1_11_0 As UInteger = 2677494039UI
    Public Const PROFILE_FRI_1_13_0 As UInteger = 1234734253UI
    Public Const PROFILE_FRI_1_14_0 As UInteger = 3837293828UI
    Public Const PROFILE_FRI_1_15_0 As UInteger = 3405135787UI
    Public Const PROFILE_FRI_1_16_0 As UInteger = 2389311162UI
    Public Const PROFILE_FRI_1_17_0 As UInteger = 4125476705UI
    Public Const PROFILE_FRI_2_5_0 As UInteger = 513508745UI
    Public Const PROFILE_FRI_2_6_0 As UInteger = 240891340UI
    Public Const PROFILE_FRI_2_7_0 As UInteger = 1956268531UI
    Public Const PROFILE_IIQKA_OS2_HUMBLE_1_1_0 As UInteger = 2919605201UI
    Public Const PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 As UInteger = 1798136452UI
    Public Const PROFILE_IIQKA_OS2_2_0_0 As UInteger = 1645821729UI
    Public Const PROFILE_IIWA_MOVEIT_1_4_0 As UInteger = 260836321UI
    Public Const PROFILE_IIWA_1_1_0 As UInteger = 2635446719UI
    Public Const PROFILE_IIWA_1_2_0 As UInteger = 3756711566UI
    Public Const PROFILE_IIWA_1_2_5 As UInteger = 3840599661UI
    Public Const PROFILE_IIWA_1_3_0 As UInteger = 1187464053UI
    Public Const PROFILE_IIWA_2_3_1 As UInteger = 51942631UI
    Public Const PROFILE_KROSHU_2_0_0_2_0_0 As UInteger = 2628871860UI
    Public Const PROFILE_KROSHU_HUMBLE_1_1_0 As UInteger = 1551120567UI
    Public Const PROFILE_KROSHU_ROLLING_0_9_0 As UInteger = 2296793338UI
    Public Const PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 As UInteger = 943347448UI
    Public Const PROFILE_KROSHU_0_0_1 As UInteger = 2108413734UI
    Public Const PROFILE_KROSHU_0_0_2 As UInteger = 2091636115UI
    Public Const PROFILE_KROSHU_0_0_3 As UInteger = 2074858496UI
    Public Const PROFILE_KROSHU_0_0_4 As UInteger = 2192301829UI
    Public Const PROFILE_KROSHU_0_0_5 As UInteger = 2175524210UI
    Public Const PROFILE_KROSHU_0_0_6 As UInteger = 2158746591UI
    Public Const PROFILE_KROSHU_0_0_7 As UInteger = 2141968972UI
    Public Const PROFILE_KROSHU_0_9_0 As UInteger = 2402084634UI
    Public Const PROFILE_KROSHU_0_9_1 As UInteger = 2418862253UI
    Public Const PROFILE_KROSHU_0_9_2 As UInteger = 2368529396UI
    Public Const PROFILE_KROSHU_1_0_0 As UInteger = 1859239526UI
    Public Const PROFILE_KROSHU_1_1_0 As UInteger = 1974411053UI
    Public Const PROFILE_KROSHU_2_0_0 As UInteger = 3283853459UI
    Public Const PROFILE_KSS_EKI_2_0_0 As UInteger = 3967730588UI
    Public Const PROFILE_KSS_MXA_2_0_0 As UInteger = 573768899UI
    Public Const PROFILE_KSS_RSI_2_0_0 As UInteger = 589044077UI
    Public Const PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 As UInteger = 3816900930UI
    Public Const PROFILE_LBR_FOXY_1_1_3 As UInteger = 2059532327UI
    Public Const PROFILE_LBR_FOXY_1_1_5 As UInteger = 2025977089UI
    Public Const PROFILE_LBR_GALACTIC_1_0_0 As UInteger = 1249361429UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_0_0 As UInteger = 2174109963UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_1_0 As UInteger = 437944420UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_1_1 As UInteger = 454722039UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_1_2 As UInteger = 471499658UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_2_0 As UInteger = 726127297UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_2_1 As UInteger = 709349678UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_2_2 As UInteger = 692572059UI
    Public Const PROFILE_LBR_HUMBLE_FRI_1_2_2_3 As UInteger = 675794440UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_0_0 As UInteger = 3790340246UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_1_0 As UInteger = 3915854365UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_1_1 As UInteger = 3899076746UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_1_2 As UInteger = 3882299127UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_2_0 As UInteger = 943355616UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_2_1 As UInteger = 960133235UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_2_2 As UInteger = 976910854UI
    Public Const PROFILE_LBR_HUMBLE_FRI_2_2_2_3 As UInteger = 993688473UI
    Public Const PROFILE_LBR_HUMBLE_1_2_0 As UInteger = 2269821660UI
    Public Const PROFILE_LBR_HUMBLE_1_2_1 As UInteger = 2286599279UI
    Public Const PROFILE_LBR_HUMBLE_1_2_2 As UInteger = 2303376898UI
    Public Const PROFILE_LBR_HUMBLE_1_2_3 As UInteger = 2320154517UI
    Public Const PROFILE_LBR_HUMBLE_1_2_4 As UInteger = 2202711184UI
    Public Const PROFILE_LBR_HUMBLE_1_2_5 As UInteger = 2219488803UI
    Public Const PROFILE_LBR_HUMBLE_1_3_0 As UInteger = 3995541443UI
    Public Const PROFILE_LBR_HUMBLE_1_3_1 As UInteger = 3978763824UI
    Public Const PROFILE_LBR_HUMBLE_1_4_0 As UInteger = 2246852190UI
    Public Const PROFILE_LBR_HUMBLE_1_4_1 As UInteger = 2263629809UI
    Public Const PROFILE_LBR_HUMBLE_1_4_2 As UInteger = 2213296952UI
    Public Const PROFILE_LBR_HUMBLE_1_4_3 As UInteger = 2230074571UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 As UInteger = 1870294616UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 As UInteger = 105816459UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_3_0 As UInteger = 763813541UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_4_0 As UInteger = 3345584764UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_4_1 As UInteger = 3362362383UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_4_2 As UInteger = 3379140002UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_4_3 As UInteger = 3395917621UI
    Public Const PROFILE_LBR_JAZZY_FRI_1_2_5_0 As UInteger = 2923872483UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 As UInteger = 3920909543UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 As UInteger = 2569487334UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_3_0 As UInteger = 2320831212UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_4_0 As UInteger = 4034027285UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_4_1 As UInteger = 4017249666UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_4_2 As UInteger = 4000472047UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_4_3 As UInteger = 3983694428UI
    Public Const PROFILE_LBR_JAZZY_FRI_2_2_5_0 As UInteger = 160772270UI
    Public Const PROFILE_LBR_MELODIC_0_0_0 As UInteger = 3308160899UI
    Public Const PROFILE_LBR_NOETIC_0_0_0 As UInteger = 2698457472UI
    Public Const PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 As UInteger = 2703669497UI
    Public Const PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 As UInteger = 3422665589UI
    Public Const PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 As UInteger = 878580702UI
    Public Const PROFILE_YOUBOT_HYDRO_1_1_0 As UInteger = 1783703798UI
    Public Const PROFILE_YOUBOT_INDIGO_1_1_2 As UInteger = 1277631664UI
    Public Const PROFILE_YOUBOT_1_0_0 As UInteger = 3468441526UI
    Public Const PROFILE_YOUBOT_1_1_0 As UInteger = 3573167293UI
    Public Const PROFILE_YOUBOT_1_1_1 As UInteger = 3556389674UI
    Public Const PROFILE_YOUBOT_1_1_2 As UInteger = 3539612055UI
    Public Const PROFILE_YOUBOT_1_1_3 As UInteger = 3522834436UI
    Public Const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST As UInteger = 10692987UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS As UInteger = 120001644UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT As UInteger = 190631043UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS As UInteger = 291740885UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION As UInteger = 329757886UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_FLOAT64 As UInteger = 429464344UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE As UInteger = 444847766UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY As UInteger = 470553110UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE As UInteger = 640635596UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE As UInteger = 674125851UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE As UInteger = 856739846UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST As UInteger = 1082430533UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE As UInteger = 1127843338UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_STRING As UInteger = 1195749121UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY As UInteger = 1303890382UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE As UInteger = 1385888647UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT As UInteger = 1460987083UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_UINT8 As UInteger = 1462880640UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY As UInteger = 1468727807UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT As UInteger = 1481005428UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE As UInteger = 1522127028UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION As UInteger = 1634692807UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE As UInteger = 1731710282UI
    Public Const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE As UInteger = 1928177903UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST As UInteger = 2003436992UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_UINT32 As UInteger = 2004587353UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION As UInteger = 2007778622UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT As UInteger = 2062206021UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION As UInteger = 2076999440UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST As UInteger = 2078656193UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE As UInteger = 2115202616UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE As UInteger = 2124629306UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY As UInteger = 2170580265UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE As UInteger = 2224074000UI
    Public Const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST As UInteger = 2434480433UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST As UInteger = 2478991880UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST As UInteger = 2503681276UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL As UInteger = 2709551861UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE As UInteger = 2777044750UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE As UInteger = 2793640100UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE As UInteger = 2818941008UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_BOOL As UInteger = 2889004680UI
    Public Const WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY As UInteger = 2970347861UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST As UInteger = 2975255862UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER As UInteger = 3050940005UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT As UInteger = 3073711352UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE As UInteger = 3079258384UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST As UInteger = 3404056546UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST As UInteger = 3411689724UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE As UInteger = 3490289368UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION As UInteger = 3590859424UI
    Public Const WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE As UInteger = 3591148025UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST As UInteger = 3595526178UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO As UInteger = 3610239674UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE As UInteger = 3637406015UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY As UInteger = 3690838273UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT As UInteger = 3732943991UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES As UInteger = 3962115201UI
    Public Const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID As UInteger = 4013926049UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK As UInteger = 4103457345UI
    Public Const WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE As UInteger = 4274181070UI
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED As Integer = 6
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED As Integer = 1
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED As Integer = 5
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING As Integer = 3
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING As Integer = 2
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED As Integer = 4
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED As Integer = 3
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED As Integer = 1
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID As Integer = 2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED As Integer = -5
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL As Integer = -1
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS As Integer = -2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP As Integer = -3
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED As Integer = -4
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL As Integer = 0
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION As Integer = 5
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION As Integer = 4
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS As Integer = 1
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS As Integer = 2
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS As Integer = 3
    Public Const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO As Integer = 3
    Public Const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT As Integer = 1
    Public Const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO As Integer = 4
    Public Const CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT As Integer = 2
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT As Integer = 3
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL As Integer = 5
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT As Integer = 4
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL As Integer = 1
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS As Integer = 2
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS As Integer = 1
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 As Integer = 1
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 As Integer = 2
    Public Const CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED As Integer = 0
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE As Integer = 3
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED As Integer = 4
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE As Integer = 2
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED As Integer = 1
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN As Integer = 0
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING As Integer = 13
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP As Integer = 11
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING As Integer = 10
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING As Integer = 14
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING As Integer = 15
    Public Const CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN As Integer = 12
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE As Integer = 3
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN As Integer = 7
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR As Integer = 99
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE As Integer = 98
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS As Integer = 97
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP As Integer = 2
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE As Integer = 1
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE As Integer = 0
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE As Integer = 4
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY As Integer = 8
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN As Integer = 6
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR As Integer = 32
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE As Integer = 31
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS As Integer = 30
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR As Integer = 22
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE As Integer = 21
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS As Integer = 20
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR As Integer = 12
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE As Integer = 11
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS As Integer = 10
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR As Integer = 42
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE As Integer = 41
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS As Integer = 40
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR As Integer = 62
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE As Integer = 61
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS As Integer = 60
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR As Integer = 52
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE As Integer = 51
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS As Integer = 50
    Public Const CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN As Integer = 5

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,"
            Case 1: Return ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/eac/MotionStateExternal,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
            Case Else: Return ""
        End Select
    End Function

    Public Function HasOfficialRecord(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 1
            If OfficialRecordChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function HasRoute(ByVal endpoint As String) As Boolean
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If RouteChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function RouteRole(ByVal endpoint As String) As String
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return Nothing
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If FeedbackRouteChunk(i).Contains(needle) Then Return "feedback"
        Next
        For i As Integer = 0 To 0
            If CommandRouteChunk(i).Contains(needle) Then Return "command"
        Next
        Return Nothing
    End Function

    Public Function AgpPageCount(ByVal totalLen As ULong, ByVal pageCap As UInteger) As ULong
        If totalLen = 0UL OrElse pageCap = 0UI Then Return 0UL
        Dim c As ULong = CULng(pageCap)
        Return (totalLen - 1UL) \ c + 1UL
    End Function

    Public Function RtOpName(ByVal typeId As UInteger) As String
        Return ""
    End Function

    Public Function EncodeAgpPage(ByVal flags As UInteger, ByVal totalLen As ULong, ByVal pageOffset As UInteger, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If CULng(pageOffset) + CULng(plen) > totalLen OrElse dst Is Nothing OrElse dst.Length < 24 + plen Then Return -1
        dst(0) = &H41 : dst(1) = &H47 : dst(2) = &H50 : dst(3) = &H01
        For i As Integer = 0 To 3 : dst(4 + i) = CByte((flags >> (i * 8)) And &HFFUI) : Next
        For i As Integer = 0 To 7 : dst(8 + i) = CByte((totalLen >> (i * 8)) And &HFFUL) : Next
        For i As Integer = 0 To 3 : dst(16 + i) = CByte((pageOffset >> (i * 8)) And &HFFUI) : Next
        Dim plU As UInteger = CUInt(plen)
        For i As Integer = 0 To 3 : dst(20 + i) = CByte((plU >> (i * 8)) And &HFFUI) : Next
        If plen > 0 Then Array.Copy(payload, 0, dst, 24, plen)
        Return 24 + plen
    End Function

    Public Function DecodeAgpPage(ByVal frame As Byte(), ByRef flagsOut As UInteger, ByRef totalLenOut As ULong, ByRef pageOffsetOut As UInteger, ByRef payloadOut As Byte()) As Boolean
        flagsOut = 0UI : totalLenOut = 0UL : pageOffsetOut = 0UI : payloadOut = Nothing
        If frame Is Nothing OrElse frame.Length < 24 OrElse frame(0) <> &H41 OrElse frame(1) <> &H47 OrElse frame(2) <> &H50 OrElse frame(3) <> &H01 Then Return False
        Dim fl As UInteger = 0UI, off As UInteger = 0UI, pl As UInteger = 0UI
        Dim tl As ULong = 0UL
        For i As Integer = 0 To 3 : fl = fl Or (CUInt(frame(4 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 7 : tl = tl Or (CULng(frame(8 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : off = off Or (CUInt(frame(16 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : pl = pl Or (CUInt(frame(20 + i)) << (i * 8)) : Next
        If 24UL + CULng(pl) <> CULng(frame.Length) OrElse CULng(off) + CULng(pl) > tl Then Return False
        If frame.Length = 24 Then
            payloadOut = New Byte() {}
        Else
            ReDim payloadOut(frame.Length - 25)
            Array.Copy(frame, 24, payloadOut, 0, frame.Length - 24)
        End If
        flagsOut = fl : totalLenOut = tl : pageOffsetOut = off
        Return True
    End Function

    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_kuka_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.CycleTime = CByte(2)
        rec.DrivesPowered = True
        rec.GuardStop = False
        rec.OperationMode = CByte(3)
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 1, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.CycleTime = raw(0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.DrivesPowered = (raw(0) <> 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 4, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.GuardStop = (raw(0) <> 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 7, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.OperationMode = raw(0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 5, rec.Positions(0))
        dst(at0) = rec.CycleTime
        Dim at1 As Integer = If(rec.Wire Is Nothing, 6, rec.Positions(1))
        dst(at1) = If(rec.DrivesPowered, CByte(1), CByte(0))
        Dim at2 As Integer = If(rec.Wire Is Nothing, 8, rec.Positions(2))
        dst(at2) = If(rec.GuardStop, CByte(1), CByte(0))
        Dim at3 As Integer = If(rec.Wire Is Nothing, 11, rec.Positions(3))
        dst(at3) = rec.OperationMode
        Return baseFrame.Length
    End Function

    Public Function EncodeCommandEnvelope(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If dst Is Nothing OrElse dst.Length < 8 + plen Then Return -1
        Dim sb As Byte() = BitConverter.GetBytes(seq)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        Array.Copy(sb, 0, dst, 0, 8)
        If plen > 0 Then Array.Copy(payload, 0, dst, 8, plen)
        Return 8 + plen
    End Function

    Public Function DecodeFeedbackEnvelope(ByVal frame As Byte(), ByRef seq As ULong, ByRef payload As Byte()) As Boolean
        seq = 0UL : payload = Nothing
        If frame Is Nothing OrElse frame.Length < 8 Then Return False
        Dim sb(7) As Byte
        Array.Copy(frame, 0, sb, 0, 8)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        seq = BitConverter.ToUInt64(sb, 0)
        If frame.Length = 8 Then
            payload = New Byte() {}
        Else
            ReDim payload(frame.Length - 9)
            Array.Copy(frame, 8, payload, 0, frame.Length - 8)
        End If
        Return True
    End Function

    Public Function PtrToU64(ByVal p As IntPtr) As ULong
        Return BitConverter.ToUInt64(BitConverter.GetBytes(p.ToInt64()), 0)
    End Function
    Public Const DomainDof As Integer = 7
    Public Const DomainControlHz As Integer = 1000
    Public Const KUKA_FRI_SESSION_IDLE As Integer = 1
    Public Const KUKA_FRI_MONITORING_READY As Integer = 2
    Public Const KUKA_FRI_COMMANDING_WAIT As Integer = 3
    Public Const KUKA_FRI_COMMANDING_ACTIVE As Integer = 4
    Public Const KUKA_CTRL_POSITION As Integer = 10
    Public Const KUKA_CTRL_JOINT_IMPEDANCE As Integer = 20
    Public Const KUKA_SAFETY_NORMAL As Integer = 0
    Public Const KUKA_DRIVES_ENABLE As Integer = 1
    Public Function ReadI32Le(ByVal b As Byte(), ByVal off As Integer) As Integer
        Dim u As UInteger = CUInt(b(off)) Or (CUInt(b(off + 1)) << 8) Or (CUInt(b(off + 2)) << 16) Or (CUInt(b(off + 3)) << 24)
        Return BitConverter.ToInt32(BitConverter.GetBytes(u), 0)
    End Function
    Public Sub WriteI32Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As Integer)
        Dim raw As Byte() = BitConverter.GetBytes(v)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(raw)
        Array.Copy(raw, 0, b, off, 4)
    End Sub
    Public Const MujocoSubmitBytes As Integer = 288
    Public Const MujocoResultBytes As Integer = 40
    Public Const MujocoStatusOutOfRange As ULong = 13UL
    Public Const MujocoNq As Integer = 7
    Public Const MujocoNv As Integer = 7
    Public Const MujocoNu As Integer = 7
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",vendor_native,"
            Case Else: Return ""
        End Select
    End Function
    Public Function HasNativeMethod(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If NativeMethodChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Public Function HasNativeGroup(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If NativeGroupChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Private ReadOnly MujocoTemplate288 As Byte() = New Byte() {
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
    Public Sub WriteU64Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As ULong)
        For i As Integer = 0 To 7
            b(off + i) = CByte((v >> (i * 8)) And &HFFUL)
        Next
    End Sub
    Public Function ReadU64Le(ByVal b As Byte(), ByVal off As Integer) As ULong
        Dim r As ULong = 0UL
        For i As Integer = 0 To 7
            r = r Or (CULng(b(off + i)) << (i * 8))
        Next
        Return r
    End Function
    Public Function MujocoAdmitTargetMrad(ByVal angleMrad As Integer) As Boolean
        Return angleMrad >= -1000 AndAlso angleMrad <= 1000
    End Function
    Public Function MujocoComputePdMilli(ByVal targetMrad As Integer, ByVal qposMrad As Integer, ByVal qvelMradS As Integer) As Integer
        Dim diff As Long = CLng(targetMrad) - CLng(qposMrad)
        Dim num As Long = 2000L * diff - 100L * CLng(qvelMradS)
        Dim q As Long = num \ 1000L
        If q > 1000L Then Return 1000
        If q < -1000L Then Return -1000
        Return CInt(q)
    End Function
    Public Function MujocoEncodeDriverSubmit(ByVal seq As ULong, ByVal deadlineNs As ULong, ByVal angleMrad As Integer, ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 288 OrElse Not MujocoAdmitTargetMrad(angleMrad) Then Return -1
        Array.Copy(MujocoTemplate288, 0, outBuf, 0, 288)
        WriteU64Le(outBuf, 0, seq)
        WriteU64Le(outBuf, 8, deadlineNs)
        WriteU64Le(outBuf, 32, seq)
        Dim fb As Byte() = BitConverter.GetBytes(CDbl(angleMrad) / 1000.0)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, outBuf, 256, 8)
        WriteU64Le(outBuf, 280, deadlineNs)
        Return 288
    End Function
    Public Function MujocoDecodeDriverResult(ByVal frame As Byte(), ByRef remoteStatus As ULong, ByRef bodyLen As ULong, ByRef echoedSeq As ULong) As Boolean
        remoteStatus = 0UL : bodyLen = 0UL : echoedSeq = 0UL
        If frame Is Nothing OrElse frame.Length < 24 Then Return False
        remoteStatus = ReadU64Le(frame, 0)
        bodyLen = ReadU64Le(frame, 8)
        echoedSeq = ReadU64Le(frame, 16)
        Return True
    End Function
End Module

Public Class VbRobotClient
    Public ReadOnly MemoryIndex As UInteger
    Public ReadOnly Capability As ULong

    Public Sub New(Optional ByVal memoryIndex As UInteger = 0UI, Optional ByVal capability As ULong = 0UL)
        Me.MemoryIndex = memoryIndex
        Me.Capability = capability
    End Sub

    Public Function Version() As UInteger
        Return UwRosV2VbRobot.RawVersion()
    End Function

    Public Function Profile() As UInteger
        Return UwRosV2VbRobot.RawProfile()
    End Function

    Private Delegate Function NativeCall(ByVal a0 As ULong, ByVal m As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger

    Private Function InvokeIo(ByVal a0 As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer, ByVal fn As NativeCall) As UInteger
        written = 0
        If Me.MemoryIndex <> 0UI Then Return 22UI
        Dim sLen As Integer = If(src Is Nothing, 0, src.Length)
        Dim dLen As Integer = If(dst Is Nothing, 0, dst.Length)
        Dim sPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, sLen))
        Dim dPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, dLen))
        Dim wPtr As IntPtr = Marshal.AllocHGlobal(8)
        Try
            If sLen > 0 Then Marshal.Copy(src, 0, sPtr, sLen)
            Marshal.WriteInt64(wPtr, 0L)
            Dim st As UInteger = fn(a0, Me.MemoryIndex, UwRosV2VbRobot.PtrToU64(sPtr), CULng(sLen), UwRosV2VbRobot.PtrToU64(dPtr), CULng(dLen), UwRosV2VbRobot.PtrToU64(wPtr))
            Dim got As Integer = CInt(Marshal.ReadInt64(wPtr))
            written = got
            If got > 0 AndAlso dst IsNot Nothing Then Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen))
            Return st
        Finally
            Marshal.FreeHGlobal(wPtr)
            Marshal.FreeHGlobal(dPtr)
            Marshal.FreeHGlobal(sPtr)
        End Try
    End Function

    Public Function EncodeWire(ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(bigEndian, UwRosV2VbRobot.BigEndianCdrFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawEncode)
    End Function

    Public Function DecodeWire(ByVal typeId As UInteger, ByVal rmwBuffer As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(rmwBuffer, UwRosV2VbRobot.RmwBufferFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawDecode)
    End Function
    Public Function FeedbackSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackSubmit)
    End Function
    Public Function FeedbackTake(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackTake)
    End Function
    Public Function CommandSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandSubmit)
    End Function
    Public Function CommandResult(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandResult)
    End Function
    Public Function SubmitCommandSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return CommandSubmit(env, dst, written)
    End Function
    Public Function SubmitFeedbackSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return FeedbackSubmit(env, dst, written)
    End Function
    Public Function EncodeObservationWire(ByVal rec As VbObservationRecord, ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If rec Is Nothing Then Return 22UI
        Dim raw(If(rec.Wire, UwRosV2VbObs.SampleFrame()).Length - 1) As Byte
        Dim n As Integer = UwRosV2VbRobot.EncodeObservation(rec, raw)
        If n <= 0 Then Return 22UI
        Return EncodeWire(typeId, bigEndian, raw, dst, written)
    End Function
End Class

Public Class KukaFriSessionModeCmd
    Public Const Magic As Integer = 1464996097
    Public SessionStateReq As Integer
    Public CtrlModeCode As Integer
    Public DrivesEnableBit As Integer
    Public SafetyAckBit As Integer
    Public SampleRateMs As Integer
    Public Shared Function Sample() As KukaFriSessionModeCmd
        Dim r As New KukaFriSessionModeCmd()
        r.SessionStateReq = 4
        r.CtrlModeCode = 20
        r.DrivesEnableBit = 1
        r.SafetyAckBit = 1
        r.SampleRateMs = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If SessionStateReq < 1 OrElse SessionStateReq > 5 Then Return False
        If CtrlModeCode < 10 OrElse CtrlModeCode > 30 Then Return False
        If DrivesEnableBit < 0 OrElse DrivesEnableBit > 1 Then Return False
        If SafetyAckBit < 0 OrElse SafetyAckBit > 1 Then Return False
        If SampleRateMs < 1 OrElse SampleRateMs > 20 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, SessionStateReq)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, CtrlModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DrivesEnableBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, SafetyAckBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SampleRateMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KukaFriSessionModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KukaFriSessionModeCmd()
        r.SessionStateReq = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.CtrlModeCode = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DrivesEnableBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.SafetyAckBit = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SampleRateMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KukaFriJointTorqueCmd
    Public Const Magic As Integer = 1464996098
    Public AxisIndex As Integer
    Public PosQMrad As Integer
    Public StiffnessNmRad As Integer
    Public DampingPermille As Integer
    Public TorqueOverlayMnm As Integer
    Public Shared Function Sample() As KukaFriJointTorqueCmd
        Dim r As New KukaFriJointTorqueCmd()
        r.AxisIndex = 3
        r.PosQMrad = 500
        r.StiffnessNmRad = 450
        r.DampingPermille = 700
        r.TorqueOverlayMnm = 8000
        Return r
    End Function
    Public Function Validate() As Boolean
        If AxisIndex < 0 OrElse AxisIndex > 6 Then Return False
        If PosQMrad < -2967 OrElse PosQMrad > 2967 Then Return False
        If StiffnessNmRad < 0 OrElse StiffnessNmRad > 3000 Then Return False
        If DampingPermille < 0 OrElse DampingPermille > 1000 Then Return False
        If TorqueOverlayMnm < -176000 OrElse TorqueOverlayMnm > 176000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, AxisIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PosQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, StiffnessNmRad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, DampingPermille)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, TorqueOverlayMnm)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KukaFriJointTorqueCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KukaFriJointTorqueCmd()
        r.AxisIndex = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PosQMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.StiffnessNmRad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.DampingPermille = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.TorqueOverlayMnm = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KukaRsiCartesianCmd
    Public Const Magic As Integer = 1464996099
    Public RsiFrameId As Integer
    Public DxUm As Integer
    Public DyUm As Integer
    Public DzUm As Integer
    Public KrcDoutMask As Integer
    Public Shared Function Sample() As KukaRsiCartesianCmd
        Dim r As New KukaRsiCartesianCmd()
        r.RsiFrameId = 42
        r.DxUm = 1200
        r.DyUm = -500
        r.DzUm = 800
        r.KrcDoutMask = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If RsiFrameId < 1 OrElse RsiFrameId > 99999 Then Return False
        If DxUm < -50000 OrElse DxUm > 50000 Then Return False
        If DyUm < -50000 OrElse DyUm > 50000 Then Return False
        If DzUm < -50000 OrElse DzUm > 50000 Then Return False
        If KrcDoutMask < 0 OrElse KrcDoutMask > 255 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RsiFrameId)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, DxUm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, DyUm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, DzUm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, KrcDoutMask)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KukaRsiCartesianCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KukaRsiCartesianCmd()
        r.RsiFrameId = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.DxUm = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.DyUm = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.DzUm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.KrcDoutMask = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KukaFriMonitorTelemetry
    Public Const Magic As Integer = 1464996100
    Public SessionStateCode As Integer
    Public TrackingPerfPct As Integer
    Public MeasQMrad As Integer
    Public ExtTauMnm As Integer
    Public KssDrivesOnBit As Integer
    Public Shared Function Sample() As KukaFriMonitorTelemetry
        Dim r As New KukaFriMonitorTelemetry()
        r.SessionStateCode = 4
        r.TrackingPerfPct = 98
        r.MeasQMrad = 499
        r.ExtTauMnm = 650
        r.KssDrivesOnBit = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If SessionStateCode < 1 OrElse SessionStateCode > 5 Then Return False
        If TrackingPerfPct < 0 OrElse TrackingPerfPct > 100 Then Return False
        If MeasQMrad < -2967 OrElse MeasQMrad > 2967 Then Return False
        If ExtTauMnm < -176000 OrElse ExtTauMnm > 176000 Then Return False
        If KssDrivesOnBit < 0 OrElse KssDrivesOnBit > 1 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, SessionStateCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, TrackingPerfPct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, MeasQMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ExtTauMnm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, KssDrivesOnBit)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As KukaFriMonitorTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New KukaFriMonitorTelemetry()
        r.SessionStateCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.TrackingPerfPct = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.MeasQMrad = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ExtTauMnm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.KssDrivesOnBit = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class KukaFriSessionClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ConfigureFriSessionMode(ByVal cmd As KukaFriSessionModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KukaFriJointOverlayClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendFriJointImpedanceCmd(ByVal cmd As KukaFriJointTorqueCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KukaRsiCartesianIoClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendRsiCartesianCorr(ByVal cmd As KukaRsiCartesianCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class KukaFriMonitorClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ReadKssAndFriTelemetry(ByVal cmd As KukaFriMonitorTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitFeedbackSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MujocoDriverResult
    Public RemoteStatus As ULong
    Public BodyLen As ULong
    Public EchoedSeq As ULong
End Class
