package u2rosv2.platform.agibot;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for agibot. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1";
    public static final int DEFAULT_VERSION = (int)(65536L);
    public static final int DEFAULT_PROFILE_ID = (int)(0L);
    public static final boolean HAS_PROFILE = false;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 5;
    public static final int WIRE_TYPE_COUNT = 133;
    public static final int OFFICIAL_RECORD_COUNT = 133;
    public static final int OFFICIAL_CONSTANT_COUNT = 176;
    public static final int ROUTE_COUNT = 358;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 200;
    public static final int COMMAND_ROUTE_COUNT = 158;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 18;
    public static final int PROFILE_N_0_8_1 = (int)(2049L);
    public static final int PROFILE_N_0_8_2 = (int)(2050L);
    public static final int PROFILE_N_0_9_0 = (int)(2304L);
    public static final int PROFILE_N_1_0_0 = (int)(65536L);
    public static final int PROFILE_N_1_1_0 = (int)(65792L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_REGION = (int)(29535449L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = (int)(59207127L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = (int)(71421425L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = (int)(75493749L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = (int)(79372236L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = (int)(140454523L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = (int)(199554265L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = (int)(204132558L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = (int)(209411637L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = (int)(227481519L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = (int)(232456162L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = (int)(244023954L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = (int)(299800460L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = (int)(302389566L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = (int)(524795941L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = (int)(534944956L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = (int)(538721688L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = (int)(567892440L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = (int)(646080136L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = (int)(650602102L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = (int)(657390085L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = (int)(704737534L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = (int)(717098532L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = (int)(822121622L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = (int)(917867841L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = (int)(954120620L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = (int)(975053605L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = (int)(1023290089L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = (int)(1124432708L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = (int)(1129172276L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = (int)(1144187586L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_STRING = (int)(1195749121L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = (int)(1215259315L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = (int)(1231454909L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = (int)(1255583339L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = (int)(1264000006L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = (int)(1281697475L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = (int)(1433127574L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = (int)(1471549179L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = (int)(1490444202L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = (int)(1500866717L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = (int)(1505041768L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = (int)(1511014142L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = (int)(1535021743L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = (int)(1541351402L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = (int)(1619176545L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = (int)(1666071670L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMU = (int)(1719955074L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = (int)(1796012017L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = (int)(1854586807L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = (int)(1916496670L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = (int)(1939916691L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = (int)(1991924562L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = (int)(2008906820L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = (int)(2055449551L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = (int)(2078619638L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = (int)(2174867189L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = (int)(2202565801L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = (int)(2250876200L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PATH = (int)(2276519290L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = (int)(2338832216L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = (int)(2356305858L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = (int)(2360957751L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = (int)(2385040157L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = (int)(2400132796L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = (int)(2408898420L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = (int)(2430634955L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = (int)(2443046388L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = (int)(2468348579L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = (int)(2542151319L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = (int)(2549948024L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = (int)(2615930930L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = (int)(2631304329L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = (int)(2661607062L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = (int)(2664722207L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = (int)(2688115674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = (int)(2771569568L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = (int)(2782404985L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = (int)(2799952767L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = (int)(2810698406L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = (int)(2820382046L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = (int)(2849356969L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = (int)(2940996771L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = (int)(2986673378L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = (int)(3049146615L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = (int)(3053830960L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = (int)(3065066612L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = (int)(3072700052L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = (int)(3098650221L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = (int)(3124937206L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = (int)(3172073970L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = (int)(3173321840L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = (int)(3293174382L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = (int)(3351576344L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = (int)(3364410748L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = (int)(3385115211L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = (int)(3425194979L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = (int)(3512663715L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = (int)(3515973165L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = (int)(3525738587L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = (int)(3528953586L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = (int)(3549054894L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = (int)(3579081571L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = (int)(3590124308L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = (int)(3602996008L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = (int)(3612583815L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = (int)(3617021779L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = (int)(3651527387L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = (int)(3835341712L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = (int)(3848593751L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = (int)(3876479885L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = (int)(3918444229L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = (int)(3921713298L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = (int)(3927029944L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = (int)(3933543948L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = (int)(3968781137L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = (int)(3995007133L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = (int)(4010840554L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = (int)(4083234805L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = (int)(4090886800L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = (int)(4137658290L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = (int)(4199916347L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = (int)(4207122938L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = (int)(4228398433L);
    public static final int WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = (int)(4271663983L);
    public static final int WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = (int)(4286400681L);
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0;
    public static final int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7;
    public static final int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1;
    public static final int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3;
    public static final int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4;
    public static final int CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0;
    public static final int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1;
    public static final int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3;
    public static final int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4;
    public static final int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2;
    public static final int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3;
    public static final int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2;
    public static final int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1;
    public static final int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4;
    public static final int CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2;
    public static final int CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255;
    public static final int CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3;
    public static final int CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1;
    public static final int CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100;
    public static final int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200;
    public static final int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4;
    public static final int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1;
    public static final int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0;
    public static final int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2;
    public static final int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8;
    public static final int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001;
    public static final int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003;
    public static final int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002;
    public static final int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001;
    public static final int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001;
    public static final int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002;
    public static final int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0;
    public static final int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1;
    public static final int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2;
    public static final int CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1;
    public static final int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2;
    public static final int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0;
    public static final int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2;
    public static final int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1;
    public static final int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1;
    public static final int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0;
    public static final int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2;
    public static final int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3;
    public static final int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,";
            case 1: return ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,";
            case 2: return ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 3; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_agibot_version")
    public static native int rawVersion();
    public static int rawProfile() { return 0; }
    @Import(name = "wros_java_plat_agibot_cdr_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_agibot_cdr_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_agibot_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agibot_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agibot_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_agibot_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x66, (byte)0x72, (byte)0x61, (byte)0x6d, (byte)0x65, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xe0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xd0, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xfc, (byte)0x3f, (byte)0x01, (byte)0x01};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public double position;
        public double velocity;
        public double effort;
        public int error_code;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.position = 0.5;
            rec.velocity = -0.25;
            rec.effort = 1.75;
            rec.error_code = 257;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{1, 0, 2, 0, 3, 0, 4, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.position = Double.longBitsToDouble(bits[0]);
            rec.velocity = Double.longBitsToDouble(bits[1]);
            rec.effort = Double.longBitsToDouble(bits[2]);
            rec.error_code = (int)(bits[3] & 0xffffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 20 : positions[0];
            { long bw = Double.doubleToRawLongBits(this.position);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at0 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at0 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at0 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at0 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at0, b = at0 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at1 = wire == null ? 28 : positions[1];
            { long bw = Double.doubleToRawLongBits(this.velocity);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at1 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at1 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at1 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at1 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at1, b = at1 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at2 = wire == null ? 36 : positions[2];
            { long bw = Double.doubleToRawLongBits(this.effort);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at2 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at2 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at2 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at2 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at2, b = at2 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at3 = wire == null ? 44 : positions[3];
            { long bw = ((long)this.error_code);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at3, b = at3 + 1; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 32;
    public static final int DOMAIN_CONTROL_HZ = 500;
    public static final int AIMDK_ACTION_IDLE = 0;
    public static final int AIMDK_ACTION_JOINT_CONTROL = 1;
    public static final int AIMDK_ACTION_WHOLE_BODY = 2;
    public static final int AIMDK_HAND_OMNI = 1;
    public static final int AIMDK_AUDIO_DUPLEX = 2;
    public static final int AIMDK_POWER_ACTIVE = 1;
    public static final int AIMDK_SAFETY_OK = 0;
    public static final int AIMDK_SAFETY_ESTOP = 3;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class AimdkLifecycleCmd {
        public static final int MAGIC = 1464992257;
        public int actionModeCode;
        public int powerDomainIdx;
        public int enableMotionBit;
        public int headFollowBit;
        public int watchdogMs;
        public AimdkLifecycleCmd() {
            this.actionModeCode = 2;
            this.powerDomainIdx = 1;
            this.enableMotionBit = 1;
            this.headFollowBit = 1;
            this.watchdogMs = 100;
        }
        public static AimdkLifecycleCmd sample() { return new AimdkLifecycleCmd(); }
        public boolean validate() {
            if (this.actionModeCode < 0 || this.actionModeCode > 8) return false;
            if (this.powerDomainIdx < 0 || this.powerDomainIdx > 7) return false;
            if (this.enableMotionBit < 0 || this.enableMotionBit > 1) return false;
            if (this.headFollowBit < 0 || this.headFollowBit > 1) return false;
            if (this.watchdogMs < 10 || this.watchdogMs > 5000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.actionModeCode);
            writeI32Le(out, 8, this.powerDomainIdx);
            writeI32Le(out, 12, this.enableMotionBit);
            writeI32Le(out, 16, this.headFollowBit);
            writeI32Le(out, 20, this.watchdogMs);
            return 24;
        }
        public static AimdkLifecycleCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AimdkLifecycleCmd r = new AimdkLifecycleCmd();
            r.actionModeCode = readI32Le(data, 4);
            r.powerDomainIdx = readI32Le(data, 8);
            r.enableMotionBit = readI32Le(data, 12);
            r.headFollowBit = readI32Le(data, 16);
            r.watchdogMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AimdkWholeBodyJointCmd {
        public static final int MAGIC = 1464992258;
        public int limbGroupIdx;
        public int jointSlotIdx;
        public int posTargetMrad;
        public int velLimitMradS;
        public int effortLimitMnm;
        public AimdkWholeBodyJointCmd() {
            this.limbGroupIdx = 1;
            this.jointSlotIdx = 6;
            this.posTargetMrad = 520;
            this.velLimitMradS = 1200;
            this.effortLimitMnm = 22000;
        }
        public static AimdkWholeBodyJointCmd sample() { return new AimdkWholeBodyJointCmd(); }
        public boolean validate() {
            if (this.limbGroupIdx < 0 || this.limbGroupIdx > 5) return false;
            if (this.jointSlotIdx < 0 || this.jointSlotIdx > 31) return false;
            if (this.posTargetMrad < -3142 || this.posTargetMrad > 3142) return false;
            if (this.velLimitMradS < -6000 || this.velLimitMradS > 6000) return false;
            if (this.effortLimitMnm < -150000 || this.effortLimitMnm > 150000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.limbGroupIdx);
            writeI32Le(out, 8, this.jointSlotIdx);
            writeI32Le(out, 12, this.posTargetMrad);
            writeI32Le(out, 16, this.velLimitMradS);
            writeI32Le(out, 20, this.effortLimitMnm);
            return 24;
        }
        public static AimdkWholeBodyJointCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AimdkWholeBodyJointCmd r = new AimdkWholeBodyJointCmd();
            r.limbGroupIdx = readI32Le(data, 4);
            r.jointSlotIdx = readI32Le(data, 8);
            r.posTargetMrad = readI32Le(data, 12);
            r.velLimitMradS = readI32Le(data, 16);
            r.effortLimitMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AimdkDexHandCmd {
        public static final int MAGIC = 1464992259;
        public int handSideCode;
        public int fingerMask;
        public int closurePermille;
        public int speedPermille;
        public int tactileCapMn;
        public AimdkDexHandCmd() {
            this.handSideCode = 1;
            this.fingerMask = 31;
            this.closurePermille = 680;
            this.speedPermille = 450;
            this.tactileCapMn = 8000;
        }
        public static AimdkDexHandCmd sample() { return new AimdkDexHandCmd(); }
        public boolean validate() {
            if (this.handSideCode < 0 || this.handSideCode > 1) return false;
            if (this.fingerMask < 0 || this.fingerMask > 31) return false;
            if (this.closurePermille < 0 || this.closurePermille > 1000) return false;
            if (this.speedPermille < 1 || this.speedPermille > 1000) return false;
            if (this.tactileCapMn < 100 || this.tactileCapMn > 25000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.handSideCode);
            writeI32Le(out, 8, this.fingerMask);
            writeI32Le(out, 12, this.closurePermille);
            writeI32Le(out, 16, this.speedPermille);
            writeI32Le(out, 20, this.tactileCapMn);
            return 24;
        }
        public static AimdkDexHandCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AimdkDexHandCmd r = new AimdkDexHandCmd();
            r.handSideCode = readI32Le(data, 4);
            r.fingerMask = readI32Le(data, 8);
            r.closurePermille = readI32Le(data, 12);
            r.speedPermille = readI32Le(data, 16);
            r.tactileCapMn = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AimdkSystemTelemetry {
        public static final int MAGIC = 1464992260;
        public int systemStateCode;
        public int activeDofCnt;
        public int packVoltageMv;
        public int jointPosMrad;
        public int safetyFaultMask;
        public AimdkSystemTelemetry() {
            this.systemStateCode = 2;
            this.activeDofCnt = 32;
            this.packVoltageMv = 48200;
            this.jointPosMrad = 515;
            this.safetyFaultMask = 0;
        }
        public static AimdkSystemTelemetry sample() { return new AimdkSystemTelemetry(); }
        public boolean validate() {
            if (this.systemStateCode < 0 || this.systemStateCode > 8) return false;
            if (this.activeDofCnt < 1 || this.activeDofCnt > 32) return false;
            if (this.packVoltageMv < 36000 || this.packVoltageMv > 58800) return false;
            if (this.jointPosMrad < -3142 || this.jointPosMrad > 3142) return false;
            if (this.safetyFaultMask < 0 || this.safetyFaultMask > 255) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.systemStateCode);
            writeI32Le(out, 8, this.activeDofCnt);
            writeI32Le(out, 12, this.packVoltageMv);
            writeI32Le(out, 16, this.jointPosMrad);
            writeI32Le(out, 20, this.safetyFaultMask);
            return 24;
        }
        public static AimdkSystemTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            AimdkSystemTelemetry r = new AimdkSystemTelemetry();
            r.systemStateCode = readI32Le(data, 4);
            r.activeDofCnt = readI32Le(data, 8);
            r.packVoltageMv = readI32Le(data, 12);
            r.jointPosMrad = readI32Le(data, 16);
            r.safetyFaultMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class AimdkLifecycleClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AimdkLifecycleClient(RobotClient client) { this.client = client; }
        public IoResult transitionMcActionIo(AimdkLifecycleCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int transitionMcAction(AimdkLifecycleCmd cmd, byte[] dst) {
            IoResult r = transitionMcActionIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AimdkWholeBodyMotionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AimdkWholeBodyMotionClient(RobotClient client) { this.client = client; }
        public IoResult publishWholeBodyJointsIo(AimdkWholeBodyJointCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int publishWholeBodyJoints(AimdkWholeBodyJointCmd cmd, byte[] dst) {
            IoResult r = publishWholeBodyJointsIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AimdkDexHandEffectorClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AimdkDexHandEffectorClient(RobotClient client) { this.client = client; }
        public IoResult setDexHandGraspIo(AimdkDexHandCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setDexHandGrasp(AimdkDexHandCmd cmd, byte[] dst) {
            IoResult r = setDexHandGraspIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class AimdkSystemTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public AimdkSystemTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeSystemTelemetryIo(AimdkSystemTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeSystemTelemetry(AimdkSystemTelemetry cmd, byte[] dst) {
            IoResult r = decodeSystemTelemetryIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 38;
    public static final int MUJOCO_NV = 37;
    public static final int MUJOCO_NU = 31;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
