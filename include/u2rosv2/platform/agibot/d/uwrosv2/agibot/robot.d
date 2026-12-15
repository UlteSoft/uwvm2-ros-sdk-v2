module uwrosv2.agibot.robot;
public import uwrosv2.agibot.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1";
enum uint DEFAULT_VERSION = 65536u;
enum uint DEFAULT_PROFILE_ID = 0u;
enum bool HAS_PROFILE = false;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 133;
enum size_t PROFILE_COUNT = 5;
enum size_t OFFICIAL_RECORD_COUNT = 133;
enum size_t OFFICIAL_CONSTANT_COUNT = 176;
enum size_t ROUTE_COUNT = 358;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 200;
enum size_t COMMAND_ROUTE_COUNT = 158;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 18;
enum uint PROFILE_N_0_8_1 = 2049u;
enum uint PROFILE_N_0_8_2 = 2050u;
enum uint PROFILE_N_0_9_0 = 2304u;
enum uint PROFILE_N_1_0_0 = 65536u;
enum uint PROFILE_N_1_1_0 = 65792u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_REGION = 29535449u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE = 59207127u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE = 71421425u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE = 75493749u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE = 79372236u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE = 140454523u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION = 199554265u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE = 204132558u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE = 209411637u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE = 227481519u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST = 244023954u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST = 299800460u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE = 302389566u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST = 524795941u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE = 534944956u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE = 538721688u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT = 567892440u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST = 646080136u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY = 650602102u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE = 657390085u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE = 704737534u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE = 717098532u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE = 822121622u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE = 917867841u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION = 954120620u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO = 975053605u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY = 1023290089u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST = 1124432708u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST = 1129172276u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS = 1144187586u;
enum uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER = 1215259315u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST = 1231454909u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO = 1255583339u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST = 1281697475u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE = 1433127574u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA = 1471549179u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE = 1490444202u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA = 1500866717u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE = 1511014142u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST = 1535021743u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE = 1541351402u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE = 1619176545u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST = 1796012017u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER = 1854586807u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE = 1916496670u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST = 1991924562u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE = 2008906820u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY = 2055449551u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT = 2078619638u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST = 2174867189u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT = 2202565801u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST = 2250876200u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PATH = 2276519290u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL = 2338832216u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST = 2360957751u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER = 2385040157u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND = 2400132796u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE = 2408898420u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE = 2443046388u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT = 2468348579u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER = 2542151319u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE = 2549948024u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST = 2615930930u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST = 2631304329u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST = 2661607062u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION = 2664722207u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST = 2688115674u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE = 2771569568u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE = 2782404985u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST = 2799952767u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST = 2810698406u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE = 2820382046u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST = 2940996771u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION = 2986673378u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE = 3049146615u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE = 3053830960u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE = 3065066612u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST = 3072700052u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY = 3098650221u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE = 3124937206u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST = 3172073970u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST = 3173321840u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST = 3293174382u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST = 3351576344u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE = 3364410748u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE = 3385115211u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE = 3425194979u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE = 3515973165u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE = 3528953586u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST = 3549054894u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE = 3579081571u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D = 3590124308u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE = 3602996008u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES = 3612583815u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA = 3651527387u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE = 3835341712u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST = 3848593751u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE = 3876479885u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA = 3918444229u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE = 3921713298u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS = 3927029944u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK = 3933543948u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE = 3968781137u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE = 3995007133u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY = 4010840554u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND = 4083234805u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND = 4090886800u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE = 4137658290u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE = 4199916347u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE = 4207122938u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE = 4228398433u;
enum uint WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST = 4271663983u;
enum uint WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS = 4286400681u;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT = 5;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH = 6;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET = 3;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW = 4;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE = 1;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST = 9;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE = 2;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH = 8;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED = 0;
enum int CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS = 7;
enum int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN = 1;
enum int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END = 3;
enum int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE = 0;
enum int CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING = 2;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED = 3;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED = 300;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE = 2;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID = 5;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL = 6;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY = 100;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING = 200;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING = 400;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS = 1;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT = 4;
enum int CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN = 0;
enum int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING = 1;
enum int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE = 3;
enum int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT = 4;
enum int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE = 0;
enum int CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN = 2;
enum int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED = 3;
enum int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE = 0;
enum int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING = 2;
enum int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START = 1;
enum int CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED = 4;
enum int CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW = 2;
enum int CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR = 255;
enum int CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS = 3;
enum int CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS = 1;
enum int CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE = 0;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS = 2006;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT = 2002;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT = 3;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS = 2008;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT = 100;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE = 101;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT = 2004;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT = 300;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP = 302;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT = 1;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT = 301;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT = 2000;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP = 2;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL = 201;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT = 200;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT = 2005;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER = 400;
enum int CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT = 4;
enum int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE = 0;
enum int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING = 100;
enum int CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION = 200;
enum int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD = 4;
enum int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND = 1;
enum int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE = 0;
enum int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND = 2;
enum int CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST = 8;
enum int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD = 1001;
enum int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE = 1003;
enum int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE = 2002;
enum int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE = 2001;
enum int CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY = 1002;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND = 1008;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST = 1009;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND = 1004;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP = 3015;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1 = 3013;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2 = 3014;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS = 3012;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW = 3001;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER = 3011;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE = 3010;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX = 3009;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG = 3008;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE = 3007;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE = 3002;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE = 3018;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE = 3019;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD = 3006;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK = 3016;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART = 3004;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE = 3003;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD = 4001;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND = 1001;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE = 1013;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND = 1003;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD = 4002;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND = 2001;
enum int CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND = 1002;
enum int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED = 0;
enum int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING = 1;
enum int CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED = 2;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE = 1;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES = 2;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED = 0;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED = 0;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL = 2;
enum int CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE = 1;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK = 4;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE = 5;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL = 0;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE = 2;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY = 1;
enum int CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK = 3;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE = 1;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE = 4;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE = 6;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE = 5;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE = 3;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH = 2;
enum int CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN = 0;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1 = 1;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6 = 6;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4 = 4;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10 = 10;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2 = 2;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7 = 7;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN = 0;
enum int CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8 = 8;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL = 70;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE = 150;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE = 200;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY = 180;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1 = 60;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE = 220;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE = 40;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE = 130;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE = 210;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY = 190;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1 = 100;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2 = 101;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY = 90;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN = 50;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD = 110;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS = 160;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK = 140;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY = 80;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY = 120;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING = 170;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK = 1;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1 = 10;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2 = 11;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1 = 30;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2 = 31;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3 = 32;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4 = 33;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME = 20;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP = 2;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE = 1;
enum int CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN = 0;
enum int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP = 2;
enum int CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE = 1;
enum int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP = 2;
enum int CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE = 1;
enum int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH = 1;
enum int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT = 0;
enum int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH = 2;
enum int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW = 3;
enum int CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX = 4;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,",
        ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,",
        ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,"
    ];
    static immutable string[1] cmd = [
        ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_agibot_version();
    uint uwrosv2_d_plat_agibot_profile();
    uint uwrosv2_d_plat_agibot_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_agibot_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_agibot_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_agibot_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_agibot_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_agibot_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[2048] wire;
    private size_t[4] positions;
    private size_t wireSize;
    double position;
    double velocity;
    double effort;
    ushort error_code;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.position = 0.5;
        rec.velocity = -0.25;
        rec.effort = 1.75;
        rec.error_code = 257;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_position(data, rec.position, &rec.positions[0])) return false;
        if (!read_velocity(data, rec.velocity, &rec.positions[1])) return false;
        if (!read_effort(data, rec.effort, &rec.positions[2])) return false;
        if (!read_error_code(data, rec.error_code, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 20;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = position; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at0 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at0 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at0 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at0 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+7-k]; outBuf[at0+7-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 28;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = velocity; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at1 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at1 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at1 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at1 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+7-k]; outBuf[at1+7-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 36;
        {
            union U64D { double d; ulong u; } U64D cv; cv.d = effort; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at2 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at2 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at2 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at2 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 4) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+7-k]; outBuf[at2+7-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 44;
        {
            ulong rawB = cast(ulong)error_code;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 1) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+1-k]; outBuf[at3+1-k] = t;
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_agibot_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_agibot_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_agibot_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[2048] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 32;
enum uint DOMAIN_CONTROL_HZ = 500u;
enum int AIMDK_ACTION_IDLE = 0;
enum int AIMDK_ACTION_JOINT_CONTROL = 1;
enum int AIMDK_ACTION_WHOLE_BODY = 2;
enum int AIMDK_HAND_OMNI = 1;
enum int AIMDK_AUDIO_DUPLEX = 2;
enum int AIMDK_POWER_ACTIVE = 1;
enum int AIMDK_SAFETY_OK = 0;
enum int AIMDK_SAFETY_ESTOP = 3;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct AimdkLifecycleCmd {
    enum int MAGIC = 1464992257;
    int actionModeCode;
    int powerDomainIdx;
    int enableMotionBit;
    int headFollowBit;
    int watchdogMs;
    @nogc nothrow static AimdkLifecycleCmd sample() {
        AimdkLifecycleCmd r;
        r.actionModeCode = 2;
        r.powerDomainIdx = 1;
        r.enableMotionBit = 1;
        r.headFollowBit = 1;
        r.watchdogMs = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (actionModeCode < 0 || actionModeCode > 8) return false;
        if (powerDomainIdx < 0 || powerDomainIdx > 7) return false;
        if (enableMotionBit < 0 || enableMotionBit > 1) return false;
        if (headFollowBit < 0 || headFollowBit > 1) return false;
        if (watchdogMs < 10 || watchdogMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, actionModeCode);
        wrosWriteI32Le(outBuf, 8, powerDomainIdx);
        wrosWriteI32Le(outBuf, 12, enableMotionBit);
        wrosWriteI32Le(outBuf, 16, headFollowBit);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AimdkLifecycleCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.actionModeCode = wrosReadI32Le(data, 4);
        outRec.powerDomainIdx = wrosReadI32Le(data, 8);
        outRec.enableMotionBit = wrosReadI32Le(data, 12);
        outRec.headFollowBit = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AimdkWholeBodyJointCmd {
    enum int MAGIC = 1464992258;
    int limbGroupIdx;
    int jointSlotIdx;
    int posTargetMrad;
    int velLimitMradS;
    int effortLimitMnm;
    @nogc nothrow static AimdkWholeBodyJointCmd sample() {
        AimdkWholeBodyJointCmd r;
        r.limbGroupIdx = 1;
        r.jointSlotIdx = 6;
        r.posTargetMrad = 520;
        r.velLimitMradS = 1200;
        r.effortLimitMnm = 22000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (limbGroupIdx < 0 || limbGroupIdx > 5) return false;
        if (jointSlotIdx < 0 || jointSlotIdx > 31) return false;
        if (posTargetMrad < -3142 || posTargetMrad > 3142) return false;
        if (velLimitMradS < -6000 || velLimitMradS > 6000) return false;
        if (effortLimitMnm < -150000 || effortLimitMnm > 150000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, limbGroupIdx);
        wrosWriteI32Le(outBuf, 8, jointSlotIdx);
        wrosWriteI32Le(outBuf, 12, posTargetMrad);
        wrosWriteI32Le(outBuf, 16, velLimitMradS);
        wrosWriteI32Le(outBuf, 20, effortLimitMnm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AimdkWholeBodyJointCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.limbGroupIdx = wrosReadI32Le(data, 4);
        outRec.jointSlotIdx = wrosReadI32Le(data, 8);
        outRec.posTargetMrad = wrosReadI32Le(data, 12);
        outRec.velLimitMradS = wrosReadI32Le(data, 16);
        outRec.effortLimitMnm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AimdkDexHandCmd {
    enum int MAGIC = 1464992259;
    int handSideCode;
    int fingerMask;
    int closurePermille;
    int speedPermille;
    int tactileCapMn;
    @nogc nothrow static AimdkDexHandCmd sample() {
        AimdkDexHandCmd r;
        r.handSideCode = 1;
        r.fingerMask = 31;
        r.closurePermille = 680;
        r.speedPermille = 450;
        r.tactileCapMn = 8000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (handSideCode < 0 || handSideCode > 1) return false;
        if (fingerMask < 0 || fingerMask > 31) return false;
        if (closurePermille < 0 || closurePermille > 1000) return false;
        if (speedPermille < 1 || speedPermille > 1000) return false;
        if (tactileCapMn < 100 || tactileCapMn > 25000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, handSideCode);
        wrosWriteI32Le(outBuf, 8, fingerMask);
        wrosWriteI32Le(outBuf, 12, closurePermille);
        wrosWriteI32Le(outBuf, 16, speedPermille);
        wrosWriteI32Le(outBuf, 20, tactileCapMn);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AimdkDexHandCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.handSideCode = wrosReadI32Le(data, 4);
        outRec.fingerMask = wrosReadI32Le(data, 8);
        outRec.closurePermille = wrosReadI32Le(data, 12);
        outRec.speedPermille = wrosReadI32Le(data, 16);
        outRec.tactileCapMn = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AimdkSystemTelemetry {
    enum int MAGIC = 1464992260;
    int systemStateCode;
    int activeDofCnt;
    int packVoltageMv;
    int jointPosMrad;
    int safetyFaultMask;
    @nogc nothrow static AimdkSystemTelemetry sample() {
        AimdkSystemTelemetry r;
        r.systemStateCode = 2;
        r.activeDofCnt = 32;
        r.packVoltageMv = 48200;
        r.jointPosMrad = 515;
        r.safetyFaultMask = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (systemStateCode < 0 || systemStateCode > 8) return false;
        if (activeDofCnt < 1 || activeDofCnt > 32) return false;
        if (packVoltageMv < 36000 || packVoltageMv > 58800) return false;
        if (jointPosMrad < -3142 || jointPosMrad > 3142) return false;
        if (safetyFaultMask < 0 || safetyFaultMask > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, systemStateCode);
        wrosWriteI32Le(outBuf, 8, activeDofCnt);
        wrosWriteI32Le(outBuf, 12, packVoltageMv);
        wrosWriteI32Le(outBuf, 16, jointPosMrad);
        wrosWriteI32Le(outBuf, 20, safetyFaultMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out AimdkSystemTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.systemStateCode = wrosReadI32Le(data, 4);
        outRec.activeDofCnt = wrosReadI32Le(data, 8);
        outRec.packVoltageMv = wrosReadI32Le(data, 12);
        outRec.jointPosMrad = wrosReadI32Le(data, 16);
        outRec.safetyFaultMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct AimdkLifecycleClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint transitionMcAction(ref const AimdkLifecycleCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AimdkWholeBodyMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint publishWholeBodyJoints(ref const AimdkWholeBodyJointCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AimdkDexHandEffectorClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setDexHandGrasp(ref const AimdkDexHandCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct AimdkSystemTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeSystemTelemetry(ref const AimdkSystemTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "left_hip_pitch_joint";
enum string MUJOCO_ACTUATOR = "motor_left_hip_pitch_joint";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 38;
enum size_t MUJOCO_NV = 37;
enum size_t MUJOCO_NU = 31;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
