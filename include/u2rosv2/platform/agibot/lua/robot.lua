-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for agibot.
local obs = require("uwrosv2/platform/agibot/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1"
M.DEFAULT_VERSION = 65536
M.DEFAULT_PROFILE_ID = 0
M.HAS_PROFILE = false
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 5
M.WIRE_TYPE_COUNT = 133
M.OFFICIAL_RECORD_COUNT = 133
M.OFFICIAL_CONSTANT_COUNT = 176
M.ROUTE_COUNT = 358
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 200
M.COMMAND_ROUTE_COUNT = 158
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 18
M.OPERATIONS = {
    "agibot.version", "agibot.cdr.decode", "agibot.cdr.encode", "agibot.feedback.submit",
    "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"
}
M.PROFILES = {
    PROFILE_N_0_8_1 = 2049,
    PROFILE_N_0_8_2 = 2050,
    PROFILE_N_0_9_0 = 2304,
    PROFILE_N_1_0_0 = 65536,
    PROFILE_N_1_1_0 = 65792,
}
M.WIRE_TYPES = {
    WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449,
    WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749,
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265,
    WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162,
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460,
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688,
    WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440,
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534,
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276,
    WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586,
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
    WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339,
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574,
    WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179,
    WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017,
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551,
    WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189,
    WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200,
    WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290,
    WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216,
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751,
    WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388,
    WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579,
    WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207,
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568,
    WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046,
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771,
    WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221,
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840,
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298,
    WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800,
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290,
    WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681,
}
M.OFFICIAL_CONSTANTS = {
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0,
    CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006,
    CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002,
    CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3,
    CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008,
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100,
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101,
    CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004,
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300,
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302,
    CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1,
    CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301,
    CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000,
    CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005,
    CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400,
    CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
    "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/agent/process_audio_output"] = 'feedback',
    ["/aima/hal/imu/chest/state"] = 'feedback',
    ["/aima/hal/imu/torso/state"] = 'feedback',
    ["/aima/hal/joint/arm/command"] = 'feedback',
    ["/aima/hal/joint/arm/state"] = 'feedback',
    ["/aima/hal/joint/hand/command"] = 'feedback',
    ["/aimdk_5Fmsgs/srv/GetAllJointState"] = 'command',
    ["/aimdk_5Fmsgs/srv/GetCurrentInputSource"] = 'command',
    ["/aimdk_5Fmsgs/srv/GetHandType"] = 'command',
    ["/aimdk_5Fmsgs/srv/GetMcAction"] = 'command',
    ["/aimdk_5Fmsgs/srv/GetMute"] = 'command',
    ["/aima/hal/joint/head/command"] = 'command',
    ["/aima/hal/joint/leg/command"] = 'command',
    ["/aima/hal/joint/waist/command"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 208, 191, 0, 0, 0, 0, 0, 0, 252, 63, 1, 1 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "position", num = 1, idx = 0, off = 21, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 224, 63 } },
    { name = "velocity", num = 2, idx = 0, off = 29, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 208, 191 } },
    { name = "effort", num = 3, idx = 0, off = 37, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 252, 63 } },
    { name = "error_code", num = 4, idx = 0, off = 45, w = 2, big = false, sample = { 1, 1 } },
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
        if self.transport then return self.transport("agibot.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("agibot.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("agibot.cdr.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("agibot.cdr.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("agibot.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("agibot.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("agibot.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("agibot.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 32
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    AIMDK_ACTION_IDLE = 0,
    AIMDK_ACTION_JOINT_CONTROL = 1,
    AIMDK_ACTION_WHOLE_BODY = 2,
    AIMDK_HAND_OMNI = 1,
    AIMDK_AUDIO_DUPLEX = 2,
    AIMDK_POWER_ACTIVE = 1,
    AIMDK_SAFETY_OK = 0,
    AIMDK_SAFETY_ESTOP = 3,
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
function M.aimdk_lifecycle_cmd_sample()
    return { action_mode_code = 2, power_domain_idx = 1, enable_motion_bit = 1, head_follow_bit = 1, watchdog_ms = 100 }
end
function M.aimdk_lifecycle_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.action_mode_code, 0, 8) then return false end
    if not is_int_in(r.power_domain_idx, 0, 7) then return false end
    if not is_int_in(r.enable_motion_bit, 0, 1) then return false end
    if not is_int_in(r.head_follow_bit, 0, 1) then return false end
    if not is_int_in(r.watchdog_ms, 10, 5000) then return false end
    return true
end
function M.aimdk_lifecycle_cmd_encode(r)
    if not M.aimdk_lifecycle_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992257)
    push_i32_le(out, r.action_mode_code)
    push_i32_le(out, r.power_domain_idx)
    push_i32_le(out, r.enable_motion_bit)
    push_i32_le(out, r.head_follow_bit)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.aimdk_lifecycle_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992257 then return nil end
    local r = { action_mode_code = read_i32_le(b, 5), power_domain_idx = read_i32_le(b, 9), enable_motion_bit = read_i32_le(b, 13), head_follow_bit = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.aimdk_lifecycle_cmd_validate(r) then return r end
    return nil
end
M.AimdkLifecycleCmd = { sample = M.aimdk_lifecycle_cmd_sample, validate = M.aimdk_lifecycle_cmd_validate, encode = M.aimdk_lifecycle_cmd_encode, decode = M.aimdk_lifecycle_cmd_decode }
function M.aimdk_whole_body_joint_cmd_sample()
    return { limb_group_idx = 1, joint_slot_idx = 6, pos_target_mrad = 520, vel_limit_mrad_s = 1200, effort_limit_mnm = 22000 }
end
function M.aimdk_whole_body_joint_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.limb_group_idx, 0, 5) then return false end
    if not is_int_in(r.joint_slot_idx, 0, 31) then return false end
    if not is_int_in(r.pos_target_mrad, -3142, 3142) then return false end
    if not is_int_in(r.vel_limit_mrad_s, -6000, 6000) then return false end
    if not is_int_in(r.effort_limit_mnm, -150000, 150000) then return false end
    return true
end
function M.aimdk_whole_body_joint_cmd_encode(r)
    if not M.aimdk_whole_body_joint_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992258)
    push_i32_le(out, r.limb_group_idx)
    push_i32_le(out, r.joint_slot_idx)
    push_i32_le(out, r.pos_target_mrad)
    push_i32_le(out, r.vel_limit_mrad_s)
    push_i32_le(out, r.effort_limit_mnm)
    return out
end
function M.aimdk_whole_body_joint_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992258 then return nil end
    local r = { limb_group_idx = read_i32_le(b, 5), joint_slot_idx = read_i32_le(b, 9), pos_target_mrad = read_i32_le(b, 13), vel_limit_mrad_s = read_i32_le(b, 17), effort_limit_mnm = read_i32_le(b, 21) }
    if M.aimdk_whole_body_joint_cmd_validate(r) then return r end
    return nil
end
M.AimdkWholeBodyJointCmd = { sample = M.aimdk_whole_body_joint_cmd_sample, validate = M.aimdk_whole_body_joint_cmd_validate, encode = M.aimdk_whole_body_joint_cmd_encode, decode = M.aimdk_whole_body_joint_cmd_decode }
function M.aimdk_dex_hand_cmd_sample()
    return { hand_side_code = 1, finger_mask = 31, closure_permille = 680, speed_permille = 450, tactile_cap_mn = 8000 }
end
function M.aimdk_dex_hand_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.hand_side_code, 0, 1) then return false end
    if not is_int_in(r.finger_mask, 0, 31) then return false end
    if not is_int_in(r.closure_permille, 0, 1000) then return false end
    if not is_int_in(r.speed_permille, 1, 1000) then return false end
    if not is_int_in(r.tactile_cap_mn, 100, 25000) then return false end
    return true
