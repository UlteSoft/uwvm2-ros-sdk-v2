// Complete fanuc RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.fanuc.v1"
public let wrosDefaultVersion: UInt32 = 132352
public let wrosDefaultProfileId: UInt32 = 1130163310
public let wrosProfileCount: UInt32 = 28
public let wrosWireTypeCount: UInt32 = 151
public let wrosOfficialRecordCount: UInt32 = 151
public let wrosOfficialConstantCount: UInt32 = 102
public let wrosRouteCount: UInt32 = 1274
public let wrosFeedbackRouteCount: UInt32 = 449
public let wrosCommandRouteCount: UInt32 = 825
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 64
public let WROS_PROFILE_GROOVY_0_1_0: UInt32 = 2064046720
public let WROS_PROFILE_HUMBLE_1_0_0: UInt32 = 2366703953
public let WROS_PROFILE_HUMBLE_1_0_1: UInt32 = 2349926334
public let WROS_PROFILE_HUMBLE_1_0_2: UInt32 = 2333148715
public let WROS_PROFILE_HUMBLE_1_0_3: UInt32 = 2316371096
public let WROS_PROFILE_HUMBLE_1_0_4: UInt32 = 2433814429
public let WROS_PROFILE_HUMBLE_1_1_0: UInt32 = 640984170
public let WROS_PROFILE_HUMBLE_1_1_1: UInt32 = 657761789
public let WROS_PROFILE_HUMBLE_1_2_0: UInt32 = 3793898267
public let WROS_PROFILE_HUMBLE_1_2_1: UInt32 = 3777120648
public let WROS_PROFILE_HUMBLE_1_2_2: UInt32 = 3827453505
public let WROS_PROFILE_HUMBLE_1_2_3: UInt32 = 3810675886
public let WROS_PROFILE_HUMBLE_1_3_0: UInt32 = 2068178484
public let WROS_PROFILE_HUMBLE_1_4_0: UInt32 = 1633839325
public let WROS_PROFILE_HUMBLE_1_5_0: UInt32 = 1508325206
public let WROS_PROFILE_HUMBLE_1_6_0: UInt32 = 3066256519
public let WROS_PROFILE_HUMBLE_1_7_0: UInt32 = 2956307872
public let WROS_PROFILE_HYDRO_0_3_2: UInt32 = 835905910
public let WROS_PROFILE_INDIGO_0_5_0: UInt32 = 159277864
public let WROS_PROFILE_JAZZY_2_0_0: UInt32 = 1436092777
public let WROS_PROFILE_JAZZY_2_1_0: UInt32 = 4005340290
public let WROS_PROFILE_JAZZY_2_2_0: UInt32 = 2878852563
public let WROS_PROFILE_JAZZY_2_3_0: UInt32 = 3290222252
public let WROS_PROFILE_JAZZY_2_4_0: UInt32 = 708451029
public let WROS_PROFILE_JAZZY_2_5_0: UInt32 = 1130163310
public let WROS_PROFILE_KINETIC_0_5_1: UInt32 = 2777073044
public let WROS_PROFILE_MELODIC_0_5_1: UInt32 = 2169937686
public let WROS_PROFILE_NOETIC_0_6_0: UInt32 = 1779330961
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD: UInt32 = 7549850
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET: UInt32 = 4217298
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE: UInt32 = 76365647
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE: UInt32 = 91557056
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE: UInt32 = 98146261
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: UInt32 = 120001644
public let WROS_WIRE_TYPE_STD_MSGS_MSG_INT32: UInt32 = 122833988
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST: UInt32 = 128706345
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST: UInt32 = 188206925
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: UInt32 = 190631043
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE: UInt32 = 203924403
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET: UInt32 = 309950424
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR: UInt32 = 327343621
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET: UInt32 = 360963097
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE: UInt32 = 364947643
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: UInt32 = 444847766
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST: UInt32 = 468073363
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST: UInt32 = 510452556
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST: UInt32 = 555678950
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST: UInt32 = 597069742
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST: UInt32 = 597920491
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE: UInt32 = 610618826
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE: UInt32 = 629255185
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE: UInt32 = 629370855
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE: UInt32 = 657640201
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: UInt32 = 674125851
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST: UInt32 = 694009218
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT: UInt32 = 726096617
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE: UInt32 = 759866790
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE: UInt32 = 828454894
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: UInt32 = 856739846
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS: UInt32 = 874311890
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST: UInt32 = 881556581
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE: UInt32 = 950062172
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS: UInt32 = 1010178396
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST: UInt32 = 1059825103
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: UInt32 = 1082430533
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: UInt32 = 1127843338
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE: UInt32 = 1146895861
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST: UInt32 = 1218254545
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET: UInt32 = 1218665202
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM: UInt32 = 1258377254
public let WROS_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: UInt32 = 1303890382
public let WROS_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: UInt32 = 1385888647
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE: UInt32 = 1393132770
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_IOCMD: UInt32 = 1454616436
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE: UInt32 = 1466235283
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: UInt32 = 1468727807
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST: UInt32 = 1480773790
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST: UInt32 = 1489170575
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE: UInt32 = 1491160425
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST: UInt32 = 1600041227
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE: UInt32 = 1699882006
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_JOINT: UInt32 = 1711735479
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE: UInt32 = 1728292410
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_NUMREG: UInt32 = 1748400066
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE: UInt32 = 1772975811
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS: UInt32 = 1776930149
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO: UInt32 = 1798212948
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST: UInt32 = 1819070637
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET: UInt32 = 1831910208
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST: UInt32 = 1904241964
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE: UInt32 = 1970869057
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE: UInt32 = 1992671492
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: UInt32 = 2007778622
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE: UInt32 = 2054636750
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: UInt32 = 2062206021
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST: UInt32 = 2066363106
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST: UInt32 = 2076120976
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: UInt32 = 2076999440
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: UInt32 = 2078656193
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE: UInt32 = 2148974604
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: UInt32 = 2170580265
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS: UInt32 = 2192752418
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET: UInt32 = 2193604909
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST: UInt32 = 2215336735
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST: UInt32 = 2216444508
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST: UInt32 = 2220681192
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: UInt32 = 2294980202
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST: UInt32 = 2320868730
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST: UInt32 = 2372619850
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST: UInt32 = 2419850257
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE: UInt32 = 2427441892
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: UInt32 = 2478991880
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING: UInt32 = 2498559081
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE: UInt32 = 2561557520
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE: UInt32 = 2623665687
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE: UInt32 = 2662755642
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE: UInt32 = 2692536560
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: UInt32 = 2709551861
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE: UInt32 = 2726697022
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST: UInt32 = 2738983420
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE: UInt32 = 2750721497
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST: UInt32 = 2790603592
public let WROS_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: UInt32 = 2793640100
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE: UInt32 = 2796348693
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST: UInt32 = 2802089958
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: UInt32 = 2818941008
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST: UInt32 = 2821907503
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_COMMAND: UInt32 = 2832082930
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: UInt32 = 2868157576
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE: UInt32 = 2891020581
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN: UInt32 = 2917943325
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET: UInt32 = 2918260762
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE: UInt32 = 2926392392
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE: UInt32 = 2969017396
public let WROS_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: UInt32 = 2975255862
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE: UInt32 = 2982272796
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE: UInt32 = 3013927690
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO: UInt32 = 3018025292
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE: UInt32 = 3035031639
public let WROS_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: UInt32 = 3073711352
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET: UInt32 = 3181249567
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE: UInt32 = 3206014239
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE: UInt32 = 3258959983
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_FRAME: UInt32 = 3415778373
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE: UInt32 = 3450461199
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET: UInt32 = 3467115303
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET: UInt32 = 3473914469
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: UInt32 = 3490289368
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST: UInt32 = 3513960664
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST: UInt32 = 3524519714
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION: UInt32 = 3581477712
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE: UInt32 = 3584878322
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: UInt32 = 3610239674
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE: UInt32 = 3622615904
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: UInt32 = 3634546013
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: UInt32 = 3637406015
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST: UInt32 = 3685928272
public let WROS_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: UInt32 = 3690838273
public let WROS_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: UInt32 = 3732943991
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST: UInt32 = 3840958099
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS: UInt32 = 3864657474
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST: UInt32 = 3964687389
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG: UInt32 = 3987074524
public let WROS_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: UInt32 = 4013926049
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST: UInt32 = 4022790034
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE: UInt32 = 4033752129
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST: UInt32 = 4063221494
public let WROS_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD: UInt32 = 4066166876
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST: UInt32 = 4077657142
public let WROS_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: UInt32 = 4103457345
public let WROS_WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST: UInt32 = 4130791273
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET: UInt32 = 4133314337
public let WROS_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE: UInt32 = 4226210830
public let WROS_WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET: UInt32 = 4271244445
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
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_AI: StaticString = "AI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_AO: StaticString = "AO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_DI: StaticString = "DI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_DO: StaticString = "DO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_F: StaticString = "F"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_GI: StaticString = "GI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_GO: StaticString = "GO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_M: StaticString = "M"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_RI: StaticString = "RI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_RO: StaticString = "RO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_SI: StaticString = "SI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_SO: StaticString = "SO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_UI: StaticString = "UI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_UO: StaticString = "UO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_WI: StaticString = "WI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_WO: StaticString = "WO"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_WSI: StaticString = "WSI"
public let WROS_CONST_FANUC_MSGS_MSG_IOTYPE_WSO: StaticString = "WSO"
public let WROS_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL: Int32 = 3
public let WROS_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP: Int32 = 4
public let WROS_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE: Int32 = 0
public let WROS_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE: Int32 = 1
public let WROS_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP: Int32 = 2
public let WROS_CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START: Int32 = 1
public let WROS_CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP: Int32 = 0
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_AR: StaticString = "AR"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT: StaticString = "FLOAT"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_INT: StaticString = "INT"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER: StaticString = "INT"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_P: StaticString = "P"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_PR: StaticString = "PR"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_R: StaticString = "R"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_SR: StaticString = "SR"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_STR: StaticString = "String"
public let WROS_CONST_RMI_MSGS_MSG_CALLPARAM_STRING: StaticString = "String"
public let WROS_CONST_RMI_MSGS_MSG_COMMAND_ABORT: StaticString = "ABORT"
public let WROS_CONST_RMI_MSGS_MSG_COMMAND_INIT: StaticString = "INITIALIZE"
public let WROS_CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE: StaticString = "INITIALIZE"
public let WROS_CONST_RMI_MSGS_MSG_COMMAND_PAUSE: StaticString = "PAUSE"
public let WROS_CONST_RMI_MSGS_MSG_COMMAND_RESUME: StaticString = "RESUME"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN: StaticString = "MSPIDN"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP: StaticString = "MSPIUP"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN: StaticString = "PSPIDN"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP: StaticString = "PSPIUP"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN: StaticString = "ZERODN"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP: StaticString = "ZEROUP"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF: StaticString = "OFF"
public let WROS_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON: StaticString = "ON"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB: StaticString = "DB"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA: StaticString = "TA"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB: StaticString = "TB"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO: Int32 = 1
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT: Int32 = 1
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO: Int32 = 2
public let WROS_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT: Int32 = 2
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_C: StaticString = "C"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR: StaticString = "C"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_J: StaticString = "J"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT: StaticString = "J"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_L: StaticString = "L"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR: StaticString = "L"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_S: StaticString = "S"
public let WROS_CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE: StaticString = "S"
public let WROS_CONST_RMI_MSGS_MSG_REPRESENTATION_C: StaticString = "CARTESIAN"
public let WROS_CONST_RMI_MSGS_MSG_REPRESENTATION_CART: StaticString = "CARTESIAN"
public let WROS_CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN: StaticString = "CARTESIAN"
public let WROS_CONST_RMI_MSGS_MSG_REPRESENTATION_J: StaticString = "JOINT"
public let WROS_CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT: StaticString = "JOINT"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN: StaticString = "InchMin"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC: StaticString = "mmSec"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC: StaticString = "mSec"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT: StaticString = "Percent"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE: StaticString = "Percent"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC: StaticString = "Time"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS: StaticString = "Time"
public let WROS_CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME: StaticString = "Time"
public let WROS_CONST_RMI_MSGS_MSG_TERMTYPE_CD: StaticString = "CD"
public let WROS_CONST_RMI_MSGS_MSG_TERMTYPE_CNT: StaticString = "CNT"
public let WROS_CONST_RMI_MSGS_MSG_TERMTYPE_CR: StaticString = "CR"
public let WROS_CONST_RMI_MSGS_MSG_TERMTYPE_FINE: StaticString = "FINE"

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
public let wrosDomainDof: UInt32 = 6
public let wrosDomainControlHz: UInt32 = 125
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 6
public let wrosMujocoNv: Int32 = 6
public let wrosMujocoNu: Int32 = 6
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "fanuc_stream/msg/CommandPacket"
public let FANUC_RMI_CONNECT: Int32 = 1
public let FANUC_RMI_INIT: Int32 = 2
public let FANUC_STREAM_START: Int32 = 1
public let FANUC_STREAM_STOP: Int32 = 2
public let FANUC_MOTION_JOINT: Int32 = 0
public let FANUC_MOTION_CARTESIAN: Int32 = 1
public let FANUC_DO_ON: Int32 = 1
public let FANUC_SAFETY_NORMAL: Int32 = 0

