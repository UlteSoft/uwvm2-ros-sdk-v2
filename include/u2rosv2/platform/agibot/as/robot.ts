/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for agibot. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.agibot.v1";
export const DEFAULT_VERSION: u32 = 65536;
export const DEFAULT_PROFILE_ID: u32 = 0;
export const HAS_PROFILE: bool = false;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 5;
export const WIRE_TYPE_COUNT: i32 = 133;
export const OFFICIAL_RECORD_COUNT: i32 = 133;
export const OFFICIAL_CONSTANT_COUNT: i32 = 176;
export const ROUTE_COUNT: i32 = 358;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 200;
export const COMMAND_ROUTE_COUNT: i32 = 158;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 18;
export const PROFILE_N_0_8_1: u32 = 2049;
export const PROFILE_N_0_8_2: u32 = 2050;
export const PROFILE_N_0_9_0: u32 = 2304;
export const PROFILE_N_1_0_0: u32 = 65536;
export const PROFILE_N_1_1_0: u32 = 65792;
export const WIRE_TYPE_AIMDK_MSGS_MSG_REGION: u32 = 29535449;
export const WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE: u32 = 59207127;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE: u32 = 71421425;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE: u32 = 75493749;
export const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE: u32 = 79372236;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE: u32 = 140454523;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION: u32 = 199554265;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE: u32 = 204132558;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE: u32 = 209411637;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE: u32 = 227481519;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
export const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST: u32 = 244023954;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST: u32 = 299800460;
export const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE: u32 = 302389566;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST: u32 = 524795941;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE: u32 = 534944956;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE: u32 = 538721688;
export const WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT: u32 = 567892440;
export const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST: u32 = 646080136;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY: u32 = 650602102;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE: u32 = 657390085;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE: u32 = 704737534;
export const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE: u32 = 717098532;
export const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE: u32 = 822121622;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE: u32 = 917867841;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION: u32 = 954120620;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO: u32 = 975053605;
export const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY: u32 = 1023290089;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST: u32 = 1124432708;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST: u32 = 1129172276;
export const WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS: u32 = 1144187586;
export const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
export const WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER: u32 = 1215259315;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST: u32 = 1231454909;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO: u32 = 1255583339;
export const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST: u32 = 1281697475;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
export const WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE: u32 = 1433127574;
export const WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA: u32 = 1471549179;
export const WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE: u32 = 1490444202;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA: u32 = 1500866717;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE: u32 = 1511014142;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST: u32 = 1535021743;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE: u32 = 1541351402;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE: u32 = 1619176545;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST: u32 = 1796012017;
export const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER: u32 = 1854586807;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE: u32 = 1916496670;
export const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST: u32 = 1991924562;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE: u32 = 2008906820;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY: u32 = 2055449551;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT: u32 = 2078619638;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST: u32 = 2174867189;
export const WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT: u32 = 2202565801;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST: u32 = 2250876200;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PATH: u32 = 2276519290;
export const WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL: u32 = 2338832216;
export const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST: u32 = 2360957751;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER: u32 = 2385040157;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND: u32 = 2400132796;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE: u32 = 2408898420;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE: u32 = 2443046388;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT: u32 = 2468348579;
export const WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER: u32 = 2542151319;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE: u32 = 2549948024;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST: u32 = 2615930930;
export const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST: u32 = 2631304329;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST: u32 = 2661607062;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION: u32 = 2664722207;
export const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST: u32 = 2688115674;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE: u32 = 2771569568;
export const WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE: u32 = 2782404985;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST: u32 = 2799952767;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST: u32 = 2810698406;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE: u32 = 2820382046;
export const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST: u32 = 2940996771;
export const WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION: u32 = 2986673378;
export const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE: u32 = 3049146615;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE: u32 = 3053830960;
export const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE: u32 = 3065066612;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST: u32 = 3072700052;
export const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY: u32 = 3098650221;
export const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE: u32 = 3124937206;
export const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST: u32 = 3172073970;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST: u32 = 3173321840;
export const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST: u32 = 3293174382;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST: u32 = 3351576344;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE: u32 = 3364410748;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE: u32 = 3385115211;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE: u32 = 3425194979;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE: u32 = 3515973165;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE: u32 = 3528953586;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST: u32 = 3549054894;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE: u32 = 3579081571;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D: u32 = 3590124308;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE: u32 = 3602996008;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES: u32 = 3612583815;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA: u32 = 3651527387;
export const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE: u32 = 3835341712;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST: u32 = 3848593751;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE: u32 = 3876479885;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA: u32 = 3918444229;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE: u32 = 3921713298;
export const WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS: u32 = 3927029944;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK: u32 = 3933543948;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE: u32 = 3968781137;
export const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE: u32 = 3995007133;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY: u32 = 4010840554;
export const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND: u32 = 4083234805;
export const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND: u32 = 4090886800;
export const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE: u32 = 4137658290;
export const WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE: u32 = 4199916347;
export const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE: u32 = 4207122938;
export const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE: u32 = 4228398433;
export const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST: u32 = 4271663983;
export const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS: u32 = 4286400681;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT: i32 = 5;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH: i32 = 6;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST: i32 = 9;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH: i32 = 8;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS: i32 = 7;
export const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED: i32 = 300;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID: i32 = 5;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL: i32 = 6;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY: i32 = 100;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING: i32 = 200;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING: i32 = 400;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR: i32 = 255;
export const CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS: i32 = 2006;
export const CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT: i32 = 2002;
export const CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS: i32 = 2008;
export const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT: i32 = 100;
export const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE: i32 = 101;
export const CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT: i32 = 2004;
export const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT: i32 = 300;
export const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP: i32 = 302;
export const CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT: i32 = 301;
export const CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT: i32 = 2000;
export const CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL: i32 = 201;
export const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT: i32 = 200;
export const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT: i32 = 2005;
export const CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER: i32 = 400;
export const CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING: i32 = 100;
export const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION: i32 = 200;
export const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST: i32 = 8;
export const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD: i32 = 1001;
export const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE: i32 = 1003;
export const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE: i32 = 2002;
export const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE: i32 = 2001;
export const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY: i32 = 1002;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND: i32 = 1008;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST: i32 = 1009;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND: i32 = 1004;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP: i32 = 3015;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1: i32 = 3013;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2: i32 = 3014;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS: i32 = 3012;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW: i32 = 3001;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER: i32 = 3011;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE: i32 = 3010;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX: i32 = 3009;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG: i32 = 3008;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE: i32 = 3007;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE: i32 = 3002;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE: i32 = 3018;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE: i32 = 3019;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD: i32 = 3006;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK: i32 = 3016;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART: i32 = 3004;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE: i32 = 3003;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD: i32 = 4001;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND: i32 = 1001;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE: i32 = 1013;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND: i32 = 1003;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD: i32 = 4002;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND: i32 = 2001;
export const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND: i32 = 1002;
export const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE: i32 = 5;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE: i32 = 6;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE: i32 = 5;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE: i32 = 3;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1: i32 = 1;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6: i32 = 6;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4: i32 = 4;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10: i32 = 10;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2: i32 = 2;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7: i32 = 7;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN: i32 = 0;
export const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8: i32 = 8;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL: i32 = 70;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE: i32 = 150;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE: i32 = 200;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY: i32 = 180;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1: i32 = 60;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE: i32 = 220;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE: i32 = 40;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE: i32 = 130;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE: i32 = 210;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY: i32 = 190;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1: i32 = 100;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2: i32 = 101;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY: i32 = 90;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN: i32 = 50;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD: i32 = 110;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS: i32 = 160;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK: i32 = 140;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY: i32 = 80;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY: i32 = 120;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING: i32 = 170;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK: i32 = 1;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1: i32 = 10;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2: i32 = 11;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1: i32 = 30;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2: i32 = 31;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3: i32 = 32;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4: i32 = 33;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME: i32 = 20;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
export const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN: i32 = 0;
export const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
export const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
export const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP: i32 = 2;
export const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE: i32 = 1;
export const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH: i32 = 1;
export const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT: i32 = 0;
export const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH: i32 = 2;
export const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW: i32 = 3;
export const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,";
        case 1: return ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,";
        case 2: return ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.agibot.v1", "version")
