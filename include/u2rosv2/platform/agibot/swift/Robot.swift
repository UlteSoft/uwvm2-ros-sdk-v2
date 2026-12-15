// Complete agibot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.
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

public let wrosExtensionModule: StaticString = "uwvm_ros_v2.platform_extension.agibot.v1"
public let wrosDefaultVersion: UInt32 = 65536
public let wrosDefaultProfileId: UInt32 = 0
public let wrosProfileCount: UInt32 = 5
public let wrosWireTypeCount: UInt32 = 133
public let wrosOfficialRecordCount: UInt32 = 133
public let wrosOfficialConstantCount: UInt32 = 176
public let wrosRouteCount: UInt32 = 358
public let wrosFeedbackRouteCount: UInt32 = 200
public let wrosCommandRouteCount: UInt32 = 158
public let wrosRtOpCount: UInt32 = 0
public let wrosNativeMethodCount: UInt32 = 18
public let WROS_PROFILE_N_0_8_1: UInt32 = 2049
public let WROS_PROFILE_N_0_8_2: UInt32 = 2050
public let WROS_PROFILE_N_0_9_0: UInt32 = 2304
public let WROS_PROFILE_N_1_0_0: UInt32 = 65536
public let WROS_PROFILE_N_1_1_0: UInt32 = 65792
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_REGION: UInt32 = 29535449
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE: UInt32 = 59207127
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE: UInt32 = 71421425
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE: UInt32 = 75493749
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE: UInt32 = 79372236
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE: UInt32 = 140454523
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION: UInt32 = 199554265
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE: UInt32 = 204132558
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE: UInt32 = 209411637
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE: UInt32 = 227481519
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: UInt32 = 232456162
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST: UInt32 = 244023954
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST: UInt32 = 299800460
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE: UInt32 = 302389566
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: UInt32 = 330273489
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST: UInt32 = 524795941
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE: UInt32 = 534944956
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE: UInt32 = 538721688
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT: UInt32 = 567892440
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST: UInt32 = 646080136
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY: UInt32 = 650602102
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE: UInt32 = 657390085
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE: UInt32 = 704737534
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE: UInt32 = 717098532
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE: UInt32 = 822121622
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE: UInt32 = 917867841
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION: UInt32 = 954120620
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO: UInt32 = 975053605
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY: UInt32 = 1023290089
public let WROS_WIRE_TYPE_STD_MSGS_MSG_HEADER: UInt32 = 1051438685
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST: UInt32 = 1124432708
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST: UInt32 = 1129172276
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS: UInt32 = 1144187586
public let WROS_WIRE_TYPE_STD_MSGS_MSG_STRING: UInt32 = 1195749121
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER: UInt32 = 1215259315
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST: UInt32 = 1231454909
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO: UInt32 = 1255583339
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: UInt32 = 1264000006
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST: UInt32 = 1281697475
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: UInt32 = 1403995258
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE: UInt32 = 1433127574
public let WROS_WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA: UInt32 = 1471549179
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE: UInt32 = 1490444202
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA: UInt32 = 1500866717
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: UInt32 = 1505041768
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE: UInt32 = 1511014142
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST: UInt32 = 1535021743
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE: UInt32 = 1541351402
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: UInt32 = 1571244019
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE: UInt32 = 1619176545
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: UInt32 = 1666071670
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_IMU: UInt32 = 1719955074
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST: UInt32 = 1796012017
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER: UInt32 = 1854586807
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE: UInt32 = 1916496670
public let WROS_WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: UInt32 = 1939916691
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST: UInt32 = 1991924562
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE: UInt32 = 2008906820
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY: UInt32 = 2055449551
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT: UInt32 = 2078619638
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST: UInt32 = 2174867189
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT: UInt32 = 2202565801
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST: UInt32 = 2250876200
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PATH: UInt32 = 2276519290
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL: UInt32 = 2338832216
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: UInt32 = 2356305858
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST: UInt32 = 2360957751
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER: UInt32 = 2385040157
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND: UInt32 = 2400132796
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE: UInt32 = 2408898420
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: UInt32 = 2430634955
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE: UInt32 = 2443046388
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT: UInt32 = 2468348579
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER: UInt32 = 2542151319
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE: UInt32 = 2549948024
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST: UInt32 = 2615930930
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST: UInt32 = 2631304329
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST: UInt32 = 2661607062
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION: UInt32 = 2664722207
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST: UInt32 = 2688115674
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: UInt32 = 2728878210
public let WROS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: UInt32 = 2749373673
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE: UInt32 = 2771569568
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE: UInt32 = 2782404985
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST: UInt32 = 2799952767
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST: UInt32 = 2810698406
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE: UInt32 = 2820382046
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: UInt32 = 2849356969
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST: UInt32 = 2940996771
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION: UInt32 = 2986673378
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE: UInt32 = 3049146615
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE: UInt32 = 3053830960
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE: UInt32 = 3065066612
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST: UInt32 = 3072700052
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY: UInt32 = 3098650221
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE: UInt32 = 3124937206
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST: UInt32 = 3172073970
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST: UInt32 = 3173321840
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST: UInt32 = 3293174382
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST: UInt32 = 3351576344
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE: UInt32 = 3364410748
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE: UInt32 = 3385115211
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE: UInt32 = 3425194979
public let WROS_WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: UInt32 = 3512663715
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE: UInt32 = 3515973165
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: UInt32 = 3525738587
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE: UInt32 = 3528953586
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: UInt32 = 3542516987
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST: UInt32 = 3549054894
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE: UInt32 = 3579081571
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D: UInt32 = 3590124308
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE: UInt32 = 3602996008
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES: UInt32 = 3612583815
public let WROS_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: UInt32 = 3617021779
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA: UInt32 = 3651527387
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE: UInt32 = 3835341712
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST: UInt32 = 3848593751
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE: UInt32 = 3876479885
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA: UInt32 = 3918444229
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE: UInt32 = 3921713298
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS: UInt32 = 3927029944
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK: UInt32 = 3933543948
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE: UInt32 = 3968781137
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE: UInt32 = 3995007133
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY: UInt32 = 4010840554
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND: UInt32 = 4083234805
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND: UInt32 = 4090886800
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE: UInt32 = 4137658290
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE: UInt32 = 4199916347
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE: UInt32 = 4207122938
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE: UInt32 = 4228398433
public let WROS_WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST: UInt32 = 4271663983
public let WROS_WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS: UInt32 = 4286400681
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT: Int32 = 5
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH: Int32 = 6
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST: Int32 = 9
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH: Int32 = 8
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS: Int32 = 7
public let WROS_CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED: Int32 = 300
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID: Int32 = 5
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL: Int32 = 6
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY: Int32 = 100
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING: Int32 = 200
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING: Int32 = 400
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR: Int32 = 255
public let WROS_CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS: Int32 = 2006
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT: Int32 = 2002
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS: Int32 = 2008
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT: Int32 = 100
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE: Int32 = 101
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT: Int32 = 2004
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT: Int32 = 300
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP: Int32 = 302
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT: Int32 = 301
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT: Int32 = 2000
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL: Int32 = 201
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT: Int32 = 200
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT: Int32 = 2005
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER: Int32 = 400
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING: Int32 = 100
public let WROS_CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION: Int32 = 200
public let WROS_CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST: Int32 = 8
public let WROS_CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD: Int32 = 1001
public let WROS_CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE: Int32 = 1003
public let WROS_CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE: Int32 = 2002
public let WROS_CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE: Int32 = 2001
public let WROS_CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY: Int32 = 1002
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND: Int32 = 1008
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST: Int32 = 1009
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND: Int32 = 1004
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP: Int32 = 3015
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1: Int32 = 3013
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2: Int32 = 3014
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS: Int32 = 3012
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW: Int32 = 3001
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER: Int32 = 3011
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE: Int32 = 3010
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX: Int32 = 3009
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG: Int32 = 3008
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE: Int32 = 3007
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE: Int32 = 3002
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE: Int32 = 3018
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE: Int32 = 3019
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD: Int32 = 3006
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK: Int32 = 3016
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART: Int32 = 3004
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE: Int32 = 3003
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD: Int32 = 4001
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND: Int32 = 1001
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE: Int32 = 1013
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND: Int32 = 1003
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD: Int32 = 4002
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND: Int32 = 2001
public let WROS_CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND: Int32 = 1002
public let WROS_CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE: Int32 = 5
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE: Int32 = 6
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE: Int32 = 5
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6: Int32 = 6
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4: Int32 = 4
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10: Int32 = 10
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7: Int32 = 7
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8: Int32 = 8
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL: Int32 = 70
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE: Int32 = 150
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE: Int32 = 200
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY: Int32 = 180
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1: Int32 = 60
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE: Int32 = 220
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE: Int32 = 40
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE: Int32 = 130
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE: Int32 = 210
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY: Int32 = 190
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1: Int32 = 100
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2: Int32 = 101
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY: Int32 = 90
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN: Int32 = 50
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD: Int32 = 110
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS: Int32 = 160
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK: Int32 = 140
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY: Int32 = 80
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY: Int32 = 120
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING: Int32 = 170
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1: Int32 = 10
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2: Int32 = 11
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1: Int32 = 30
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2: Int32 = 31
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3: Int32 = 32
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4: Int32 = 33
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME: Int32 = 20
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH: Int32 = 1
public let WROS_CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT: Int32 = 0
public let WROS_CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH: Int32 = 2
public let WROS_CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW: Int32 = 3
public let WROS_CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX: Int32 = 4
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: Int32 = 7
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: Int32 = 8
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: Int32 = 3
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: Int32 = 5
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: Int32 = 1
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: Int32 = 4
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: Int32 = 6
public let WROS_CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: Int32 = 2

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
public let wrosDomainDof: UInt32 = 32
public let wrosDomainControlHz: UInt32 = 500
public let wrosMujocoSubmitBytes: Int = 288
public let wrosMujocoResultBytes: Int = 40
public let wrosMujocoStatusOutOfRange: UInt64 = 13
public let wrosMujocoNq: Int32 = 38
public let wrosMujocoNv: Int32 = 37
public let wrosMujocoNu: Int32 = 31
public let wrosMujocoDirectSteps: Int32 = 128
public let wrosFirstNativeMethod: StaticString = "AimdkClient::GetMcAction"
public let AIMDK_ACTION_IDLE: Int32 = 0
public let AIMDK_ACTION_JOINT_CONTROL: Int32 = 1
public let AIMDK_ACTION_WHOLE_BODY: Int32 = 2
public let AIMDK_HAND_OMNI: Int32 = 1
public let AIMDK_AUDIO_DUPLEX: Int32 = 2
public let AIMDK_POWER_ACTIVE: Int32 = 1
public let AIMDK_SAFETY_OK: Int32 = 0
public let AIMDK_SAFETY_ESTOP: Int32 = 3