end
function M.aimdk_dex_hand_cmd_encode(r)
    if not M.aimdk_dex_hand_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992259)
    push_i32_le(out, r.hand_side_code)
    push_i32_le(out, r.finger_mask)
    push_i32_le(out, r.closure_permille)
    push_i32_le(out, r.speed_permille)
    push_i32_le(out, r.tactile_cap_mn)
    return out
end
function M.aimdk_dex_hand_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992259 then return nil end
    local r = { hand_side_code = read_i32_le(b, 5), finger_mask = read_i32_le(b, 9), closure_permille = read_i32_le(b, 13), speed_permille = read_i32_le(b, 17), tactile_cap_mn = read_i32_le(b, 21) }
    if M.aimdk_dex_hand_cmd_validate(r) then return r end
    return nil
end
M.AimdkDexHandCmd = { sample = M.aimdk_dex_hand_cmd_sample, validate = M.aimdk_dex_hand_cmd_validate, encode = M.aimdk_dex_hand_cmd_encode, decode = M.aimdk_dex_hand_cmd_decode }
function M.aimdk_system_telemetry_sample()
    return { system_state_code = 2, active_dof_cnt = 32, pack_voltage_mv = 48200, joint_pos_mrad = 515, safety_fault_mask = 0 }
end
function M.aimdk_system_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.system_state_code, 0, 8) then return false end
    if not is_int_in(r.active_dof_cnt, 1, 32) then return false end
    if not is_int_in(r.pack_voltage_mv, 36000, 58800) then return false end
    if not is_int_in(r.joint_pos_mrad, -3142, 3142) then return false end
    if not is_int_in(r.safety_fault_mask, 0, 255) then return false end
    return true
end
function M.aimdk_system_telemetry_encode(r)
    if not M.aimdk_system_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992260)
    push_i32_le(out, r.system_state_code)
    push_i32_le(out, r.active_dof_cnt)
    push_i32_le(out, r.pack_voltage_mv)
    push_i32_le(out, r.joint_pos_mrad)
    push_i32_le(out, r.safety_fault_mask)
    return out
end
function M.aimdk_system_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992260 then return nil end
    local r = { system_state_code = read_i32_le(b, 5), active_dof_cnt = read_i32_le(b, 9), pack_voltage_mv = read_i32_le(b, 13), joint_pos_mrad = read_i32_le(b, 17), safety_fault_mask = read_i32_le(b, 21) }
    if M.aimdk_system_telemetry_validate(r) then return r end
    return nil
end
M.AimdkSystemTelemetry = { sample = M.aimdk_system_telemetry_sample, validate = M.aimdk_system_telemetry_validate, encode = M.aimdk_system_telemetry_encode, decode = M.aimdk_system_telemetry_decode }
function M.new_aimdk_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:transition_mc_action(cmd)
        local wire = M.aimdk_lifecycle_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AimdkLifecycleClient = M.new_aimdk_lifecycle_client
function M.new_aimdk_whole_body_motion_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_whole_body_joints(cmd)
        local wire = M.aimdk_whole_body_joint_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AimdkWholeBodyMotionClient = M.new_aimdk_whole_body_motion_client
function M.new_aimdk_dex_hand_effector_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_dex_hand_grasp(cmd)
        local wire = M.aimdk_dex_hand_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.AimdkDexHandEffectorClient = M.new_aimdk_dex_hand_effector_client
function M.new_aimdk_system_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_system_telemetry(cmd)
        local wire = M.aimdk_system_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.AimdkSystemTelemetryClient = M.new_aimdk_system_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 38
M.MUJOCO_NV = 37
M.MUJOCO_NU = 31
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,',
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
