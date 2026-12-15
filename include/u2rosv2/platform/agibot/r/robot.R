# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for agibot.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/agibot/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.agibot.v1"
wros_default_version <- 65536
wros_default_profile_id <- 0
wros_has_profile <- FALSE
wros_has_rt <- FALSE
wros_profile_count <- 5L
wros_wire_type_count <- 133L
wros_official_record_count <- 133L
wros_official_constant_count <- 176L
wros_route_count <- 358L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 200L
wros_command_route_count <- 158L
wros_rt_op_count <- 0L
wros_native_method_count <- 18L
wros_operations <- c(
  "agibot.version", "agibot.cdr.decode", "agibot.cdr.encode", "agibot.feedback.submit",
  "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"
)
wros_profiles <- list(
  PROFILE_N_0_8_1 = 2049, PROFILE_N_0_8_2 = 2050, PROFILE_N_0_9_0 = 2304, PROFILE_N_1_0_0 = 65536,
  PROFILE_N_1_1_0 = 65792
)
wros_wire_types <- list(
  WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449, WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127, WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749,
  WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236, WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523, WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265, WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558,
  WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519, WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162, WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954,
  WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460, WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941,
  WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688, WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440, WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136,
  WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085, WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534, WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532,
  WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622, WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841, WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605,
  WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089, WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276,
  WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586, WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121, WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315, WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909,
  WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339, WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006, WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
  WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574, WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179, WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202, WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717,
  WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768, WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743, WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670, WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
  WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017, WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807, WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670, WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691,
  WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562, WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820, WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551, WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638,
  WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189, WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801, WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200, WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290,
  WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216, WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858, WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751, WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157,
  WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796, WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955, WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388,
  WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579, WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319, WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024, WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930,
  WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329, WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062, WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207, WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568, WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985,
  WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767, WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406, WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046, WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969,
  WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771, WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378, WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615, WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960,
  WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612, WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052, WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221, WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206,
  WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970, WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840, WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382, WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344,
  WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748, WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211, WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979, WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715,
  WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165, WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587, WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
  WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308, WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008,
  WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779, WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387, WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712,
  WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751, WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229, WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298,
  WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948, WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137, WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133,
  WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554, WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805, WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800, WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290,
  WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347, WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938, WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433, WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983,
  WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681
)
wros_official_constants <- list(
  CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4L,
  CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8L,
  CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0L, CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7L, CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1L, CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3L,
  CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0L, CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300L,
  CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100L,
  CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1L, CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4L,
  CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0L, CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1L, CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3L, CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4L,
  CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0L, CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2L, CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3L, CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0L,
  CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2L, CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1L, CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4L, CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2L,
  CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255L, CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3L, CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1L, CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0L,
  CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006L, CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002L, CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3L, CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008L,
  CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100L, CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101L, CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004L, CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300L,
  CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302L, CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1L, CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301L, CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000L,
  CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2L, CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201L, CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200L, CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005L,
  CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400L, CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4L, CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0L, CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100L,
  CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200L, CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4L, CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1L, CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0L,
  CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2L, CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8L, CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001L, CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003L,
  CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002L, CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001L, CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002L,
  CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001L, CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002L, CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0L, CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1L,
  CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2L, CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1L, CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2L, CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0L,
  CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0L, CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2L, CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1L, CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4L,
  CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5L, CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0L, CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2L, CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1L,
  CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6L,
  CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2L, CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0L,
  CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10L,
  CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0L, CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20L,
  CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1L, CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0L, CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2L,
  CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1L, CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2L, CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1L, CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1L,
  CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0L, CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2L, CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3L, CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4L,
  CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7L, CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8L, CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3L, CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5L,
  CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1L, CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4L, CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6L, CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2L
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
  "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
  "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
  "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
)
wros_feedback_routes <- c(
  "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
  "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command"
)
wros_command_routes <- c(
  "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource", "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction",
  "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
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
  list(name = "position", num = 1L, idx = 0L, off = 21L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 224L, 63L)),
  list(name = "velocity", num = 2L, idx = 0L, off = 29L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 208L, 191L)),
  list(name = "effort", num = 3L, idx = 0L, off = 37L, w = 8L, big = FALSE, sample = c(0L, 0L, 0L, 0L, 0L, 0L, 252L, 63L)),
  list(name = "error_code", num = 4L, idx = 0L, off = 45L, w = 2L, big = FALSE, sample = c(1L, 1L))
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
      if (!is.null(transport)) transport("agibot.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("agibot.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("agibot.cdr.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("agibot.cdr.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("agibot.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("agibot.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("agibot.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("agibot.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agibot.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agibot.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("agibot.cdr.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 32L
wros_domain_control_hz <- 500L
wros_domain_enums <- list(
  AIMDK_ACTION_IDLE = 0L, AIMDK_ACTION_JOINT_CONTROL = 1L, AIMDK_ACTION_WHOLE_BODY = 2L, AIMDK_HAND_OMNI = 1L, AIMDK_AUDIO_DUPLEX = 2L, AIMDK_POWER_ACTIVE = 1L, AIMDK_SAFETY_OK = 0L, AIMDK_SAFETY_ESTOP = 3L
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
wros_aimdk_lifecycle_cmd_sample <- function() list(action_mode_code = 2L, power_domain_idx = 1L, enable_motion_bit = 1L, head_follow_bit = 1L, watchdog_ms = 100L)
wros_aimdk_lifecycle_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$action_mode_code, 0L, 8L)) return(FALSE)
  if (!wros_is_int_in(r$power_domain_idx, 0L, 7L)) return(FALSE)
  if (!wros_is_int_in(r$enable_motion_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$head_follow_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$watchdog_ms, 10L, 5000L)) return(FALSE)
  TRUE
}
wros_aimdk_lifecycle_cmd_encode <- function(r) {
  if (!wros_aimdk_lifecycle_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992257), wros_write_i32_le(r$action_mode_code), wros_write_i32_le(r$power_domain_idx), wros_write_i32_le(r$enable_motion_bit), wros_write_i32_le(r$head_follow_bit), wros_write_i32_le(r$watchdog_ms))
}
wros_aimdk_lifecycle_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992257L) return(NULL)
  r <- list(action_mode_code = wros_read_i32_le(b, 5L), power_domain_idx = wros_read_i32_le(b, 9L), enable_motion_bit = wros_read_i32_le(b, 13L), head_follow_bit = wros_read_i32_le(b, 17L), watchdog_ms = wros_read_i32_le(b, 21L))
  if (wros_aimdk_lifecycle_cmd_validate(r)) r else NULL
}
AimdkLifecycleCmd <- list(sample = wros_aimdk_lifecycle_cmd_sample, validate = wros_aimdk_lifecycle_cmd_validate, encode = wros_aimdk_lifecycle_cmd_encode, decode = wros_aimdk_lifecycle_cmd_decode)
wros_aimdk_whole_body_joint_cmd_sample <- function() list(limb_group_idx = 1L, joint_slot_idx = 6L, pos_target_mrad = 520L, vel_limit_mrad_s = 1200L, effort_limit_mnm = 22000L)
wros_aimdk_whole_body_joint_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$limb_group_idx, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$joint_slot_idx, 0L, 31L)) return(FALSE)
  if (!wros_is_int_in(r$pos_target_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$vel_limit_mrad_s, -6000L, 6000L)) return(FALSE)
  if (!wros_is_int_in(r$effort_limit_mnm, -150000L, 150000L)) return(FALSE)
  TRUE
}
wros_aimdk_whole_body_joint_cmd_encode <- function(r) {
  if (!wros_aimdk_whole_body_joint_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992258), wros_write_i32_le(r$limb_group_idx), wros_write_i32_le(r$joint_slot_idx), wros_write_i32_le(r$pos_target_mrad), wros_write_i32_le(r$vel_limit_mrad_s), wros_write_i32_le(r$effort_limit_mnm))
}
wros_aimdk_whole_body_joint_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992258L) return(NULL)
  r <- list(limb_group_idx = wros_read_i32_le(b, 5L), joint_slot_idx = wros_read_i32_le(b, 9L), pos_target_mrad = wros_read_i32_le(b, 13L), vel_limit_mrad_s = wros_read_i32_le(b, 17L), effort_limit_mnm = wros_read_i32_le(b, 21L))
  if (wros_aimdk_whole_body_joint_cmd_validate(r)) r else NULL
}
AimdkWholeBodyJointCmd <- list(sample = wros_aimdk_whole_body_joint_cmd_sample, validate = wros_aimdk_whole_body_joint_cmd_validate, encode = wros_aimdk_whole_body_joint_cmd_encode, decode = wros_aimdk_whole_body_joint_cmd_decode)
wros_aimdk_dex_hand_cmd_sample <- function() list(hand_side_code = 1L, finger_mask = 31L, closure_permille = 680L, speed_permille = 450L, tactile_cap_mn = 8000L)
wros_aimdk_dex_hand_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$hand_side_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$finger_mask, 0L, 31L)) return(FALSE)
  if (!wros_is_int_in(r$closure_permille, 0L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$speed_permille, 1L, 1000L)) return(FALSE)
  if (!wros_is_int_in(r$tactile_cap_mn, 100L, 25000L)) return(FALSE)
  TRUE
}
wros_aimdk_dex_hand_cmd_encode <- function(r) {
  if (!wros_aimdk_dex_hand_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992259), wros_write_i32_le(r$hand_side_code), wros_write_i32_le(r$finger_mask), wros_write_i32_le(r$closure_permille), wros_write_i32_le(r$speed_permille), wros_write_i32_le(r$tactile_cap_mn))
}
wros_aimdk_dex_hand_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992259L) return(NULL)
  r <- list(hand_side_code = wros_read_i32_le(b, 5L), finger_mask = wros_read_i32_le(b, 9L), closure_permille = wros_read_i32_le(b, 13L), speed_permille = wros_read_i32_le(b, 17L), tactile_cap_mn = wros_read_i32_le(b, 21L))
  if (wros_aimdk_dex_hand_cmd_validate(r)) r else NULL
}
AimdkDexHandCmd <- list(sample = wros_aimdk_dex_hand_cmd_sample, validate = wros_aimdk_dex_hand_cmd_validate, encode = wros_aimdk_dex_hand_cmd_encode, decode = wros_aimdk_dex_hand_cmd_decode)
wros_aimdk_system_telemetry_sample <- function() list(system_state_code = 2L, active_dof_cnt = 32L, pack_voltage_mv = 48200L, joint_pos_mrad = 515L, safety_fault_mask = 0L)
wros_aimdk_system_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$system_state_code, 0L, 8L)) return(FALSE)
  if (!wros_is_int_in(r$active_dof_cnt, 1L, 32L)) return(FALSE)
  if (!wros_is_int_in(r$pack_voltage_mv, 36000L, 58800L)) return(FALSE)
  if (!wros_is_int_in(r$joint_pos_mrad, -3142L, 3142L)) return(FALSE)
  if (!wros_is_int_in(r$safety_fault_mask, 0L, 255L)) return(FALSE)
  TRUE
}
wros_aimdk_system_telemetry_encode <- function(r) {
  if (!wros_aimdk_system_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464992260), wros_write_i32_le(r$system_state_code), wros_write_i32_le(r$active_dof_cnt), wros_write_i32_le(r$pack_voltage_mv), wros_write_i32_le(r$joint_pos_mrad), wros_write_i32_le(r$safety_fault_mask))
}
wros_aimdk_system_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464992260L) return(NULL)
  r <- list(system_state_code = wros_read_i32_le(b, 5L), active_dof_cnt = wros_read_i32_le(b, 9L), pack_voltage_mv = wros_read_i32_le(b, 13L), joint_pos_mrad = wros_read_i32_le(b, 17L), safety_fault_mask = wros_read_i32_le(b, 21L))
  if (wros_aimdk_system_telemetry_validate(r)) r else NULL
}
AimdkSystemTelemetry <- list(sample = wros_aimdk_system_telemetry_sample, validate = wros_aimdk_system_telemetry_validate, encode = wros_aimdk_system_telemetry_encode, decode = wros_aimdk_system_telemetry_decode)
wros_new_aimdk_lifecycle_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$transition_mc_action <- function(cmd) {
    w <- wros_aimdk_lifecycle_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AimdkLifecycleClient <- wros_new_aimdk_lifecycle_client
wros_new_aimdk_whole_body_motion_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$publish_whole_body_joints <- function(cmd) {
    w <- wros_aimdk_whole_body_joint_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AimdkWholeBodyMotionClient <- wros_new_aimdk_whole_body_motion_client
wros_new_aimdk_dex_hand_effector_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_dex_hand_grasp <- function(cmd) {
    w <- wros_aimdk_dex_hand_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
AimdkDexHandEffectorClient <- wros_new_aimdk_dex_hand_effector_client
wros_new_aimdk_system_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$decode_system_telemetry <- function(cmd) {
    w <- wros_aimdk_system_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
AimdkSystemTelemetryClient <- wros_new_aimdk_system_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 38L
wros_mujoco_nv <- 37L
wros_mujoco_nu <- 31L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,'
)
wros_native_group_chunks <- c(
  ',aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,'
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