export declare function rawVersion(): u32;
export function rawProfile(): u32 { return 0; }
@external("uwvm_ros_v2.platform_extension.agibot.v1", "cdr.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.agibot.v1", "cdr.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.agibot.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.agibot.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.agibot.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.agibot.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [0, 8, 8, 8, 2];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(4);
    position: f64 = <f64>0.0;
    velocity: f64 = <f64>0.0;
    effort: f64 = <f64>0.0;
    error_code: u16 = <u16>0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.position = <f64>(0.5);
        rec.velocity = <f64>(-0.25);
        rec.effort = <f64>(1.75);
        rec.error_code = <u16>(257);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 1, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.position = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 2, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.velocity = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 3, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.effort = reinterpret<f64>(lastProjectedBits);
        if (!projectBits(data, 1, 4, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.error_code = <u16>lastProjectedBits;
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 20;
        { const bw: u64 = reinterpret<u64>(this.position);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
          out[at0 + 4] = <u8>((bw >> 32) & 0xff);
          out[at0 + 5] = <u8>((bw >> 40) & 0xff);
          out[at0 + 6] = <u8>((bw >> 48) & 0xff);
          out[at0 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at0, b = at0 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at1 = frame ? this.positions[1] : 28;
        { const bw: u64 = reinterpret<u64>(this.velocity);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
          out[at1 + 4] = <u8>((bw >> 32) & 0xff);
          out[at1 + 5] = <u8>((bw >> 40) & 0xff);
          out[at1 + 6] = <u8>((bw >> 48) & 0xff);
          out[at1 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at1, b = at1 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at2 = frame ? this.positions[2] : 36;
        { const bw: u64 = reinterpret<u64>(this.effort);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
          out[at2 + 4] = <u8>((bw >> 32) & 0xff);
          out[at2 + 5] = <u8>((bw >> 40) & 0xff);
          out[at2 + 6] = <u8>((bw >> 48) & 0xff);
          out[at2 + 7] = <u8>((bw >> 56) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at2, b = at2 + 7; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at3 = frame ? this.positions[3] : 44;
        { const bw: u64 = <u64>this.error_code;
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at3, b = at3 + 1; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 32;
export const DOMAIN_CONTROL_HZ: i32 = 500;
export const AIMDK_ACTION_IDLE: i32 = 0;
export const AIMDK_ACTION_JOINT_CONTROL: i32 = 1;
export const AIMDK_ACTION_WHOLE_BODY: i32 = 2;
export const AIMDK_HAND_OMNI: i32 = 1;
export const AIMDK_AUDIO_DUPLEX: i32 = 2;
export const AIMDK_POWER_ACTIVE: i32 = 1;
export const AIMDK_SAFETY_OK: i32 = 0;
export const AIMDK_SAFETY_ESTOP: i32 = 3;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class AimdkLifecycleCmd {
    static readonly MAGIC: i32 = 1464992257;
    actionModeCode: i32 = 2;
    powerDomainIdx: i32 = 1;
    enableMotionBit: i32 = 1;
    headFollowBit: i32 = 1;
    watchdogMs: i32 = 100;
    static sample(): AimdkLifecycleCmd { return new AimdkLifecycleCmd(); }
    validate(): bool {
        if (this.actionModeCode < 0 || this.actionModeCode > 8) return false;
        if (this.powerDomainIdx < 0 || this.powerDomainIdx > 7) return false;
        if (this.enableMotionBit < 0 || this.enableMotionBit > 1) return false;
        if (this.headFollowBit < 0 || this.headFollowBit > 1) return false;
        if (this.watchdogMs < 10 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AimdkLifecycleCmd.MAGIC);
        writeI32Le(out, 4, this.actionModeCode);
        writeI32Le(out, 8, this.powerDomainIdx);
        writeI32Le(out, 12, this.enableMotionBit);
        writeI32Le(out, 16, this.headFollowBit);
        writeI32Le(out, 20, this.watchdogMs);
        return 24;
    }
    static decode(data: Uint8Array): AimdkLifecycleCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AimdkLifecycleCmd.MAGIC) return null;
        const r = new AimdkLifecycleCmd();
        r.actionModeCode = readI32Le(data, 4);
        r.powerDomainIdx = readI32Le(data, 8);
        r.enableMotionBit = readI32Le(data, 12);
        r.headFollowBit = readI32Le(data, 16);
        r.watchdogMs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AimdkWholeBodyJointCmd {
    static readonly MAGIC: i32 = 1464992258;
    limbGroupIdx: i32 = 1;
    jointSlotIdx: i32 = 6;
    posTargetMrad: i32 = 520;
    velLimitMradS: i32 = 1200;
    effortLimitMnm: i32 = 22000;
    static sample(): AimdkWholeBodyJointCmd { return new AimdkWholeBodyJointCmd(); }
    validate(): bool {
        if (this.limbGroupIdx < 0 || this.limbGroupIdx > 5) return false;
        if (this.jointSlotIdx < 0 || this.jointSlotIdx > 31) return false;
        if (this.posTargetMrad < -3142 || this.posTargetMrad > 3142) return false;
        if (this.velLimitMradS < -6000 || this.velLimitMradS > 6000) return false;
        if (this.effortLimitMnm < -150000 || this.effortLimitMnm > 150000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AimdkWholeBodyJointCmd.MAGIC);
        writeI32Le(out, 4, this.limbGroupIdx);
        writeI32Le(out, 8, this.jointSlotIdx);
        writeI32Le(out, 12, this.posTargetMrad);
        writeI32Le(out, 16, this.velLimitMradS);
        writeI32Le(out, 20, this.effortLimitMnm);
        return 24;
    }
    static decode(data: Uint8Array): AimdkWholeBodyJointCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AimdkWholeBodyJointCmd.MAGIC) return null;
        const r = new AimdkWholeBodyJointCmd();
        r.limbGroupIdx = readI32Le(data, 4);
        r.jointSlotIdx = readI32Le(data, 8);
        r.posTargetMrad = readI32Le(data, 12);
        r.velLimitMradS = readI32Le(data, 16);
        r.effortLimitMnm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AimdkDexHandCmd {
    static readonly MAGIC: i32 = 1464992259;
    handSideCode: i32 = 1;
    fingerMask: i32 = 31;
    closurePermille: i32 = 680;
    speedPermille: i32 = 450;
    tactileCapMn: i32 = 8000;
    static sample(): AimdkDexHandCmd { return new AimdkDexHandCmd(); }
    validate(): bool {
        if (this.handSideCode < 0 || this.handSideCode > 1) return false;
        if (this.fingerMask < 0 || this.fingerMask > 31) return false;
        if (this.closurePermille < 0 || this.closurePermille > 1000) return false;
        if (this.speedPermille < 1 || this.speedPermille > 1000) return false;
        if (this.tactileCapMn < 100 || this.tactileCapMn > 25000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AimdkDexHandCmd.MAGIC);
        writeI32Le(out, 4, this.handSideCode);
        writeI32Le(out, 8, this.fingerMask);
        writeI32Le(out, 12, this.closurePermille);
        writeI32Le(out, 16, this.speedPermille);
        writeI32Le(out, 20, this.tactileCapMn);
        return 24;
    }
    static decode(data: Uint8Array): AimdkDexHandCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != AimdkDexHandCmd.MAGIC) return null;
        const r = new AimdkDexHandCmd();
        r.handSideCode = readI32Le(data, 4);
        r.fingerMask = readI32Le(data, 8);
        r.closurePermille = readI32Le(data, 12);
        r.speedPermille = readI32Le(data, 16);
        r.tactileCapMn = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AimdkSystemTelemetry {
    static readonly MAGIC: i32 = 1464992260;
    systemStateCode: i32 = 2;
    activeDofCnt: i32 = 32;
    packVoltageMv: i32 = 48200;
    jointPosMrad: i32 = 515;
    safetyFaultMask: i32 = 0;
    static sample(): AimdkSystemTelemetry { return new AimdkSystemTelemetry(); }
    validate(): bool {
        if (this.systemStateCode < 0 || this.systemStateCode > 8) return false;
        if (this.activeDofCnt < 1 || this.activeDofCnt > 32) return false;
        if (this.packVoltageMv < 36000 || this.packVoltageMv > 58800) return false;
        if (this.jointPosMrad < -3142 || this.jointPosMrad > 3142) return false;
        if (this.safetyFaultMask < 0 || this.safetyFaultMask > 255) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, AimdkSystemTelemetry.MAGIC);
        writeI32Le(out, 4, this.systemStateCode);
        writeI32Le(out, 8, this.activeDofCnt);
        writeI32Le(out, 12, this.packVoltageMv);
        writeI32Le(out, 16, this.jointPosMrad);
        writeI32Le(out, 20, this.safetyFaultMask);
        return 24;
    }
    static decode(data: Uint8Array): AimdkSystemTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != AimdkSystemTelemetry.MAGIC) return null;
        const r = new AimdkSystemTelemetry();
        r.systemStateCode = readI32Le(data, 4);
        r.activeDofCnt = readI32Le(data, 8);
        r.packVoltageMv = readI32Le(data, 12);
        r.jointPosMrad = readI32Le(data, 16);
        r.safetyFaultMask = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class AimdkLifecycleClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    transitionMcActionIo(cmd: AimdkLifecycleCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    transitionMcAction(cmd: AimdkLifecycleCmd, dst: Uint8Array): i32 {
        const r = this.transitionMcActionIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AimdkWholeBodyMotionClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    publishWholeBodyJointsIo(cmd: AimdkWholeBodyJointCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    publishWholeBodyJoints(cmd: AimdkWholeBodyJointCmd, dst: Uint8Array): i32 {
        const r = this.publishWholeBodyJointsIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AimdkDexHandEffectorClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setDexHandGraspIo(cmd: AimdkDexHandCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setDexHandGrasp(cmd: AimdkDexHandCmd, dst: Uint8Array): i32 {
        const r = this.setDexHandGraspIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class AimdkSystemTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    decodeSystemTelemetryIo(cmd: AimdkSystemTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    decodeSystemTelemetry(cmd: AimdkSystemTelemetry, dst: Uint8Array): i32 {
        const r = this.decodeSystemTelemetryIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 38;
export const MUJOCO_NV: i32 = 37;
export const MUJOCO_NU: i32 = 31;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