@frozen public struct AimdkLifecycleCmd {
    public static let magic: Int32 = 1464992257
    public var actionModeCode: Int32
    public var powerDomainIdx: Int32
    public var enableMotionBit: Int32
    public var headFollowBit: Int32
    public var watchdogMs: Int32
    public init(actionModeCode: Int32, powerDomainIdx: Int32, enableMotionBit: Int32, headFollowBit: Int32, watchdogMs: Int32) {
        self.actionModeCode = actionModeCode
        self.powerDomainIdx = powerDomainIdx
        self.enableMotionBit = enableMotionBit
        self.headFollowBit = headFollowBit
        self.watchdogMs = watchdogMs
    }
    public static func sample() -> AimdkLifecycleCmd {
        return AimdkLifecycleCmd(actionModeCode: 2, powerDomainIdx: 1, enableMotionBit: 1, headFollowBit: 1, watchdogMs: 100)
    }
    public func validate() -> Bool {
        if actionModeCode < 0 || actionModeCode > 8 { return false }
        if powerDomainIdx < 0 || powerDomainIdx > 7 { return false }
        if enableMotionBit < 0 || enableMotionBit > 1 { return false }
        if headFollowBit < 0 || headFollowBit > 1 { return false }
        if watchdogMs < 10 || watchdogMs > 5000 { return false }
        return true
    }
}

