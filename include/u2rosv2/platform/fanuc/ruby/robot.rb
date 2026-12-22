require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1".freeze
  DEFAULT_VERSION = 132352
  DEFAULT_PROFILE_ID = 1130163310
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 28
  WIRE_TYPE_COUNT = 151
  OFFICIAL_RECORD_COUNT = 151
  OFFICIAL_CONSTANT_COUNT = 102
  ROUTE_COUNT = 1274
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 449
  COMMAND_ROUTE_COUNT = 825
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 65
  OPERATIONS = [
    "fanuc.version", "fanuc.profile", "fanuc.wire.decode", "fanuc.wire.encode",
    "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_GROOVY_0_1_0" => 2064046720, "PROFILE_HUMBLE_1_0_0" => 2366703953, "PROFILE_HUMBLE_1_0_1" => 2349926334, "PROFILE_HUMBLE_1_0_2" => 2333148715,
    "PROFILE_HUMBLE_1_0_3" => 2316371096, "PROFILE_HUMBLE_1_0_4" => 2433814429, "PROFILE_HUMBLE_1_1_0" => 640984170, "PROFILE_HUMBLE_1_1_1" => 657761789,
    "PROFILE_HUMBLE_1_2_0" => 3793898267, "PROFILE_HUMBLE_1_2_1" => 3777120648, "PROFILE_HUMBLE_1_2_2" => 3827453505, "PROFILE_HUMBLE_1_2_3" => 3810675886,
    "PROFILE_HUMBLE_1_3_0" => 2068178484, "PROFILE_HUMBLE_1_4_0" => 1633839325, "PROFILE_HUMBLE_1_5_0" => 1508325206, "PROFILE_HUMBLE_1_6_0" => 3066256519,
    "PROFILE_HUMBLE_1_7_0" => 2956307872, "PROFILE_HYDRO_0_3_2" => 835905910, "PROFILE_INDIGO_0_5_0" => 159277864, "PROFILE_JAZZY_2_0_0" => 1436092777,
    "PROFILE_JAZZY_2_1_0" => 4005340290, "PROFILE_JAZZY_2_2_0" => 2878852563, "PROFILE_JAZZY_2_3_0" => 3290222252, "PROFILE_JAZZY_2_4_0" => 708451029,
    "PROFILE_JAZZY_2_5_0" => 1130163310, "PROFILE_KINETIC_0_5_1" => 2777073044, "PROFILE_MELODIC_0_5_1" => 2169937686, "PROFILE_NOETIC_0_6_0" => 1779330961
  }.freeze
  WIRE_TYPES = {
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
  }.freeze
  OFFICIAL_CONSTANTS = {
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
  }.freeze
  OFFICIAL_RECORDS = [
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
  ].freeze
  ROUTES = [
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
    "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
    "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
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
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 32, 192, 0, 0, 0, 0, 0, 0, 4, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 2, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :force_x, num: 0, idx: 0, off: 4, w: 4, big: false, sample: [0, 0, 32, 192] },
    { name: :force_z, num: 2, idx: 0, off: 12, w: 4, big: false, sample: [0, 0, 4, 65] },
    { name: :moment_z, num: 5, idx: 0, off: 24, w: 4, big: false, sample: [0, 0, 0, 190] },
    { name: :fs_type, num: 6, idx: 0, off: 28, w: 4, big: false, sample: [2, 0, 0, 0] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 1, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("fanuc.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("fanuc.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("fanuc.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("fanuc.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("fanuc.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("fanuc.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("fanuc.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("fanuc.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 125
  FANUC_RMI_CONNECT = 1
  FANUC_RMI_INIT = 2
  FANUC_STREAM_START = 1
  FANUC_STREAM_STOP = 2
  FANUC_MOTION_JOINT = 0
  FANUC_MOTION_CARTESIAN = 1
  FANUC_DO_ON = 1
  FANUC_SAFETY_NORMAL = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class FanucRmiModeCmd
    MAGIC = 1464994561
    attr_accessor :rmi_op_code, :stream_mode_bit, :motion_group_idx, :speed_override_pct, :seq_sync_id
    def initialize(rmi_op_code = 2, stream_mode_bit = 1, motion_group_idx = 1, speed_override_pct = 60, seq_sync_id = 100)
      @rmi_op_code = rmi_op_code; @stream_mode_bit = stream_mode_bit; @motion_group_idx = motion_group_idx; @speed_override_pct = speed_override_pct; @seq_sync_id = seq_sync_id
    end
    def self.sample; new; end
    def validate?
      @rmi_op_code.is_a?(Integer) && @rmi_op_code >= 0 && @rmi_op_code <= 5 && @stream_mode_bit.is_a?(Integer) && @stream_mode_bit >= 0 && @stream_mode_bit <= 1 && @motion_group_idx.is_a?(Integer) && @motion_group_idx >= 1 && @motion_group_idx <= 4 && @speed_override_pct.is_a?(Integer) && @speed_override_pct >= 1 && @speed_override_pct <= 100 && @seq_sync_id.is_a?(Integer) && @seq_sync_id >= 1 && @seq_sync_id <= 999999
    end
    def encode
      return nil unless validate?
      [1, 11, 82, 87, (@rmi_op_code & 0xff), ((@rmi_op_code >> 8) & 0xff), ((@rmi_op_code >> 16) & 0xff), ((@rmi_op_code >> 24) & 0xff), (@stream_mode_bit & 0xff), ((@stream_mode_bit >> 8) & 0xff), ((@stream_mode_bit >> 16) & 0xff), ((@stream_mode_bit >> 24) & 0xff), (@motion_group_idx & 0xff), ((@motion_group_idx >> 8) & 0xff), ((@motion_group_idx >> 16) & 0xff), ((@motion_group_idx >> 24) & 0xff), (@speed_override_pct & 0xff), ((@speed_override_pct >> 8) & 0xff), ((@speed_override_pct >> 16) & 0xff), ((@speed_override_pct >> 24) & 0xff), (@seq_sync_id & 0xff), ((@seq_sync_id >> 8) & 0xff), ((@seq_sync_id >> 16) & 0xff), ((@seq_sync_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FanucStreamJointCmd
    MAGIC = 1464994562
    attr_accessor :coord_select_code, :axis_index, :joint_cmd_mdeg, :io_type_code, :last_packet_flag
    def initialize(coord_select_code = 0, axis_index = 1, joint_cmd_mdeg = 25000, io_type_code = 0, last_packet_flag = 0)
      @coord_select_code = coord_select_code; @axis_index = axis_index; @joint_cmd_mdeg = joint_cmd_mdeg; @io_type_code = io_type_code; @last_packet_flag = last_packet_flag
    end
    def self.sample; new; end
    def validate?
      @coord_select_code.is_a?(Integer) && @coord_select_code >= 0 && @coord_select_code <= 1 && @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 5 && @joint_cmd_mdeg.is_a?(Integer) && @joint_cmd_mdeg >= -360000 && @joint_cmd_mdeg <= 360000 && @io_type_code.is_a?(Integer) && @io_type_code >= 0 && @io_type_code <= 4 && @last_packet_flag.is_a?(Integer) && @last_packet_flag >= 0 && @last_packet_flag <= 1
    end
    def encode
      return nil unless validate?
      [2, 11, 82, 87, (@coord_select_code & 0xff), ((@coord_select_code >> 8) & 0xff), ((@coord_select_code >> 16) & 0xff), ((@coord_select_code >> 24) & 0xff), (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@joint_cmd_mdeg & 0xff), ((@joint_cmd_mdeg >> 8) & 0xff), ((@joint_cmd_mdeg >> 16) & 0xff), ((@joint_cmd_mdeg >> 24) & 0xff), (@io_type_code & 0xff), ((@io_type_code >> 8) & 0xff), ((@io_type_code >> 16) & 0xff), ((@io_type_code >> 24) & 0xff), (@last_packet_flag & 0xff), ((@last_packet_flag >> 8) & 0xff), ((@last_packet_flag >> 16) & 0xff), ((@last_packet_flag >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FanucToolIoRegCmd
    MAGIC = 1464994563
    attr_accessor :reg_kind_code, :port_index, :reg_int_val, :do_bit_val, :group_mask
    def initialize(reg_kind_code = 1, port_index = 10, reg_int_val = 250, do_bit_val = 1, group_mask = 1)
      @reg_kind_code = reg_kind_code; @port_index = port_index; @reg_int_val = reg_int_val; @do_bit_val = do_bit_val; @group_mask = group_mask
    end
    def self.sample; new; end
    def validate?
      @reg_kind_code.is_a?(Integer) && @reg_kind_code >= 0 && @reg_kind_code <= 3 && @port_index.is_a?(Integer) && @port_index >= 1 && @port_index <= 512 && @reg_int_val.is_a?(Integer) && @reg_int_val >= -100000 && @reg_int_val <= 100000 && @do_bit_val.is_a?(Integer) && @do_bit_val >= 0 && @do_bit_val <= 1 && @group_mask.is_a?(Integer) && @group_mask >= 1 && @group_mask <= 15
    end
    def encode
      return nil unless validate?
      [3, 11, 82, 87, (@reg_kind_code & 0xff), ((@reg_kind_code >> 8) & 0xff), ((@reg_kind_code >> 16) & 0xff), ((@reg_kind_code >> 24) & 0xff), (@port_index & 0xff), ((@port_index >> 8) & 0xff), ((@port_index >> 16) & 0xff), ((@port_index >> 24) & 0xff), (@reg_int_val & 0xff), ((@reg_int_val >> 8) & 0xff), ((@reg_int_val >> 16) & 0xff), ((@reg_int_val >> 24) & 0xff), (@do_bit_val & 0xff), ((@do_bit_val >> 8) & 0xff), ((@do_bit_val >> 16) & 0xff), ((@do_bit_val >> 24) & 0xff), (@group_mask & 0xff), ((@group_mask >> 8) & 0xff), ((@group_mask >> 16) & 0xff), ((@group_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FanucStreamStatusTelemetry
    MAGIC = 1464994564
    attr_accessor :stream_status_code, :servo_ready_bit, :meas_force_mn, :meas_joint_mdeg, :fault_code
    def initialize(stream_status_code = 1, servo_ready_bit = 1, meas_force_mn = 4200, meas_joint_mdeg = 24980, fault_code = 0)
      @stream_status_code = stream_status_code; @servo_ready_bit = servo_ready_bit; @meas_force_mn = meas_force_mn; @meas_joint_mdeg = meas_joint_mdeg; @fault_code = fault_code
    end
    def self.sample; new; end
    def validate?
      @stream_status_code.is_a?(Integer) && @stream_status_code >= 0 && @stream_status_code <= 8 && @servo_ready_bit.is_a?(Integer) && @servo_ready_bit >= 0 && @servo_ready_bit <= 1 && @meas_force_mn.is_a?(Integer) && @meas_force_mn >= -500000 && @meas_force_mn <= 500000 && @meas_joint_mdeg.is_a?(Integer) && @meas_joint_mdeg >= -360000 && @meas_joint_mdeg <= 360000 && @fault_code.is_a?(Integer) && @fault_code >= 0 && @fault_code <= 99999
    end
    def encode
      return nil unless validate?
      [4, 11, 82, 87, (@stream_status_code & 0xff), ((@stream_status_code >> 8) & 0xff), ((@stream_status_code >> 16) & 0xff), ((@stream_status_code >> 24) & 0xff), (@servo_ready_bit & 0xff), ((@servo_ready_bit >> 8) & 0xff), ((@servo_ready_bit >> 16) & 0xff), ((@servo_ready_bit >> 24) & 0xff), (@meas_force_mn & 0xff), ((@meas_force_mn >> 8) & 0xff), ((@meas_force_mn >> 16) & 0xff), ((@meas_force_mn >> 24) & 0xff), (@meas_joint_mdeg & 0xff), ((@meas_joint_mdeg >> 8) & 0xff), ((@meas_joint_mdeg >> 16) & 0xff), ((@meas_joint_mdeg >> 24) & 0xff), (@fault_code & 0xff), ((@fault_code >> 8) & 0xff), ((@fault_code >> 16) & 0xff), ((@fault_code >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FanucRmiControllerClient
    def initialize(client); @client = client; @next_seq = 1; end
    def initialize_rmi_and_start_stream(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FanucStreamMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_stream_joint_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FanucToolIoRegisterClient
    def initialize(client); @client = client; @next_seq = 1; end
    def write_register_or_dout(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FanucStreamStatusClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_force_and_stream_status(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 6
  MUJOCO_NV = 6
  MUJOCO_NU = 6
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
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
  }.freeze
  NATIVE_GROUP_SET = {
    "fanuc_stream" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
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
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
