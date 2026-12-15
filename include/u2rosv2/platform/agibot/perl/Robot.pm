package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/agibot/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1";
our $DEFAULT_VERSION = 65536;
our $DEFAULT_PROFILE_ID = 0;
our $HAS_PROFILE = 0;
our $HAS_RT = 0;
our $PROFILE_COUNT = 5;
our $WIRE_TYPE_COUNT = 133;
our $OFFICIAL_RECORD_COUNT = 133;
our $OFFICIAL_CONSTANT_COUNT = 176;
our $ROUTE_COUNT = 358;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 200;
our $COMMAND_ROUTE_COUNT = 158;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 18;
our @OPERATIONS = (
    "agibot.version", "agibot.cdr.decode", "agibot.cdr.encode", "agibot.feedback.submit",
    "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"
);
our %PROFILES = (
    "PROFILE_N_0_8_1" => 2049, "PROFILE_N_0_8_2" => 2050, "PROFILE_N_0_9_0" => 2304, "PROFILE_N_1_0_0" => 65536,
    "PROFILE_N_1_1_0" => 65792
);
our %WIRE_TYPES = (
    "WIRE_TYPE_AIMDK_MSGS_MSG_REGION" => 29535449, "WIRE_TYPE_AIMDK_MSGS_MSG_ROBOTRESOURCE" => 59207127, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_RESPONSE" => 71421425, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_RESPONSE" => 75493749,
    "WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSRESPONSE" => 79372236, "WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_RESPONSE" => 140454523, "WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTACTION" => 199554265, "WIRE_TYPE_AIMDK_MSGS_MSG_PMUSTATE" => 204132558,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_RESPONSE" => 209411637, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_RESPONSE" => 227481519, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_REQUEST" => 244023954,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_REQUEST" => 299800460, "WIRE_TYPE_AIMDK_MSGS_SRV_MIGRATESYSTEMSTATE_RESPONSE" => 302389566, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_AIMDK_MSGS_SRV_GETALLJOINTSTATE_REQUEST" => 524795941,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_RESPONSE" => 534944956, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_RESPONSE" => 538721688, "WIRE_TYPE_AIMDK_MSGS_MSG_QRPOINT" => 567892440, "WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_REQUEST" => 646080136,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMANDARRAY" => 650602102, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_RESPONSE" => 657390085, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_RESPONSE" => 704737534, "WIRE_TYPE_AIMDK_MSGS_SRV_EXECUTEACTIONRESOURCE_RESPONSE" => 717098532,
    "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONTASKRESPONSE" => 822121622, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATE" => 917867841, "WIRE_TYPE_AIMDK_MSGS_MSG_MCPRESETMOTION" => 954120620, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOINFO" => 975053605,
    "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATEARRAY" => 1023290089, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_REQUEST" => 1124432708, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST" => 1129172276,
    "WIRE_TYPE_AIMDK_MSGS_MSG_SYSTEMSTATUS" => 1144187586, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_AIMDK_MSGS_MSG_RESPONSEHEADER" => 1215259315, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_REQUEST" => 1231454909,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONINFO" => 1255583339, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMCACTION_REQUEST" => 1281697475, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_AIMDK_MSGS_MSG_SLAVEDEVICE" => 1433127574, "WIRE_TYPE_NAV_MSGS_MSG_MAPMETADATA" => 1471549179, "WIRE_TYPE_AIMDK_MSGS_MSG_DOMAINERRORSTATE" => 1490444202, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDTOUCHSENSORDATA" => 1500866717,
    "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768, "WIRE_TYPE_AIMDK_MSGS_MSG_MCINPUTSOURCE" => 1511014142, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST" => 1535021743, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_RESPONSE" => 1541351402,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE" => 1619176545, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST" => 1796012017, "WIRE_TYPE_AIMDK_MSGS_MSG_FOCUSREQUESTER" => 1854586807, "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_RESPONSE" => 1916496670, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETSTOREDMAPBYNAME_REQUEST" => 1991924562, "WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_RESPONSE" => 2008906820, "WIRE_TYPE_AIMDK_MSGS_MSG_MCLOCOMOTIONVELOCITY" => 2055449551, "WIRE_TYPE_AIMDK_MSGS_MSG_PROCESSEDAUDIOOUTPUT" => 2078619638,
    "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSREQUEST" => 2174867189, "WIRE_TYPE_AIMDK_MSGS_MSG_NAVIPOINT" => 2202565801, "WIRE_TYPE_AIMDK_MSGS_SRV_GETROBOTRESOURCES_REQUEST" => 2250876200, "WIRE_TYPE_AIMDK_MSGS_MSG_PATH" => 2276519290,
    "WIRE_TYPE_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL" => 2338832216, "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_REQUEST" => 2360957751, "WIRE_TYPE_AIMDK_MSGS_MSG_MESSAGEHEADER" => 2385040157,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONCOMMAND" => 2400132796, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_RESPONSE" => 2408898420, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDTYPE" => 2443046388,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HRPOINT" => 2468348579, "WIRE_TYPE_AIMDK_MSGS_MSG_REQUESTHEADER" => 2542151319, "WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_RESPONSE" => 2549948024, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_REQUEST" => 2615930930,
    "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONREQUEST" => 2631304329, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMICSOURCEREQUEST_REQUEST" => 2661607062, "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTION" => 2664722207, "WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_REQUEST" => 2688115674,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCPRESETMOTION_RESPONSE" => 2771569568, "WIRE_TYPE_AIMDK_MSGS_MSG_TOUCHSTATE" => 2782404985,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYAUDIOFILE_REQUEST" => 2799952767, "WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_REQUEST" => 2810698406, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMICSOURCEREQUEST_RESPONSE" => 2820382046, "WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" => 2849356969,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_REQUEST" => 2940996771, "WIRE_TYPE_AIMDK_MSGS_MSG_CURRENTVERSION" => 2986673378, "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONRESPONSE" => 3049146615, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATECHANGE" => 3053830960,
    "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTSTATE" => 3065066612, "WIRE_TYPE_AIMDK_MSGS_SRV_GETHANDTYPE_REQUEST" => 3072700052, "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMANDARRAY" => 3098650221, "WIRE_TYPE_AIMDK_MSGS_SRV_ABANDONAUDIOFOCUS_RESPONSE" => 3124937206,
    "WIRE_TYPE_AIMDK_MSGS_SRV_PLAYTTS_REQUEST" => 3172073970, "WIRE_TYPE_AIMDK_MSGS_SRV_SETAGENTPROPERTIESREQUEST_REQUEST" => 3173321840, "WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_REQUEST" => 3293174382, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMUTE_REQUEST" => 3351576344,
    "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIESVALUE" => 3364410748, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYTTSRESPONSE" => 3385115211, "WIRE_TYPE_AIMDK_MSGS_SRV_GETSYSTEMSTATE_RESPONSE" => 3425194979, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_RESPONSE" => 3515973165, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_RESPONSE" => 3528953586, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
    "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCINPUTSOURCE_REQUEST" => 3549054894, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOFILE" => 3579081571, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE2D" => 3590124308, "WIRE_TYPE_AIMDK_MSGS_SRV_GETMUTE_RESPONSE" => 3602996008,
    "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTIES" => 3612583815, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_AIMDK_MSGS_MSG_MCCONTROLAREA" => 3651527387, "WIRE_TYPE_AIMDK_MSGS_MSG_PLAYSTATETYPE" => 3835341712,
    "WIRE_TYPE_AIMDK_MSGS_SRV_GETCURRENTINPUTSOURCE_REQUEST" => 3848593751, "WIRE_TYPE_AIMDK_MSGS_SRV_SETMCACTION_RESPONSE" => 3876479885, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIODATA" => 3918444229, "WIRE_TYPE_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE" => 3921713298,
    "WIRE_TYPE_AIMDK_MSGS_MSG_FACEEMOJISTATUS" => 3927029944, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOPLAYBACK" => 3933543948, "WIRE_TYPE_AIMDK_MSGS_SRV_SETVOLUME_RESPONSE" => 3968781137, "WIRE_TYPE_AIMDK_MSGS_MSG_COMMONSTATE" => 3995007133,
    "WIRE_TYPE_AIMDK_MSGS_MSG_HANDSTATEARRAY" => 4010840554, "WIRE_TYPE_AIMDK_MSGS_MSG_HANDCOMMAND" => 4083234805, "WIRE_TYPE_AIMDK_MSGS_MSG_JOINTCOMMAND" => 4090886800, "WIRE_TYPE_AIMDK_MSGS_SRV_REQUESTAUDIOFOCUS_RESPONSE" => 4137658290,
    "WIRE_TYPE_AIMDK_MSGS_MSG_QRCODE" => 4199916347, "WIRE_TYPE_AIMDK_MSGS_SRV_SETPMULED_RESPONSE" => 4207122938, "WIRE_TYPE_AIMDK_MSGS_MSG_AUDIOCAPTURE" => 4228398433, "WIRE_TYPE_AIMDK_MSGS_SRV_GETVOLUME_REQUEST" => 4271663983,
    "WIRE_TYPE_AIMDK_MSGS_MSG_MCACTIONSTATUS" => 4286400681
);
our %OFFICIAL_CONSTANTS = (
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_DUPLEX_TIMEOUT" => 5, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_ENVIRONMENT_SWITCH" => 6, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_GREET" => 3, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_HEAD_FOLLOW" => 4,
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE" => 1, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_LANGUAGE_LIST" => 9, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_RUN_MODE" => 2, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_SITE_SWITCH" => 8,
    "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_UNDEFINED" => 0, "CONST_AIMDK_MSGS_MSG_AGENTPROPERTYIDTYPE_AGENT_PROPERTY_WELCOME_STATUS" => 7, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_BEGIN" => 1, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_END" => 3,
    "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_NONE" => 0, "CONST_AIMDK_MSGS_MSG_AUDIOVADSTATETYPE_AUDIO_VAD_STATE_PROCESSING" => 2, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_ABORTED" => 3, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_CREATED" => 300,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_FAILURE" => 2, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_INVALID" => 5, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_IN_MANUAL" => 6, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_NOT_READY" => 100,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_PENDING" => 200, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_RUNNING" => 400, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_SUCCESS" => 1, "CONST_AIMDK_MSGS_MSG_COMMONSTATE_TIMEOUT" => 4,
    "CONST_AIMDK_MSGS_MSG_COMMONSTATE_UNKNOWN" => 0, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DAMPING" => 1, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISABLE" => 3, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_DISCONNECT" => 4,
    "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_NONE" => 0, "CONST_AIMDK_MSGS_MSG_DOMAINERRORSTATE_POWERDOWN" => 2, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_FINISHED" => 3, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_IDLE" => 0,
    "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_RUNNING" => 2, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_START" => 1, "CONST_AIMDK_MSGS_MSG_FACEEMOJISTATUS_STATUS_STOPPED" => 4, "CONST_AIMDK_MSGS_MSG_HANDTYPE_CLAW" => 2,
    "CONST_AIMDK_MSGS_MSG_HANDTYPE_ERROR" => 255, "CONST_AIMDK_MSGS_MSG_HANDTYPE_LEISAI_NIMBLE_HANDS" => 3, "CONST_AIMDK_MSGS_MSG_HANDTYPE_NIMBLE_HANDS" => 1, "CONST_AIMDK_MSGS_MSG_HANDTYPE_NONE" => 0,
    "CONST_AIMDK_MSGS_MSG_MCACTION_ASCEND_STAIRS" => 2006, "CONST_AIMDK_MSGS_MSG_MCACTION_CROUCH_DOWN_DEFAULT" => 2002, "CONST_AIMDK_MSGS_MSG_MCACTION_DAMPING_DEFAULT" => 3, "CONST_AIMDK_MSGS_MSG_MCACTION_DESCEND_STAIRS" => 2008,
    "CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_DEFAULT" => 100, "CONST_AIMDK_MSGS_MSG_MCACTION_JOINT_FREEZE" => 101, "CONST_AIMDK_MSGS_MSG_MCACTION_LIE_DOWN_DEFAULT" => 2004, "CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_DEFAULT" => 300,
    "CONST_AIMDK_MSGS_MSG_MCACTION_LOCOMOTION_STEP" => 302, "CONST_AIMDK_MSGS_MSG_MCACTION_PASSIVE_DEFAULT" => 1, "CONST_AIMDK_MSGS_MSG_MCACTION_RUN_DEFAULT" => 301, "CONST_AIMDK_MSGS_MSG_MCACTION_SIT_DOWN_DEFAULT" => 2000,
    "CONST_AIMDK_MSGS_MSG_MCACTION_SOFT_EMERGENCY_STOP" => 2, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_BODY_CONTROL" => 201, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_DEFAULT" => 200, "CONST_AIMDK_MSGS_MSG_MCACTION_STAND_UP_DEFAULT" => 2005,
    "CONST_AIMDK_MSGS_MSG_MCACTION_VR_REMOTE_CONTROLLER" => 400, "CONST_AIMDK_MSGS_MSG_MCACTION_ZERO_TORQUE_DEFAULT" => 4, "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_IDLE" => 0, "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_RUNNING" => 100,
    "CONST_AIMDK_MSGS_MSG_MCACTIONSTATUS_TRANSITION" => 200, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_HEAD" => 4, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_LEFT_HAND" => 1, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_NONE" => 0,
    "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_RIGHT_HAND" => 2, "CONST_AIMDK_MSGS_MSG_MCCONTROLAREA_WAIST" => 8, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ADD" => 1001, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DELETE" => 1003,
    "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_DISABLE" => 2002, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_ENABLE" => 2001, "CONST_AIMDK_MSGS_MSG_MCINPUTACTION_INPUTACTION_MODIFY" => 1002, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLAP_HAND" => 1008,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_CLIPFIST" => 1009, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_FLYING_KISS_HAND" => 1004, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_HITCLAP" => 3015, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE1" => 3013,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BASSDANCE2" => 3014, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BLOWKISS" => 3012, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_BOW" => 3001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHEER" => 3011,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_CHESTWAVE" => 3010, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HANDX" => 3009, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_HUG" => 3008, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIGHTWAVE" => 3007,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_LIKE" => 3002, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOPOSTURE" => 3018, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_PHOTOTRIPPLEPOSTURE" => 3019, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SAD" => 3006,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SPEAK" => 3016, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_SWEATHEART" => 3004, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_INTERACTION_YE" => 3003, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_POINT_HEAD" => 4001,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_RAISE_HAND" => 1001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SALUTE" => 1013, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HAND" => 1003, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_SHAKE_HEAD" => 4002,
    "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_TURN_WAVE_HAND" => 2001, "CONST_AIMDK_MSGS_MSG_MCPRESETMOTION_WAVE_HAND" => 1002, "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_CLOSED" => 0, "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_PLAYING" => 1,
    "CONST_AIMDK_MSGS_MSG_PLAYSTATETYPE_PLAYER_STATE_STOPED" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_CLOSURE" => 1, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_LINES" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_DRAWING_UNDEFINED" => 0,
    "CONST_AIMDK_MSGS_MSG_REGION_REGION_UNDEFINED" => 0, "CONST_AIMDK_MSGS_MSG_REGION_REGION_VIRTUAL_WALL" => 2, "CONST_AIMDK_MSGS_MSG_REGION_REGION_WORKING_SPACE" => 1, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK" => 4,
    "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_FALLBACK_MOVE" => 5, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_INITIAL" => 0, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_MOVE" => 2, "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_READY" => 1,
    "CONST_AIMDK_MSGS_MSG_SYSTEMSTATUS_IN_ROLLBACK" => 3, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_IDLE" => 1, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_ONCE" => 4, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TRIPLE" => 6,
    "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_PAT_TWICE" => 5, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_SLIDE" => 3, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_TOUCH" => 2, "CONST_AIMDK_MSGS_MSG_TOUCHSTATE_UNKNOWN" => 0,
    "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_BACKGROUND_L1" => 1, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_INTERACTION_L6" => 6, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_MISSION_L4" => 4, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SAFETY_L10" => 10,
    "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SERVICE_L2" => 2, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_SYSTEM_L7" => 7, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_UNKNOWN" => 0, "CONST_AIMDK_MSGS_MSG_TTSPRIORITYLEVEL_WARNING_L8" => 8,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ABNORMAL" => 70, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ACTCUTE" => 150, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ADORE" => 200, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_ANGRY" => 180,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_BORING_1" => 60, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CHARGE" => 220, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CLOSE" => 40, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_CONFUSE" => 130,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEADORE" => 210, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEANGRY" => 190, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_1" => 100, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_EXTREMEHAPPY_2" => 101,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_HAPPY" => 90, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_OPEN" => 50, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SAD" => 110, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SERIOUS" => 160,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SHOCK" => 140, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SLEEPY" => 80, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_SYMPATHY" => 120, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_EYE_THINKING" => 170,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_BLINK" => 1, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_1" => 10, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CALM_2" => 11, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_1" => 30,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_2" => 31, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_3" => 32, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_CUTE_4" => 33, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_IDLE_GAME" => 20,
    "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_LOOP" => 2, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_PLAYEMOJI_REQUEST_EMOTION_UNKNOWN" => 0, "CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_LOOP" => 2,
    "CONST_AIMDK_MSGS_SRV_PLAYVIDEOGROUP_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_LOOP" => 2, "CONST_AIMDK_MSGS_SRV_PLAYVIDEO_REQUEST_EMOTION_MODE_ONCE" => 1, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_BREATH" => 1,
    "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_CONSTANT" => 0, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLASH" => 2, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_FLOW" => 3, "CONST_AIMDK_MSGS_SRV_SETPMULED_REQUEST_LED_STRIP_MODE_MAX" => 4,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
    "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
    "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/agent/process_audio_output" => 'feedback',
    "/aima/hal/imu/chest/state" => 'feedback',
    "/aima/hal/imu/torso/state" => 'feedback',
    "/aima/hal/joint/arm/command" => 'feedback',
    "/aima/hal/joint/arm/state" => 'feedback',
    "/aima/hal/joint/hand/command" => 'feedback',
    "/aimdk_5Fmsgs/srv/GetAllJointState" => 'command',
    "/aimdk_5Fmsgs/srv/GetCurrentInputSource" => 'command',
    "/aimdk_5Fmsgs/srv/GetHandType" => 'command',
    "/aimdk_5Fmsgs/srv/GetMcAction" => 'command',
    "/aimdk_5Fmsgs/srv/GetMute" => 'command',
    "/aima/hal/joint/head/command" => 'command',
    "/aima/hal/joint/leg/command" => 'command',
    "/aima/hal/joint/waist/command" => 'command',
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 1, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 208, 191, 0, 0, 0, 0, 0, 0, 252, 63, 1, 1);
my @RECORD_FIELDS = (
    { name => "position", num => 1, idx => 0, off => 20, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 224, 63] },
    { name => "velocity", num => 2, idx => 0, off => 28, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 208, 191] },
    { name => "effort", num => 3, idx => 0, off => 36, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 252, 63] },
    { name => "error_code", num => 4, idx => 0, off => 44, w => 2, big => 0, sample => [1, 1] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('agibot.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('agibot.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('agibot.cdr.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('agibot.cdr.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agibot.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agibot.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agibot.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agibot.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 32;
our $DOMAIN_CONTROL_HZ = 500;
our $AIMDK_ACTION_IDLE = 0;
our $AIMDK_ACTION_JOINT_CONTROL = 1;
our $AIMDK_ACTION_WHOLE_BODY = 2;
our $AIMDK_HAND_OMNI = 1;
our $AIMDK_AUDIO_DUPLEX = 2;
our $AIMDK_POWER_ACTIVE = 1;
our $AIMDK_SAFETY_OK = 0;
our $AIMDK_SAFETY_ESTOP = 3;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub aimdk_lifecycle_cmd_sample { return { action_mode_code => 2, power_domain_idx => 1, enable_motion_bit => 1, head_follow_bit => 1, watchdog_ms => 100 }; }
sub aimdk_lifecycle_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{action_mode_code}, 0, 8); return 0 unless _wros_is_int_in($r->{power_domain_idx}, 0, 7); return 0 unless _wros_is_int_in($r->{enable_motion_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{head_follow_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 10, 5000); return 1; }
sub aimdk_lifecycle_cmd_encode { my ($r) = @_; return undef unless aimdk_lifecycle_cmd_validate($r); return [_wros_i32_le_bytes(1464992257), _wros_i32_le_bytes($r->{action_mode_code}), _wros_i32_le_bytes($r->{power_domain_idx}), _wros_i32_le_bytes($r->{enable_motion_bit}), _wros_i32_le_bytes($r->{head_follow_bit}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub aimdk_lifecycle_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992257; my $r = { action_mode_code => _wros_read_i32_le($b, 4), power_domain_idx => _wros_read_i32_le($b, 8), enable_motion_bit => _wros_read_i32_le($b, 12), head_follow_bit => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return aimdk_lifecycle_cmd_validate($r) ? $r : undef; }
sub AimdkLifecycleCmd { return aimdk_lifecycle_cmd_sample(); }
sub aimdk_whole_body_joint_cmd_sample { return { limb_group_idx => 1, joint_slot_idx => 6, pos_target_mrad => 520, vel_limit_mrad_s => 1200, effort_limit_mnm => 22000 }; }
sub aimdk_whole_body_joint_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{limb_group_idx}, 0, 5); return 0 unless _wros_is_int_in($r->{joint_slot_idx}, 0, 31); return 0 unless _wros_is_int_in($r->{pos_target_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{vel_limit_mrad_s}, -6000, 6000); return 0 unless _wros_is_int_in($r->{effort_limit_mnm}, -150000, 150000); return 1; }
sub aimdk_whole_body_joint_cmd_encode { my ($r) = @_; return undef unless aimdk_whole_body_joint_cmd_validate($r); return [_wros_i32_le_bytes(1464992258), _wros_i32_le_bytes($r->{limb_group_idx}), _wros_i32_le_bytes($r->{joint_slot_idx}), _wros_i32_le_bytes($r->{pos_target_mrad}), _wros_i32_le_bytes($r->{vel_limit_mrad_s}), _wros_i32_le_bytes($r->{effort_limit_mnm})]; }
sub aimdk_whole_body_joint_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992258; my $r = { limb_group_idx => _wros_read_i32_le($b, 4), joint_slot_idx => _wros_read_i32_le($b, 8), pos_target_mrad => _wros_read_i32_le($b, 12), vel_limit_mrad_s => _wros_read_i32_le($b, 16), effort_limit_mnm => _wros_read_i32_le($b, 20) }; return aimdk_whole_body_joint_cmd_validate($r) ? $r : undef; }
sub AimdkWholeBodyJointCmd { return aimdk_whole_body_joint_cmd_sample(); }
sub aimdk_dex_hand_cmd_sample { return { hand_side_code => 1, finger_mask => 31, closure_permille => 680, speed_permille => 450, tactile_cap_mn => 8000 }; }
sub aimdk_dex_hand_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{hand_side_code}, 0, 1); return 0 unless _wros_is_int_in($r->{finger_mask}, 0, 31); return 0 unless _wros_is_int_in($r->{closure_permille}, 0, 1000); return 0 unless _wros_is_int_in($r->{speed_permille}, 1, 1000); return 0 unless _wros_is_int_in($r->{tactile_cap_mn}, 100, 25000); return 1; }
sub aimdk_dex_hand_cmd_encode { my ($r) = @_; return undef unless aimdk_dex_hand_cmd_validate($r); return [_wros_i32_le_bytes(1464992259), _wros_i32_le_bytes($r->{hand_side_code}), _wros_i32_le_bytes($r->{finger_mask}), _wros_i32_le_bytes($r->{closure_permille}), _wros_i32_le_bytes($r->{speed_permille}), _wros_i32_le_bytes($r->{tactile_cap_mn})]; }
sub aimdk_dex_hand_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992259; my $r = { hand_side_code => _wros_read_i32_le($b, 4), finger_mask => _wros_read_i32_le($b, 8), closure_permille => _wros_read_i32_le($b, 12), speed_permille => _wros_read_i32_le($b, 16), tactile_cap_mn => _wros_read_i32_le($b, 20) }; return aimdk_dex_hand_cmd_validate($r) ? $r : undef; }
sub AimdkDexHandCmd { return aimdk_dex_hand_cmd_sample(); }
sub aimdk_system_telemetry_sample { return { system_state_code => 2, active_dof_cnt => 32, pack_voltage_mv => 48200, joint_pos_mrad => 515, safety_fault_mask => 0 }; }
sub aimdk_system_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{system_state_code}, 0, 8); return 0 unless _wros_is_int_in($r->{active_dof_cnt}, 1, 32); return 0 unless _wros_is_int_in($r->{pack_voltage_mv}, 36000, 58800); return 0 unless _wros_is_int_in($r->{joint_pos_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{safety_fault_mask}, 0, 255); return 1; }
sub aimdk_system_telemetry_encode { my ($r) = @_; return undef unless aimdk_system_telemetry_validate($r); return [_wros_i32_le_bytes(1464992260), _wros_i32_le_bytes($r->{system_state_code}), _wros_i32_le_bytes($r->{active_dof_cnt}), _wros_i32_le_bytes($r->{pack_voltage_mv}), _wros_i32_le_bytes($r->{joint_pos_mrad}), _wros_i32_le_bytes($r->{safety_fault_mask})]; }
sub aimdk_system_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992260; my $r = { system_state_code => _wros_read_i32_le($b, 4), active_dof_cnt => _wros_read_i32_le($b, 8), pack_voltage_mv => _wros_read_i32_le($b, 12), joint_pos_mrad => _wros_read_i32_le($b, 16), safety_fault_mask => _wros_read_i32_le($b, 20) }; return aimdk_system_telemetry_validate($r) ? $r : undef; }
sub AimdkSystemTelemetry { return aimdk_system_telemetry_sample(); }
sub new_aimdk_lifecycle_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AimdkLifecycleClient'; }
package UwRosV2::PlatformRobot::AimdkLifecycleClient;
sub transition_mc_action { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::aimdk_lifecycle_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_aimdk_whole_body_motion_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AimdkWholeBodyMotionClient'; }
package UwRosV2::PlatformRobot::AimdkWholeBodyMotionClient;
sub publish_whole_body_joints { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::aimdk_whole_body_joint_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_aimdk_dex_hand_effector_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AimdkDexHandEffectorClient'; }
package UwRosV2::PlatformRobot::AimdkDexHandEffectorClient;
sub set_dex_hand_grasp { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::aimdk_dex_hand_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_aimdk_system_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AimdkSystemTelemetryClient'; }
package UwRosV2::PlatformRobot::AimdkSystemTelemetryClient;
sub decode_system_telemetry { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::aimdk_system_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 38;
our $MUJOCO_NV = 37;
our $MUJOCO_NU = 31;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',AimdkClient::GetMcAction,AimdkClient::SetMcAction,AimdkClient::SetMcPreset,AimdkClient::SetMcInputSource,AimdkClient::GetJointState,AimdkClient::SendJointCommand,AimdkClient::SetHandCommand,AimdkClient::GetHandState,AimdkClient::SetWaistMove,AimdkClient::SetLocomotionVel,AimdkClient::GetImuChest,AimdkClient::GetImuTorso,AimdkClient::GetBatteryState,AimdkClient::TriggerEmergencyStop,AimdkClient::SetHeadGaze,AimdkClient::PlayAudioSegment,AimdkClient::GetTouchSensor,AimdkClient::ClearFault,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',aimdk_msgs,aimdk_mc,aimdk_hand,aimdk_hal,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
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
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