@frozen public struct AimdkWholeBodyJointCmd {
    public static let magic: Int32 = 1464992258
    public var limbGroupIdx: Int32
    public var jointSlotIdx: Int32
    public var posTargetMrad: Int32
    public var velLimitMradS: Int32
    public var effortLimitMnm: Int32
    public init(limbGroupIdx: Int32, jointSlotIdx: Int32, posTargetMrad: Int32, velLimitMradS: Int32, effortLimitMnm: Int32) {
        self.limbGroupIdx = limbGroupIdx
        self.jointSlotIdx = jointSlotIdx
        self.posTargetMrad = posTargetMrad
        self.velLimitMradS = velLimitMradS
        self.effortLimitMnm = effortLimitMnm
    }
    public static func sample() -> AimdkWholeBodyJointCmd {
        return AimdkWholeBodyJointCmd(limbGroupIdx: 1, jointSlotIdx: 6, posTargetMrad: 520, velLimitMradS: 1200, effortLimitMnm: 22000)
    }
    public func validate() -> Bool {
        if limbGroupIdx < 0 || limbGroupIdx > 5 { return false }
        if jointSlotIdx < 0 || jointSlotIdx > 31 { return false }
        if posTargetMrad < -3142 || posTargetMrad > 3142 { return false }
        if velLimitMradS < -6000 || velLimitMradS > 6000 { return false }
        if effortLimitMnm < -150000 || effortLimitMnm > 150000 { return false }
        return true
    }
}

