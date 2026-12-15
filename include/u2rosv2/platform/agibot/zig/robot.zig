//! Complete agibot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.agibot.v1";
pub const default_version: u32 = 65536;
pub const default_profile_id: u32 = 0;
pub const has_profile: bool = false;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 133;
pub const profile_count: usize = 5;
pub const official_record_count: usize = 133;
pub const official_constant_count: usize = 176;
pub const route_count: usize = 358;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 200;
pub const command_route_count: usize = 158;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 18;

pub const profiles = struct {
    pub const PROFILE_N_0_8_1: u32 = 2049;
    pub const PROFILE_N_0_8_2: u32 = 2050;
    pub const PROFILE_N_0_9_0: u32 = 2304;
    pub const PROFILE_N_1_0_0: u32 = 65536;
    pub const PROFILE_N_1_1_0: u32 = 65792;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_REGION: u32 = 29535449;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE: u32 = 59207127;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE: u32 = 71421425;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE: u32 = 75493749;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE: u32 = 79372236;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE: u32 = 140454523;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION: u32 = 199554265;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE: u32 = 204132558;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE: u32 = 209411637;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE: u32 = 227481519;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST: u32 = 244023954;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST: u32 = 299800460;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE: u32 = 302389566;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST: u32 = 524795941;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE: u32 = 534944956;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE: u32 = 538721688;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT: u32 = 567892440;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST: u32 = 646080136;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY: u32 = 650602102;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE: u32 = 657390085;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE: u32 = 704737534;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE: u32 = 717098532;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE: u32 = 822121622;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE: u32 = 917867841;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION: u32 = 954120620;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO: u32 = 975053605;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY: u32 = 1023290089;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST: u32 = 1124432708;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST: u32 = 1129172276;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS: u32 = 1144187586;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER: u32 = 1215259315;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST: u32 = 1231454909;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO: u32 = 1255583339;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST: u32 = 1281697475;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE: u32 = 1433127574;
    pub const WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA: u32 = 1471549179;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE: u32 = 1490444202;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA: u32 = 1500866717;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE: u32 = 1511014142;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST: u32 = 1535021743;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE: u32 = 1541351402;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE: u32 = 1619176545;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST: u32 = 1796012017;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER: u32 = 1854586807;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE: u32 = 1916496670;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST: u32 = 1991924562;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE: u32 = 2008906820;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY: u32 = 2055449551;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT: u32 = 2078619638;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST: u32 = 2174867189;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT: u32 = 2202565801;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST: u32 = 2250876200;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PATH: u32 = 2276519290;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL: u32 = 2338832216;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST: u32 = 2360957751;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER: u32 = 2385040157;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND: u32 = 2400132796;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE: u32 = 2408898420;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE: u32 = 2443046388;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT: u32 = 2468348579;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER: u32 = 2542151319;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE: u32 = 2549948024;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST: u32 = 2615930930;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST: u32 = 2631304329;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST: u32 = 2661607062;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION: u32 = 2664722207;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST: u32 = 2688115674;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE: u32 = 2771569568;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE: u32 = 2782404985;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST: u32 = 2799952767;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST: u32 = 2810698406;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE: u32 = 2820382046;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST: u32 = 2940996771;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION: u32 = 2986673378;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE: u32 = 3049146615;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE: u32 = 3053830960;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE: u32 = 3065066612;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST: u32 = 3072700052;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY: u32 = 3098650221;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE: u32 = 3124937206;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST: u32 = 3172073970;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST: u32 = 3173321840;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST: u32 = 3293174382;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST: u32 = 3351576344;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE: u32 = 3364410748;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE: u32 = 3385115211;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE: u32 = 3425194979;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE: u32 = 3515973165;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE: u32 = 3528953586;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST: u32 = 3549054894;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE: u32 = 3579081571;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D: u32 = 3590124308;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE: u32 = 3602996008;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES: u32 = 3612583815;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA: u32 = 3651527387;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE: u32 = 3835341712;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST: u32 = 3848593751;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE: u32 = 3876479885;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA: u32 = 3918444229;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE: u32 = 3921713298;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS: u32 = 3927029944;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK: u32 = 3933543948;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE: u32 = 3968781137;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE: u32 = 3995007133;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY: u32 = 4010840554;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND: u32 = 4083234805;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND: u32 = 4090886800;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE: u32 = 4137658290;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE: u32 = 4199916347;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE: u32 = 4207122938;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE: u32 = 4228398433;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST: u32 = 4271663983;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS: u32 = 4286400681;
};

