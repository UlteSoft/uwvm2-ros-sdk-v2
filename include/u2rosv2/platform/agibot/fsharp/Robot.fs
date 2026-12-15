module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.agibot.v1"
let defaultVersion = 65536u
let defaultProfileId = 0u
let hasProfile = false
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 5
let wireTypeCount = 133
let officialRecordCount = 133
let officialConstantCount = 176
let routeCount = 358
let routeSampleCount = 16
let feedbackRouteCount = 200
let commandRouteCount = 158
let rtOpCount = 0
let nativeMethodCount = 18
let PROFILE_N_0_8_1 = 2049u
let PROFILE_N_0_8_2 = 2050u
let PROFILE_N_0_9_0 = 2304u
let PROFILE_N_1_0_0 = 65536u
let PROFILE_N_1_1_0 = 65792u
let WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449u
let WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749u
let WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265u
let WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519u
let WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u
let WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460u
let WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688u
let WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440u
let WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534u
let WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532u
let WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605u
let WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276u
let WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586u
let WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u
let WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339u
let WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u
let WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574u
let WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179u
let WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717u
let WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u
let WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017u
let WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670u
let WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551u
let WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638u
let WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189u
let WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200u
let WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290u
let WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216u
let WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751u
let WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388u
let WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579u
let WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930u
let WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207u
let WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568u
let WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046u
let WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771u
let WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378u
let WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615u
let WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960u
let WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052u
let WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221u
let WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206u
let WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840u
let WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344u
let WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748u
let WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979u
let WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008u
let WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387u
let WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229u
let WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298u
let WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137u
let WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554u
let WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805u
let WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800u
let WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290u
let WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347u
let WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938u
let WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433u
let WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983u
let WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681u
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0
let CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7
let CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1
let CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3
let CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0
let CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4
let CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0
let CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1
let CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3
let CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4
let CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0
let CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2
let CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3
let CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0
let CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2
let CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1
let CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4
let CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2
let CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255
let CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3
let CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1
let CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0
let CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006
let CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002
let CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3
let CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008
let CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100
let CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101
let CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004
let CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300
let CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302
let CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1
let CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301
let CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000
let CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2
let CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201
let CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200
let CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005
let CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400
let CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4
let CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0
let CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100
let CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200
let CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4
let CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1
let CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0
let CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2
let CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8
let CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001
let CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003
let CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002
let CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001
let CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001
let CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002
let CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0
let CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1
let CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2
let CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1
let CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2
let CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0
let CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0
let CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2
let CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1
let CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2
let CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0
let CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1
let CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0
let CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2
let CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1
let CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2
let CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1
let CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1
let CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0
let CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2
let CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3
let CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4
let CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7
let CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8
let CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3
let CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5
let CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1
let CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4
let CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6
let CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,"
    | 1 -> ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,"
    | 2 -> ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 3 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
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