@frozen public struct FanucRmiModeCmd {
    public static let magic: Int32 = 1464994561
    public var rmiOpCode: Int32
    public var streamModeBit: Int32
    public var motionGroupIdx: Int32
    public var speedOverridePct: Int32
    public var seqSyncId: Int32
    public init(rmiOpCode: Int32, streamModeBit: Int32, motionGroupIdx: Int32, speedOverridePct: Int32, seqSyncId: Int32) {
        self.rmiOpCode = rmiOpCode
        self.streamModeBit = streamModeBit
        self.motionGroupIdx = motionGroupIdx
        self.speedOverridePct = speedOverridePct
        self.seqSyncId = seqSyncId
    }
    public static func sample() -> FanucRmiModeCmd {
        return FanucRmiModeCmd(rmiOpCode: 2, streamModeBit: 1, motionGroupIdx: 1, speedOverridePct: 60, seqSyncId: 100)
    }
    public func validate() -> Bool {
        if rmiOpCode < 0 || rmiOpCode > 5 { return false }
        if streamModeBit < 0 || streamModeBit > 1 { return false }
        if motionGroupIdx < 1 || motionGroupIdx > 4 { return false }
        if speedOverridePct < 1 || speedOverridePct > 100 { return false }
        if seqSyncId < 1 || seqSyncId > 999999 { return false }
        return true
    }
}

