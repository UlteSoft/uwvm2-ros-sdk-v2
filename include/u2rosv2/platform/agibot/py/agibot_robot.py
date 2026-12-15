"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for agibot."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import agibot_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1"
DEFAULT_VERSION = 65536
DEFAULT_PROFILE_ID = 0
HAS_PROFILE = False
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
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
SAMPLE_FRAME = bytes([0, 1, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 208, 191, 0, 0, 0, 0, 0, 0, 252, 63, 1, 1])

class Profiles:
    PROFILE_N_0_8_1 = 2049
    PROFILE_N_0_8_2 = 2050
    PROFILE_N_0_9_0 = 2304
    PROFILE_N_1_0_0 = 65536
    PROFILE_N_1_1_0 = 65792

class WireTypes:
    WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449
    WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265
    WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688
    WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841
    WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276
    WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121
    WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574
    WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179
    WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820
    WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551
    WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189
    WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200
    WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290
    WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751
    WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388
    WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579
    WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568
    WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771
    WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779
    WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298
    WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290
    WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681

class OfficialConstants:
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4
    CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2
    CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255
    CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0
    CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006
    CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002
    CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3
    CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101
    CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302
    CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1
    CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301
    CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000
    CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005
    CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400
    CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0
    CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0
    CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2
    CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2

OFFICIAL_RECORDS = (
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
ROUTES = (
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
    "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
)
FEEDBACK_ROUTES = (
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command"
)
COMMAND_ROUTES = (
    "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource", "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction",
    "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((1, 0, _obs._S_position_LE, _obs._S_position_BE, False), (2, 0, _obs._S_velocity_LE, _obs._S_velocity_BE, False), (3, 0, _obs._S_effort_LE, _obs._S_effort_BE, False), (4, 0, _obs._S_error_code_LE, _obs._S_error_code_BE, False),)
_ENC_ST_0 = struct.Struct('<d')
_ENC_ST_1 = struct.Struct('<d')
_ENC_ST_2 = struct.Struct('<d')
_ENC_ST_3 = struct.Struct('<H')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, position=0.5, velocity=-0.25, effort=1.75, error_code=257):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.position = position
        self.velocity = velocity
        self.effort = effort
        self.error_code = error_code

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.position = vals[0]
        rec.velocity = vals[1]
        rec.effort = vals[2]
        rec.error_code = vals[3]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (20, False)
        _ENC_ST_0.pack_into(buf, pos, self.position)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[1] if self._positions else (28, False)
        _ENC_ST_1.pack_into(buf, pos, self.velocity)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[2] if self._positions else (36, False)
        _ENC_ST_2.pack_into(buf, pos, self.effort)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[3] if self._positions else (44, False)
        _ENC_ST_3.pack_into(buf, pos, self.error_code)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('agibot.cdr.encode', 'agibot.cdr.decode', 'agibot.feedback.submit', 'agibot.feedback.take', 'agibot.command.submit', 'agibot.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("agibot.version")
    def profile(self): return 0

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("agibot.cdr.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("agibot.cdr.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("agibot.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("agibot.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("agibot.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("agibot.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 32
DOMAIN_CONTROL_HZ = 500
class DomainEnums:
    AIMDK_ACTION_IDLE = 0
    AIMDK_ACTION_JOINT_CONTROL = 1
    AIMDK_ACTION_WHOLE_BODY = 2
    AIMDK_HAND_OMNI = 1
    AIMDK_AUDIO_DUPLEX = 2
    AIMDK_POWER_ACTIVE = 1
    AIMDK_SAFETY_OK = 0
    AIMDK_SAFETY_ESTOP = 3

class AimdkLifecycleCmd:
    MAGIC = 1464992257
    WIRE_BYTES = 24
    def __init__(self, action_mode_code=2, power_domain_idx=1, enable_motion_bit=1, head_follow_bit=1, watchdog_ms=100):
        self.action_mode_code = action_mode_code
        self.power_domain_idx = power_domain_idx
        self.enable_motion_bit = enable_motion_bit
        self.head_follow_bit = head_follow_bit
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.action_mode_code, int) and not isinstance(self.action_mode_code, bool) and 0 <= self.action_mode_code <= 8 and isinstance(self.power_domain_idx, int) and not isinstance(self.power_domain_idx, bool) and 0 <= self.power_domain_idx <= 7 and isinstance(self.enable_motion_bit, int) and not isinstance(self.enable_motion_bit, bool) and 0 <= self.enable_motion_bit <= 1 and isinstance(self.head_follow_bit, int) and not isinstance(self.head_follow_bit, bool) and 0 <= self.head_follow_bit <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 10 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.action_mode_code, self.power_domain_idx, self.enable_motion_bit, self.head_follow_bit, self.watchdog_ms)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(action_mode_code=v0, power_domain_idx=v1, enable_motion_bit=v2, head_follow_bit=v3, watchdog_ms=v4)
        return r if r.validate() else None

class AimdkWholeBodyJointCmd:
    MAGIC = 1464992258
    WIRE_BYTES = 24
    def __init__(self, limb_group_idx=1, joint_slot_idx=6, pos_target_mrad=520, vel_limit_mrad_s=1200, effort_limit_mnm=22000):
        self.limb_group_idx = limb_group_idx
        self.joint_slot_idx = joint_slot_idx
        self.pos_target_mrad = pos_target_mrad
        self.vel_limit_mrad_s = vel_limit_mrad_s
        self.effort_limit_mnm = effort_limit_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.limb_group_idx, int) and not isinstance(self.limb_group_idx, bool) and 0 <= self.limb_group_idx <= 5 and isinstance(self.joint_slot_idx, int) and not isinstance(self.joint_slot_idx, bool) and 0 <= self.joint_slot_idx <= 31 and isinstance(self.pos_target_mrad, int) and not isinstance(self.pos_target_mrad, bool) and -3142 <= self.pos_target_mrad <= 3142 and isinstance(self.vel_limit_mrad_s, int) and not isinstance(self.vel_limit_mrad_s, bool) and -6000 <= self.vel_limit_mrad_s <= 6000 and isinstance(self.effort_limit_mnm, int) and not isinstance(self.effort_limit_mnm, bool) and -150000 <= self.effort_limit_mnm <= 150000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.limb_group_idx, self.joint_slot_idx, self.pos_target_mrad, self.vel_limit_mrad_s, self.effort_limit_mnm)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(limb_group_idx=v0, joint_slot_idx=v1, pos_target_mrad=v2, vel_limit_mrad_s=v3, effort_limit_mnm=v4)
        return r if r.validate() else None

class AimdkDexHandCmd:
    MAGIC = 1464992259
    WIRE_BYTES = 24
    def __init__(self, hand_side_code=1, finger_mask=31, closure_permille=680, speed_permille=450, tactile_cap_mn=8000):
        self.hand_side_code = hand_side_code
        self.finger_mask = finger_mask
        self.closure_permille = closure_permille
        self.speed_permille = speed_permille
        self.tactile_cap_mn = tactile_cap_mn
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.hand_side_code, int) and not isinstance(self.hand_side_code, bool) and 0 <= self.hand_side_code <= 1 and isinstance(self.finger_mask, int) and not isinstance(self.finger_mask, bool) and 0 <= self.finger_mask <= 31 and isinstance(self.closure_permille, int) and not isinstance(self.closure_permille, bool) and 0 <= self.closure_permille <= 1000 and isinstance(self.speed_permille, int) and not isinstance(self.speed_permille, bool) and 1 <= self.speed_permille <= 1000 and isinstance(self.tactile_cap_mn, int) and not isinstance(self.tactile_cap_mn, bool) and 100 <= self.tactile_cap_mn <= 25000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.hand_side_code, self.finger_mask, self.closure_permille, self.speed_permille, self.tactile_cap_mn)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(hand_side_code=v0, finger_mask=v1, closure_permille=v2, speed_permille=v3, tactile_cap_mn=v4)
        return r if r.validate() else None

