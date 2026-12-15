<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agibot.v1";
    public const DEFAULT_VERSION = 65536;
    public const DEFAULT_PROFILE_ID = 0;
    public const HAS_PROFILE = false;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 5;
    public const WIRE_TYPE_COUNT = 133;
    public const OFFICIAL_RECORD_COUNT = 133;
    public const OFFICIAL_CONSTANT_COUNT = 176;
    public const ROUTE_COUNT = 358;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 200;
    public const COMMAND_ROUTE_COUNT = 158;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 18;
    public const OPERATIONS = [
        "agibot.version", "agibot.cdr.decode", "agibot.cdr.encode", "agibot.feedback.submit",
        "agibot.feedback.take", "agibot.command.submit", "agibot.command.result"
    ];
    public const PROFILES = [
        "PROFILE_N_0_8_1" => 2049, "PROFILE_N_0_8_2" => 2050, "PROFILE_N_0_9_0" => 2304, "PROFILE_N_1_0_0" => 65536,
        "PROFILE_N_1_1_0" => 65792
    ];
    public const WIRE_TYPES = [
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
    ];
    public const OFFICIAL_CONSTANTS = [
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
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/agent/process_audio_output", "/aima/hal/imu/chest/state", "/aima/hal/imu/torso/state", "/aima/hal/joint/arm/command",
        "/aima/hal/joint/arm/state", "/aima/hal/joint/hand/command", "/aimdk_5Fmsgs/srv/GetAllJointState", "/aimdk_5Fmsgs/srv/GetCurrentInputSource",
        "/aimdk_5Fmsgs/srv/GetHandType", "/aimdk_5Fmsgs/srv/GetMcAction", "/aimdk_5Fmsgs/srv/GetMute", "/aima/hal/joint/arm/command",
        "/aima/hal/joint/hand/command", "/aima/hal/joint/head/command", "/aima/hal/joint/leg/command", "/aima/hal/joint/waist/command"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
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
    ];
    private const OFFICIAL_RECORD_SET = [
        "aimdk_msgs/msg/AgentProperties" => true, "aimdk_msgs/msg/AgentPropertiesValue" => true, "aimdk_msgs/msg/AgentPropertyIdType" => true, "aimdk_msgs/msg/AudioCapture" => true,
        "aimdk_msgs/msg/AudioData" => true, "aimdk_msgs/msg/AudioFile" => true, "aimdk_msgs/msg/AudioInfo" => true, "aimdk_msgs/msg/AudioPlayback" => true,
        "aimdk_msgs/msg/AudioVadStateType" => true, "aimdk_msgs/msg/CommonRequest" => true, "aimdk_msgs/msg/CommonResponse" => true, "aimdk_msgs/msg/CommonState" => true,
        "aimdk_msgs/msg/CommonTaskResponse" => true, "aimdk_msgs/msg/CurrentVersion" => true, "aimdk_msgs/msg/DomainErrorState" => true, "aimdk_msgs/msg/FaceEmojiStatus" => true,
        "aimdk_msgs/msg/FocusRequester" => true, "aimdk_msgs/msg/FocusResponse" => true, "aimdk_msgs/msg/HRPoint" => true, "aimdk_msgs/msg/HandCommand" => true,
        "aimdk_msgs/msg/HandCommandArray" => true, "aimdk_msgs/msg/HandState" => true, "aimdk_msgs/msg/HandStateArray" => true, "aimdk_msgs/msg/HandTouchSensorData" => true,
        "aimdk_msgs/msg/HandType" => true, "aimdk_msgs/msg/JointCommand" => true, "aimdk_msgs/msg/JointCommandArray" => true, "aimdk_msgs/msg/JointState" => true,
        "aimdk_msgs/msg/JointStateArray" => true, "aimdk_msgs/msg/McAction" => true, "aimdk_msgs/msg/McActionCommand" => true, "aimdk_msgs/msg/McActionInfo" => true,
        "aimdk_msgs/msg/McActionStatus" => true, "aimdk_msgs/msg/McControlArea" => true, "aimdk_msgs/msg/McInputAction" => true, "aimdk_msgs/msg/McInputSource" => true,
        "aimdk_msgs/msg/McLocomotionVelocity" => true, "aimdk_msgs/msg/McPresetMotion" => true, "aimdk_msgs/msg/MessageHeader" => true, "aimdk_msgs/msg/NaviPoint" => true,
        "aimdk_msgs/msg/Path" => true, "aimdk_msgs/msg/PlayStateChange" => true, "aimdk_msgs/msg/PlayStateType" => true, "aimdk_msgs/msg/PlayTtsRequest" => true,
        "aimdk_msgs/msg/PlayTtsResponse" => true, "aimdk_msgs/msg/PmuState" => true, "aimdk_msgs/msg/ProcessedAudioOutput" => true, "aimdk_msgs/msg/QRCode" => true,
        "aimdk_msgs/msg/QRPoint" => true, "aimdk_msgs/msg/Region" => true, "aimdk_msgs/msg/RequestHeader" => true, "aimdk_msgs/msg/ResponseHeader" => true,
        "aimdk_msgs/msg/RobotResource" => true, "aimdk_msgs/msg/SlaveDevice" => true, "aimdk_msgs/msg/SystemStatus" => true, "aimdk_msgs/msg/TouchState" => true,
        "aimdk_msgs/msg/TtsPriorityLevel" => true, "aimdk_msgs/srv/AbandonAudioFocus_Request" => true, "aimdk_msgs/srv/AbandonAudioFocus_Response" => true, "aimdk_msgs/srv/ExecuteActionResource_Request" => true,
        "aimdk_msgs/srv/ExecuteActionResource_Response" => true, "aimdk_msgs/srv/GetAllJointState_Request" => true, "aimdk_msgs/srv/GetAllJointState_Response" => true, "aimdk_msgs/srv/GetCurrentInputSource_Request" => true,
        "aimdk_msgs/srv/GetCurrentInputSource_Response" => true, "aimdk_msgs/srv/GetHandType_Request" => true, "aimdk_msgs/srv/GetHandType_Response" => true, "aimdk_msgs/srv/GetMcAction_Request" => true,
        "aimdk_msgs/srv/GetMcAction_Response" => true, "aimdk_msgs/srv/GetMicSourceRequest_Request" => true, "aimdk_msgs/srv/GetMicSourceRequest_Response" => true, "aimdk_msgs/srv/GetMute_Request" => true,
        "aimdk_msgs/srv/GetMute_Response" => true, "aimdk_msgs/srv/GetRobotResources_Request" => true, "aimdk_msgs/srv/GetRobotResources_Response" => true, "aimdk_msgs/srv/GetStoredMapByName_Request" => true,
        "aimdk_msgs/srv/GetStoredMapByName_Response" => true, "aimdk_msgs/srv/GetSystemState_Request" => true, "aimdk_msgs/srv/GetSystemState_Response" => true, "aimdk_msgs/srv/GetVolume_Request" => true,
        "aimdk_msgs/srv/GetVolume_Response" => true, "aimdk_msgs/srv/MigrateSystemState_Request" => true, "aimdk_msgs/srv/MigrateSystemState_Response" => true, "aimdk_msgs/srv/PlayAudioFile_Request" => true,
        "aimdk_msgs/srv/PlayAudioFile_Response" => true, "aimdk_msgs/srv/PlayEmoji_Request" => true, "aimdk_msgs/srv/PlayEmoji_Response" => true, "aimdk_msgs/srv/PlayTts_Request" => true,
        "aimdk_msgs/srv/PlayTts_Response" => true, "aimdk_msgs/srv/PlayVideoGroup_Request" => true, "aimdk_msgs/srv/PlayVideoGroup_Response" => true, "aimdk_msgs/srv/PlayVideo_Request" => true,
        "aimdk_msgs/srv/PlayVideo_Response" => true, "aimdk_msgs/srv/RequestAudioFocus_Request" => true, "aimdk_msgs/srv/RequestAudioFocus_Response" => true, "aimdk_msgs/srv/SetAgentPropertiesRequest_Request" => true,
        "aimdk_msgs/srv/SetAgentPropertiesRequest_Response" => true, "aimdk_msgs/srv/SetMcAction_Request" => true, "aimdk_msgs/srv/SetMcAction_Response" => true, "aimdk_msgs/srv/SetMcInputSource_Request" => true,
        "aimdk_msgs/srv/SetMcInputSource_Response" => true, "aimdk_msgs/srv/SetMcPresetMotion_Request" => true, "aimdk_msgs/srv/SetMcPresetMotion_Response" => true, "aimdk_msgs/srv/SetMicSourceRequest_Request" => true,
        "aimdk_msgs/srv/SetMicSourceRequest_Response" => true, "aimdk_msgs/srv/SetMute_Request" => true, "aimdk_msgs/srv/SetMute_Response" => true, "aimdk_msgs/srv/SetPmuLed_Request" => true,
        "aimdk_msgs/srv/SetPmuLed_Response" => true, "aimdk_msgs/srv/SetVolume_Request" => true, "aimdk_msgs/srv/SetVolume_Response" => true, "builtin_interfaces/msg/Time" => true,
        "geometry_msgs/msg/Point" => true, "geometry_msgs/msg/Point32" => true, "geometry_msgs/msg/Polygon" => true, "geometry_msgs/msg/Pose" => true,
        "geometry_msgs/msg/Pose2D" => true, "geometry_msgs/msg/PoseWithCovariance" => true, "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Twist" => true,
        "geometry_msgs/msg/TwistWithCovariance" => true, "geometry_msgs/msg/Vector3" => true, "nav_msgs/msg/MapMetaData" => true, "nav_msgs/msg/Odometry" => true,
        "sensor_msgs/msg/CameraInfo" => true, "sensor_msgs/msg/CompressedImage" => true, "sensor_msgs/msg/Image" => true, "sensor_msgs/msg/Imu" => true,
        "sensor_msgs/msg/PointCloud2" => true, "sensor_msgs/msg/PointField" => true, "sensor_msgs/msg/RegionOfInterest" => true, "std_msgs/msg/Header" => true,
        "std_msgs/msg/String" => true
    ];
    private const ROUTE_SET = [
        "/agent/process_audio_output" => true, "/aima/hal/imu/chest/state" => true, "/aima/hal/imu/torso/state" => true, "/aima/hal/joint/arm/command" => true,
        "/aima/hal/joint/arm/state" => true, "/aima/hal/joint/hand/command" => true, "/aimdk_5Fmsgs/srv/GetAllJointState" => true, "/aimdk_5Fmsgs/srv/GetCurrentInputSource" => true,
        "/aimdk_5Fmsgs/srv/GetHandType" => true, "/aimdk_5Fmsgs/srv/GetMcAction" => true, "/aimdk_5Fmsgs/srv/GetMute" => true, "/aima/hal/joint/arm/command" => true,
        "/aima/hal/joint/hand/command" => true, "/aima/hal/joint/head/command" => true, "/aima/hal/joint/leg/command" => true, "/aima/hal/joint/waist/command" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 1, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 208, 191, 0, 0, 0, 0, 0, 0, 252, 63, 1, 1];
    private const RECORD_FIELDS = [
        ["name" => "position", "num" => 1, "idx" => 0, "off" => 20, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 224, 63]],
        ["name" => "velocity", "num" => 2, "idx" => 0, "off" => 28, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 208, 191]],
        ["name" => "effort", "num" => 3, "idx" => 0, "off" => 36, "w" => 8, "big" => false, "sample" => [0, 0, 0, 0, 0, 0, 252, 63]],
        ["name" => "error_code", "num" => 4, "idx" => 0, "off" => 44, "w" => 2, "big" => false, "sample" => [1, 1]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("agibot.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("agibot.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("agibot.cdr.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("agibot.cdr.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("agibot.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("agibot.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("agibot.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("agibot.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 32;
    public const DOMAIN_CONTROL_HZ = 500;
    public const AIMDK_ACTION_IDLE = 0;
    public const AIMDK_ACTION_JOINT_CONTROL = 1;
    public const AIMDK_ACTION_WHOLE_BODY = 2;
    public const AIMDK_HAND_OMNI = 1;
    public const AIMDK_AUDIO_DUPLEX = 2;
    public const AIMDK_POWER_ACTIVE = 1;
    public const AIMDK_SAFETY_OK = 0;
    public const AIMDK_SAFETY_ESTOP = 3;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 38;
    public const MUJOCO_NV = 37;
    public const MUJOCO_NU = 31;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "AimdkClient::GetMcAction" => true,
        "AimdkClient::SetMcAction" => true,
        "AimdkClient::SetMcPreset" => true,
        "AimdkClient::SetMcInputSource" => true,
        "AimdkClient::GetJointState" => true,
        "AimdkClient::SendJointCommand" => true,
        "AimdkClient::SetHandCommand" => true,
        "AimdkClient::GetHandState" => true,
        "AimdkClient::SetWaistMove" => true,
        "AimdkClient::SetLocomotionVel" => true,
        "AimdkClient::GetImuChest" => true,
        "AimdkClient::GetImuTorso" => true,
        "AimdkClient::GetBatteryState" => true,
        "AimdkClient::TriggerEmergencyStop" => true,
        "AimdkClient::SetHeadGaze" => true,
        "AimdkClient::PlayAudioSegment" => true,
        "AimdkClient::GetTouchSensor" => true,
        "AimdkClient::ClearFault" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "aimdk_msgs" => true,
        "aimdk_mc" => true,
        "aimdk_hand" => true,
        "aimdk_hal" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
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
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class AimdkLifecycleCmd {
    public const MAGIC = 1464992257;
    public int $actionModeCode;
    public int $powerDomainIdx;
    public int $enableMotionBit;
    public int $headFollowBit;
    public int $watchdogMs;
    public function __construct(int $actionModeCode = 2, int $powerDomainIdx = 1, int $enableMotionBit = 1, int $headFollowBit = 1, int $watchdogMs = 100) {
        $this->actionModeCode = $actionModeCode; $this->powerDomainIdx = $powerDomainIdx; $this->enableMotionBit = $enableMotionBit; $this->headFollowBit = $headFollowBit; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->actionModeCode >= 0 && $this->actionModeCode <= 8 && $this->powerDomainIdx >= 0 && $this->powerDomainIdx <= 7 && $this->enableMotionBit >= 0 && $this->enableMotionBit <= 1 && $this->headFollowBit >= 0 && $this->headFollowBit <= 1 && $this->watchdogMs >= 10 && $this->watchdogMs <= 5000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->actionModeCode), Robot::writeI32Le($this->powerDomainIdx), Robot::writeI32Le($this->enableMotionBit), Robot::writeI32Le($this->headFollowBit), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AimdkWholeBodyJointCmd {
    public const MAGIC = 1464992258;
    public int $limbGroupIdx;
    public int $jointSlotIdx;
    public int $posTargetMrad;
    public int $velLimitMradS;
    public int $effortLimitMnm;
    public function __construct(int $limbGroupIdx = 1, int $jointSlotIdx = 6, int $posTargetMrad = 520, int $velLimitMradS = 1200, int $effortLimitMnm = 22000) {
        $this->limbGroupIdx = $limbGroupIdx; $this->jointSlotIdx = $jointSlotIdx; $this->posTargetMrad = $posTargetMrad; $this->velLimitMradS = $velLimitMradS; $this->effortLimitMnm = $effortLimitMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->limbGroupIdx >= 0 && $this->limbGroupIdx <= 5 && $this->jointSlotIdx >= 0 && $this->jointSlotIdx <= 31 && $this->posTargetMrad >= -3142 && $this->posTargetMrad <= 3142 && $this->velLimitMradS >= -6000 && $this->velLimitMradS <= 6000 && $this->effortLimitMnm >= -150000 && $this->effortLimitMnm <= 150000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->limbGroupIdx), Robot::writeI32Le($this->jointSlotIdx), Robot::writeI32Le($this->posTargetMrad), Robot::writeI32Le($this->velLimitMradS), Robot::writeI32Le($this->effortLimitMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AimdkDexHandCmd {
    public const MAGIC = 1464992259;
    public int $handSideCode;
    public int $fingerMask;
    public int $closurePermille;
    public int $speedPermille;
    public int $tactileCapMn;
    public function __construct(int $handSideCode = 1, int $fingerMask = 31, int $closurePermille = 680, int $speedPermille = 450, int $tactileCapMn = 8000) {
        $this->handSideCode = $handSideCode; $this->fingerMask = $fingerMask; $this->closurePermille = $closurePermille; $this->speedPermille = $speedPermille; $this->tactileCapMn = $tactileCapMn;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->handSideCode >= 0 && $this->handSideCode <= 1 && $this->fingerMask >= 0 && $this->fingerMask <= 31 && $this->closurePermille >= 0 && $this->closurePermille <= 1000 && $this->speedPermille >= 1 && $this->speedPermille <= 1000 && $this->tactileCapMn >= 100 && $this->tactileCapMn <= 25000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->handSideCode), Robot::writeI32Le($this->fingerMask), Robot::writeI32Le($this->closurePermille), Robot::writeI32Le($this->speedPermille), Robot::writeI32Le($this->tactileCapMn));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AimdkSystemTelemetry {
    public const MAGIC = 1464992260;
    public int $systemStateCode;
    public int $activeDofCnt;
    public int $packVoltageMv;
    public int $jointPosMrad;
    public int $safetyFaultMask;
    public function __construct(int $systemStateCode = 2, int $activeDofCnt = 32, int $packVoltageMv = 48200, int $jointPosMrad = 515, int $safetyFaultMask = 0) {
        $this->systemStateCode = $systemStateCode; $this->activeDofCnt = $activeDofCnt; $this->packVoltageMv = $packVoltageMv; $this->jointPosMrad = $jointPosMrad; $this->safetyFaultMask = $safetyFaultMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->systemStateCode >= 0 && $this->systemStateCode <= 8 && $this->activeDofCnt >= 1 && $this->activeDofCnt <= 32 && $this->packVoltageMv >= 36000 && $this->packVoltageMv <= 58800 && $this->jointPosMrad >= -3142 && $this->jointPosMrad <= 3142 && $this->safetyFaultMask >= 0 && $this->safetyFaultMask <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->systemStateCode), Robot::writeI32Le($this->activeDofCnt), Robot::writeI32Le($this->packVoltageMv), Robot::writeI32Le($this->jointPosMrad), Robot::writeI32Le($this->safetyFaultMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class AimdkLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function transitionMcAction(AimdkLifecycleCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AimdkWholeBodyMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function publishWholeBodyJoints(AimdkWholeBodyJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AimdkDexHandEffectorClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setDexHandGrasp(AimdkDexHandCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class AimdkSystemTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeSystemTelemetry(AimdkSystemTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