pub const official_constants = struct {
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT: i32 = 5;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH: i32 = 6;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST: i32 = 9;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH: i32 = 8;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS: i32 = 7;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED: i32 = 300;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID: i32 = 5;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL: i32 = 6;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY: i32 = 100;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING: i32 = 200;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING: i32 = 400;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR: i32 = 255;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS: i32 = 2006;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT: i32 = 2002;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS: i32 = 2008;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT: i32 = 100;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE: i32 = 101;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT: i32 = 2004;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT: i32 = 300;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP: i32 = 302;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT: i32 = 301;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT: i32 = 2000;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL: i32 = 201;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT: i32 = 200;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT: i32 = 2005;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER: i32 = 400;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING: i32 = 100;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION: i32 = 200;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST: i32 = 8;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD: i32 = 1001;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE: i32 = 1003;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE: i32 = 2002;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE: i32 = 2001;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY: i32 = 1002;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND: i32 = 1008;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST: i32 = 1009;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND: i32 = 1004;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP: i32 = 3015;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1: i32 = 3013;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2: i32 = 3014;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS: i32 = 3012;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW: i32 = 3001;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER: i32 = 3011;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE: i32 = 3010;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX: i32 = 3009;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG: i32 = 3008;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE: i32 = 3007;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE: i32 = 3002;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE: i32 = 3018;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE: i32 = 3019;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD: i32 = 3006;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK: i32 = 3016;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART: i32 = 3004;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE: i32 = 3003;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD: i32 = 4001;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND: i32 = 1001;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE: i32 = 1013;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND: i32 = 1003;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD: i32 = 4002;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND: i32 = 2001;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND: i32 = 1002;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE: i32 = 5;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE: i32 = 6;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE: i32 = 5;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE: i32 = 3;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1: i32 = 1;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6: i32 = 6;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4: i32 = 4;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10: i32 = 10;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2: i32 = 2;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7: i32 = 7;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN: i32 = 0;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8: i32 = 8;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL: i32 = 70;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE: i32 = 150;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE: i32 = 200;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY: i32 = 180;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1: i32 = 60;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE: i32 = 220;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE: i32 = 40;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE: i32 = 130;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE: i32 = 210;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY: i32 = 190;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1: i32 = 100;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2: i32 = 101;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY: i32 = 90;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN: i32 = 50;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD: i32 = 110;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS: i32 = 160;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK: i32 = 140;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY: i32 = 80;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY: i32 = 120;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING: i32 = 170;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK: i32 = 1;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1: i32 = 10;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2: i32 = 11;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1: i32 = 30;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2: i32 = 31;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3: i32 = 32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4: i32 = 33;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME: i32 = 20;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN: i32 = 0;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH: i32 = 1;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT: i32 = 0;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH: i32 = 2;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW: i32 = 3;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;
};