class AimdkSystemTelemetry:
    MAGIC = 1464992260
    WIRE_BYTES = 24
    def __init__(self, system_state_code=2, active_dof_cnt=32, pack_voltage_mv=48200, joint_pos_mrad=515, safety_fault_mask=0):
        self.system_state_code = system_state_code
        self.active_dof_cnt = active_dof_cnt
        self.pack_voltage_mv = pack_voltage_mv
        self.joint_pos_mrad = joint_pos_mrad
        self.safety_fault_mask = safety_fault_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.system_state_code, int) and not isinstance(self.system_state_code, bool) and 0 <= self.system_state_code <= 8 and isinstance(self.active_dof_cnt, int) and not isinstance(self.active_dof_cnt, bool) and 1 <= self.active_dof_cnt <= 32 and isinstance(self.pack_voltage_mv, int) and not isinstance(self.pack_voltage_mv, bool) and 36000 <= self.pack_voltage_mv <= 58800 and isinstance(self.joint_pos_mrad, int) and not isinstance(self.joint_pos_mrad, bool) and -3142 <= self.joint_pos_mrad <= 3142 and isinstance(self.safety_fault_mask, int) and not isinstance(self.safety_fault_mask, bool) and 0 <= self.safety_fault_mask <= 255)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.system_state_code, self.active_dof_cnt, self.pack_voltage_mv, self.joint_pos_mrad, self.safety_fault_mask)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(system_state_code=v0, active_dof_cnt=v1, pack_voltage_mv=v2, joint_pos_mrad=v3, safety_fault_mask=v4)
        return r if r.validate() else None

class AimdkLifecycleClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def transition_mc_action(self, cmd, *, capacity=256):
        if not isinstance(cmd, AimdkLifecycleCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AimdkWholeBodyMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def publish_whole_body_joints(self, cmd, *, capacity=256):
        if not isinstance(cmd, AimdkWholeBodyJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AimdkDexHandEffectorClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_dex_hand_grasp(self, cmd, *, capacity=256):
        if not isinstance(cmd, AimdkDexHandCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class AimdkSystemTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_system_telemetry(self, cmd, *, capacity=256):
        if not isinstance(cmd, AimdkSystemTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 38
MUJOCO_NV = 37
MUJOCO_NU = 31
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
]
_NATIVE_GROUP_CHUNKS = [
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
]
def has_native_method(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_METHOD_CHUNKS)
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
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
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
