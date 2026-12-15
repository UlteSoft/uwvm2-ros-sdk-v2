// Complete kuka RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
@_extern(c, "wros_plat_version")
public func wrosPlatformVersion() -> UInt32
@_extern(c, "wros_plat_profile")
public func wrosPlatformProfile() -> UInt32
@_extern(c, "wros_plat_agp_page_count")
public func wrosAgpPageCount(_ totalLen: UInt64, _ pageCap: UInt32) -> UInt64
@_extern(c, "wros_plat_recode_observation")
public func wrosRecodeObservation(_ src: UnsafeRawPointer, _ size: UInt,
    _ dst: UnsafeMutableRawPointer, _ capacity: UInt, _ reading: Int32, _ bits: UInt64) -> UInt
@_extern(c, "wros_plat_verify_robot")
public func wrosVerifyRobotClient() -> Int32
@_extern(c, "wros_plat_verify_agp")
public func wrosVerifyAgp() -> Int32
@_extern(c, "wros_plat_verify_parity")
public func wrosVerifyParity() -> Int32

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.kuka.v1"
public let wrosDefaultVersion: UInt32 = 131072
public let wrosDefaultProfileId: UInt32 = 1645821729
public let wrosProfileCount: UInt32 = 104
public let wrosWireTypeCount: UInt32 = 67
public let wrosOfficialRecordCount: UInt32 = 67
public let wrosOfficialConstantCount: UInt32 = 76
public let wrosRouteCount: UInt32 = 3575
public let wrosFeedbackRouteCount: UInt32 = 1850
public let wrosCommandRouteCount: UInt32 = 1725
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 24
public let WROS_PROFILE_EAC_HEAD_2_0_0: UInt32 = 1769215551
public let WROS_PROFILE_EAC_1_3_0: UInt32 = 2434008114
public let WROS_PROFILE_EAC_1_3_1: UInt32 = 2450785733
public let WROS_PROFILE_EAC_1_4_0: UInt32 = 2722190991
public let WROS_PROFILE_EAC_1_4_1: UInt32 = 2705413372
public let WROS_PROFILE_EAC_2_0_0: UInt32 = 4204571414
public let WROS_PROFILE_FRI_1_11_0: UInt32 = 2677494039
public let WROS_PROFILE_FRI_1_13_0: UInt32 = 1234734253
public let WROS_PROFILE_FRI_1_14_0: UInt32 = 3837293828
public let WROS_PROFILE_FRI_1_15_0: UInt32 = 3405135787
public let WROS_PROFILE_FRI_1_16_0: UInt32 = 2389311162
public let WROS_PROFILE_FRI_1_17_0: UInt32 = 4125476705
public let WROS_PROFILE_FRI_2_5_0: UInt32 = 513508745
public let WROS_PROFILE_FRI_2_6_0: UInt32 = 240891340
public let WROS_PROFILE_FRI_2_7_0: UInt32 = 1956268531
public let WROS_PROFILE_IIQKA_OS2_HUMBLE_1_1_0: UInt32 = 2919605201
public let WROS_PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0: UInt32 = 1798136452
public let WROS_PROFILE_IIQKA_OS2_2_0_0: UInt32 = 1645821729
public let WROS_PROFILE_IIWA_MOVEIT_1_4_0: UInt32 = 260836321
public let WROS_PROFILE_IIWA_1_1_0: UInt32 = 2635446719
public let WROS_PROFILE_IIWA_1_2_0: UInt32 = 3756711566
public let WROS_PROFILE_IIWA_1_2_5: UInt32 = 3840599661
public let WROS_PROFILE_IIWA_1_3_0: UInt32 = 1187464053
public let WROS_PROFILE_IIWA_2_3_1: UInt32 = 51942631
public let WROS_PROFILE_KROSHU_2_0_0_2_0_0: UInt32 = 2628871860
public let WROS_PROFILE_KROSHU_HUMBLE_1_1_0: UInt32 = 1551120567
public let WROS_PROFILE_KROSHU_ROLLING_0_9_0: UInt32 = 2296793338
public let WROS_PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0: UInt32 = 943347448
public let WROS_PROFILE_KROSHU_0_0_1: UInt32 = 2108413734
public let WROS_PROFILE_KROSHU_0_0_2: UInt32 = 2091636115
public let WROS_PROFILE_KROSHU_0_0_3: UInt32 = 2074858496
public let WROS_PROFILE_KROSHU_0_0_4: UInt32 = 2192301829
public let WROS_PROFILE_KROSHU_0_0_5: UInt32 = 2175524210
public let WROS_PROFILE_KROSHU_0_0_6: UInt32 = 2158746591
public let WROS_PROFILE_KROSHU_0_0_7: UInt32 = 2141968972
public let WROS_PROFILE_KROSHU_0_9_0: UInt32 = 2402084634
public let WROS_PROFILE_KROSHU_0_9_1: UInt32 = 2418862253
public let WROS_PROFILE_KROSHU_0_9_2: UInt32 = 2368529396
public let WROS_PROFILE_KROSHU_1_0_0: UInt32 = 1859239526
public let WROS_PROFILE_KROSHU_1_1_0: UInt32 = 1974411053
public let WROS_PROFILE_KROSHU_2_0_0: UInt32 = 3283853459
public let WROS_PROFILE_KSS_EKI_2_0_0: UInt32 = 3967730588
public let WROS_PROFILE_KSS_MXA_2_0_0: UInt32 = 573768899
public let WROS_PROFILE_KSS_RSI_2_0_0: UInt32 = 589044077
public let WROS_PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5: UInt32 = 3816900930
public let WROS_PROFILE_LBR_FOXY_1_1_3: UInt32 = 2059532327
public let WROS_PROFILE_LBR_FOXY_1_1_5: UInt32 = 2025977089
public let WROS_PROFILE_LBR_GALACTIC_1_0_0: UInt32 = 1249361429
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_0_0: UInt32 = 2174109963
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_1_0: UInt32 = 437944420
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_1_1: UInt32 = 454722039
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_1_2: UInt32 = 471499658
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_2_0: UInt32 = 726127297
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_2_1: UInt32 = 709349678
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_2_2: UInt32 = 692572059
public let WROS_PROFILE_LBR_HUMBLE_FRI_1_2_2_3: UInt32 = 675794440
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_0_0: UInt32 = 3790340246
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_1_0: UInt32 = 3915854365
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_1_1: UInt32 = 3899076746
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_1_2: UInt32 = 3882299127
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_2_0: UInt32 = 943355616
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_2_1: UInt32 = 960133235
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_2_2: UInt32 = 976910854
public let WROS_PROFILE_LBR_HUMBLE_FRI_2_2_2_3: UInt32 = 993688473
public let WROS_PROFILE_LBR_HUMBLE_1_2_0: UInt32 = 2269821660
public let WROS_PROFILE_LBR_HUMBLE_1_2_1: UInt32 = 2286599279
public let WROS_PROFILE_LBR_HUMBLE_1_2_2: UInt32 = 2303376898
public let WROS_PROFILE_LBR_HUMBLE_1_2_3: UInt32 = 2320154517
public let WROS_PROFILE_LBR_HUMBLE_1_2_4: UInt32 = 2202711184
public let WROS_PROFILE_LBR_HUMBLE_1_2_5: UInt32 = 2219488803
public let WROS_PROFILE_LBR_HUMBLE_1_3_0: UInt32 = 3995541443
public let WROS_PROFILE_LBR_HUMBLE_1_3_1: UInt32 = 3978763824
public let WROS_PROFILE_LBR_HUMBLE_1_4_0: UInt32 = 2246852190
public let WROS_PROFILE_LBR_HUMBLE_1_4_1: UInt32 = 2263629809
public let WROS_PROFILE_LBR_HUMBLE_1_4_2: UInt32 = 2213296952
public let WROS_PROFILE_LBR_HUMBLE_1_4_3: UInt32 = 2230074571
public let WROS_PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0: UInt32 = 1870294616
public let WROS_PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0: UInt32 = 105816459
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_3_0: UInt32 = 763813541
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_4_0: UInt32 = 3345584764
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_4_1: UInt32 = 3362362383
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_4_2: UInt32 = 3379140002
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_4_3: UInt32 = 3395917621
public let WROS_PROFILE_LBR_JAZZY_FRI_1_2_5_0: UInt32 = 2923872483
public let WROS_PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0: UInt32 = 3920909543
public let WROS_PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0: UInt32 = 2569487334
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_3_0: UInt32 = 2320831212
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_4_0: UInt32 = 4034027285
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_4_1: UInt32 = 4017249666
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_4_2: UInt32 = 4000472047
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_4_3: UInt32 = 3983694428
public let WROS_PROFILE_LBR_JAZZY_FRI_2_2_5_0: UInt32 = 160772270
public let WROS_PROFILE_LBR_MELODIC_0_0_0: UInt32 = 3308160899
public let WROS_PROFILE_LBR_NOETIC_0_0_0: UInt32 = 2698457472
public let WROS_PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1: UInt32 = 2703669497
public let WROS_PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0: UInt32 = 3422665589
public let WROS_PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0: UInt32 = 878580702
public let WROS_PROFILE_YOUBOT_HYDRO_1_1_0: UInt32 = 1783703798
public let WROS_PROFILE_YOUBOT_INDIGO_1_1_2: UInt32 = 1277631664
public let WROS_PROFILE_YOUBOT_1_0_0: UInt32 = 3468441526
public let WROS_PROFILE_YOUBOT_1_1_0: UInt32 = 3573167293
public let WROS_PROFILE_YOUBOT_1_1_1: UInt32 = 3556389674
public let WROS_PROFILE_YOUBOT_1_1_2: UInt32 = 3539612055
public let WROS_PROFILE_YOUBOT_1_1_3: UInt32 = 3522834436
public let WROS_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST: UInt32 = 10692987
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: UInt32 = 120001644
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: UInt32 = 190631043
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS: UInt32 = 291740885
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION: UInt32 = 329757886
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_STD_MSGS_MSG_FLOAT64: UInt32 = 429464344
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: UInt32 = 444847766
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY: UInt32 = 470553110
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE: UInt32 = 640635596
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: UInt32 = 674125851
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: UInt32 = 856739846
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: UInt32 = 1082430533
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: UInt32 = 1127843338
public let WROS_WIRE_TYPE_STD_MSGS_MSG_STRING: UInt32 = 1195749121
public let WROS_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: UInt32 = 1303890382
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: UInt32 = 1385888647
public let WROS_WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: UInt32 = 1460987083
public let WROS_WIRE_TYPE_STD_MSGS_MSG_UINT8: UInt32 = 1462880640
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: UInt32 = 1468727807
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT: UInt32 = 1481005428
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE: UInt32 = 1522127028
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION: UInt32 = 1634692807
public let WROS_WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: UInt32 = 1731710282
public let WROS_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE: UInt32 = 1928177903
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST: UInt32 = 2003436992
public let WROS_WIRE_TYPE_STD_MSGS_MSG_UINT32: UInt32 = 2004587353
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: UInt32 = 2007778622
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: UInt32 = 2062206021
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: UInt32 = 2076999440
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: UInt32 = 2078656193
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE: UInt32 = 2115202616
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE: UInt32 = 2124629306
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: UInt32 = 2170580265
public let WROS_WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: UInt32 = 2224074000
public let WROS_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST: UInt32 = 2434480433
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: UInt32 = 2478991880
public let WROS_WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: UInt32 = 2503681276
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: UInt32 = 2709551861
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE: UInt32 = 2777044750
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: UInt32 = 2793640100
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: UInt32 = 2818941008
public let WROS_WIRE_TYPE_STD_MSGS_MSG_BOOL: UInt32 = 2889004680
public let WROS_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY: UInt32 = 2970347861
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: UInt32 = 2975255862
public let WROS_WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: UInt32 = 3050940005
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: UInt32 = 3073711352
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE: UInt32 = 3079258384
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST: UInt32 = 3404056546
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST: UInt32 = 3411689724
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: UInt32 = 3490289368
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION: UInt32 = 3590859424
public let WROS_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE: UInt32 = 3591148025
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST: UInt32 = 3595526178
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: UInt32 = 3610239674
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: UInt32 = 3637406015
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: UInt32 = 3690838273
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: UInt32 = 3732943991
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES: UInt32 = 3962115201
public let WROS_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: UInt32 = 4013926049
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: UInt32 = 4103457345
public let WROS_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE: UInt32 = 4274181070
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: Int32 = 6
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: Int32 = 1
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: Int32 = 5
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: Int32 = 3
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: Int32 = 2
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: Int32 = 4
public let WROS_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: Int32 = 0
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: Int32 = 3
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: Int32 = 0
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: Int32 = 1
public let WROS_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: Int32 = 2
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: Int32 = -5
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: Int32 = -1
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: Int32 = -2
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: Int32 = -3
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: Int32 = -4
public let WROS_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: Int32 = 0
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: Int32 = 5
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: Int32 = 4
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: Int32 = 1
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: Int32 = 2
public let WROS_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: Int32 = 3
public let WROS_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO: Int32 = 3
public let WROS_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT: Int32 = 1
public let WROS_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO: Int32 = 4
public let WROS_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT: Int32 = 2
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT: Int32 = 3
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL: Int32 = 5
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT: Int32 = 4
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL: Int32 = 1
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS: Int32 = 2
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS: Int32 = 1
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1: Int32 = 1
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2: Int32 = 2
public let WROS_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED: Int32 = 0
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE: Int32 = 3
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED: Int32 = 4
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE: Int32 = 2
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED: Int32 = 1
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN: Int32 = 0
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING: Int32 = 13
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP: Int32 = 11
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING: Int32 = 10
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING: Int32 = 14
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING: Int32 = 15
public let WROS_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN: Int32 = 12
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE: Int32 = 3
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN: Int32 = 7
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR: Int32 = 99
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE: Int32 = 98
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS: Int32 = 97
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP: Int32 = 2
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE: Int32 = 1
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE: Int32 = 0
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE: Int32 = 4
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY: Int32 = 8
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN: Int32 = 6
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR: Int32 = 32
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE: Int32 = 31
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS: Int32 = 30
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR: Int32 = 22
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE: Int32 = 21
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS: Int32 = 20
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR: Int32 = 12
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE: Int32 = 11
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS: Int32 = 10
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR: Int32 = 42
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE: Int32 = 41
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS: Int32 = 40
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR: Int32 = 62
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE: Int32 = 61
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS: Int32 = 60
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR: Int32 = 52
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE: Int32 = 51
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS: Int32 = 50
public let WROS_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN: Int32 = 5