const official_record_chunks = [_][]const u8{
    ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,",
    ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,",
    ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,",
};
const route_chunks = [_][]const u8{
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
};
const feedback_route_chunks = [_][]const u8{
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,",
};
const command_route_chunks = [_][]const u8{
    ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"cdr.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"cdr.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"cdr.decode";
    pub const encode = @"cdr.encode";
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.agibot.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 0, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 8, .r = 1, .k = 0 }, .{ .w = 2, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [2048]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    position: f64,
    velocity: f64,
    effort: f64,
    error_code: u16,

    pub fn sample() ObservationRecord {
        return .{
            .position = 0.5,
            .velocity = -0.25,
            .effort = 1.75,
            .error_code = 257,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 1, 0 }, .{ 2, 0 }, .{ 3, 0 }, .{ 4, 0 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [2048]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .position = @as(f64, @bitCast(bits[0])),
            .velocity = @as(f64, @bitCast(bits[1])),
            .effort = @as(f64, @bitCast(bits[2])),
            .error_code = @as(u16, @truncate(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 20 else self.positions[0];
        if (at0 > frame.len or 8 > frame.len - at0) return null;
        std.mem.writeInt(u64, out[at0..][0..8], @bitCast(self.position), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at0..][0..8]);
        const at1: usize = if (self.wire_len == 0) 28 else self.positions[1];
        if (at1 > frame.len or 8 > frame.len - at1) return null;
        std.mem.writeInt(u64, out[at1..][0..8], @bitCast(self.velocity), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..8]);
        const at2: usize = if (self.wire_len == 0) 36 else self.positions[2];
        if (at2 > frame.len or 8 > frame.len - at2) return null;
        std.mem.writeInt(u64, out[at2..][0..8], @bitCast(self.effort), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..8]);
        const at3: usize = if (self.wire_len == 0) 44 else self.positions[3];
        if (at3 > frame.len or 2 > frame.len - at3) return null;
        std.mem.writeInt(u16, out[at3..][0..2], self.error_code, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at3..][0..2]);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return 0;
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [2048]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 32;
pub const domain_control_hz: u32 = 500;
pub const domain_enums = struct {
    pub const AIMDK_ACTION_IDLE: i32 = 0;
    pub const AIMDK_ACTION_JOINT_CONTROL: i32 = 1;
    pub const AIMDK_ACTION_WHOLE_BODY: i32 = 2;
    pub const AIMDK_HAND_OMNI: i32 = 1;
    pub const AIMDK_AUDIO_DUPLEX: i32 = 2;
    pub const AIMDK_POWER_ACTIVE: i32 = 1;
    pub const AIMDK_SAFETY_OK: i32 = 0;
    pub const AIMDK_SAFETY_ESTOP: i32 = 3;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const AimdkLifecycleCmd = struct {
    pub const magic: i32 = 1464992257;
    pub const wire_bytes: usize = 24;
    action_mode_code: i32,
    power_domain_idx: i32,
    enable_motion_bit: i32,
    head_follow_bit: i32,
    watchdog_ms: i32,

    pub fn sample() AimdkLifecycleCmd {
        return .{
            .action_mode_code = 2,
            .power_domain_idx = 1,
            .enable_motion_bit = 1,
            .head_follow_bit = 1,
            .watchdog_ms = 100,
        };
    }
    pub fn invalidSample() AimdkLifecycleCmd {
        return .{
            .action_mode_code = 99,
            .power_domain_idx = 1,
            .enable_motion_bit = 1,
            .head_follow_bit = 1,
            .watchdog_ms = 100,
        };
    }
    pub fn validate(self: AimdkLifecycleCmd) bool {
        if (self.action_mode_code < 0 or self.action_mode_code > 8) return false;
        if (self.power_domain_idx < 0 or self.power_domain_idx > 7) return false;
        if (self.enable_motion_bit < 0 or self.enable_motion_bit > 1) return false;
        if (self.head_follow_bit < 0 or self.head_follow_bit > 1) return false;
        if (self.watchdog_ms < 10 or self.watchdog_ms > 5000) return false;
        return true;
    }
    pub fn encode(self: AimdkLifecycleCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.action_mode_code);
        writeI32Le(out, 8, self.power_domain_idx);
        writeI32Le(out, 12, self.enable_motion_bit);
        writeI32Le(out, 16, self.head_follow_bit);
        writeI32Le(out, 20, self.watchdog_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?AimdkLifecycleCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = AimdkLifecycleCmd{
            .action_mode_code = readI32Le(data, 4),
            .power_domain_idx = readI32Le(data, 8),
            .enable_motion_bit = readI32Le(data, 12),
            .head_follow_bit = readI32Le(data, 16),
            .watchdog_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const AimdkWholeBodyJointCmd = struct {
    pub const magic: i32 = 1464992258;
    pub const wire_bytes: usize = 24;
    limb_group_idx: i32,
    joint_slot_idx: i32,
    pos_target_mrad: i32,
    vel_limit_mrad_s: i32,
    effort_limit_mnm: i32,

    pub fn sample() AimdkWholeBodyJointCmd {
        return .{
            .limb_group_idx = 1,
            .joint_slot_idx = 6,
            .pos_target_mrad = 520,
            .vel_limit_mrad_s = 1200,
            .effort_limit_mnm = 22000,
        };
    }
    pub fn invalidSample() AimdkWholeBodyJointCmd {
        return .{
            .limb_group_idx = 20,
            .joint_slot_idx = 6,
            .pos_target_mrad = 520,
            .vel_limit_mrad_s = 1200,
            .effort_limit_mnm = 22000,
        };
    }
    pub fn validate(self: AimdkWholeBodyJointCmd) bool {
        if (self.limb_group_idx < 0 or self.limb_group_idx > 5) return false;
        if (self.joint_slot_idx < 0 or self.joint_slot_idx > 31) return false;
        if (self.pos_target_mrad < -3142 or self.pos_target_mrad > 3142) return false;
        if (self.vel_limit_mrad_s < -6000 or self.vel_limit_mrad_s > 6000) return false;
        if (self.effort_limit_mnm < -150000 or self.effort_limit_mnm > 150000) return false;
        return true;
    }
    pub fn encode(self: AimdkWholeBodyJointCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.limb_group_idx);
        writeI32Le(out, 8, self.joint_slot_idx);
        writeI32Le(out, 12, self.pos_target_mrad);
        writeI32Le(out, 16, self.vel_limit_mrad_s);
        writeI32Le(out, 20, self.effort_limit_mnm);
        return 24;
    }
    pub fn decode(data: []const u8) ?AimdkWholeBodyJointCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = AimdkWholeBodyJointCmd{
            .limb_group_idx = readI32Le(data, 4),
            .joint_slot_idx = readI32Le(data, 8),
            .pos_target_mrad = readI32Le(data, 12),
            .vel_limit_mrad_s = readI32Le(data, 16),
            .effort_limit_mnm = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const AimdkDexHandCmd = struct {
    pub const magic: i32 = 1464992259;
    pub const wire_bytes: usize = 24;
    hand_side_code: i32,
    finger_mask: i32,
    closure_permille: i32,
    speed_permille: i32,
    tactile_cap_mn: i32,

    pub fn sample() AimdkDexHandCmd {
        return .{
            .hand_side_code = 1,
            .finger_mask = 31,
            .closure_permille = 680,
            .speed_permille = 450,
            .tactile_cap_mn = 8000,
        };
    }
    pub fn invalidSample() AimdkDexHandCmd {
        return .{
            .hand_side_code = 7,
            .finger_mask = 31,
            .closure_permille = 680,
            .speed_permille = 450,
            .tactile_cap_mn = 8000,
        };
    }
    pub fn validate(self: AimdkDexHandCmd) bool {
        if (self.hand_side_code < 0 or self.hand_side_code > 1) return false;
        if (self.finger_mask < 0 or self.finger_mask > 31) return false;
        if (self.closure_permille < 0 or self.closure_permille > 1000) return false;
        if (self.speed_permille < 1 or self.speed_permille > 1000) return false;
        if (self.tactile_cap_mn < 100 or self.tactile_cap_mn > 25000) return false;
        return true;
    }
    pub fn encode(self: AimdkDexHandCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.hand_side_code);
        writeI32Le(out, 8, self.finger_mask);
        writeI32Le(out, 12, self.closure_permille);
        writeI32Le(out, 16, self.speed_permille);
        writeI32Le(out, 20, self.tactile_cap_mn);
        return 24;
    }
    pub fn decode(data: []const u8) ?AimdkDexHandCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = AimdkDexHandCmd{
            .hand_side_code = readI32Le(data, 4),
            .finger_mask = readI32Le(data, 8),
            .closure_permille = readI32Le(data, 12),
            .speed_permille = readI32Le(data, 16),
            .tactile_cap_mn = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const AimdkSystemTelemetry = struct {
    pub const magic: i32 = 1464992260;
    pub const wire_bytes: usize = 24;
    system_state_code: i32,
    active_dof_cnt: i32,
    pack_voltage_mv: i32,
    joint_pos_mrad: i32,
    safety_fault_mask: i32,

    pub fn sample() AimdkSystemTelemetry {
        return .{
            .system_state_code = 2,
            .active_dof_cnt = 32,
            .pack_voltage_mv = 48200,
            .joint_pos_mrad = 515,
            .safety_fault_mask = 0,
        };
    }
    pub fn invalidSample() AimdkSystemTelemetry {
        return .{
            .system_state_code = 77,
            .active_dof_cnt = 32,
            .pack_voltage_mv = 48200,
            .joint_pos_mrad = 515,
            .safety_fault_mask = 0,
        };
    }
    pub fn validate(self: AimdkSystemTelemetry) bool {
        if (self.system_state_code < 0 or self.system_state_code > 8) return false;
        if (self.active_dof_cnt < 1 or self.active_dof_cnt > 32) return false;
        if (self.pack_voltage_mv < 36000 or self.pack_voltage_mv > 58800) return false;
        if (self.joint_pos_mrad < -3142 or self.joint_pos_mrad > 3142) return false;
        if (self.safety_fault_mask < 0 or self.safety_fault_mask > 255) return false;
        return true;
    }
    pub fn encode(self: AimdkSystemTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.system_state_code);
        writeI32Le(out, 8, self.active_dof_cnt);
        writeI32Le(out, 12, self.pack_voltage_mv);
        writeI32Le(out, 16, self.joint_pos_mrad);
        writeI32Le(out, 20, self.safety_fault_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?AimdkSystemTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = AimdkSystemTelemetry{
            .system_state_code = readI32Le(data, 4),
            .active_dof_cnt = readI32Le(data, 8),
            .pack_voltage_mv = readI32Le(data, 12),
            .joint_pos_mrad = readI32Le(data, 16),
            .safety_fault_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const AimdkLifecycleClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) AimdkLifecycleClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn transitionMcActionIo(self: *AimdkLifecycleClient, cmd: AimdkLifecycleCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn transitionMcAction(self: *AimdkLifecycleClient, cmd: AimdkLifecycleCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const AimdkWholeBodyMotionClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) AimdkWholeBodyMotionClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn publishWholeBodyJointsIo(self: *AimdkWholeBodyMotionClient, cmd: AimdkWholeBodyJointCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn publishWholeBodyJoints(self: *AimdkWholeBodyMotionClient, cmd: AimdkWholeBodyJointCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const AimdkDexHandEffectorClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) AimdkDexHandEffectorClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setDexHandGraspIo(self: *AimdkDexHandEffectorClient, cmd: AimdkDexHandCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setDexHandGrasp(self: *AimdkDexHandEffectorClient, cmd: AimdkDexHandCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const AimdkSystemTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) AimdkSystemTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn decodeSystemTelemetryIo(self: *AimdkSystemTelemetryClient, cmd: AimdkSystemTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn decodeSystemTelemetry(self: *AimdkSystemTelemetryClient, cmd: AimdkSystemTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
};
const native_group_chunks = [_][]const u8{
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 4;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "left_hip_pitch_joint";
pub const mujoco_actuator: []const u8 = "motor_left_hip_pitch_joint";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 38;
pub const mujoco_nv: usize = 37;
pub const mujoco_nu: usize = 31;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 18351;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