@frozen public struct FanucStreamJointCmd {
    public static let magic: Int32 = 1464994562
    public var coordSelectCode: Int32
    public var axisIndex: Int32
    public var jointCmdMdeg: Int32
    public var ioTypeCode: Int32
    public var lastPacketFlag: Int32
    public init(coordSelectCode: Int32, axisIndex: Int32, jointCmdMdeg: Int32, ioTypeCode: Int32, lastPacketFlag: Int32) {
        self.coordSelectCode = coordSelectCode
        self.axisIndex = axisIndex
        self.jointCmdMdeg = jointCmdMdeg
        self.ioTypeCode = ioTypeCode
        self.lastPacketFlag = lastPacketFlag
    }
    public static func sample() -> FanucStreamJointCmd {
        return FanucStreamJointCmd(coordSelectCode: 0, axisIndex: 1, jointCmdMdeg: 25000, ioTypeCode: 0, lastPacketFlag: 0)
    }
    public func validate() -> Bool {
        if coordSelectCode < 0 || coordSelectCode > 1 { return false }
        if axisIndex < 0 || axisIndex > 5 { return false }
        if jointCmdMdeg < -360000 || jointCmdMdeg > 360000 { return false }
        if ioTypeCode < 0 || ioTypeCode > 4 { return false }
        if lastPacketFlag < 0 || lastPacketFlag > 1 { return false }
        return true
    }
}

