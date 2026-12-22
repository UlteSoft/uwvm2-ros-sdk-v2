package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/fanuc/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1";
our $DEFAULT_VERSION = 132352;
our $DEFAULT_PROFILE_ID = 1130163310;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 28;
our $WIRE_TYPE_COUNT = 151;
our $OFFICIAL_RECORD_COUNT = 151;
our $OFFICIAL_CONSTANT_COUNT = 102;
our $ROUTE_COUNT = 1274;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 449;
our $COMMAND_ROUTE_COUNT = 825;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 65;
our @OPERATIONS = (
    "fanuc.version", "fanuc.profile", "fanuc.wire.decode", "fanuc.wire.encode",
    "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"
);
our %PROFILES = (
    "PROFILE_GROOVY_0_1_0" => 2064046720, "PROFILE_HUMBLE_1_0_0" => 2366703953, "PROFILE_HUMBLE_1_0_1" => 2349926334, "PROFILE_HUMBLE_1_0_2" => 2333148715,
    "PROFILE_HUMBLE_1_0_3" => 2316371096, "PROFILE_HUMBLE_1_0_4" => 2433814429, "PROFILE_HUMBLE_1_1_0" => 640984170, "PROFILE_HUMBLE_1_1_1" => 657761789,
    "PROFILE_HUMBLE_1_2_0" => 3793898267, "PROFILE_HUMBLE_1_2_1" => 3777120648, "PROFILE_HUMBLE_1_2_2" => 3827453505, "PROFILE_HUMBLE_1_2_3" => 3810675886,
    "PROFILE_HUMBLE_1_3_0" => 2068178484, "PROFILE_HUMBLE_1_4_0" => 1633839325, "PROFILE_HUMBLE_1_5_0" => 1508325206, "PROFILE_HUMBLE_1_6_0" => 3066256519,
    "PROFILE_HUMBLE_1_7_0" => 2956307872, "PROFILE_HYDRO_0_3_2" => 835905910, "PROFILE_INDIGO_0_5_0" => 159277864, "PROFILE_JAZZY_2_0_0" => 1436092777,
    "PROFILE_JAZZY_2_1_0" => 4005340290, "PROFILE_JAZZY_2_2_0" => 2878852563, "PROFILE_JAZZY_2_3_0" => 3290222252, "PROFILE_JAZZY_2_4_0" => 708451029,
    "PROFILE_JAZZY_2_5_0" => 1130163310, "PROFILE_KINETIC_0_5_1" => 2777073044, "PROFILE_MELODIC_0_5_1" => 2169937686, "PROFILE_NOETIC_0_6_0" => 1779330961
);
our %WIRE_TYPES = (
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
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
    "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
    "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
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
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 0, 32, 192, 0, 0, 0, 0, 0, 0, 4, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 2, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "force_x", num => 0, idx => 0, off => 4, w => 4, big => 0, sample => [0, 0, 32, 192] },
    { name => "force_z", num => 2, idx => 0, off => 12, w => 4, big => 0, sample => [0, 0, 4, 65] },
    { name => "moment_z", num => 5, idx => 0, off => 24, w => 4, big => 0, sample => [0, 0, 0, 190] },
    { name => "fs_type", num => 6, idx => 0, off => 28, w => 4, big => 0, sample => [2, 0, 0, 0] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('fanuc.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('fanuc.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('fanuc.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('fanuc.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fanuc.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fanuc.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fanuc.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fanuc.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 125;
our $FANUC_RMI_CONNECT = 1;
our $FANUC_RMI_INIT = 2;
our $FANUC_STREAM_START = 1;
our $FANUC_STREAM_STOP = 2;
our $FANUC_MOTION_JOINT = 0;
our $FANUC_MOTION_CARTESIAN = 1;
our $FANUC_DO_ON = 1;
our $FANUC_SAFETY_NORMAL = 0;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub fanuc_rmi_mode_cmd_sample { return { rmi_op_code => 2, stream_mode_bit => 1, motion_group_idx => 1, speed_override_pct => 60, seq_sync_id => 100 }; }
sub fanuc_rmi_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{rmi_op_code}, 0, 5); return 0 unless _wros_is_int_in($r->{stream_mode_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{motion_group_idx}, 1, 4); return 0 unless _wros_is_int_in($r->{speed_override_pct}, 1, 100); return 0 unless _wros_is_int_in($r->{seq_sync_id}, 1, 999999); return 1; }
sub fanuc_rmi_mode_cmd_encode { my ($r) = @_; return undef unless fanuc_rmi_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464994561), _wros_i32_le_bytes($r->{rmi_op_code}), _wros_i32_le_bytes($r->{stream_mode_bit}), _wros_i32_le_bytes($r->{motion_group_idx}), _wros_i32_le_bytes($r->{speed_override_pct}), _wros_i32_le_bytes($r->{seq_sync_id})]; }
sub fanuc_rmi_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464994561; my $r = { rmi_op_code => _wros_read_i32_le($b, 4), stream_mode_bit => _wros_read_i32_le($b, 8), motion_group_idx => _wros_read_i32_le($b, 12), speed_override_pct => _wros_read_i32_le($b, 16), seq_sync_id => _wros_read_i32_le($b, 20) }; return fanuc_rmi_mode_cmd_validate($r) ? $r : undef; }
sub FanucRmiModeCmd { return fanuc_rmi_mode_cmd_sample(); }
sub fanuc_stream_joint_cmd_sample { return { coord_select_code => 0, axis_index => 1, joint_cmd_mdeg => 25000, io_type_code => 0, last_packet_flag => 0 }; }
sub fanuc_stream_joint_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{coord_select_code}, 0, 1); return 0 unless _wros_is_int_in($r->{axis_index}, 0, 5); return 0 unless _wros_is_int_in($r->{joint_cmd_mdeg}, -360000, 360000); return 0 unless _wros_is_int_in($r->{io_type_code}, 0, 4); return 0 unless _wros_is_int_in($r->{last_packet_flag}, 0, 1); return 1; }
sub fanuc_stream_joint_cmd_encode { my ($r) = @_; return undef unless fanuc_stream_joint_cmd_validate($r); return [_wros_i32_le_bytes(1464994562), _wros_i32_le_bytes($r->{coord_select_code}), _wros_i32_le_bytes($r->{axis_index}), _wros_i32_le_bytes($r->{joint_cmd_mdeg}), _wros_i32_le_bytes($r->{io_type_code}), _wros_i32_le_bytes($r->{last_packet_flag})]; }
sub fanuc_stream_joint_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464994562; my $r = { coord_select_code => _wros_read_i32_le($b, 4), axis_index => _wros_read_i32_le($b, 8), joint_cmd_mdeg => _wros_read_i32_le($b, 12), io_type_code => _wros_read_i32_le($b, 16), last_packet_flag => _wros_read_i32_le($b, 20) }; return fanuc_stream_joint_cmd_validate($r) ? $r : undef; }
sub FanucStreamJointCmd { return fanuc_stream_joint_cmd_sample(); }
sub fanuc_tool_io_reg_cmd_sample { return { reg_kind_code => 1, port_index => 10, reg_int_val => 250, do_bit_val => 1, group_mask => 1 }; }
sub fanuc_tool_io_reg_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{reg_kind_code}, 0, 3); return 0 unless _wros_is_int_in($r->{port_index}, 1, 512); return 0 unless _wros_is_int_in($r->{reg_int_val}, -100000, 100000); return 0 unless _wros_is_int_in($r->{do_bit_val}, 0, 1); return 0 unless _wros_is_int_in($r->{group_mask}, 1, 15); return 1; }
sub fanuc_tool_io_reg_cmd_encode { my ($r) = @_; return undef unless fanuc_tool_io_reg_cmd_validate($r); return [_wros_i32_le_bytes(1464994563), _wros_i32_le_bytes($r->{reg_kind_code}), _wros_i32_le_bytes($r->{port_index}), _wros_i32_le_bytes($r->{reg_int_val}), _wros_i32_le_bytes($r->{do_bit_val}), _wros_i32_le_bytes($r->{group_mask})]; }
sub fanuc_tool_io_reg_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464994563; my $r = { reg_kind_code => _wros_read_i32_le($b, 4), port_index => _wros_read_i32_le($b, 8), reg_int_val => _wros_read_i32_le($b, 12), do_bit_val => _wros_read_i32_le($b, 16), group_mask => _wros_read_i32_le($b, 20) }; return fanuc_tool_io_reg_cmd_validate($r) ? $r : undef; }
sub FanucToolIoRegCmd { return fanuc_tool_io_reg_cmd_sample(); }
sub fanuc_stream_status_telemetry_sample { return { stream_status_code => 1, servo_ready_bit => 1, meas_force_mn => 4200, meas_joint_mdeg => 24980, fault_code => 0 }; }
sub fanuc_stream_status_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{stream_status_code}, 0, 8); return 0 unless _wros_is_int_in($r->{servo_ready_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{meas_force_mn}, -500000, 500000); return 0 unless _wros_is_int_in($r->{meas_joint_mdeg}, -360000, 360000); return 0 unless _wros_is_int_in($r->{fault_code}, 0, 99999); return 1; }
sub fanuc_stream_status_telemetry_encode { my ($r) = @_; return undef unless fanuc_stream_status_telemetry_validate($r); return [_wros_i32_le_bytes(1464994564), _wros_i32_le_bytes($r->{stream_status_code}), _wros_i32_le_bytes($r->{servo_ready_bit}), _wros_i32_le_bytes($r->{meas_force_mn}), _wros_i32_le_bytes($r->{meas_joint_mdeg}), _wros_i32_le_bytes($r->{fault_code})]; }
sub fanuc_stream_status_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464994564; my $r = { stream_status_code => _wros_read_i32_le($b, 4), servo_ready_bit => _wros_read_i32_le($b, 8), meas_force_mn => _wros_read_i32_le($b, 12), meas_joint_mdeg => _wros_read_i32_le($b, 16), fault_code => _wros_read_i32_le($b, 20) }; return fanuc_stream_status_telemetry_validate($r) ? $r : undef; }
sub FanucStreamStatusTelemetry { return fanuc_stream_status_telemetry_sample(); }
sub new_fanuc_rmi_controller_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FanucRmiControllerClient'; }
package UwRosV2::PlatformRobot::FanucRmiControllerClient;
sub initialize_rmi_and_start_stream { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fanuc_rmi_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fanuc_stream_motion_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FanucStreamMotionClient'; }
package UwRosV2::PlatformRobot::FanucStreamMotionClient;
sub send_stream_joint_command { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fanuc_stream_joint_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fanuc_tool_io_register_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FanucToolIoRegisterClient'; }
package UwRosV2::PlatformRobot::FanucToolIoRegisterClient;
sub write_register_or_dout { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fanuc_tool_io_reg_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fanuc_stream_status_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FanucStreamStatusClient'; }
package UwRosV2::PlatformRobot::FanucStreamStatusClient;
sub read_force_and_stream_status { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fanuc_stream_status_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 6;
our $MUJOCO_NV = 6;
our $MUJOCO_NU = 6;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,',
    ',rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',fanuc_stream,',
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
