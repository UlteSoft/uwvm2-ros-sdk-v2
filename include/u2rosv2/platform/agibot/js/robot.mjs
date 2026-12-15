/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for agibot. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1";
export const DEFAULT_VERSION = 65536;
export const DEFAULT_PROFILE_ID = 0;
export const HAS_PROFILE = false;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 5;
export const WIRE_TYPE_COUNT = 133;
export const OFFICIAL_RECORD_COUNT = 133;
export const OFFICIAL_CONSTANT_COUNT = 176;
export const ROUTE_COUNT = 358;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 200;
export const COMMAND_ROUTE_COUNT = 158;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 18;

export const Profiles = Object.freeze({
    PROFILE_N_0_8_1: 2049,
    PROFILE_N_0_8_2: 2050,
    PROFILE_N_0_9_0: 2304,
    PROFILE_N_1_0_0: 65536,
    PROFILE_N_1_1_0: 65792,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_AIMDK_MSGS_MSG_REGION: 29535449,
    WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE: 59207127,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE: 71421425,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE: 75493749,
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE: 79372236,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE: 140454523,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION: 199554265,
    WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE: 204132558,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE: 209411637,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE: 227481519,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: 232456162,
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST: 244023954,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST: 299800460,
    WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE: 302389566,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST: 524795941,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE: 534944956,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE: 538721688,
    WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT: 567892440,
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST: 646080136,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY: 650602102,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE: 657390085,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE: 704737534,
    WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE: 717098532,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE: 822121622,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE: 917867841,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION: 954120620,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO: 975053605,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY: 1023290089,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST: 1124432708,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST: 1129172276,
    WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS: 1144187586,
    WIRE_TYPE_STD_MSGS_MSG_STRING: 1195749121,
    WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER: 1215259315,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST: 1231454909,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO: 1255583339,
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: 1264000006,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST: 1281697475,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE: 1433127574,
    WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA: 1471549179,
    WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE: 1490444202,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA: 1500866717,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: 1505041768,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE: 1511014142,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST: 1535021743,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE: 1541351402,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE: 1619176545,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: 1666071670,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU: 1719955074,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST: 1796012017,
    WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER: 1854586807,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE: 1916496670,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: 1939916691,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST: 1991924562,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE: 2008906820,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY: 2055449551,
    WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT: 2078619638,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST: 2174867189,
    WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT: 2202565801,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST: 2250876200,
    WIRE_TYPE_AIMDK_MSGS_MSG_PATH: 2276519290,
    WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL: 2338832216,
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: 2356305858,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST: 2360957751,
    WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER: 2385040157,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND: 2400132796,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE: 2408898420,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: 2430634955,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE: 2443046388,
    WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT: 2468348579,
    WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER: 2542151319,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE: 2549948024,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST: 2615930930,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST: 2631304329,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST: 2661607062,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION: 2664722207,
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST: 2688115674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE: 2771569568,
    WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE: 2782404985,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST: 2799952767,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST: 2810698406,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE: 2820382046,
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: 2849356969,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST: 2940996771,
    WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION: 2986673378,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE: 3049146615,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE: 3053830960,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE: 3065066612,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST: 3072700052,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY: 3098650221,
    WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE: 3124937206,
    WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST: 3172073970,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST: 3173321840,
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST: 3293174382,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST: 3351576344,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE: 3364410748,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE: 3385115211,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE: 3425194979,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: 3512663715,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE: 3515973165,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: 3525738587,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE: 3528953586,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST: 3549054894,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE: 3579081571,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D: 3590124308,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE: 3602996008,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES: 3612583815,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: 3617021779,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA: 3651527387,
    WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE: 3835341712,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST: 3848593751,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE: 3876479885,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA: 3918444229,
    WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE: 3921713298,
    WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS: 3927029944,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK: 3933543948,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE: 3968781137,
    WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE: 3995007133,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY: 4010840554,
    WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND: 4083234805,
    WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND: 4090886800,
    WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE: 4137658290,
    WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE: 4199916347,
    WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE: 4207122938,
    WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE: 4228398433,
    WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST: 4271663983,
    WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS: 4286400681,
});

