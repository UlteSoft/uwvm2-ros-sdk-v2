//! Complete agibot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.agibot.v1";
pub const DEFAULT_VERSION: u32 = 65536u32;
pub const DEFAULT_PROFILE_ID: u32 = 0u32;
pub const HAS_PROFILE: bool = false;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 133;
pub const PROFILE_COUNT: usize = 5;
pub const OFFICIAL_RECORD_COUNT: usize = 133;
pub const OFFICIAL_CONSTANT_COUNT: usize = 176;
pub const ROUTE_COUNT: usize = 358;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 200;
pub const COMMAND_ROUTE_COUNT: usize = 158;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 18;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_N_0_8_1: u32 = 2049u32;
    pub const PROFILE_N_0_8_2: u32 = 2050u32;
    pub const PROFILE_N_0_9_0: u32 = 2304u32;
    pub const PROFILE_N_1_0_0: u32 = 65536u32;
    pub const PROFILE_N_1_1_0: u32 = 65792u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_REGION: u32 = 29535449u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE: u32 = 59207127u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE: u32 = 71421425u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE: u32 = 75493749u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE: u32 = 79372236u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE: u32 = 140454523u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION: u32 = 199554265u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE: u32 = 204132558u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE: u32 = 209411637u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE: u32 = 227481519u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST: u32 = 244023954u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST: u32 = 299800460u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE: u32 = 302389566u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST: u32 = 524795941u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE: u32 = 534944956u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE: u32 = 538721688u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT: u32 = 567892440u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST: u32 = 646080136u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY: u32 = 650602102u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE: u32 = 657390085u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE: u32 = 704737534u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE: u32 = 717098532u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE: u32 = 822121622u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE: u32 = 917867841u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION: u32 = 954120620u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO: u32 = 975053605u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY: u32 = 1023290089u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST: u32 = 1124432708u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST: u32 = 1129172276u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS: u32 = 1144187586u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER: u32 = 1215259315u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST: u32 = 1231454909u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO: u32 = 1255583339u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST: u32 = 1281697475u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE: u32 = 1433127574u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA: u32 = 1471549179u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE: u32 = 1490444202u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA: u32 = 1500866717u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE: u32 = 1511014142u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST: u32 = 1535021743u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE: u32 = 1541351402u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE: u32 = 1619176545u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST: u32 = 1796012017u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER: u32 = 1854586807u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE: u32 = 1916496670u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST: u32 = 1991924562u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE: u32 = 2008906820u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY: u32 = 2055449551u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT: u32 = 2078619638u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST: u32 = 2174867189u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT: u32 = 2202565801u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST: u32 = 2250876200u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PATH: u32 = 2276519290u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL: u32 = 2338832216u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST: u32 = 2360957751u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER: u32 = 2385040157u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND: u32 = 2400132796u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE: u32 = 2408898420u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE: u32 = 2443046388u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT: u32 = 2468348579u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER: u32 = 2542151319u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE: u32 = 2549948024u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST: u32 = 2615930930u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST: u32 = 2631304329u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST: u32 = 2661607062u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION: u32 = 2664722207u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST: u32 = 2688115674u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE: u32 = 2771569568u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE: u32 = 2782404985u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST: u32 = 2799952767u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST: u32 = 2810698406u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE: u32 = 2820382046u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST: u32 = 2940996771u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION: u32 = 2986673378u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE: u32 = 3049146615u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE: u32 = 3053830960u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE: u32 = 3065066612u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST: u32 = 3072700052u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY: u32 = 3098650221u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE: u32 = 3124937206u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST: u32 = 3172073970u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST: u32 = 3173321840u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST: u32 = 3293174382u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST: u32 = 3351576344u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE: u32 = 3364410748u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE: u32 = 3385115211u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE: u32 = 3425194979u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE: u32 = 3515973165u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE: u32 = 3528953586u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST: u32 = 3549054894u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE: u32 = 3579081571u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D: u32 = 3590124308u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE: u32 = 3602996008u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES: u32 = 3612583815u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA: u32 = 3651527387u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE: u32 = 3835341712u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST: u32 = 3848593751u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE: u32 = 3876479885u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA: u32 = 3918444229u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE: u32 = 3921713298u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS: u32 = 3927029944u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK: u32 = 3933543948u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE: u32 = 3968781137u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE: u32 = 3995007133u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY: u32 = 4010840554u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND: u32 = 4083234805u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND: u32 = 4090886800u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE: u32 = 4137658290u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE: u32 = 4199916347u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE: u32 = 4207122938u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE: u32 = 4228398433u32;
    pub const WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST: u32 = 4271663983u32;
    pub const WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS: u32 = 4286400681u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT: i32 = 5i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH: i32 = 6i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST: i32 = 9i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH: i32 = 8i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS: i32 = 7i32;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED: i32 = 300i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID: i32 = 5i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL: i32 = 6i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY: i32 = 100i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING: i32 = 200i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING: i32 = 400i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR: i32 = 255i32;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS: i32 = 2006i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT: i32 = 2002i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS: i32 = 2008i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT: i32 = 100i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE: i32 = 101i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT: i32 = 2004i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT: i32 = 300i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP: i32 = 302i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT: i32 = 301i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT: i32 = 2000i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL: i32 = 201i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT: i32 = 200i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT: i32 = 2005i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER: i32 = 400i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING: i32 = 100i32;
    pub const CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION: i32 = 200i32;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST: i32 = 8i32;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD: i32 = 1001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE: i32 = 1003i32;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE: i32 = 2002i32;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE: i32 = 2001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY: i32 = 1002i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND: i32 = 1008i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST: i32 = 1009i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND: i32 = 1004i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP: i32 = 3015i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1: i32 = 3013i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2: i32 = 3014i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS: i32 = 3012i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW: i32 = 3001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER: i32 = 3011i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE: i32 = 3010i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX: i32 = 3009i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG: i32 = 3008i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE: i32 = 3007i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE: i32 = 3002i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE: i32 = 3018i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE: i32 = 3019i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD: i32 = 3006i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK: i32 = 3016i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART: i32 = 3004i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE: i32 = 3003i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD: i32 = 4001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND: i32 = 1001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE: i32 = 1013i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND: i32 = 1003i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD: i32 = 4002i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND: i32 = 2001i32;
    pub const CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND: i32 = 1002i32;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE: i32 = 5i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE: i32 = 6i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE: i32 = 5i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6: i32 = 6i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4: i32 = 4i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10: i32 = 10i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7: i32 = 7i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8: i32 = 8i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL: i32 = 70i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE: i32 = 150i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE: i32 = 200i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY: i32 = 180i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1: i32 = 60i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE: i32 = 220i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE: i32 = 40i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE: i32 = 130i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE: i32 = 210i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY: i32 = 190i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1: i32 = 100i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2: i32 = 101i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY: i32 = 90i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN: i32 = 50i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD: i32 = 110i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS: i32 = 160i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK: i32 = 140i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY: i32 = 80i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY: i32 = 120i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING: i32 = 170i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1: i32 = 10i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2: i32 = 11i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1: i32 = 30i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2: i32 = 31i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3: i32 = 32i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4: i32 = 33i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME: i32 = 20i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH: i32 = 1i32;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT: i32 = 0i32;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH: i32 = 2i32;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW: i32 = 3i32;
    pub const CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",aimdk_msgs/msg/AgentProperties,aimdk_msgs/msg/AgentPropertiesValue,aimdk_msgs/msg/AgentPropertyIdType,aimdk_msgs/msg/AudioCapture,aimdk_msgs/msg/AudioData,aimdk_msgs/msg/AudioFile,aimdk_msgs/msg/AudioInfo,aimdk_msgs/msg/AudioPlayback,aimdk_msgs/msg/AudioVadStateType,aimdk_msgs/msg/CommonRequest,aimdk_msgs/msg/CommonResponse,aimdk_msgs/msg/CommonState,aimdk_msgs/msg/CommonTaskResponse,aimdk_msgs/msg/CurrentVersion,aimdk_msgs/msg/DomainErrorState,aimdk_msgs/msg/FaceEmojiStatus,aimdk_msgs/msg/FocusRequester,aimdk_msgs/msg/FocusResponse,aimdk_msgs/msg/HRPoint,aimdk_msgs/msg/HandCommand,aimdk_msgs/msg/HandCommandArray,aimdk_msgs/msg/HandState,aimdk_msgs/msg/HandStateArray,aimdk_msgs/msg/HandTouchSensorData,aimdk_msgs/msg/HandType,aimdk_msgs/msg/JointCommand,aimdk_msgs/msg/JointCommandArray,aimdk_msgs/msg/JointState,aimdk_msgs/msg/JointStateArray,aimdk_msgs/msg/McAction,aimdk_msgs/msg/McActionCommand,aimdk_msgs/msg/McActionInfo,aimdk_msgs/msg/McActionStatus,aimdk_msgs/msg/McControlArea,aimdk_msgs/msg/McInputAction,aimdk_msgs/msg/McInputSource,aimdk_msgs/msg/McLocomotionVelocity,aimdk_msgs/msg/McPresetMotion,aimdk_msgs/msg/MessageHeader,aimdk_msgs/msg/NaviPoint,aimdk_msgs/msg/Path,aimdk_msgs/msg/PlayStateChange,aimdk_msgs/msg/PlayStateType,aimdk_msgs/msg/PlayTtsRequest,aimdk_msgs/msg/PlayTtsResponse,aimdk_msgs/msg/PmuState,aimdk_msgs/msg/ProcessedAudioOutput,aimdk_msgs/msg/QRCode,aimdk_msgs/msg/QRPoint,aimdk_msgs/msg/Region,aimdk_msgs/msg/RequestHeader,aimdk_msgs/msg/ResponseHeader,aimdk_msgs/msg/RobotResource,aimdk_msgs/msg/SlaveDevice,aimdk_msgs/msg/SystemStatus,aimdk_msgs/msg/TouchState,aimdk_msgs/msg/TtsPriorityLevel,aimdk_msgs/srv/AbandonAudioFocus_Request,aimdk_msgs/srv/AbandonAudioFocus_Response,aimdk_msgs/srv/ExecuteActionResource_Request,",
    ",aimdk_msgs/srv/ExecuteActionResource_Response,aimdk_msgs/srv/GetAllJointState_Request,aimdk_msgs/srv/GetAllJointState_Response,aimdk_msgs/srv/GetCurrentInputSource_Request,aimdk_msgs/srv/GetCurrentInputSource_Response,aimdk_msgs/srv/GetHandType_Request,aimdk_msgs/srv/GetHandType_Response,aimdk_msgs/srv/GetMcAction_Request,aimdk_msgs/srv/GetMcAction_Response,aimdk_msgs/srv/GetMicSourceRequest_Request,aimdk_msgs/srv/GetMicSourceRequest_Response,aimdk_msgs/srv/GetMute_Request,aimdk_msgs/srv/GetMute_Response,aimdk_msgs/srv/GetRobotResources_Request,aimdk_msgs/srv/GetRobotResources_Response,aimdk_msgs/srv/GetStoredMapByName_Request,aimdk_msgs/srv/GetStoredMapByName_Response,aimdk_msgs/srv/GetSystemState_Request,aimdk_msgs/srv/GetSystemState_Response,aimdk_msgs/srv/GetVolume_Request,aimdk_msgs/srv/GetVolume_Response,aimdk_msgs/srv/MigrateSystemState_Request,aimdk_msgs/srv/MigrateSystemState_Response,aimdk_msgs/srv/PlayAudioFile_Request,aimdk_msgs/srv/PlayAudioFile_Response,aimdk_msgs/srv/PlayEmoji_Request,aimdk_msgs/srv/PlayEmoji_Response,aimdk_msgs/srv/PlayTts_Request,aimdk_msgs/srv/PlayTts_Response,aimdk_msgs/srv/PlayVideoGroup_Request,aimdk_msgs/srv/PlayVideoGroup_Response,aimdk_msgs/srv/PlayVideo_Request,aimdk_msgs/srv/PlayVideo_Response,aimdk_msgs/srv/RequestAudioFocus_Request,aimdk_msgs/srv/RequestAudioFocus_Response,aimdk_msgs/srv/SetAgentPropertiesRequest_Request,aimdk_msgs/srv/SetAgentPropertiesRequest_Response,aimdk_msgs/srv/SetMcAction_Request,aimdk_msgs/srv/SetMcAction_Response,aimdk_msgs/srv/SetMcInputSource_Request,aimdk_msgs/srv/SetMcInputSource_Response,aimdk_msgs/srv/SetMcPresetMotion_Request,aimdk_msgs/srv/SetMcPresetMotion_Response,aimdk_msgs/srv/SetMicSourceRequest_Request,aimdk_msgs/srv/SetMicSourceRequest_Response,aimdk_msgs/srv/SetMute_Request,",
    ",aimdk_msgs/srv/SetMute_Response,aimdk_msgs/srv/SetPmuLed_Request,aimdk_msgs/srv/SetPmuLed_Response,aimdk_msgs/srv/SetVolume_Request,aimdk_msgs/srv/SetVolume_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Pose2D,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/MapMetaData,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,std_msgs/msg/String,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/arm/command,/aima/hal/joint/hand/command,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/agent/process_audio_output,/aima/hal/imu/chest/state,/aima/hal/imu/torso/state,/aima/hal/joint/arm/command,/aima/hal/joint/arm/state,/aima/hal/joint/hand/command,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/aimdk_5Fmsgs/srv/GetAllJointState,/aimdk_5Fmsgs/srv/GetCurrentInputSource,/aimdk_5Fmsgs/srv/GetHandType,/aimdk_5Fmsgs/srv/GetMcAction,/aimdk_5Fmsgs/srv/GetMute,/aima/hal/joint/head/command,/aima/hal/joint/leg/command,/aima/hal/joint/waist/command,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.agibot.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.agibot.v1")]
    extern "C" {
        pub fn version() -> u32;
        #[link_name = "cdr.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "cdr.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 46] = [
    0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 2048],
    positions: [usize; 4],
    wire_len: usize,
    pub position: f64,
    pub velocity: f64,
    pub effort: f64,
    pub error_code: u16,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 46;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 2048], wire_len: 0, positions: [0; 4],
            position: 0.5f64,
            velocity: -0.25f64,
            effort: 1.75f64,
            error_code: 257u16,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (1, 0),
            (2, 0),
            (3, 0),
            (4, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 2048];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            position: f64::from_bits(bits[0]),
            velocity: f64::from_bits(bits[1]),
            effort: f64::from_bits(bits[2]),
            error_code: bits[3] as u16,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 20 } else { self.positions[0] };
        out[at0..at0 + 8].copy_from_slice(&self.position.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 8].reverse(); }
        let at1 = if self.wire_len == 0 { 28 } else { self.positions[1] };
        out[at1..at1 + 8].copy_from_slice(&self.velocity.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 8].reverse(); }
        let at2 = if self.wire_len == 0 { 36 } else { self.positions[2] };
        out[at2..at2 + 8].copy_from_slice(&self.effort.to_le_bytes());
        if frame[1] == 0 { out[at2..at2 + 8].reverse(); }
        let at3 = if self.wire_len == 0 { 44 } else { self.positions[3] };
        out[at3..at3 + 2].copy_from_slice(&self.error_code.to_le_bytes());
        if frame[1] == 0 { out[at3..at3 + 2].reverse(); }
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        0
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 2048];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 32;
pub const DOMAIN_CONTROL_HZ: u32 = 500u32;
pub const AIMDK_ACTION_IDLE: i32 = 0;
pub const AIMDK_ACTION_JOINT_CONTROL: i32 = 1;
pub const AIMDK_ACTION_WHOLE_BODY: i32 = 2;
pub const AIMDK_HAND_OMNI: i32 = 1;
pub const AIMDK_AUDIO_DUPLEX: i32 = 2;
pub const AIMDK_POWER_ACTIVE: i32 = 1;
pub const AIMDK_SAFETY_OK: i32 = 0;
pub const AIMDK_SAFETY_ESTOP: i32 = 3;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AimdkLifecycleCmd {
    pub action_mode_code: i32,
    pub power_domain_idx: i32,
    pub enable_motion_bit: i32,
    pub head_follow_bit: i32,
    pub watchdog_ms: i32,
}
impl AimdkLifecycleCmd {
    pub const MAGIC: i32 = 1464992257;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            action_mode_code: 2,
            power_domain_idx: 1,
            enable_motion_bit: 1,
            head_follow_bit: 1,
            watchdog_ms: 100,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            action_mode_code: 99,
            power_domain_idx: 1,
            enable_motion_bit: 1,
            head_follow_bit: 1,
            watchdog_ms: 100,
        }
    }
    pub fn validate(&self) -> bool {
        if self.action_mode_code < 0 || self.action_mode_code > 8 { return false; }
        if self.power_domain_idx < 0 || self.power_domain_idx > 7 { return false; }
        if self.enable_motion_bit < 0 || self.enable_motion_bit > 1 { return false; }
        if self.head_follow_bit < 0 || self.head_follow_bit > 1 { return false; }
        if self.watchdog_ms < 10 || self.watchdog_ms > 5000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.action_mode_code);
        wros_write_i32_le(out, 8, self.power_domain_idx);
        wros_write_i32_le(out, 12, self.enable_motion_bit);
        wros_write_i32_le(out, 16, self.head_follow_bit);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            action_mode_code: wros_read_i32_le(data, 4),
            power_domain_idx: wros_read_i32_le(data, 8),
            enable_motion_bit: wros_read_i32_le(data, 12),
            head_follow_bit: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AimdkWholeBodyJointCmd {
    pub limb_group_idx: i32,
    pub joint_slot_idx: i32,
    pub pos_target_mrad: i32,
    pub vel_limit_mrad_s: i32,
    pub effort_limit_mnm: i32,
}
impl AimdkWholeBodyJointCmd {
    pub const MAGIC: i32 = 1464992258;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            limb_group_idx: 1,
            joint_slot_idx: 6,
            pos_target_mrad: 520,
            vel_limit_mrad_s: 1200,
            effort_limit_mnm: 22000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            limb_group_idx: 20,
            joint_slot_idx: 6,
            pos_target_mrad: 520,
            vel_limit_mrad_s: 1200,
            effort_limit_mnm: 22000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.limb_group_idx < 0 || self.limb_group_idx > 5 { return false; }
        if self.joint_slot_idx < 0 || self.joint_slot_idx > 31 { return false; }
        if self.pos_target_mrad < -3142 || self.pos_target_mrad > 3142 { return false; }
        if self.vel_limit_mrad_s < -6000 || self.vel_limit_mrad_s > 6000 { return false; }
        if self.effort_limit_mnm < -150000 || self.effort_limit_mnm > 150000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.limb_group_idx);
        wros_write_i32_le(out, 8, self.joint_slot_idx);
        wros_write_i32_le(out, 12, self.pos_target_mrad);
        wros_write_i32_le(out, 16, self.vel_limit_mrad_s);
        wros_write_i32_le(out, 20, self.effort_limit_mnm);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            limb_group_idx: wros_read_i32_le(data, 4),
            joint_slot_idx: wros_read_i32_le(data, 8),
            pos_target_mrad: wros_read_i32_le(data, 12),
            vel_limit_mrad_s: wros_read_i32_le(data, 16),
            effort_limit_mnm: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AimdkDexHandCmd {
    pub hand_side_code: i32,
    pub finger_mask: i32,
    pub closure_permille: i32,
    pub speed_permille: i32,
    pub tactile_cap_mn: i32,
}
impl AimdkDexHandCmd {
    pub const MAGIC: i32 = 1464992259;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            hand_side_code: 1,
            finger_mask: 31,
            closure_permille: 680,
            speed_permille: 450,
            tactile_cap_mn: 8000,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            hand_side_code: 7,
            finger_mask: 31,
            closure_permille: 680,
            speed_permille: 450,
            tactile_cap_mn: 8000,
        }
    }
    pub fn validate(&self) -> bool {
        if self.hand_side_code < 0 || self.hand_side_code > 1 { return false; }
        if self.finger_mask < 0 || self.finger_mask > 31 { return false; }
        if self.closure_permille < 0 || self.closure_permille > 1000 { return false; }
        if self.speed_permille < 1 || self.speed_permille > 1000 { return false; }
        if self.tactile_cap_mn < 100 || self.tactile_cap_mn > 25000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.hand_side_code);
        wros_write_i32_le(out, 8, self.finger_mask);
        wros_write_i32_le(out, 12, self.closure_permille);
        wros_write_i32_le(out, 16, self.speed_permille);
        wros_write_i32_le(out, 20, self.tactile_cap_mn);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            hand_side_code: wros_read_i32_le(data, 4),
            finger_mask: wros_read_i32_le(data, 8),
            closure_permille: wros_read_i32_le(data, 12),
            speed_permille: wros_read_i32_le(data, 16),
            tactile_cap_mn: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AimdkSystemTelemetry {
    pub system_state_code: i32,
    pub active_dof_cnt: i32,
    pub pack_voltage_mv: i32,
    pub joint_pos_mrad: i32,
    pub safety_fault_mask: i32,
}
impl AimdkSystemTelemetry {
    pub const MAGIC: i32 = 1464992260;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            system_state_code: 2,
            active_dof_cnt: 32,
            pack_voltage_mv: 48200,
            joint_pos_mrad: 515,
            safety_fault_mask: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            system_state_code: 77,
            active_dof_cnt: 32,
            pack_voltage_mv: 48200,
            joint_pos_mrad: 515,
            safety_fault_mask: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.system_state_code < 0 || self.system_state_code > 8 { return false; }
        if self.active_dof_cnt < 1 || self.active_dof_cnt > 32 { return false; }
        if self.pack_voltage_mv < 36000 || self.pack_voltage_mv > 58800 { return false; }
        if self.joint_pos_mrad < -3142 || self.joint_pos_mrad > 3142 { return false; }
        if self.safety_fault_mask < 0 || self.safety_fault_mask > 255 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.system_state_code);
        wros_write_i32_le(out, 8, self.active_dof_cnt);
        wros_write_i32_le(out, 12, self.pack_voltage_mv);
        wros_write_i32_le(out, 16, self.joint_pos_mrad);
        wros_write_i32_le(out, 20, self.safety_fault_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            system_state_code: wros_read_i32_le(data, 4),
            active_dof_cnt: wros_read_i32_le(data, 8),
            pack_voltage_mv: wros_read_i32_le(data, 12),
            joint_pos_mrad: wros_read_i32_le(data, 16),
            safety_fault_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AimdkLifecycleClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AimdkLifecycleClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn transition_mc_action_io(&mut self, cmd: &AimdkLifecycleCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn transition_mc_action(&mut self, cmd: &AimdkLifecycleCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.transition_mc_action_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AimdkWholeBodyMotionClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AimdkWholeBodyMotionClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn publish_whole_body_joints_io(&mut self, cmd: &AimdkWholeBodyJointCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn publish_whole_body_joints(&mut self, cmd: &AimdkWholeBodyJointCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.publish_whole_body_joints_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AimdkDexHandEffectorClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AimdkDexHandEffectorClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_dex_hand_grasp_io(&mut self, cmd: &AimdkDexHandCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_dex_hand_grasp(&mut self, cmd: &AimdkDexHandCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_dex_hand_grasp_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct AimdkSystemTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl AimdkSystemTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn decode_system_telemetry_io(&mut self, cmd: &AimdkSystemTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn decode_system_telemetry(&mut self, cmd: &AimdkSystemTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.decode_system_telemetry_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 4;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "left_hip_pitch_joint";
pub const MUJOCO_ACTUATOR: &str = "motor_left_hip_pitch_joint";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 38;
pub const MUJOCO_NV: usize = 37;
pub const MUJOCO_NU: usize = 31;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 18351;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