[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_version")>]
extern uint32 rawVersion()
let private rawProfile () : uint32 = 0u
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_cdr_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_cdr_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_agibot_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 32
let domainControlHz = 500
let AIMDK_ACTION_IDLE = 0
let AIMDK_ACTION_JOINT_CONTROL = 1
let AIMDK_ACTION_WHOLE_BODY = 2
let AIMDK_HAND_OMNI = 1
let AIMDK_AUDIO_DUPLEX = 2
let AIMDK_POWER_ACTIVE = 1
let AIMDK_SAFETY_OK = 0
let AIMDK_SAFETY_ESTOP = 3

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type AimdkLifecycleCmd = {
    ActionModeCode: int
    PowerDomainIdx: int
    EnableMotionBit: int
    HeadFollowBit: int
    WatchdogMs: int
} with
    member this.Validate() : bool =
        this.ActionModeCode >= 0 && this.ActionModeCode <= 8 && this.PowerDomainIdx >= 0 && this.PowerDomainIdx <= 7 && this.EnableMotionBit >= 0 && this.EnableMotionBit <= 1 && this.HeadFollowBit >= 0 && this.HeadFollowBit <= 1 && this.WatchdogMs >= 10 && this.WatchdogMs <= 5000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992257
        writeI32Le outBuf 4 this.ActionModeCode
        writeI32Le outBuf 8 this.PowerDomainIdx
        writeI32Le outBuf 12 this.EnableMotionBit
        writeI32Le outBuf 16 this.HeadFollowBit
        writeI32Le outBuf 20 this.WatchdogMs
        24
    static member Sample() : AimdkLifecycleCmd = {
        ActionModeCode = 2
        PowerDomainIdx = 1
        EnableMotionBit = 1
        HeadFollowBit = 1
        WatchdogMs = 100
    }
    static member Decode(data: byte array) : AimdkLifecycleCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992257 then None else
        let r = {
            ActionModeCode = readI32Le data 4
            PowerDomainIdx = readI32Le data 8
            EnableMotionBit = readI32Le data 12
            HeadFollowBit = readI32Le data 16
            WatchdogMs = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AimdkWholeBodyJointCmd = {
    LimbGroupIdx: int
    JointSlotIdx: int
    PosTargetMrad: int
    VelLimitMradS: int
    EffortLimitMnm: int
} with
    member this.Validate() : bool =
        this.LimbGroupIdx >= 0 && this.LimbGroupIdx <= 5 && this.JointSlotIdx >= 0 && this.JointSlotIdx <= 31 && this.PosTargetMrad >= -3142 && this.PosTargetMrad <= 3142 && this.VelLimitMradS >= -6000 && this.VelLimitMradS <= 6000 && this.EffortLimitMnm >= -150000 && this.EffortLimitMnm <= 150000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992258
        writeI32Le outBuf 4 this.LimbGroupIdx
        writeI32Le outBuf 8 this.JointSlotIdx
        writeI32Le outBuf 12 this.PosTargetMrad
        writeI32Le outBuf 16 this.VelLimitMradS
        writeI32Le outBuf 20 this.EffortLimitMnm
        24
    static member Sample() : AimdkWholeBodyJointCmd = {
        LimbGroupIdx = 1
        JointSlotIdx = 6
        PosTargetMrad = 520
        VelLimitMradS = 1200
        EffortLimitMnm = 22000
    }
    static member Decode(data: byte array) : AimdkWholeBodyJointCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992258 then None else
        let r = {
            LimbGroupIdx = readI32Le data 4
            JointSlotIdx = readI32Le data 8
            PosTargetMrad = readI32Le data 12
            VelLimitMradS = readI32Le data 16
            EffortLimitMnm = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AimdkDexHandCmd = {
    HandSideCode: int
    FingerMask: int
    ClosurePermille: int
    SpeedPermille: int
    TactileCapMn: int
} with
    member this.Validate() : bool =
        this.HandSideCode >= 0 && this.HandSideCode <= 1 && this.FingerMask >= 0 && this.FingerMask <= 31 && this.ClosurePermille >= 0 && this.ClosurePermille <= 1000 && this.SpeedPermille >= 1 && this.SpeedPermille <= 1000 && this.TactileCapMn >= 100 && this.TactileCapMn <= 25000
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992259
        writeI32Le outBuf 4 this.HandSideCode
        writeI32Le outBuf 8 this.FingerMask
        writeI32Le outBuf 12 this.ClosurePermille
        writeI32Le outBuf 16 this.SpeedPermille
        writeI32Le outBuf 20 this.TactileCapMn
        24
    static member Sample() : AimdkDexHandCmd = {
        HandSideCode = 1
        FingerMask = 31
        ClosurePermille = 680
        SpeedPermille = 450
        TactileCapMn = 8000
    }
    static member Decode(data: byte array) : AimdkDexHandCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992259 then None else
        let r = {
            HandSideCode = readI32Le data 4
            FingerMask = readI32Le data 8
            ClosurePermille = readI32Le data 12
            SpeedPermille = readI32Le data 16
            TactileCapMn = readI32Le data 20
        }
        if r.Validate() then Some r else None

type AimdkSystemTelemetry = {
    SystemStateCode: int
    ActiveDofCnt: int
    PackVoltageMv: int
    JointPosMrad: int
    SafetyFaultMask: int
} with
    member this.Validate() : bool =
        this.SystemStateCode >= 0 && this.SystemStateCode <= 8 && this.ActiveDofCnt >= 1 && this.ActiveDofCnt <= 32 && this.PackVoltageMv >= 36000 && this.PackVoltageMv <= 58800 && this.JointPosMrad >= -3142 && this.JointPosMrad <= 3142 && this.SafetyFaultMask >= 0 && this.SafetyFaultMask <= 255
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464992260
        writeI32Le outBuf 4 this.SystemStateCode
        writeI32Le outBuf 8 this.ActiveDofCnt
        writeI32Le outBuf 12 this.PackVoltageMv
        writeI32Le outBuf 16 this.JointPosMrad
        writeI32Le outBuf 20 this.SafetyFaultMask
        24
    static member Sample() : AimdkSystemTelemetry = {
        SystemStateCode = 2
        ActiveDofCnt = 32
        PackVoltageMv = 48200
        JointPosMrad = 515
        SafetyFaultMask = 0
    }
    static member Decode(data: byte array) : AimdkSystemTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464992260 then None else
        let r = {
            SystemStateCode = readI32Le data 4
            ActiveDofCnt = readI32Le data 8
            PackVoltageMv = readI32Le data 12
            JointPosMrad = readI32Le data 16
            SafetyFaultMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    Position: float
    Velocity: float
    Effort: float
    ErrorCode: uint16
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 20; 28; 36; 44 |]
    Position = 0.5
    Velocity = -0.25
    Effort = 1.75
    ErrorCode = uint16 (257)
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_position, at_position) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 0 with
    | None -> None
    | Some (b_velocity, at_velocity) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 3 0 with
    | None -> None
    | Some (b_effort, at_effort) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 4 0 with
    | None -> None
    | Some (b_error_code, at_error_code) ->
    Some {
        WireFrame = data
        Positions = [| at_position; at_velocity; at_effort; at_error_code |]
        Position = BitConverter.ToDouble(BitConverter.GetBytes(b_position), 0)
        Velocity = BitConverter.ToDouble(BitConverter.GetBytes(b_velocity), 0)
        Effort = BitConverter.ToDouble(BitConverter.GetBytes(b_effort), 0)
        ErrorCode = BitConverter.ToUInt16(BitConverter.GetBytes(b_error_code), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_position = BitConverter.GetBytes(recVal.Position)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_position)
    Array.Copy(fb_position, 0, dst, at0, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 8)
    let at1 = recVal.Positions.[1]
    let fb_velocity = BitConverter.GetBytes(recVal.Velocity)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_velocity)
    Array.Copy(fb_velocity, 0, dst, at1, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 8)
    let at2 = recVal.Positions.[2]
    let fb_effort = BitConverter.GetBytes(recVal.Effort)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_effort)
    Array.Copy(fb_effort, 0, dst, at2, 8)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 8)
    let at3 = recVal.Positions.[3]
    let fb_error_code = BitConverter.GetBytes(recVal.ErrorCode)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_error_code)
    Array.Copy(fb_error_code, 0, dst, at3, 2)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at3, 2)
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

type AimdkLifecycleClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.TransitionMcAction(cmd: AimdkLifecycleCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AimdkWholeBodyMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.PublishWholeBodyJoints(cmd: AimdkWholeBodyJointCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AimdkDexHandEffectorClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetDexHandGrasp(cmd: AimdkDexHandCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type AimdkSystemTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.DecodeSystemTelemetry(cmd: AimdkSystemTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 38
let mujocoNv = 37
let mujocoNu = 31
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,"
|]
let private nativeGroupChunks : string array = [|
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,"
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