export const OfficialConstants = Object.freeze({
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT: 5,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH: 6,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET: 3,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW: 4,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE: 1,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST: 9,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE: 2,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH: 8,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED: 0,
    CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS: 7,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN: 1,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END: 3,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE: 0,
    CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING: 2,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED: 3,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED: 300,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE: 2,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID: 5,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL: 6,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY: 100,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING: 200,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING: 400,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS: 1,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT: 4,
    CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN: 0,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING: 1,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE: 3,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT: 4,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE: 0,
    CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN: 2,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED: 3,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE: 0,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING: 2,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START: 1,
    CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED: 4,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW: 2,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR: 255,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS: 3,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS: 1,
    CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE: 0,
    CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS: 2006,
    CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT: 2002,
    CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT: 3,
    CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS: 2008,
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT: 100,
    CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE: 101,
    CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT: 2004,
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT: 300,
    CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP: 302,
    CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT: 1,
    CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT: 301,
    CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT: 2000,
    CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP: 2,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL: 201,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT: 200,
    CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT: 2005,
    CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER: 400,
    CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT: 4,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE: 0,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING: 100,
    CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION: 200,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD: 4,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND: 1,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE: 0,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND: 2,
    CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST: 8,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD: 1001,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE: 1003,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE: 2002,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE: 2001,
    CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY: 1002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND: 1008,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST: 1009,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND: 1004,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP: 3015,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1: 3013,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2: 3014,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS: 3012,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW: 3001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER: 3011,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE: 3010,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX: 3009,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG: 3008,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE: 3007,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE: 3002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE: 3018,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE: 3019,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD: 3006,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK: 3016,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART: 3004,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE: 3003,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD: 4001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND: 1001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE: 1013,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND: 1003,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD: 4002,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND: 2001,
    CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND: 1002,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED: 0,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING: 1,
    CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED: 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE: 1,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES: 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED: 0,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED: 0,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL: 2,
    CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE: 1,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK: 4,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE: 5,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL: 0,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE: 2,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY: 1,
    CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK: 3,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE: 1,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE: 4,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE: 6,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE: 5,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE: 3,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH: 2,
    CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN: 0,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1: 1,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6: 6,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4: 4,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10: 10,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2: 2,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7: 7,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN: 0,
    CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8: 8,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL: 70,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE: 150,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE: 200,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY: 180,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1: 60,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE: 220,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE: 40,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE: 130,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE: 210,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY: 190,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1: 100,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2: 101,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY: 90,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN: 50,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD: 110,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS: 160,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK: 140,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY: 80,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY: 120,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING: 170,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK: 1,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1: 10,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2: 11,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1: 30,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2: 31,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3: 32,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4: 33,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME: 20,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP: 2,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE: 1,
    CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN: 0,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP: 2,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE: 1,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP: 2,
    CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE: 1,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH: 1,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT: 0,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH: 2,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW: 3,
    CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX: 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: 7,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: 3,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: 5,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: 6,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: 2,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
    "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource", "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction",
    "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01]);
const _OBS_REQS = [[1, 0], [2, 0], [3, 0], [4, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.position = init.position !== undefined ? init.position : 0.5;
        this.velocity = init.velocity !== undefined ? init.velocity : -0.25;
        this.effort = init.effort !== undefined ? init.effort : 1.75;
        this.error_code = init.error_code !== undefined ? init.error_code : 257;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.position = res[0];
        rec.velocity = res[1];
        rec.effort = res[2];
        rec.error_code = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [20, true];
        view.setFloat64(pos0, this.position, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [28, true];
        view.setFloat64(pos1, this.velocity, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [36, true];
        view.setFloat64(pos2, this.effort, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [44, true];
        view.setUint16(pos3, this.error_code, le3);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["agibot.cdr.encode", "agibot.cdr.decode", "agibot.feedback.submit", "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["agibot.version"](); }
    profile() { return 0; }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("agibot.cdr.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("agibot.cdr.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("agibot.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("agibot.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("agibot.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("agibot.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 32;
export const DOMAIN_CONTROL_HZ = 500;
export const DomainEnums = Object.freeze({
    AIMDK_ACTION_IDLE: 0,
    AIMDK_ACTION_JOINT_CONTROL: 1,
    AIMDK_ACTION_WHOLE_BODY: 2,
    AIMDK_HAND_OMNI: 1,
    AIMDK_AUDIO_DUPLEX: 2,
    AIMDK_POWER_ACTIVE: 1,
    AIMDK_SAFETY_OK: 0,
    AIMDK_SAFETY_ESTOP: 3,
});

export class AimdkLifecycleCmd {
    constructor(init = {}) {
        this.actionModeCode = init.actionModeCode !== undefined ? init.actionModeCode : 2;
        this.powerDomainIdx = init.powerDomainIdx !== undefined ? init.powerDomainIdx : 1;
        this.enableMotionBit = init.enableMotionBit !== undefined ? init.enableMotionBit : 1;
        this.headFollowBit = init.headFollowBit !== undefined ? init.headFollowBit : 1;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 100;
    }
    static sample() { return new AimdkLifecycleCmd(); }
    validate() {
        if (!Number.isInteger(this.actionModeCode) || this.actionModeCode < 0 || this.actionModeCode > 8) return false;
        if (!Number.isInteger(this.powerDomainIdx) || this.powerDomainIdx < 0 || this.powerDomainIdx > 7) return false;
        if (!Number.isInteger(this.enableMotionBit) || this.enableMotionBit < 0 || this.enableMotionBit > 1) return false;
        if (!Number.isInteger(this.headFollowBit) || this.headFollowBit < 0 || this.headFollowBit > 1) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 10 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 2; out[2] = 82; out[3] = 87;
        const v0 = this.actionModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.powerDomainIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.enableMotionBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.headFollowBit | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992257) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 8) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 7) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 10 || v4 > 5000) return null;
        const r = Object.create(AimdkLifecycleCmd.prototype);
        r.actionModeCode = v0;
        r.powerDomainIdx = v1;
        r.enableMotionBit = v2;
        r.headFollowBit = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class AimdkWholeBodyJointCmd {
    constructor(init = {}) {
        this.limbGroupIdx = init.limbGroupIdx !== undefined ? init.limbGroupIdx : 1;
        this.jointSlotIdx = init.jointSlotIdx !== undefined ? init.jointSlotIdx : 6;
        this.posTargetMrad = init.posTargetMrad !== undefined ? init.posTargetMrad : 520;
        this.velLimitMradS = init.velLimitMradS !== undefined ? init.velLimitMradS : 1200;
        this.effortLimitMnm = init.effortLimitMnm !== undefined ? init.effortLimitMnm : 22000;
    }
    static sample() { return new AimdkWholeBodyJointCmd(); }
    validate() {
        if (!Number.isInteger(this.limbGroupIdx) || this.limbGroupIdx < 0 || this.limbGroupIdx > 5) return false;
        if (!Number.isInteger(this.jointSlotIdx) || this.jointSlotIdx < 0 || this.jointSlotIdx > 31) return false;
        if (!Number.isInteger(this.posTargetMrad) || this.posTargetMrad < -3142 || this.posTargetMrad > 3142) return false;
        if (!Number.isInteger(this.velLimitMradS) || this.velLimitMradS < -6000 || this.velLimitMradS > 6000) return false;
        if (!Number.isInteger(this.effortLimitMnm) || this.effortLimitMnm < -150000 || this.effortLimitMnm > 150000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 2; out[2] = 82; out[3] = 87;
        const v0 = this.limbGroupIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.jointSlotIdx | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.posTargetMrad | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.velLimitMradS | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.effortLimitMnm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992258) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 31) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -3142 || v2 > 3142) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -6000 || v3 > 6000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -150000 || v4 > 150000) return null;
        const r = Object.create(AimdkWholeBodyJointCmd.prototype);
        r.limbGroupIdx = v0;
        r.jointSlotIdx = v1;
        r.posTargetMrad = v2;
        r.velLimitMradS = v3;
        r.effortLimitMnm = v4;
        return r;
    }
}

export class AimdkDexHandCmd {
    constructor(init = {}) {
        this.handSideCode = init.handSideCode !== undefined ? init.handSideCode : 1;
        this.fingerMask = init.fingerMask !== undefined ? init.fingerMask : 31;
        this.closurePermille = init.closurePermille !== undefined ? init.closurePermille : 680;
        this.speedPermille = init.speedPermille !== undefined ? init.speedPermille : 450;
        this.tactileCapMn = init.tactileCapMn !== undefined ? init.tactileCapMn : 8000;
    }
    static sample() { return new AimdkDexHandCmd(); }
    validate() {
        if (!Number.isInteger(this.handSideCode) || this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (!Number.isInteger(this.fingerMask) || this.fingerMask < 0 || this.fingerMask > 31) return false;
        if (!Number.isInteger(this.closurePermille) || this.closurePermille < 0 || this.closurePermille > 1000) return false;
        if (!Number.isInteger(this.speedPermille) || this.speedPermille < 1 || this.speedPermille > 1000) return false;
        if (!Number.isInteger(this.tactileCapMn) || this.tactileCapMn < 100 || this.tactileCapMn > 25000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 2; out[2] = 82; out[3] = 87;
        const v0 = this.handSideCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.fingerMask | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.closurePermille | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.speedPermille | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.tactileCapMn | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992259) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 31) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 1000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 100 || v4 > 25000) return null;
        const r = Object.create(AimdkDexHandCmd.prototype);
        r.handSideCode = v0;
        r.fingerMask = v1;
        r.closurePermille = v2;
        r.speedPermille = v3;
        r.tactileCapMn = v4;
        return r;
    }
}

export class AimdkSystemTelemetry {
    constructor(init = {}) {
        this.systemStateCode = init.systemStateCode !== undefined ? init.systemStateCode : 2;
        this.activeDofCnt = init.activeDofCnt !== undefined ? init.activeDofCnt : 32;
        this.packVoltageMv = init.packVoltageMv !== undefined ? init.packVoltageMv : 48200;
        this.jointPosMrad = init.jointPosMrad !== undefined ? init.jointPosMrad : 515;
        this.safetyFaultMask = init.safetyFaultMask !== undefined ? init.safetyFaultMask : 0;
    }
    static sample() { return new AimdkSystemTelemetry(); }
    validate() {
        if (!Number.isInteger(this.systemStateCode) || this.systemStateCode < 0 || this.systemStateCode > 8) return false;
        if (!Number.isInteger(this.activeDofCnt) || this.activeDofCnt < 1 || this.activeDofCnt > 32) return false;
        if (!Number.isInteger(this.packVoltageMv) || this.packVoltageMv < 36000 || this.packVoltageMv > 58800) return false;
        if (!Number.isInteger(this.jointPosMrad) || this.jointPosMrad < -3142 || this.jointPosMrad > 3142) return false;
        if (!Number.isInteger(this.safetyFaultMask) || this.safetyFaultMask < 0 || this.safetyFaultMask > 255) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 2; out[2] = 82; out[3] = 87;
        const v0 = this.systemStateCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.activeDofCnt | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.packVoltageMv | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.jointPosMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.safetyFaultMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464992260) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 8) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 32) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 36000 || v2 > 58800) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -3142 || v3 > 3142) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 255) return null;
        const r = Object.create(AimdkSystemTelemetry.prototype);
        r.systemStateCode = v0;
        r.activeDofCnt = v1;
        r.packVoltageMv = v2;
        r.jointPosMrad = v3;
        r.safetyFaultMask = v4;
        return r;
    }
}

export class AimdkLifecycleClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    transitionMcAction(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AimdkWholeBodyMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    publishWholeBodyJoints(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AimdkDexHandEffectorClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setDexHandGrasp(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class AimdkSystemTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    decodeSystemTelemetry(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 38;
export const MUJOCO_NV = 37;
export const MUJOCO_NU = 31;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
];
const NATIVE_GROUP_CHUNKS = [
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