@frozen public struct AimdkDexHandCmd {
    public static let magic: Int32 = 1464992259
    public var handSideCode: Int32
    public var fingerMask: Int32
    public var closurePermille: Int32
    public var speedPermille: Int32
    public var tactileCapMn: Int32
    public init(handSideCode: Int32, fingerMask: Int32, closurePermille: Int32, speedPermille: Int32, tactileCapMn: Int32) {
        self.handSideCode = handSideCode
        self.fingerMask = fingerMask
        self.closurePermille = closurePermille
        self.speedPermille = speedPermille
        self.tactileCapMn = tactileCapMn
    }
    public static func sample() -> AimdkDexHandCmd {
        return AimdkDexHandCmd(handSideCode: 1, fingerMask: 31, closurePermille: 680, speedPermille: 450, tactileCapMn: 8000)
    }
    public func validate() -> Bool {
        if handSideCode < 0 || handSideCode > 1 { return false }
        if fingerMask < 0 || fingerMask > 31 { return false }
        if closurePermille < 0 || closurePermille > 1000 { return false }
        if speedPermille < 1 || speedPermille > 1000 { return false }
        if tactileCapMn < 100 || tactileCapMn > 25000 { return false }
        return true
    }
}

@frozen public struct AimdkSystemTelemetry {
    public static let magic: Int32 = 1464992260
    public var systemStateCode: Int32
    public var activeDofCnt: Int32
    public var packVoltageMv: Int32
    public var jointPosMrad: Int32
    public var safetyFaultMask: Int32
    public init(systemStateCode: Int32, activeDofCnt: Int32, packVoltageMv: Int32, jointPosMrad: Int32, safetyFaultMask: Int32) {
        self.systemStateCode = systemStateCode
        self.activeDofCnt = activeDofCnt
        self.packVoltageMv = packVoltageMv
        self.jointPosMrad = jointPosMrad
        self.safetyFaultMask = safetyFaultMask
    }
    public static func sample() -> AimdkSystemTelemetry {
        return AimdkSystemTelemetry(systemStateCode: 2, activeDofCnt: 32, packVoltageMv: 48200, jointPosMrad: 515, safetyFaultMask: 0)
    }
    public func validate() -> Bool {
        if systemStateCode < 0 || systemStateCode > 8 { return false }
        if activeDofCnt < 1 || activeDofCnt > 32 { return false }
        if packVoltageMv < 36000 || packVoltageMv > 58800 { return false }
        if jointPosMrad < -3142 || jointPosMrad > 3142 { return false }
        if safetyFaultMask < 0 || safetyFaultMask > 255 { return false }
        return true
    }
}