@frozen public struct FanucToolIoRegCmd {
    public static let magic: Int32 = 1464994563
    public var regKindCode: Int32
    public var portIndex: Int32
    public var regIntVal: Int32
    public var doBitVal: Int32
    public var groupMask: Int32
    public init(regKindCode: Int32, portIndex: Int32, regIntVal: Int32, doBitVal: Int32, groupMask: Int32) {
        self.regKindCode = regKindCode
        self.portIndex = portIndex
        self.regIntVal = regIntVal
        self.doBitVal = doBitVal
        self.groupMask = groupMask
    }
    public static func sample() -> FanucToolIoRegCmd {
        return FanucToolIoRegCmd(regKindCode: 1, portIndex: 10, regIntVal: 250, doBitVal: 1, groupMask: 1)
    }
    public func validate() -> Bool {
        if regKindCode < 0 || regKindCode > 3 { return false }
        if portIndex < 1 || portIndex > 512 { return false }
        if regIntVal < -100000 || regIntVal > 100000 { return false }
        if doBitVal < 0 || doBitVal > 1 { return false }
        if groupMask < 1 || groupMask > 15 { return false }
        return true
    }
}

@frozen public struct FanucStreamStatusTelemetry {
    public static let magic: Int32 = 1464994564
    public var streamStatusCode: Int32
    public var servoReadyBit: Int32
    public var measForceMn: Int32
    public var measJointMdeg: Int32
    public var faultCode: Int32
    public init(streamStatusCode: Int32, servoReadyBit: Int32, measForceMn: Int32, measJointMdeg: Int32, faultCode: Int32) {
        self.streamStatusCode = streamStatusCode
        self.servoReadyBit = servoReadyBit
        self.measForceMn = measForceMn
        self.measJointMdeg = measJointMdeg
        self.faultCode = faultCode
    }
    public static func sample() -> FanucStreamStatusTelemetry {
        return FanucStreamStatusTelemetry(streamStatusCode: 1, servoReadyBit: 1, measForceMn: 4200, measJointMdeg: 24980, faultCode: 0)
    }
    public func validate() -> Bool {
        if streamStatusCode < 0 || streamStatusCode > 8 { return false }
        if servoReadyBit < 0 || servoReadyBit > 1 { return false }
        if measForceMn < -500000 || measForceMn > 500000 { return false }
        if measJointMdeg < -360000 || measJointMdeg > 360000 { return false }
        if faultCode < 0 || faultCode > 99999 { return false }
        return true
    }
}

