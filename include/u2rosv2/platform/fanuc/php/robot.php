<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1";
    public const DEFAULT_VERSION = 132352;
    public const DEFAULT_PROFILE_ID = 1130163310;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 28;
    public const WIRE_TYPE_COUNT = 151;
    public const OFFICIAL_RECORD_COUNT = 151;
    public const OFFICIAL_CONSTANT_COUNT = 102;
    public const ROUTE_COUNT = 1274;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 449;
    public const COMMAND_ROUTE_COUNT = 825;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 65;
    public const OPERATIONS = [
        "fanuc.version", "fanuc.profile", "fanuc.wire.decode", "fanuc.wire.encode",
        "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"
    ];
    public const PROFILES = [
        "PROFILE_GROOVY_0_1_0" => 2064046720, "PROFILE_HUMBLE_1_0_0" => 2366703953, "PROFILE_HUMBLE_1_0_1" => 2349926334, "PROFILE_HUMBLE_1_0_2" => 2333148715,
        "PROFILE_HUMBLE_1_0_3" => 2316371096, "PROFILE_HUMBLE_1_0_4" => 2433814429, "PROFILE_HUMBLE_1_1_0" => 640984170, "PROFILE_HUMBLE_1_1_1" => 657761789,
        "PROFILE_HUMBLE_1_2_0" => 3793898267, "PROFILE_HUMBLE_1_2_1" => 3777120648, "PROFILE_HUMBLE_1_2_2" => 3827453505, "PROFILE_HUMBLE_1_2_3" => 3810675886,
        "PROFILE_HUMBLE_1_3_0" => 2068178484, "PROFILE_HUMBLE_1_4_0" => 1633839325, "PROFILE_HUMBLE_1_5_0" => 1508325206, "PROFILE_HUMBLE_1_6_0" => 3066256519,
        "PROFILE_HUMBLE_1_7_0" => 2956307872, "PROFILE_HYDRO_0_3_2" => 835905910, "PROFILE_INDIGO_0_5_0" => 159277864, "PROFILE_JAZZY_2_0_0" => 1436092777,
        "PROFILE_JAZZY_2_1_0" => 4005340290, "PROFILE_JAZZY_2_2_0" => 2878852563, "PROFILE_JAZZY_2_3_0" => 3290222252, "PROFILE_JAZZY_2_4_0" => 708451029,
        "PROFILE_JAZZY_2_5_0" => 1130163310, "PROFILE_KINETIC_0_5_1" => 2777073044, "PROFILE_MELODIC_0_5_1" => 2169937686, "PROFILE_NOETIC_0_6_0" => 1779330961
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD" => 7549850, "WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET" => 4217298, "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE" => 76365647, "WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE" => 91557056,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE" => 98146261, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_STD_MSGS_MSG_INT32" => 122833988, "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST" => 128706345,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST" => 188206925, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE" => 203924403, "WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET" => 309950424,
        "WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR" => 327343621, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET" => 360963097, "WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE" => 364947643,
        "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" => 444847766, "WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST" => 468073363, "WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST" => 510452556, "WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST" => 555678950,
        "WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST" => 597069742, "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST" => 597920491, "WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE" => 610618826, "WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE" => 629255185,
        "WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE" => 629370855, "WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE" => 657640201, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST" => 694009218,
        "WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT" => 726096617, "WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE" => 759866790, "WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE" => 828454894, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846,
        "WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS" => 874311890, "WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST" => 881556581, "WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE" => 950062172, "WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS" => 1010178396,
        "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST" => 1059825103, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE" => 1146895861, "WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST" => 1218254545, "WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET" => 1218665202, "WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM" => 1258377254,
        "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE" => 1393132770, "WIRE_TYPE_FANUC_MSGS_MSG_IOCMD" => 1454616436,
        "WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE" => 1466235283, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST" => 1480773790, "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST" => 1489170575,
        "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE" => 1491160425, "WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST" => 1600041227, "WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE" => 1699882006, "WIRE_TYPE_RMI_MSGS_MSG_JOINT" => 1711735479,
        "WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE" => 1728292410, "WIRE_TYPE_FANUC_MSGS_MSG_NUMREG" => 1748400066, "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE" => 1772975811, "WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS" => 1776930149,
        "WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO" => 1798212948, "WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST" => 1819070637, "WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET" => 1831910208, "WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST" => 1904241964,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE" => 1970869057, "WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE" => 1992671492, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622, "WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE" => 2054636750,
        "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST" => 2066363106, "WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST" => 2076120976, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE" => 2148974604, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS" => 2192752418,
        "WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET" => 2193604909, "WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST" => 2215336735, "WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST" => 2216444508, "WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST" => 2220681192,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202, "WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST" => 2320868730, "WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST" => 2372619850, "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST" => 2419850257,
        "WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE" => 2427441892, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" => 2478991880, "WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING" => 2498559081, "WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE" => 2561557520,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE" => 2623665687, "WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE" => 2662755642, "WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE" => 2692536560, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE" => 2726697022, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST" => 2738983420, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673,
        "WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE" => 2750721497, "WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST" => 2790603592, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" => 2793640100, "WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE" => 2796348693,
        "WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST" => 2802089958, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST" => 2821907503, "WIRE_TYPE_RMI_MSGS_MSG_COMMAND" => 2832082930,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" => 2868157576, "WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE" => 2891020581, "WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN" => 2917943325, "WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET" => 2918260762,
        "WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE" => 2926392392, "WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE" => 2969017396, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE" => 2982272796,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE" => 3013927690, "WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO" => 3018025292, "WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE" => 3035031639, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352,
        "WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET" => 3181249567, "WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE" => 3206014239, "WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE" => 3258959983, "WIRE_TYPE_FANUC_MSGS_MSG_FRAME" => 3415778373,
        "WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE" => 3450461199, "WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET" => 3467115303, "WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET" => 3473914469, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368,
        "WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST" => 3513960664, "WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST" => 3524519714, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION" => 3581477712,
        "WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE" => 3584878322, "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE" => 3622615904, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST" => 3685928272, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991,
        "WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST" => 3840958099, "WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS" => 3864657474, "WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST" => 3964687389, "WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG" => 3987074524,
        "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST" => 4022790034, "WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE" => 4033752129, "WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST" => 4063221494,
        "WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD" => 4066166876, "WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST" => 4077657142, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345, "WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST" => 4130791273,
        "WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET" => 4133314337, "WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE" => 4226210830, "WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET" => 4271244445
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_FANUC_MSGS_MSG_IOTYPE_AI" => "AI", "CONST_FANUC_MSGS_MSG_IOTYPE_AO" => "AO",
        "CONST_FANUC_MSGS_MSG_IOTYPE_DI" => "DI", "CONST_FANUC_MSGS_MSG_IOTYPE_DO" => "DO", "CONST_FANUC_MSGS_MSG_IOTYPE_F" => "F", "CONST_FANUC_MSGS_MSG_IOTYPE_GI" => "GI",
        "CONST_FANUC_MSGS_MSG_IOTYPE_GO" => "GO", "CONST_FANUC_MSGS_MSG_IOTYPE_M" => "M", "CONST_FANUC_MSGS_MSG_IOTYPE_RI" => "RI", "CONST_FANUC_MSGS_MSG_IOTYPE_RO" => "RO",
        "CONST_FANUC_MSGS_MSG_IOTYPE_SI" => "SI", "CONST_FANUC_MSGS_MSG_IOTYPE_SO" => "SO", "CONST_FANUC_MSGS_MSG_IOTYPE_UI" => "UI", "CONST_FANUC_MSGS_MSG_IOTYPE_UO" => "UO",
        "CONST_FANUC_MSGS_MSG_IOTYPE_WI" => "WI", "CONST_FANUC_MSGS_MSG_IOTYPE_WO" => "WO", "CONST_FANUC_MSGS_MSG_IOTYPE_WSI" => "WSI", "CONST_FANUC_MSGS_MSG_IOTYPE_WSO" => "WSO",
        "CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL" => 3, "CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP" => 4, "CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE" => 0, "CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE" => 1,
        "CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP" => 2, "CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START" => 1, "CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP" => 0, "CONST_RMI_MSGS_MSG_CALLPARAM_AR" => "AR",
        "CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT" => "FLOAT", "CONST_RMI_MSGS_MSG_CALLPARAM_INT" => "INT", "CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER" => "INT", "CONST_RMI_MSGS_MSG_CALLPARAM_P" => "P",
        "CONST_RMI_MSGS_MSG_CALLPARAM_PR" => "PR", "CONST_RMI_MSGS_MSG_CALLPARAM_R" => "R", "CONST_RMI_MSGS_MSG_CALLPARAM_SR" => "SR", "CONST_RMI_MSGS_MSG_CALLPARAM_STR" => "String",
        "CONST_RMI_MSGS_MSG_CALLPARAM_STRING" => "String", "CONST_RMI_MSGS_MSG_COMMAND_ABORT" => "ABORT", "CONST_RMI_MSGS_MSG_COMMAND_INIT" => "INITIALIZE", "CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE" => "INITIALIZE",
        "CONST_RMI_MSGS_MSG_COMMAND_PAUSE" => "PAUSE", "CONST_RMI_MSGS_MSG_COMMAND_RESUME" => "RESUME", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN" => "MSPIDN", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP" => "MSPIUP",
        "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN" => "PSPIDN", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP" => "PSPIUP", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN" => "ZERODN", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP" => "ZEROUP",
        "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF" => "OFF", "CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON" => "ON", "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB" => "DB", "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA" => "TA",
        "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB" => "TB", "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO" => 1, "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT" => 1, "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO" => 2,
        "CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT" => 2, "CONST_RMI_MSGS_MSG_MOTIONTYPE_C" => "C", "CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR" => "C", "CONST_RMI_MSGS_MSG_MOTIONTYPE_J" => "J",
        "CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT" => "J", "CONST_RMI_MSGS_MSG_MOTIONTYPE_L" => "L", "CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR" => "L", "CONST_RMI_MSGS_MSG_MOTIONTYPE_S" => "S",
        "CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE" => "S", "CONST_RMI_MSGS_MSG_REPRESENTATION_C" => "CARTESIAN", "CONST_RMI_MSGS_MSG_REPRESENTATION_CART" => "CARTESIAN", "CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN" => "CARTESIAN",
        "CONST_RMI_MSGS_MSG_REPRESENTATION_J" => "JOINT", "CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT" => "JOINT", "CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN" => "InchMin", "CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC" => "mmSec",
        "CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC" => "mSec", "CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT" => "Percent", "CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE" => "Percent", "CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC" => "Time",
        "CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS" => "Time", "CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME" => "Time", "CONST_RMI_MSGS_MSG_TERMTYPE_CD" => "CD", "CONST_RMI_MSGS_MSG_TERMTYPE_CNT" => "CNT",
        "CONST_RMI_MSGS_MSG_TERMTYPE_CR" => "CR", "CONST_RMI_MSGS_MSG_TERMTYPE_FINE" => "FINE"
    ];
    public const OFFICIAL_RECORDS = [
        "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
        "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
        "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
        "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request", "control_msgs/srv/QueryTrajectoryState_Response",
        "fanuc_msgs/msg/AnalogIO", "fanuc_msgs/msg/AnalogIOCmd", "fanuc_msgs/msg/AnalogIOState", "fanuc_msgs/msg/BoolIO",
        "fanuc_msgs/msg/CollaborativeSpeedScaling", "fanuc_msgs/msg/ConnectionStatus", "fanuc_msgs/msg/ForceSensor", "fanuc_msgs/msg/Frame",
        "fanuc_msgs/msg/IOCmd", "fanuc_msgs/msg/IOState", "fanuc_msgs/msg/IOType", "fanuc_msgs/msg/NumReg",
        "fanuc_msgs/msg/NumRegCmd", "fanuc_msgs/msg/NumRegState", "fanuc_msgs/msg/RMIStatus", "fanuc_msgs/msg/RobotStatus",
        "fanuc_msgs/msg/RobotStatusExt", "fanuc_msgs/srv/CfgForceSensor_Request", "fanuc_msgs/srv/CfgForceSensor_Response", "fanuc_msgs/srv/GetAnalogIO_Request",
        "fanuc_msgs/srv/GetAnalogIO_Response", "fanuc_msgs/srv/GetBoolIO_Request", "fanuc_msgs/srv/GetBoolIO_Response", "fanuc_msgs/srv/GetCartesianPosition_Request",
        "fanuc_msgs/srv/GetCartesianPosition_Response", "fanuc_msgs/srv/GetGroupIO_Request", "fanuc_msgs/srv/GetGroupIO_Response", "fanuc_msgs/srv/GetNumReg_Request",
        "fanuc_msgs/srv/GetNumReg_Response", "fanuc_msgs/srv/GetPayloadComp_Request", "fanuc_msgs/srv/GetPayloadComp_Response", "fanuc_msgs/srv/GetPayloadID_Request",
        "fanuc_msgs/srv/GetPayloadID_Response", "fanuc_msgs/srv/GetPayloadValue_Request", "fanuc_msgs/srv/GetPayloadValue_Response", "fanuc_msgs/srv/GetPosReg_Request",
        "fanuc_msgs/srv/GetPosReg_Response", "fanuc_msgs/srv/GetTCPSpeed_Request", "fanuc_msgs/srv/GetTCPSpeed_Response", "fanuc_msgs/srv/GetUFrameData_Request",
        "fanuc_msgs/srv/GetUFrameData_Response", "fanuc_msgs/srv/GetUFrameUTool_Request", "fanuc_msgs/srv/GetUFrameUTool_Response", "fanuc_msgs/srv/GetUToolData_Request",
        "fanuc_msgs/srv/GetUToolData_Response", "fanuc_msgs/srv/ReadError_Request", "fanuc_msgs/srv/ReadError_Response", "fanuc_msgs/srv/Reset_Request",
        "fanuc_msgs/srv/Reset_Response", "fanuc_msgs/srv/SetAnalogIO_Request", "fanuc_msgs/srv/SetAnalogIO_Response", "fanuc_msgs/srv/SetBoolIO_Request",
        "fanuc_msgs/srv/SetBoolIO_Response", "fanuc_msgs/srv/SetGenOverride_Request", "fanuc_msgs/srv/SetGenOverride_Response", "fanuc_msgs/srv/SetGroupIO_Request",
        "fanuc_msgs/srv/SetGroupIO_Response", "fanuc_msgs/srv/SetNumReg_Request", "fanuc_msgs/srv/SetNumReg_Response", "fanuc_msgs/srv/SetPayloadComp_Request",
        "fanuc_msgs/srv/SetPayloadComp_Response", "fanuc_msgs/srv/SetPayloadID_Request", "fanuc_msgs/srv/SetPayloadID_Response", "fanuc_msgs/srv/SetPayloadValue_Request",
        "fanuc_msgs/srv/SetPayloadValue_Response", "fanuc_msgs/srv/SetPosReg_Request", "fanuc_msgs/srv/SetPosReg_Response", "fanuc_msgs/srv/SetUFrameData_Request",
        "fanuc_msgs/srv/SetUFrameData_Response", "fanuc_msgs/srv/SetUFrameUTool_Request", "fanuc_msgs/srv/SetUFrameUTool_Response", "fanuc_msgs/srv/SetUToolData_Request",
        "fanuc_msgs/srv/SetUToolData_Response", "fanuc_msgs/srv/SwitchControlState_Request", "fanuc_msgs/srv/SwitchControlState_Response", "fanuc_stream/msg/CommandPacket",
        "fanuc_stream/msg/ControllerCapabilityPacket", "fanuc_stream/msg/ControllerCapabilityResultPacket", "fanuc_stream/msg/ForceSensorConfigPacket", "fanuc_stream/msg/GPIOConfigPacket",
        "fanuc_stream/msg/GPIOConfigResultPacket", "fanuc_stream/msg/GPIOControlConfig", "fanuc_stream/msg/RobotStatusPacket", "fanuc_stream/msg/RobotThresholdPacket",
        "fanuc_stream/msg/StartPacket", "fanuc_stream/msg/StopPacket", "fanuc_stream/msg/ThresholdPacket", "fanuc_stream/msg/V3RobotStatusPacket",
        "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Vector3",
        "geometry_msgs/msg/Wrench", "geometry_msgs/msg/WrenchStamped", "rmi_msgs/msg/CallParam", "rmi_msgs/msg/Cartesian",
        "rmi_msgs/msg/Command", "rmi_msgs/msg/CommandOptions", "rmi_msgs/msg/Joint", "rmi_msgs/msg/MotionInstructionOptions",
        "rmi_msgs/msg/MotionType", "rmi_msgs/msg/Representation", "rmi_msgs/msg/SpeedType", "rmi_msgs/msg/TermType",
        "rmi_msgs/srv/AddCall_Request", "rmi_msgs/srv/AddCall_Response", "rmi_msgs/srv/AddMotionInstruction_Request", "rmi_msgs/srv/AddMotionInstruction_Response",
        "rmi_msgs/srv/AddSetPayload_Request", "rmi_msgs/srv/AddSetPayload_Response", "rmi_msgs/srv/AddSetUFrame_Request", "rmi_msgs/srv/AddSetUFrame_Response",
        "rmi_msgs/srv/AddSetUTool_Request", "rmi_msgs/srv/AddSetUTool_Response", "rmi_msgs/srv/AddWaitDIN_Request", "rmi_msgs/srv/AddWaitDIN_Response",
        "rmi_msgs/srv/AddWaitTime_Request", "rmi_msgs/srv/AddWaitTime_Response", "rmi_msgs/srv/CallCommand_Request", "rmi_msgs/srv/CallCommand_Response",
        "sensor_msgs/msg/JointState", "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header", "std_msgs/msg/Int32",
        "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
        "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
    ];
    public const ROUTES = [
        "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
        "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
        "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
        "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/feedback_states" => 'feedback',
        "/joint_states" => 'feedback',
        "/joint_trajectory_action/feedback" => 'feedback',
        "/joint_trajectory_action/result" => 'feedback',
        "/joint_trajectory_action/status" => 'feedback',
        "/robot_status" => 'feedback',
        "/fanuc_gpio_controller/get_analog_io" => 'command',
        "/fanuc_gpio_controller/get_bool_io" => 'command',
        "/fanuc_gpio_controller/get_group_io" => 'command',
        "/fanuc_gpio_controller/get_num_reg" => 'command',
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" => 'command',
        "/joint_path_command" => 'command',
        "/stop_motion" => 'command',
        "/joint_trajectory_action/cancel" => 'command',
        "/joint_trajectory_action/goal" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/msg/JointComponentTolerance" => true,
        "control_msgs/msg/JointTolerance" => true, "control_msgs/msg/JointTrajectoryControllerState" => true, "control_msgs/srv/QueryTrajectoryState_Request" => true, "control_msgs/srv/QueryTrajectoryState_Response" => true,
        "fanuc_msgs/msg/AnalogIO" => true, "fanuc_msgs/msg/AnalogIOCmd" => true, "fanuc_msgs/msg/AnalogIOState" => true, "fanuc_msgs/msg/BoolIO" => true,
        "fanuc_msgs/msg/CollaborativeSpeedScaling" => true, "fanuc_msgs/msg/ConnectionStatus" => true, "fanuc_msgs/msg/ForceSensor" => true, "fanuc_msgs/msg/Frame" => true,
        "fanuc_msgs/msg/IOCmd" => true, "fanuc_msgs/msg/IOState" => true, "fanuc_msgs/msg/IOType" => true, "fanuc_msgs/msg/NumReg" => true,
        "fanuc_msgs/msg/NumRegCmd" => true, "fanuc_msgs/msg/NumRegState" => true, "fanuc_msgs/msg/RMIStatus" => true, "fanuc_msgs/msg/RobotStatus" => true,
        "fanuc_msgs/msg/RobotStatusExt" => true, "fanuc_msgs/srv/CfgForceSensor_Request" => true, "fanuc_msgs/srv/CfgForceSensor_Response" => true, "fanuc_msgs/srv/GetAnalogIO_Request" => true,
        "fanuc_msgs/srv/GetAnalogIO_Response" => true, "fanuc_msgs/srv/GetBoolIO_Request" => true, "fanuc_msgs/srv/GetBoolIO_Response" => true, "fanuc_msgs/srv/GetCartesianPosition_Request" => true,
        "fanuc_msgs/srv/GetCartesianPosition_Response" => true, "fanuc_msgs/srv/GetGroupIO_Request" => true, "fanuc_msgs/srv/GetGroupIO_Response" => true, "fanuc_msgs/srv/GetNumReg_Request" => true,
        "fanuc_msgs/srv/GetNumReg_Response" => true, "fanuc_msgs/srv/GetPayloadComp_Request" => true, "fanuc_msgs/srv/GetPayloadComp_Response" => true, "fanuc_msgs/srv/GetPayloadID_Request" => true,
        "fanuc_msgs/srv/GetPayloadID_Response" => true, "fanuc_msgs/srv/GetPayloadValue_Request" => true, "fanuc_msgs/srv/GetPayloadValue_Response" => true, "fanuc_msgs/srv/GetPosReg_Request" => true,
        "fanuc_msgs/srv/GetPosReg_Response" => true, "fanuc_msgs/srv/GetTCPSpeed_Request" => true, "fanuc_msgs/srv/GetTCPSpeed_Response" => true, "fanuc_msgs/srv/GetUFrameData_Request" => true,
        "fanuc_msgs/srv/GetUFrameData_Response" => true, "fanuc_msgs/srv/GetUFrameUTool_Request" => true, "fanuc_msgs/srv/GetUFrameUTool_Response" => true, "fanuc_msgs/srv/GetUToolData_Request" => true,
        "fanuc_msgs/srv/GetUToolData_Response" => true, "fanuc_msgs/srv/ReadError_Request" => true, "fanuc_msgs/srv/ReadError_Response" => true, "fanuc_msgs/srv/Reset_Request" => true,
        "fanuc_msgs/srv/Reset_Response" => true, "fanuc_msgs/srv/SetAnalogIO_Request" => true, "fanuc_msgs/srv/SetAnalogIO_Response" => true, "fanuc_msgs/srv/SetBoolIO_Request" => true,
        "fanuc_msgs/srv/SetBoolIO_Response" => true, "fanuc_msgs/srv/SetGenOverride_Request" => true, "fanuc_msgs/srv/SetGenOverride_Response" => true, "fanuc_msgs/srv/SetGroupIO_Request" => true,
        "fanuc_msgs/srv/SetGroupIO_Response" => true, "fanuc_msgs/srv/SetNumReg_Request" => true, "fanuc_msgs/srv/SetNumReg_Response" => true, "fanuc_msgs/srv/SetPayloadComp_Request" => true,
        "fanuc_msgs/srv/SetPayloadComp_Response" => true, "fanuc_msgs/srv/SetPayloadID_Request" => true, "fanuc_msgs/srv/SetPayloadID_Response" => true, "fanuc_msgs/srv/SetPayloadValue_Request" => true,
        "fanuc_msgs/srv/SetPayloadValue_Response" => true, "fanuc_msgs/srv/SetPosReg_Request" => true, "fanuc_msgs/srv/SetPosReg_Response" => true, "fanuc_msgs/srv/SetUFrameData_Request" => true,
        "fanuc_msgs/srv/SetUFrameData_Response" => true, "fanuc_msgs/srv/SetUFrameUTool_Request" => true, "fanuc_msgs/srv/SetUFrameUTool_Response" => true, "fanuc_msgs/srv/SetUToolData_Request" => true,
        "fanuc_msgs/srv/SetUToolData_Response" => true, "fanuc_msgs/srv/SwitchControlState_Request" => true, "fanuc_msgs/srv/SwitchControlState_Response" => true, "fanuc_stream/msg/CommandPacket" => true,
        "fanuc_stream/msg/ControllerCapabilityPacket" => true, "fanuc_stream/msg/ControllerCapabilityResultPacket" => true, "fanuc_stream/msg/ForceSensorConfigPacket" => true, "fanuc_stream/msg/GPIOConfigPacket" => true,
        "fanuc_stream/msg/GPIOConfigResultPacket" => true, "fanuc_stream/msg/GPIOControlConfig" => true, "fanuc_stream/msg/RobotStatusPacket" => true, "fanuc_stream/msg/RobotThresholdPacket" => true,
        "fanuc_stream/msg/StartPacket" => true, "fanuc_stream/msg/StopPacket" => true, "fanuc_stream/msg/ThresholdPacket" => true, "fanuc_stream/msg/V3RobotStatusPacket" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/Vector3" => true,
        "geometry_msgs/msg/Wrench" => true, "geometry_msgs/msg/WrenchStamped" => true, "rmi_msgs/msg/CallParam" => true, "rmi_msgs/msg/Cartesian" => true,
        "rmi_msgs/msg/Command" => true, "rmi_msgs/msg/CommandOptions" => true, "rmi_msgs/msg/Joint" => true, "rmi_msgs/msg/MotionInstructionOptions" => true,
        "rmi_msgs/msg/MotionType" => true, "rmi_msgs/msg/Representation" => true, "rmi_msgs/msg/SpeedType" => true, "rmi_msgs/msg/TermType" => true,
        "rmi_msgs/srv/AddCall_Request" => true, "rmi_msgs/srv/AddCall_Response" => true, "rmi_msgs/srv/AddMotionInstruction_Request" => true, "rmi_msgs/srv/AddMotionInstruction_Response" => true,
        "rmi_msgs/srv/AddSetPayload_Request" => true, "rmi_msgs/srv/AddSetPayload_Response" => true, "rmi_msgs/srv/AddSetUFrame_Request" => true, "rmi_msgs/srv/AddSetUFrame_Response" => true,
        "rmi_msgs/srv/AddSetUTool_Request" => true, "rmi_msgs/srv/AddSetUTool_Response" => true, "rmi_msgs/srv/AddWaitDIN_Request" => true, "rmi_msgs/srv/AddWaitDIN_Response" => true,
        "rmi_msgs/srv/AddWaitTime_Request" => true, "rmi_msgs/srv/AddWaitTime_Response" => true, "rmi_msgs/srv/CallCommand_Request" => true, "rmi_msgs/srv/CallCommand_Response" => true,
        "sensor_msgs/msg/JointState" => true, "std_msgs/msg/Float64MultiArray" => true, "std_msgs/msg/Header" => true, "std_msgs/msg/Int32" => true,
        "std_msgs/msg/MultiArrayDimension" => true, "std_msgs/msg/MultiArrayLayout" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/feedback_states" => true, "/joint_states" => true, "/joint_trajectory_action/feedback" => true, "/joint_trajectory_action/result" => true,
        "/joint_trajectory_action/status" => true, "/robot_status" => true, "/fanuc_gpio_controller/get_analog_io" => true, "/fanuc_gpio_controller/get_bool_io" => true,
        "/fanuc_gpio_controller/get_group_io" => true, "/fanuc_gpio_controller/get_num_reg" => true, "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" => true, "/joint_path_command" => true,
        "/stop_motion" => true, "/joint_path_command" => true, "/joint_trajectory_action/cancel" => true, "/joint_trajectory_action/goal" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 32, 192, 0, 0, 0, 0, 0, 0, 4, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 2, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "force_x", "num" => 0, "idx" => 0, "off" => 4, "w" => 4, "big" => false, "sample" => [0, 0, 32, 192]],
        ["name" => "force_z", "num" => 2, "idx" => 0, "off" => 12, "w" => 4, "big" => false, "sample" => [0, 0, 4, 65]],
        ["name" => "moment_z", "num" => 5, "idx" => 0, "off" => 24, "w" => 4, "big" => false, "sample" => [0, 0, 0, 190]],
        ["name" => "fs_type", "num" => 6, "idx" => 0, "off" => 28, "w" => 4, "big" => false, "sample" => [2, 0, 0, 0]],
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
    public function version(): int { return $this->transport ? ($this->transport)("fanuc.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("fanuc.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("fanuc.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("fanuc.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("fanuc.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("fanuc.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("fanuc.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("fanuc.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 125;
    public const FANUC_RMI_CONNECT = 1;
    public const FANUC_RMI_INIT = 2;
    public const FANUC_STREAM_START = 1;
    public const FANUC_STREAM_STOP = 2;
    public const FANUC_MOTION_JOINT = 0;
    public const FANUC_MOTION_CARTESIAN = 1;
    public const FANUC_DO_ON = 1;
    public const FANUC_SAFETY_NORMAL = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 6;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "fanuc_stream/msg/CommandPacket" => true,
        "fanuc_stream/msg/ControllerCapabilityPacket" => true,
        "fanuc_stream/msg/ControllerCapabilityResultPacket" => true,
        "fanuc_stream/msg/ForceSensorConfigPacket" => true,
        "fanuc_stream/msg/GPIOConfigPacket" => true,
        "fanuc_stream/msg/GPIOConfigResultPacket" => true,
        "fanuc_stream/msg/RobotStatusPacket" => true,
        "fanuc_stream/msg/RobotThresholdPacket" => true,
        "fanuc_stream/msg/StartPacket" => true,
        "fanuc_stream/msg/StopPacket" => true,
        "fanuc_stream/msg/ThresholdPacket" => true,
        "fanuc_stream/msg/V3RobotStatusPacket" => true,
        "action_msgs/srv/CancelGoal" => true,
        "control_msgs/action/FollowJointTrajectory_GetResult" => true,
        "control_msgs/action/FollowJointTrajectory_SendGoal" => true,
        "control_msgs/srv/QueryTrajectoryState" => true,
        "fanuc_msgs/srv/CfgForceSensor" => true,
        "fanuc_msgs/srv/GetAnalogIO" => true,
        "fanuc_msgs/srv/GetBoolIO" => true,
        "fanuc_msgs/srv/GetCartesianPosition" => true,
        "fanuc_msgs/srv/GetGroupIO" => true,
        "fanuc_msgs/srv/GetNumReg" => true,
        "fanuc_msgs/srv/GetPayloadComp" => true,
        "fanuc_msgs/srv/GetPayloadID" => true,
        "fanuc_msgs/srv/GetPayloadValue" => true,
        "fanuc_msgs/srv/GetPosReg" => true,
        "fanuc_msgs/srv/GetTCPSpeed" => true,
        "fanuc_msgs/srv/GetUFrameData" => true,
        "fanuc_msgs/srv/GetUFrameUTool" => true,
        "fanuc_msgs/srv/GetUToolData" => true,
        "fanuc_msgs/srv/ReadError" => true,
        "fanuc_msgs/srv/Reset" => true,
        "fanuc_msgs/srv/SetAnalogIO" => true,
        "fanuc_msgs/srv/SetBoolIO" => true,
        "fanuc_msgs/srv/SetGenOverride" => true,
        "fanuc_msgs/srv/SetGroupIO" => true,
        "fanuc_msgs/srv/SetNumReg" => true,
        "fanuc_msgs/srv/SetPayloadComp" => true,
        "fanuc_msgs/srv/SetPayloadID" => true,
        "fanuc_msgs/srv/SetPayloadValue" => true,
        "fanuc_msgs/srv/SetPosReg" => true,
        "fanuc_msgs/srv/SetUFrameData" => true,
        "fanuc_msgs/srv/SetUFrameUTool" => true,
        "fanuc_msgs/srv/SetUToolData" => true,
        "fanuc_msgs/srv/SwitchControlState" => true,
        "industrial_msgs/srv/CmdJointTrajectory" => true,
        "industrial_msgs/srv/GetRobotInfo" => true,
        "industrial_msgs/srv/SetDrivePower" => true,
        "industrial_msgs/srv/SetRemoteLoggerLevel" => true,
        "industrial_msgs/srv/StartMotion" => true,
        "industrial_msgs/srv/StopMotion" => true,
        "rmi_msgs/srv/AddCall" => true,
        "rmi_msgs/srv/AddMotionInstruction" => true,
        "rmi_msgs/srv/AddSetPayload" => true,
        "rmi_msgs/srv/AddSetUFrame" => true,
        "rmi_msgs/srv/AddSetUTool" => true,
        "rmi_msgs/srv/AddWaitDIN" => true,
        "rmi_msgs/srv/AddWaitTime" => true,
        "rmi_msgs/srv/CallCommand" => true,
        "fanuc_rmi::Connect" => true,
        "fanuc_rmi::Initialize" => true,
        "fanuc_rmi::ReadJointAngles" => true,
        "fanuc_rmi::SetSpeedOverride" => true,
        "fanuc_rmi::Abort" => true,
        "fanuc_rmi::Reset" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "fanuc_stream" => true,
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

final class FanucRmiModeCmd {
    public const MAGIC = 1464994561;
    public int $rmiOpCode;
    public int $streamModeBit;
    public int $motionGroupIdx;
    public int $speedOverridePct;
    public int $seqSyncId;
    public function __construct(int $rmiOpCode = 2, int $streamModeBit = 1, int $motionGroupIdx = 1, int $speedOverridePct = 60, int $seqSyncId = 100) {
        $this->rmiOpCode = $rmiOpCode; $this->streamModeBit = $streamModeBit; $this->motionGroupIdx = $motionGroupIdx; $this->speedOverridePct = $speedOverridePct; $this->seqSyncId = $seqSyncId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->rmiOpCode >= 0 && $this->rmiOpCode <= 5 && $this->streamModeBit >= 0 && $this->streamModeBit <= 1 && $this->motionGroupIdx >= 1 && $this->motionGroupIdx <= 4 && $this->speedOverridePct >= 1 && $this->speedOverridePct <= 100 && $this->seqSyncId >= 1 && $this->seqSyncId <= 999999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->rmiOpCode), Robot::writeI32Le($this->streamModeBit), Robot::writeI32Le($this->motionGroupIdx), Robot::writeI32Le($this->speedOverridePct), Robot::writeI32Le($this->seqSyncId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FanucStreamJointCmd {
    public const MAGIC = 1464994562;
    public int $coordSelectCode;
    public int $axisIndex;
    public int $jointCmdMdeg;
    public int $ioTypeCode;
    public int $lastPacketFlag;
    public function __construct(int $coordSelectCode = 0, int $axisIndex = 1, int $jointCmdMdeg = 25000, int $ioTypeCode = 0, int $lastPacketFlag = 0) {
        $this->coordSelectCode = $coordSelectCode; $this->axisIndex = $axisIndex; $this->jointCmdMdeg = $jointCmdMdeg; $this->ioTypeCode = $ioTypeCode; $this->lastPacketFlag = $lastPacketFlag;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->coordSelectCode >= 0 && $this->coordSelectCode <= 1 && $this->axisIndex >= 0 && $this->axisIndex <= 5 && $this->jointCmdMdeg >= -360000 && $this->jointCmdMdeg <= 360000 && $this->ioTypeCode >= 0 && $this->ioTypeCode <= 4 && $this->lastPacketFlag >= 0 && $this->lastPacketFlag <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->coordSelectCode), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->jointCmdMdeg), Robot::writeI32Le($this->ioTypeCode), Robot::writeI32Le($this->lastPacketFlag));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FanucToolIoRegCmd {
    public const MAGIC = 1464994563;
    public int $regKindCode;
    public int $portIndex;
    public int $regIntVal;
    public int $doBitVal;
    public int $groupMask;
    public function __construct(int $regKindCode = 1, int $portIndex = 10, int $regIntVal = 250, int $doBitVal = 1, int $groupMask = 1) {
        $this->regKindCode = $regKindCode; $this->portIndex = $portIndex; $this->regIntVal = $regIntVal; $this->doBitVal = $doBitVal; $this->groupMask = $groupMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->regKindCode >= 0 && $this->regKindCode <= 3 && $this->portIndex >= 1 && $this->portIndex <= 512 && $this->regIntVal >= -100000 && $this->regIntVal <= 100000 && $this->doBitVal >= 0 && $this->doBitVal <= 1 && $this->groupMask >= 1 && $this->groupMask <= 15;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->regKindCode), Robot::writeI32Le($this->portIndex), Robot::writeI32Le($this->regIntVal), Robot::writeI32Le($this->doBitVal), Robot::writeI32Le($this->groupMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FanucStreamStatusTelemetry {
    public const MAGIC = 1464994564;
    public int $streamStatusCode;
    public int $servoReadyBit;
    public int $measForceMn;
    public int $measJointMdeg;
    public int $faultCode;
    public function __construct(int $streamStatusCode = 1, int $servoReadyBit = 1, int $measForceMn = 4200, int $measJointMdeg = 24980, int $faultCode = 0) {
        $this->streamStatusCode = $streamStatusCode; $this->servoReadyBit = $servoReadyBit; $this->measForceMn = $measForceMn; $this->measJointMdeg = $measJointMdeg; $this->faultCode = $faultCode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->streamStatusCode >= 0 && $this->streamStatusCode <= 8 && $this->servoReadyBit >= 0 && $this->servoReadyBit <= 1 && $this->measForceMn >= -500000 && $this->measForceMn <= 500000 && $this->measJointMdeg >= -360000 && $this->measJointMdeg <= 360000 && $this->faultCode >= 0 && $this->faultCode <= 99999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->streamStatusCode), Robot::writeI32Le($this->servoReadyBit), Robot::writeI32Le($this->measForceMn), Robot::writeI32Le($this->measJointMdeg), Robot::writeI32Le($this->faultCode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FanucRmiControllerClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function initializeRmiAndStartStream(FanucRmiModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FanucStreamMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendStreamJointCommand(FanucStreamJointCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FanucToolIoRegisterClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function writeRegisterOrDout(FanucToolIoRegCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FanucStreamStatusClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readForceAndStreamStatus(FanucStreamStatusTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