@_extern(c, "wros_plat_dom_dof")
public func wrosDomainDofQuery() -> UInt32
@_extern(c, "wros_plat_dom_control_hz")
public func wrosDomainControlHzQuery() -> UInt32
@_extern(c, "wros_plat_verify_domain_workflow")
public func wrosVerifyDomainWorkflow() -> Int32
@_extern(c, "wros_plat_has_first_native_method")
public func wrosHasFirstNativeMethod() -> Int32
@_extern(c, "wros_plat_has_native_method_n")
private func raw_wros_has_native_method_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_has_native_group_n")
private func raw_wros_has_native_group_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32
@_extern(c, "wros_plat_mujoco_admit_target_mrad")
public func wrosMujocoAdmitTargetMrad(_ angleMrad: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_compute_pd_milli")
public func wrosMujocoComputePdMilli(_ targetMrad: Int32, _ qposMrad: Int32, _ qvelMradS: Int32) -> Int32
@_extern(c, "wros_plat_mujoco_encode_driver_submit")
public func wrosMujocoEncodeDriverSubmit(_ seq: UInt64, _ deadlineNs: UInt64, _ angleMrad: Int32, _ out: UnsafeMutablePointer<UInt8>, _ cap: Int) -> Int
@_extern(c, "wros_plat_mujoco_decode_driver_result")
public func wrosMujocoDecodeDriverResult(_ frame: UnsafePointer<UInt8>, _ len: Int, _ statusOut: UnsafeMutablePointer<UInt64>, _ bodyLenOut: UnsafeMutablePointer<UInt64>, _ seqOut: UnsafeMutablePointer<UInt64>) -> Int32
@_extern(c, "wros_plat_verify_mujoco_protocol")
public func wrosVerifyMujocoProtocol() -> Int32
public func wrosHasNativeMethod(_ name: StaticString) -> Bool { raw_wros_has_native_method_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public func wrosHasNativeGroup(_ name: StaticString) -> Bool { raw_wros_has_native_group_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }
public let wrosDomainDof: UInt32 = 7
public let wrosDomainControlHz: UInt32 = 1000
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 7
public let wrosMujocoNv: Int32 = 7
public let wrosMujocoNu: Int32 = 7
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "kuka.fri.CartesianVector"
public let KUKA_FRI_SESSION_IDLE: Int32 = 1
public let KUKA_FRI_MONITORING_READY: Int32 = 2
public let KUKA_FRI_COMMANDING_WAIT: Int32 = 3
public let KUKA_FRI_COMMANDING_ACTIVE: Int32 = 4
public let KUKA_CTRL_POSITION: Int32 = 10
public let KUKA_CTRL_JOINT_IMPEDANCE: Int32 = 20
public let KUKA_SAFETY_NORMAL: Int32 = 0
public let KUKA_DRIVES_ENABLE: Int32 = 1

@frozen public struct KukaFriSessionModeCmd {
    public static let magic: Int32 = 1464996097
    public var sessionStateReq: Int32
    public var ctrlModeCode: Int32
    public var drivesEnableBit: Int32
    public var safetyAckBit: Int32
    public var sampleRateMs: Int32
    public init(sessionStateReq: Int32, ctrlModeCode: Int32, drivesEnableBit: Int32, safetyAckBit: Int32, sampleRateMs: Int32) {
        self.sessionStateReq = sessionStateReq
        self.ctrlModeCode = ctrlModeCode
        self.drivesEnableBit = drivesEnableBit
        self.safetyAckBit = safetyAckBit
        self.sampleRateMs = sampleRateMs
    }
    public static func sample() -> KukaFriSessionModeCmd {
        return KukaFriSessionModeCmd(sessionStateReq: 4, ctrlModeCode: 20, drivesEnableBit: 1, safetyAckBit: 1, sampleRateMs: 1)
    }
    public func validate() -> Bool {
        if sessionStateReq < 1 || sessionStateReq > 5 { return false }
        if ctrlModeCode < 10 || ctrlModeCode > 30 { return false }
        if drivesEnableBit < 0 || drivesEnableBit > 1 { return false }
        if safetyAckBit < 0 || safetyAckBit > 1 { return false }
        if sampleRateMs < 1 || sampleRateMs > 20 { return false }
        return true
    }
}

@frozen public struct KukaFriJointTorqueCmd {
    public static let magic: Int32 = 1464996098
    public var axisIndex: Int32
    public var posQMrad: Int32
    public var stiffnessNmRad: Int32
    public var dampingPermille: Int32
    public var torqueOverlayMnm: Int32
    public init(axisIndex: Int32, posQMrad: Int32, stiffnessNmRad: Int32, dampingPermille: Int32, torqueOverlayMnm: Int32) {
        self.axisIndex = axisIndex
        self.posQMrad = posQMrad
        self.stiffnessNmRad = stiffnessNmRad
        self.dampingPermille = dampingPermille
        self.torqueOverlayMnm = torqueOverlayMnm
    }
    public static func sample() -> KukaFriJointTorqueCmd {
        return KukaFriJointTorqueCmd(axisIndex: 3, posQMrad: 500, stiffnessNmRad: 450, dampingPermille: 700, torqueOverlayMnm: 8000)
    }
    public func validate() -> Bool {
        if axisIndex < 0 || axisIndex > 6 { return false }
        if posQMrad < -2967 || posQMrad > 2967 { return false }
        if stiffnessNmRad < 0 || stiffnessNmRad > 3000 { return false }
        if dampingPermille < 0 || dampingPermille > 1000 { return false }
        if torqueOverlayMnm < -176000 || torqueOverlayMnm > 176000 { return false }
        return true
    }
}

@frozen public struct KukaRsiCartesianCmd {
    public static let magic: Int32 = 1464996099
    public var rsiFrameId: Int32
    public var dxUm: Int32
    public var dyUm: Int32
    public var dzUm: Int32
    public var krcDoutMask: Int32
    public init(rsiFrameId: Int32, dxUm: Int32, dyUm: Int32, dzUm: Int32, krcDoutMask: Int32) {
        self.rsiFrameId = rsiFrameId
        self.dxUm = dxUm
        self.dyUm = dyUm
        self.dzUm = dzUm
        self.krcDoutMask = krcDoutMask
    }
    public static func sample() -> KukaRsiCartesianCmd {
        return KukaRsiCartesianCmd(rsiFrameId: 42, dxUm: 1200, dyUm: -500, dzUm: 800, krcDoutMask: 1)
    }
    public func validate() -> Bool {
        if rsiFrameId < 1 || rsiFrameId > 99999 { return false }
        if dxUm < -50000 || dxUm > 50000 { return false }
        if dyUm < -50000 || dyUm > 50000 { return false }
        if dzUm < -50000 || dzUm > 50000 { return false }
        if krcDoutMask < 0 || krcDoutMask > 255 { return false }
        return true
    }
}

@frozen public struct KukaFriMonitorTelemetry {
    public static let magic: Int32 = 1464996100
    public var sessionStateCode: Int32
    public var trackingPerfPct: Int32
    public var measQMrad: Int32
    public var extTauMnm: Int32
    public var kssDrivesOnBit: Int32
    public init(sessionStateCode: Int32, trackingPerfPct: Int32, measQMrad: Int32, extTauMnm: Int32, kssDrivesOnBit: Int32) {
        self.sessionStateCode = sessionStateCode
        self.trackingPerfPct = trackingPerfPct
        self.measQMrad = measQMrad
        self.extTauMnm = extTauMnm
        self.kssDrivesOnBit = kssDrivesOnBit
    }
    public static func sample() -> KukaFriMonitorTelemetry {
        return KukaFriMonitorTelemetry(sessionStateCode: 4, trackingPerfPct: 98, measQMrad: 499, extTauMnm: 650, kssDrivesOnBit: 1)
    }
    public func validate() -> Bool {
        if sessionStateCode < 1 || sessionStateCode > 5 { return false }
        if trackingPerfPct < 0 || trackingPerfPct > 100 { return false }
        if measQMrad < -2967 || measQMrad > 2967 { return false }
        if extTauMnm < -176000 || extTauMnm > 176000 { return false }
        if kssDrivesOnBit < 0 || kssDrivesOnBit > 1 { return false }
        return true
    }
}

@_extern(c, "wros_plat_kuka_fri_session_client_configure_fri_session_mode")
private func raw_wros_plat_kuka_fri_session_client_configure_fri_session_mode(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KukaFriSessionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func configureFriSessionMode(_ cmd: KukaFriSessionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.sessionStateReq, cmd.ctrlModeCode, cmd.drivesEnableBit, cmd.safetyAckBit, cmd.sampleRateMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuka_fri_session_client_configure_fri_session_mode(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func configureFriSessionMode(_ cmd: KukaFriSessionModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return configureFriSessionMode(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd")
private func raw_wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KukaFriJointOverlayClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendFriJointImpedanceCmd(_ cmd: KukaFriJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.axisIndex, cmd.posQMrad, cmd.stiffnessNmRad, cmd.dampingPermille, cmd.torqueOverlayMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendFriJointImpedanceCmd(_ cmd: KukaFriJointTorqueCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendFriJointImpedanceCmd(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr")
private func raw_wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KukaRsiCartesianIoClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendRsiCartesianCorr(_ cmd: KukaRsiCartesianCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rsiFrameId, cmd.dxUm, cmd.dyUm, cmd.dzUm, cmd.krcDoutMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendRsiCartesianCorr(_ cmd: KukaRsiCartesianCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendRsiCartesianCorr(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry")
private func raw_wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct KukaFriMonitorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readKssAndFriTelemetry(_ cmd: KukaFriMonitorTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.sessionStateCode, cmd.trackingPerfPct, cmd.measQMrad, cmd.extTauMnm, cmd.kssDrivesOnBit)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readKssAndFriTelemetry(_ cmd: KukaFriMonitorTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readKssAndFriTelemetry(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_encode_at")
public func wros_plat_encode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_decode_at")
public func wros_plat_decode_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_submit_at")
public func wros_plat_feedback_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_feedback_take_at")
public func wros_plat_feedback_take_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_submit_at")
public func wros_plat_command_submit_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
@_extern(c, "wros_plat_command_result_at")
public func wros_plat_command_result_at(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,
    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32