@_extern(c, "wros_plat_fanuc_rmi_controller_client_initialize_rmi_and_start_stream")
private func raw_wros_plat_fanuc_rmi_controller_client_initialize_rmi_and_start_stream(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FanucRmiControllerClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func initializeRmiAndStartStream(_ cmd: FanucRmiModeCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.rmiOpCode, cmd.streamModeBit, cmd.motionGroupIdx, cmd.speedOverridePct, cmd.seqSyncId)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fanuc_rmi_controller_client_initialize_rmi_and_start_stream(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func initializeRmiAndStartStream(_ cmd: FanucRmiModeCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return initializeRmiAndStartStream(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fanuc_stream_motion_client_send_stream_joint_command")
private func raw_wros_plat_fanuc_stream_motion_client_send_stream_joint_command(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FanucStreamMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func sendStreamJointCommand(_ cmd: FanucStreamJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.coordSelectCode, cmd.axisIndex, cmd.jointCmdMdeg, cmd.ioTypeCode, cmd.lastPacketFlag)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fanuc_stream_motion_client_send_stream_joint_command(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func sendStreamJointCommand(_ cmd: FanucStreamJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return sendStreamJointCommand(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fanuc_tool_io_register_client_write_register_or_dout")
private func raw_wros_plat_fanuc_tool_io_register_client_write_register_or_dout(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FanucToolIoRegisterClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func writeRegisterOrDout(_ cmd: FanucToolIoRegCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.regKindCode, cmd.portIndex, cmd.regIntVal, cmd.doBitVal, cmd.groupMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fanuc_tool_io_register_client_write_register_or_dout(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func writeRegisterOrDout(_ cmd: FanucToolIoRegCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return writeRegisterOrDout(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_fanuc_stream_status_client_read_force_and_stream_status")
private func raw_wros_plat_fanuc_stream_status_client_read_force_and_stream_status(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct FanucStreamStatusClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func readForceAndStreamStatus(_ cmd: FanucStreamStatusTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.streamStatusCode, cmd.servoReadyBit, cmd.measForceMn, cmd.measJointMdeg, cmd.faultCode)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_fanuc_stream_status_client_read_force_and_stream_status(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func readForceAndStreamStatus(_ cmd: FanucStreamStatusTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return readForceAndStreamStatus(cmd, dst: dst, written: &wr)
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