@_extern(c, "wros_plat_aimdk_lifecycle_client_transition_mc_action")
private func raw_wros_plat_aimdk_lifecycle_client_transition_mc_action(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AimdkLifecycleClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func transitionMcAction(_ cmd: AimdkLifecycleCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.actionModeCode, cmd.powerDomainIdx, cmd.enableMotionBit, cmd.headFollowBit, cmd.watchdogMs)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_aimdk_lifecycle_client_transition_mc_action(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func transitionMcAction(_ cmd: AimdkLifecycleCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return transitionMcAction(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_aimdk_whole_body_motion_client_publish_whole_body_joints")
private func raw_wros_plat_aimdk_whole_body_motion_client_publish_whole_body_joints(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AimdkWholeBodyMotionClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func publishWholeBodyJoints(_ cmd: AimdkWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.limbGroupIdx, cmd.jointSlotIdx, cmd.posTargetMrad, cmd.velLimitMradS, cmd.effortLimitMnm)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_aimdk_whole_body_motion_client_publish_whole_body_joints(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func publishWholeBodyJoints(_ cmd: AimdkWholeBodyJointCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return publishWholeBodyJoints(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_aimdk_dex_hand_effector_client_set_dex_hand_grasp")
private func raw_wros_plat_aimdk_dex_hand_effector_client_set_dex_hand_grasp(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AimdkDexHandEffectorClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func setDexHandGrasp(_ cmd: AimdkDexHandCmd, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.handSideCode, cmd.fingerMask, cmd.closurePermille, cmd.speedPermille, cmd.tactileCapMn)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_aimdk_dex_hand_effector_client_set_dex_hand_grasp(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func setDexHandGrasp(_ cmd: AimdkDexHandCmd, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return setDexHandGrasp(cmd, dst: dst, written: &wr)
    }
}

@_extern(c, "wros_plat_aimdk_system_telemetry_client_decode_system_telemetry")
private func raw_wros_plat_aimdk_system_telemetry_client_decode_system_telemetry(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32
public struct AimdkSystemTelemetryClient {
    public var capability: UInt64
    public var nextSeq: UInt64
    public var lastWritten: UInt64 = 0
    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }
    public mutating func decodeSystemTelemetry(_ cmd: AimdkSystemTelemetry, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {
        written = 0; self.lastWritten = 0
        if !cmd.validate() || dst.baseAddress == nil { return 22 }
        let seq = nextSeq; nextSeq += 1
        var wr: UInt64 = 0
        var arr = (cmd.systemStateCode, cmd.activeDofCnt, cmd.packVoltageMv, cmd.jointPosMrad, cmd.safetyFaultMask)
        let st = withUnsafePointer(to: &arr) { p in
            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in
                raw_wros_plat_aimdk_system_telemetry_client_decode_system_telemetry(capability, seq, ip, dst.baseAddress!, dst.count, &wr)
            }
        }
        written = wr; self.lastWritten = wr
        return st
    }
    public mutating func decodeSystemTelemetry(_ cmd: AimdkSystemTelemetry, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {
        var wr: UInt64 = 0
        return decodeSystemTelemetry(cmd, dst: dst, written: &wr)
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
