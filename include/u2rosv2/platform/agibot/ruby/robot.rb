require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 0
  HAS_PROFILE = false
  HAS_RT = false
  PROFILE_COUNT = 5
  WIRE_TYPE_COUNT = 133
  OFFICIAL_RECORD_COUNT = 133
  OFFICIAL_CONSTANT_COUNT = 176
  ROUTE_COUNT = 358
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 200
  COMMAND_ROUTE_COUNT = 158
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 18
  OPERATIONS = [
    "agibot.version", "agibot.cdr.decode", "agibot.cdr.encode", "agibot.feedback.submit",
    "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_N_0_8_1" => 2049, "PROFILE_N_0_8_2" => 2050, "PROFILE_N_0_9_0" => 2304, "PROFILE_N_1_0_0" => 65536,
    "PROFILE_N_1_1_0" => 65792
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_AIMDK_MSGS_MSG_REGION" => 29535449, "WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE" => 59207127, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE" => 71421425, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE" => 75493749,
    "WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE" => 79372236, "WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE" => 140454523, "WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION" => 199554265, "WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE" => 204132558,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE" => 209411637, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE" => 227481519, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST" => 244023954,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST" => 299800460, "WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE" => 302389566, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST" => 524795941,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE" => 534944956, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE" => 538721688, "WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT" => 567892440, "WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST" => 646080136,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY" => 650602102, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE" => 657390085, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE" => 704737534, "WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE" => 717098532,
    "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE" => 822121622, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE" => 917867841, "WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION" => 954120620, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO" => 975053605,
    "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY" => 1023290089, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST" => 1124432708, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST" => 1129172276,
    "WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS" => 1144187586, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER" => 1215259315, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST" => 1231454909,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO" => 1255583339, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST" => 1281697475, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE" => 1433127574, "WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA" => 1471549179, "WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE" => 1490444202, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA" => 1500866717,
    "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768, "WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE" => 1511014142, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST" => 1535021743, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE" => 1541351402,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE" => 1619176545, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST" => 1796012017, "WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER" => 1854586807, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE" => 1916496670, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST" => 1991924562, "WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE" => 2008906820, "WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY" => 2055449551, "WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT" => 2078619638,
    "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST" => 2174867189, "WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT" => 2202565801, "WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST" => 2250876200, "WIRE_TYPE_AIMDK_MSGS_MSG_PATH" => 2276519290,
    "WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL" => 2338832216, "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST" => 2360957751, "WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER" => 2385040157,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND" => 2400132796, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE" => 2408898420, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE" => 2443046388,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT" => 2468348579, "WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER" => 2542151319, "WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE" => 2549948024, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST" => 2615930930,
    "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST" => 2631304329, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST" => 2661607062, "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION" => 2664722207, "WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST" => 2688115674,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE" => 2771569568, "WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE" => 2782404985,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST" => 2799952767, "WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST" => 2810698406, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE" => 2820382046, "WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" => 2849356969,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST" => 2940996771, "WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION" => 2986673378, "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE" => 3049146615, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE" => 3053830960,
    "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE" => 3065066612, "WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST" => 3072700052, "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY" => 3098650221, "WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE" => 3124937206,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST" => 3172073970, "WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST" => 3173321840, "WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST" => 3293174382, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST" => 3351576344,
    "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE" => 3364410748, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE" => 3385115211, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE" => 3425194979, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE" => 3515973165, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE" => 3528953586, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST" => 3549054894, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE" => 3579081571, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D" => 3590124308, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE" => 3602996008,
    "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES" => 3612583815, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA" => 3651527387, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE" => 3835341712,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST" => 3848593751, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE" => 3876479885, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA" => 3918444229, "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE" => 3921713298,
    "WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS" => 3927029944, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK" => 3933543948, "WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE" => 3968781137, "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE" => 3995007133,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY" => 4010840554, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND" => 4083234805, "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND" => 4090886800, "WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE" => 4137658290,
    "WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE" => 4199916347, "WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE" => 4207122938, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE" => 4228398433, "WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST" => 4271663983,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS" => 4286400681
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT" => 5, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH" => 6, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET" => 3, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW" => 4,
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE" => 1, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST" => 9, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE" => 2, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH" => 8,
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED" => 0, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS" => 7, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN" => 1, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END" => 3,
    "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE" => 0, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING" => 2, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED" => 3, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED" => 300,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE" => 2, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID" => 5, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL" => 6, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY" => 100,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING" => 200, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING" => 400, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS" => 1, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT" => 4,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN" => 0, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING" => 1, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE" => 3, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT" => 4,
    "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE" => 0, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN" => 2, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED" => 3, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE" => 0,
    "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING" => 2, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START" => 1, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED" => 4, "CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW" => 2,
    "CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR" => 255, "CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS" => 3, "CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS" => 1, "CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE" => 0,
    "CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS" => 2006, "CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT" => 2002, "CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT" => 3, "CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS" => 2008,
    "CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT" => 100, "CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE" => 101, "CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT" => 2004, "CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT" => 300,
    "CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP" => 302, "CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT" => 1, "CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT" => 301, "CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT" => 2000,
    "CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP" => 2, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL" => 201, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT" => 200, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT" => 2005,
    "CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER" => 400, "CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT" => 4, "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE" => 0, "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING" => 100,
    "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION" => 200, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD" => 4, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND" => 1, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE" => 0,
    "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND" => 2, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST" => 8, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD" => 1001, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE" => 1003,
    "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE" => 2002, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE" => 2001, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY" => 1002, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND" => 1008,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST" => 1009, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND" => 1004, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP" => 3015, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1" => 3013,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2" => 3014, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS" => 3012, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW" => 3001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER" => 3011,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE" => 3010, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX" => 3009, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG" => 3008, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE" => 3007,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE" => 3002, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE" => 3018, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE" => 3019, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD" => 3006,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK" => 3016, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART" => 3004, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE" => 3003, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD" => 4001,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND" => 1001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE" => 1013, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND" => 1003, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD" => 4002,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND" => 2001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND" => 1002, "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED" => 0, "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING" => 1,
    "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE" => 1, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED" => 0,
    "CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED" => 0, "CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE" => 1, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK" => 4,
    "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE" => 5, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL" => 0, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE" => 2, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY" => 1,
    "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK" => 3, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE" => 1, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE" => 4, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE" => 6,
    "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE" => 5, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE" => 3, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH" => 2, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN" => 0,
    "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1" => 1, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6" => 6, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4" => 4, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10" => 10,
    "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2" => 2, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7" => 7, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN" => 0, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8" => 8,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL" => 70, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE" => 150, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE" => 200, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY" => 180,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1" => 60, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE" => 220, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE" => 40, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE" => 130,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE" => 210, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY" => 190, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1" => 100, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2" => 101,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY" => 90, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN" => 50, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD" => 110, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS" => 160,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK" => 140, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY" => 80, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY" => 120, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING" => 170,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK" => 1, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1" => 10, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2" => 11, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1" => 30,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2" => 31, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3" => 32, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4" => 33, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME" => 20,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP" => 2, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN" => 0, "CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP" => 2,
    "CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP" => 2, "CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH" => 1,
    "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT" => 0, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH" => 2, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW" => 3, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX" => 4,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2
  }.freeze
  OFFICIAL_RECORDS = [
    "aimdk_msgs/msg/AgentProperties", "aimdk_msgs/msg/AgentPropertiesValue", "aimdk_msgs/msg/AgentPropertyIdType", "aimdk_msgs/msg/AudioCapture",
    "aimdk_msgs/msg/AudioData", "aimdk_msgs/msg/AudioFile", "aimdk_msgs/msg/AudioInfo", "aimdk_msgs/msg/AudioPlayback",
    "aimdk_msgs/msg/AudioVadStateType", "aimdk_msgs/msg/CommonRequest", "aimdk_msgs/msg/CommonResponse", "aimdk_msgs/msg/CommonState",
    "aimdk_msgs/msg/CommonTaskResponse", "aimdk_msgs/msg/CurrentVersion", "aimdk_msgs/msg/DomainErrorState", "aimdk_msgs/msg/FaceEmojiStatus",
    "aimdk_msgs/msg/FocusRequester", "aimdk_msgs/msg/FocusResponse", "aimdk_msgs/msg/HRPoint", "aimdk_msgs/msg/HandCommand",
    "aimdk_msgs/msg/HandCommandArray", "aimdk_msgs/msg/HandState", "aimdk_msgs/msg/HandStateArray", "aimdk_msgs/msg/HandTouchSensorData",
    "aimdk_msgs/msg/HandType", "aimdk_msgs/msg/JointCommand", "aimdk_msgs/msg/JointCommandArray", "aimdk_msgs/msg/JointState",
    "aimdk_msgs/msg/JointStateArray", "aimdk_msgs/msg/McAction", "aimdk_msgs/msg/McActionCommand", "aimdk_msgs/msg/McActionInfo",
    "aimdk_msgs/msg/McActionStatus", "aimdk_msgs/msg/McControlArea", "aimdk_msgs/msg/McInputAction", "aimdk_msgs/msg/McInputSource",
    "aimdk_msgs/msg/McLocomotionVelocity", "aimdk_msgs/msg/McPresetMotion", "aimdk_msgs/msg/MessageHeader", "aimdk_msgs/msg/NaviPoint",
    "aimdk_msgs/msg/Path", "aimdk_msgs/msg/PlayStateChange", "aimdk_msgs/msg/PlayStateType", "aimdk_msgs/msg/PlayTtsRequest",
    "aimdk_msgs/msg/PlayTtsResponse", "aimdk_msgs/msg/PmuState", "aimdk_msgs/msg/ProcessedAudioOutput", "aimdk_msgs/msg/QRCode",
    "aimdk_msgs/msg/QRPoint", "aimdk_msgs/msg/Region", "aimdk_msgs/msg/RequestHeader", "aimdk_msgs/msg/ResponseHeader",
    "aimdk_msgs/msg/RobotResource", "aimdk_msgs/msg/SlaveDevice", "aimdk_msgs/msg/SystemStatus", "aimdk_msgs/msg/TouchState",
    "aimdk_msgs/msg/TtsPriorityLevel", "aimdk_msgs/srv/AbandonAudioFocus_Request", "aimdk_msgs/srv/AbandonAudioFocus_Response", "aimdk_msgs/srv/ExecuteActionResource_Request",
    "aimdk_msgs/srv/ExecuteActionResource_Response", "aimdk_msgs/srv/GetAllJointState_Request", "aimdk_msgs/srv/GetAllJointState_Response", "aimdk_msgs/srv/GetCurrentInputSource_Request",
    "aimdk_msgs/srv/GetCurrentInputSource_Response", "aimdk_msgs/srv/GetHandType_Request", "aimdk_msgs/srv/GetHandType_Response", "aimdk_msgs/srv/GetMcAction_Request",
    "aimdk_msgs/srv/GetMcAction_Response", "aimdk_msgs/srv/GetMicSourceRequest_Request", "aimdk_msgs/srv/GetMicSourceRequest_Response", "aimdk_msgs/srv/GetMute_Request",
    "aimdk_msgs/srv/GetMute_Response", "aimdk_msgs/srv/GetRobotResources_Request", "aimdk_msgs/srv/GetRobotResources_Response", "aimdk_msgs/srv/GetStoredMapByName_Request",
    "aimdk_msgs/srv/GetStoredMapByName_Response", "aimdk_msgs/srv/GetSystemState_Request", "aimdk_msgs/srv/GetSystemState_Response", "aimdk_msgs/srv/GetVolume_Request",
    "aimdk_msgs/srv/GetVolume_Response", "aimdk_msgs/srv/MigrateSystemState_Request", "aimdk_msgs/srv/MigrateSystemState_Response", "aimdk_msgs/srv/PlayAudioFile_Request",
    "aimdk_msgs/srv/PlayAudioFile_Response", "aimdk_msgs/srv/PlayEmoji_Request", "aimdk_msgs/srv/PlayEmoji_Response", "aimdk_msgs/srv/PlayTts_Request",
    "aimdk_msgs/srv/PlayTts_Response", "aimdk_msgs/srv/PlayVideoGroup_Request", "aimdk_msgs/srv/PlayVideoGroup_Response", "aimdk_msgs/srv/PlayVideo_Request",
    "aimdk_msgs/srv/PlayVideo_Response", "aimdk_msgs/srv/RequestAudioFocus_Request", "aimdk_msgs/srv/RequestAudioFocus_Response", "aimdk_msgs/srv/SetAgentPropertiesRequest_Request",
    "aimdk_msgs/srv/SetAgentPropertiesRequest_Response", "aimdk_msgs/srv/SetMcAction_Request", "aimdk_msgs/srv/SetMcAction_Response", "aimdk_msgs/srv/SetMcInputSource_Request",
    "aimdk_msgs/srv/SetMcInputSource_Response", "aimdk_msgs/srv/SetMcPresetMotion_Request", "aimdk_msgs/srv/SetMcPresetMotion_Response", "aimdk_msgs/srv/SetMicSourceRequest_Request",
    "aimdk_msgs/srv/SetMicSourceRequest_Response", "aimdk_msgs/srv/SetMute_Request", "aimdk_msgs/srv/SetMute_Response", "aimdk_msgs/srv/SetPmuLed_Request",
    "aimdk_msgs/srv/SetPmuLed_Response", "aimdk_msgs/srv/SetVolume_Request", "aimdk_msgs/srv/SetVolume_Response", "builtin_interfaces/msg/Time",
    "geometry_msgs/msg/Point", "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon", "geometry_msgs/msg/Pose",
    "geometry_msgs/msg/Pose2D", "geometry_msgs/msg/PoseWithCovariance", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/MapMetaData", "nav_msgs/msg/Odometry",
    "sensor_msgs/msg/CameraInfo", "sensor_msgs/msg/CompressedImage", "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu",
    "sensor_msgs/msg/PointCloud2", "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header",
    "std_msgs/msg/String"
  ].freeze
  ROUTES = [
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
    "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/agent/process_audio_output" => 'feedback',
    "/aima/hal/imu/chest/state" => 'feedback',
    "/aima/hal/imu/torso/state" => 'feedback',
    "/aima/hal/joint/arm/command" => 'feedback',
    "/aima/hal/joint/arm/state" => 'feedback',
    "/aima/hal/joint/hand/command" => 'feedback',
    "/aimdk_5Fmsgs/srv/GetAllJointState" => 'command',
    "/aimdk_5Fmsgs/srv/GetCurrentInputSource" => 'command',
    "/aimdk_5Fmsgs/srv/GetHandType" => 'command',
    "/aimdk_5Fmsgs/srv/GetMcAction" => 'command',
    "/aimdk_5Fmsgs/srv/GetMute" => 'command',
    "/aima/hal/joint/head/command" => 'command',
    "/aima/hal/joint/leg/command" => 'command',
    "/aima/hal/joint/waist/command" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 208, 191, 0, 0, 0, 0, 0, 0, 252, 63, 1, 1].freeze
  RECORD_FIELDS = [
    { name: :position, num: 1, idx: 0, off: 20, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 224, 63] },
    { name: :velocity, num: 2, idx: 0, off: 28, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 208, 191] },
    { name: :effort, num: 3, idx: 0, off: 36, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 252, 63] },
    { name: :error_code, num: 4, idx: 0, off: 44, w: 2, big: false, sample: [1, 1] },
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
    def version; @transport ? @transport.call("agibot.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("agibot.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("agibot.cdr.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("agibot.cdr.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("agibot.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("agibot.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("agibot.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("agibot.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 32
  DOMAIN_CONTROL_HZ = 500
  AIMDK_ACTION_IDLE = 0
  AIMDK_ACTION_JOINT_CONTROL = 1
  AIMDK_ACTION_WHOLE_BODY = 2
  AIMDK_HAND_OMNI = 1
  AIMDK_AUDIO_DUPLEX = 2
  AIMDK_POWER_ACTIVE = 1
  AIMDK_SAFETY_OK = 0
  AIMDK_SAFETY_ESTOP = 3
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class AimdkLifecycleCmd
    MAGIC = 1464992257
    attr_accessor :action_mode_code, :power_domain_idx, :enable_motion_bit, :head_follow_bit, :watchdog_ms
    def initialize(action_mode_code = 2, power_domain_idx = 1, enable_motion_bit = 1, head_follow_bit = 1, watchdog_ms = 100)
      @action_mode_code = action_mode_code; @power_domain_idx = power_domain_idx; @enable_motion_bit = enable_motion_bit; @head_follow_bit = head_follow_bit; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @action_mode_code.is_a?(Integer) && @action_mode_code >= 0 && @action_mode_code <= 8 && @power_domain_idx.is_a?(Integer) && @power_domain_idx >= 0 && @power_domain_idx <= 7 && @enable_motion_bit.is_a?(Integer) && @enable_motion_bit >= 0 && @enable_motion_bit <= 1 && @head_follow_bit.is_a?(Integer) && @head_follow_bit >= 0 && @head_follow_bit <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 10 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 2, 82, 87, (@action_mode_code & 0xff), ((@action_mode_code >> 8) & 0xff), ((@action_mode_code >> 16) & 0xff), ((@action_mode_code >> 24) & 0xff), (@power_domain_idx & 0xff), ((@power_domain_idx >> 8) & 0xff), ((@power_domain_idx >> 16) & 0xff), ((@power_domain_idx >> 24) & 0xff), (@enable_motion_bit & 0xff), ((@enable_motion_bit >> 8) & 0xff), ((@enable_motion_bit >> 16) & 0xff), ((@enable_motion_bit >> 24) & 0xff), (@head_follow_bit & 0xff), ((@head_follow_bit >> 8) & 0xff), ((@head_follow_bit >> 16) & 0xff), ((@head_follow_bit >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AimdkWholeBodyJointCmd
    MAGIC = 1464992258
    attr_accessor :limb_group_idx, :joint_slot_idx, :pos_target_mrad, :vel_limit_mrad_s, :effort_limit_mnm
    def initialize(limb_group_idx = 1, joint_slot_idx = 6, pos_target_mrad = 520, vel_limit_mrad_s = 1200, effort_limit_mnm = 22000)
      @limb_group_idx = limb_group_idx; @joint_slot_idx = joint_slot_idx; @pos_target_mrad = pos_target_mrad; @vel_limit_mrad_s = vel_limit_mrad_s; @effort_limit_mnm = effort_limit_mnm
    end
    def self.sample; new; end
    def validate?
      @limb_group_idx.is_a?(Integer) && @limb_group_idx >= 0 && @limb_group_idx <= 5 && @joint_slot_idx.is_a?(Integer) && @joint_slot_idx >= 0 && @joint_slot_idx <= 31 && @pos_target_mrad.is_a?(Integer) && @pos_target_mrad >= -3142 && @pos_target_mrad <= 3142 && @vel_limit_mrad_s.is_a?(Integer) && @vel_limit_mrad_s >= -6000 && @vel_limit_mrad_s <= 6000 && @effort_limit_mnm.is_a?(Integer) && @effort_limit_mnm >= -150000 && @effort_limit_mnm <= 150000
    end
    def encode
      return nil unless validate?
      [2, 2, 82, 87, (@limb_group_idx & 0xff), ((@limb_group_idx >> 8) & 0xff), ((@limb_group_idx >> 16) & 0xff), ((@limb_group_idx >> 24) & 0xff), (@joint_slot_idx & 0xff), ((@joint_slot_idx >> 8) & 0xff), ((@joint_slot_idx >> 16) & 0xff), ((@joint_slot_idx >> 24) & 0xff), (@pos_target_mrad & 0xff), ((@pos_target_mrad >> 8) & 0xff), ((@pos_target_mrad >> 16) & 0xff), ((@pos_target_mrad >> 24) & 0xff), (@vel_limit_mrad_s & 0xff), ((@vel_limit_mrad_s >> 8) & 0xff), ((@vel_limit_mrad_s >> 16) & 0xff), ((@vel_limit_mrad_s >> 24) & 0xff), (@effort_limit_mnm & 0xff), ((@effort_limit_mnm >> 8) & 0xff), ((@effort_limit_mnm >> 16) & 0xff), ((@effort_limit_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AimdkDexHandCmd
    MAGIC = 1464992259
    attr_accessor :hand_side_code, :finger_mask, :closure_permille, :speed_permille, :tactile_cap_mn
    def initialize(hand_side_code = 1, finger_mask = 31, closure_permille = 680, speed_permille = 450, tactile_cap_mn = 8000)
      @hand_side_code = hand_side_code; @finger_mask = finger_mask; @closure_permille = closure_permille; @speed_permille = speed_permille; @tactile_cap_mn = tactile_cap_mn
    end
    def self.sample; new; end
    def validate?
      @hand_side_code.is_a?(Integer) && @hand_side_code >= 0 && @hand_side_code <= 1 && @finger_mask.is_a?(Integer) && @finger_mask >= 0 && @finger_mask <= 31 && @closure_permille.is_a?(Integer) && @closure_permille >= 0 && @closure_permille <= 1000 && @speed_permille.is_a?(Integer) && @speed_permille >= 1 && @speed_permille <= 1000 && @tactile_cap_mn.is_a?(Integer) && @tactile_cap_mn >= 100 && @tactile_cap_mn <= 25000
    end
    def encode
      return nil unless validate?
      [3, 2, 82, 87, (@hand_side_code & 0xff), ((@hand_side_code >> 8) & 0xff), ((@hand_side_code >> 16) & 0xff), ((@hand_side_code >> 24) & 0xff), (@finger_mask & 0xff), ((@finger_mask >> 8) & 0xff), ((@finger_mask >> 16) & 0xff), ((@finger_mask >> 24) & 0xff), (@closure_permille & 0xff), ((@closure_permille >> 8) & 0xff), ((@closure_permille >> 16) & 0xff), ((@closure_permille >> 24) & 0xff), (@speed_permille & 0xff), ((@speed_permille >> 8) & 0xff), ((@speed_permille >> 16) & 0xff), ((@speed_permille >> 24) & 0xff), (@tactile_cap_mn & 0xff), ((@tactile_cap_mn >> 8) & 0xff), ((@tactile_cap_mn >> 16) & 0xff), ((@tactile_cap_mn >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AimdkSystemTelemetry
    MAGIC = 1464992260
    attr_accessor :system_state_code, :active_dof_cnt, :pack_voltage_mv, :joint_pos_mrad, :safety_fault_mask
    def initialize(system_state_code = 2, active_dof_cnt = 32, pack_voltage_mv = 48200, joint_pos_mrad = 515, safety_fault_mask = 0)
      @system_state_code = system_state_code; @active_dof_cnt = active_dof_cnt; @pack_voltage_mv = pack_voltage_mv; @joint_pos_mrad = joint_pos_mrad; @safety_fault_mask = safety_fault_mask
    end
    def self.sample; new; end
    def validate?
      @system_state_code.is_a?(Integer) && @system_state_code >= 0 && @system_state_code <= 8 && @active_dof_cnt.is_a?(Integer) && @active_dof_cnt >= 1 && @active_dof_cnt <= 32 && @pack_voltage_mv.is_a?(Integer) && @pack_voltage_mv >= 36000 && @pack_voltage_mv <= 58800 && @joint_pos_mrad.is_a?(Integer) && @joint_pos_mrad >= -3142 && @joint_pos_mrad <= 3142 && @safety_fault_mask.is_a?(Integer) && @safety_fault_mask >= 0 && @safety_fault_mask <= 255
    end
    def encode
      return nil unless validate?
      [4, 2, 82, 87, (@system_state_code & 0xff), ((@system_state_code >> 8) & 0xff), ((@system_state_code >> 16) & 0xff), ((@system_state_code >> 24) & 0xff), (@active_dof_cnt & 0xff), ((@active_dof_cnt >> 8) & 0xff), ((@active_dof_cnt >> 16) & 0xff), ((@active_dof_cnt >> 24) & 0xff), (@pack_voltage_mv & 0xff), ((@pack_voltage_mv >> 8) & 0xff), ((@pack_voltage_mv >> 16) & 0xff), ((@pack_voltage_mv >> 24) & 0xff), (@joint_pos_mrad & 0xff), ((@joint_pos_mrad >> 8) & 0xff), ((@joint_pos_mrad >> 16) & 0xff), ((@joint_pos_mrad >> 24) & 0xff), (@safety_fault_mask & 0xff), ((@safety_fault_mask >> 8) & 0xff), ((@safety_fault_mask >> 16) & 0xff), ((@safety_fault_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AimdkLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def transition_mc_action(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AimdkWholeBodyMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_whole_body_joints(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AimdkDexHandEffectorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_dex_hand_grasp(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AimdkSystemTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_system_telemetry(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 38
  MUJOCO_NV = 37
  MUJOCO_NU = 31
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "AimdkClient::GetMcAction" => true,
    "AimdkClient::SetMcAction" => true,
    "AimdkClient::SetMcPreset" => true,
    "AimdkClient::SetMcInputSource" => true,
    "AimdkClient::GetJointState" => true,
    "AimdkClient::SendJointCommand" => true,
    "AimdkClient::SetHandCommand" => true,
    "AimdkClient::GetHandState" => true,
    "AimdkClient::SetWaistMove" => true,
    "AimdkClient::SetLocomotionVel" => true,
    "AimdkClient::GetImuChest" => true,
    "AimdkClient::GetImuTorso" => true,
    "AimdkClient::GetBatteryState" => true,
    "AimdkClient::TriggerEmergencyStop" => true,
    "AimdkClient::SetHeadGaze" => true,
    "AimdkClient::PlayAudioSegment" => true,
    "AimdkClient::GetTouchSensor" => true,
    "AimdkClient::ClearFault" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "aimdk_msgs" => true,
    "aimdk_mc" => true,
    "aimdk_hand" => true,
    "aimdk_hal" => true,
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
