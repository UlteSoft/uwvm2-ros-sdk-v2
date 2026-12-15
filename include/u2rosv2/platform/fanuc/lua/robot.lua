-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for fanuc.
local obs = require("uwrosv2/platform/fanuc/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1"
M.DEFAULT_VERSION = 132352
M.DEFAULT_PROFILE_ID = 1130163310
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 28
M.WIRE_TYPE_COUNT = 151
M.OFFICIAL_RECORD_COUNT = 151
M.OFFICIAL_CONSTANT_COUNT = 102
M.ROUTE_COUNT = 1274
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 449
M.COMMAND_ROUTE_COUNT = 825
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 64
M.OPERATIONS = {
    "fanuc.version", "fanuc.profile", "fanuc.wire.decode", "fanuc.wire.encode",
    "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"
}
M.PROFILES = {
    PROFILE_GROOVY_0_1_0 = 2064046720,
    PROFILE_HUMBLE_1_0_0 = 2366703953,
    PROFILE_HUMBLE_1_0_1 = 2349926334,
    PROFILE_HUMBLE_1_0_2 = 2333148715,
    PROFILE_HUMBLE_1_0_3 = 2316371096,
    PROFILE_HUMBLE_1_0_4 = 2433814429,
    PROFILE_HUMBLE_1_1_0 = 640984170,
    PROFILE_HUMBLE_1_1_1 = 657761789,
    PROFILE_HUMBLE_1_2_0 = 3793898267,
    PROFILE_HUMBLE_1_2_1 = 3777120648,
    PROFILE_HUMBLE_1_2_2 = 3827453505,
    PROFILE_HUMBLE_1_2_3 = 3810675886,
    PROFILE_HUMBLE_1_3_0 = 2068178484,
    PROFILE_HUMBLE_1_4_0 = 1633839325,
    PROFILE_HUMBLE_1_5_0 = 1508325206,
    PROFILE_HUMBLE_1_6_0 = 3066256519,
    PROFILE_HUMBLE_1_7_0 = 2956307872,
    PROFILE_HYDRO_0_3_2 = 835905910,
    PROFILE_INDIGO_0_5_0 = 159277864,
    PROFILE_JAZZY_2_0_0 = 1436092777,
    PROFILE_JAZZY_2_1_0 = 4005340290,
    PROFILE_JAZZY_2_2_0 = 2878852563,
    PROFILE_JAZZY_2_3_0 = 3290222252,
    PROFILE_JAZZY_2_4_0 = 708451029,
    PROFILE_JAZZY_2_5_0 = 1130163310,
    PROFILE_KINETIC_0_5_1 = 2777073044,
    PROFILE_MELODIC_0_5_1 = 2169937686,
    PROFILE_NOETIC_0_6_0 = 1779330961,
}
M.WIRE_TYPES = {
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850,
    WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647,
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403,
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424,
    WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097,
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363,
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950,
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491,
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185,
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218,
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790,
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890,
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581,
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172,
    WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861,
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545,
    WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202,
    WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770,
    WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227,
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006,
    WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410,
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811,
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149,
    WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637,
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208,
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057,
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106,
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418,
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735,
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508,
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202,
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257,
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880,
    WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642,
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497,
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503,
    WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581,
    WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762,
    WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292,
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352,
    WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567,
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239,
    WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983,
    WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373,
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303,
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712,
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099,
    WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034,
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129,
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273,
    WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830,
    WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI",
    CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO",
    CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI",
    CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO",
    CONST_FANUC_MSGS_MSG_IOTYPE_F = "F",
    CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI",
    CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO",
    CONST_FANUC_MSGS_MSG_IOTYPE_M = "M",
    CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI",
    CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO",
    CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI",
    CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO",
    CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI",
    CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO",
    CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI",
    CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO",
    CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI",
    CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO",
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2,
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1,
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0,
    CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR",
    CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT",
    CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT",
    CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT",
    CONST_RMI_MSGS_MSG_CALLPARAM_P = "P",
    CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR",
    CONST_RMI_MSGS_MSG_CALLPARAM_R = "R",
    CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR",
    CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String",
    CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String",
    CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT",
    CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE",
    CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE",
    CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE",
    CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2,
    CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S",
    CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT",
    CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time",
    CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD",
    CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT",
    CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR",
    CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE",
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
    "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
    "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/feedback_states"] = 'feedback',
    ["/joint_states"] = 'feedback',
    ["/joint_trajectory_action/feedback"] = 'feedback',
    ["/joint_trajectory_action/result"] = 'feedback',
    ["/joint_trajectory_action/status"] = 'feedback',
    ["/robot_status"] = 'feedback',
    ["/fanuc_gpio_controller/get_analog_io"] = 'command',
    ["/fanuc_gpio_controller/get_bool_io"] = 'command',
    ["/fanuc_gpio_controller/get_group_io"] = 'command',
    ["/fanuc_gpio_controller/get_num_reg"] = 'command',
    ["/joint_trajectory_controller/follow_joint_trajectory/_action/get_result"] = 'command',
    ["/joint_path_command"] = 'command',
    ["/stop_motion"] = 'command',
    ["/joint_trajectory_action/cancel"] = 'command',
    ["/joint_trajectory_action/goal"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 0, 32, 192, 0, 0, 0, 0, 0, 0, 4, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 2, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "force_x", num = 0, idx = 0, off = 5, w = 4, big = false, sample = { 0, 0, 32, 192 } },
    { name = "force_z", num = 2, idx = 0, off = 13, w = 4, big = false, sample = { 0, 0, 4, 65 } },
    { name = "moment_z", num = 5, idx = 0, off = 25, w = 4, big = false, sample = { 0, 0, 0, 190 } },
    { name = "fs_type", num = 6, idx = 0, off = 29, w = 4, big = false, sample = { 2, 0, 0, 0 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("fanuc.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("fanuc.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("fanuc.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("fanuc.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("fanuc.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("fanuc.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("fanuc.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("fanuc.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 6
M.DOMAIN_CONTROL_HZ = 125
M.DOMAIN_ENUMS = {
    FANUC_RMI_CONNECT = 1,
    FANUC_RMI_INIT = 2,
    FANUC_STREAM_START = 1,
    FANUC_STREAM_STOP = 2,
    FANUC_MOTION_JOINT = 0,
    FANUC_MOTION_CARTESIAN = 1,
    FANUC_DO_ON = 1,
    FANUC_SAFETY_NORMAL = 0,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.fanuc_rmi_mode_cmd_sample()
    return { rmi_op_code = 2, stream_mode_bit = 1, motion_group_idx = 1, speed_override_pct = 60, seq_sync_id = 100 }
end
function M.fanuc_rmi_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.rmi_op_code, 0, 5) then return false end
    if not is_int_in(r.stream_mode_bit, 0, 1) then return false end
    if not is_int_in(r.motion_group_idx, 1, 4) then return false end
    if not is_int_in(r.speed_override_pct, 1, 100) then return false end
    if not is_int_in(r.seq_sync_id, 1, 999999) then return false end
    return true
end
function M.fanuc_rmi_mode_cmd_encode(r)
    if not M.fanuc_rmi_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994561)
    push_i32_le(out, r.rmi_op_code)
    push_i32_le(out, r.stream_mode_bit)
    push_i32_le(out, r.motion_group_idx)
    push_i32_le(out, r.speed_override_pct)
    push_i32_le(out, r.seq_sync_id)
    return out
end
function M.fanuc_rmi_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994561 then return nil end
    local r = { rmi_op_code = read_i32_le(b, 5), stream_mode_bit = read_i32_le(b, 9), motion_group_idx = read_i32_le(b, 13), speed_override_pct = read_i32_le(b, 17), seq_sync_id = read_i32_le(b, 21) }
    if M.fanuc_rmi_mode_cmd_validate(r) then return r end
    return nil
end
M.FanucRmiModeCmd = { sample = M.fanuc_rmi_mode_cmd_sample, validate = M.fanuc_rmi_mode_cmd_validate, encode = M.fanuc_rmi_mode_cmd_encode, decode = M.fanuc_rmi_mode_cmd_decode }
function M.fanuc_stream_joint_cmd_sample()
    return { coord_select_code = 0, axis_index = 1, joint_cmd_mdeg = 25000, io_type_code = 0, last_packet_flag = 0 }
end
function M.fanuc_stream_joint_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.coord_select_code, 0, 1) then return false end
    if not is_int_in(r.axis_index, 0, 5) then return false end
    if not is_int_in(r.joint_cmd_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.io_type_code, 0, 4) then return false end
    if not is_int_in(r.last_packet_flag, 0, 1) then return false end
    return true
end
function M.fanuc_stream_joint_cmd_encode(r)
    if not M.fanuc_stream_joint_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994562)
    push_i32_le(out, r.coord_select_code)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.joint_cmd_mdeg)
    push_i32_le(out, r.io_type_code)
    push_i32_le(out, r.last_packet_flag)
    return out
end
function M.fanuc_stream_joint_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994562 then return nil end
    local r = { coord_select_code = read_i32_le(b, 5), axis_index = read_i32_le(b, 9), joint_cmd_mdeg = read_i32_le(b, 13), io_type_code = read_i32_le(b, 17), last_packet_flag = read_i32_le(b, 21) }
    if M.fanuc_stream_joint_cmd_validate(r) then return r end
    return nil
end
M.FanucStreamJointCmd = { sample = M.fanuc_stream_joint_cmd_sample, validate = M.fanuc_stream_joint_cmd_validate, encode = M.fanuc_stream_joint_cmd_encode, decode = M.fanuc_stream_joint_cmd_decode }
function M.fanuc_tool_io_reg_cmd_sample()
    return { reg_kind_code = 1, port_index = 10, reg_int_val = 250, do_bit_val = 1, group_mask = 1 }
end
function M.fanuc_tool_io_reg_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.reg_kind_code, 0, 3) then return false end
    if not is_int_in(r.port_index, 1, 512) then return false end
    if not is_int_in(r.reg_int_val, -100000, 100000) then return false end
    if not is_int_in(r.do_bit_val, 0, 1) then return false end
    if not is_int_in(r.group_mask, 1, 15) then return false end
    return true
end
function M.fanuc_tool_io_reg_cmd_encode(r)
    if not M.fanuc_tool_io_reg_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994563)
    push_i32_le(out, r.reg_kind_code)
    push_i32_le(out, r.port_index)
    push_i32_le(out, r.reg_int_val)
    push_i32_le(out, r.do_bit_val)
    push_i32_le(out, r.group_mask)
    return out
end
function M.fanuc_tool_io_reg_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994563 then return nil end
    local r = { reg_kind_code = read_i32_le(b, 5), port_index = read_i32_le(b, 9), reg_int_val = read_i32_le(b, 13), do_bit_val = read_i32_le(b, 17), group_mask = read_i32_le(b, 21) }
    if M.fanuc_tool_io_reg_cmd_validate(r) then return r end
    return nil
end
M.FanucToolIoRegCmd = { sample = M.fanuc_tool_io_reg_cmd_sample, validate = M.fanuc_tool_io_reg_cmd_validate, encode = M.fanuc_tool_io_reg_cmd_encode, decode = M.fanuc_tool_io_reg_cmd_decode }
function M.fanuc_stream_status_telemetry_sample()
    return { stream_status_code = 1, servo_ready_bit = 1, meas_force_mn = 4200, meas_joint_mdeg = 24980, fault_code = 0 }
end
function M.fanuc_stream_status_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.stream_status_code, 0, 8) then return false end
    if not is_int_in(r.servo_ready_bit, 0, 1) then return false end
    if not is_int_in(r.meas_force_mn, -500000, 500000) then return false end
    if not is_int_in(r.meas_joint_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.fault_code, 0, 99999) then return false end
    return true
end
function M.fanuc_stream_status_telemetry_encode(r)
    if not M.fanuc_stream_status_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464994564)
    push_i32_le(out, r.stream_status_code)
    push_i32_le(out, r.servo_ready_bit)
    push_i32_le(out, r.meas_force_mn)
    push_i32_le(out, r.meas_joint_mdeg)
    push_i32_le(out, r.fault_code)
    return out
end
function M.fanuc_stream_status_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464994564 then return nil end
    local r = { stream_status_code = read_i32_le(b, 5), servo_ready_bit = read_i32_le(b, 9), meas_force_mn = read_i32_le(b, 13), meas_joint_mdeg = read_i32_le(b, 17), fault_code = read_i32_le(b, 21) }
    if M.fanuc_stream_status_telemetry_validate(r) then return r end
    return nil
end
M.FanucStreamStatusTelemetry = { sample = M.fanuc_stream_status_telemetry_sample, validate = M.fanuc_stream_status_telemetry_validate, encode = M.fanuc_stream_status_telemetry_encode, decode = M.fanuc_stream_status_telemetry_decode }
function M.new_fanuc_rmi_controller_client(client)
    local s = { client = client, next_seq = 1 }
    function s:initialize_rmi_and_start_stream(cmd)
        local wire = M.fanuc_rmi_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FanucRmiControllerClient = M.new_fanuc_rmi_controller_client
function M.new_fanuc_stream_motion_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_stream_joint_command(cmd)
        local wire = M.fanuc_stream_joint_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FanucStreamMotionClient = M.new_fanuc_stream_motion_client
function M.new_fanuc_tool_io_register_client(client)
    local s = { client = client, next_seq = 1 }
    function s:write_register_or_dout(cmd)
        local wire = M.fanuc_tool_io_reg_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.FanucToolIoRegisterClient = M.new_fanuc_tool_io_register_client
function M.new_fanuc_stream_status_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_force_and_stream_status(cmd)
        local wire = M.fanuc_stream_status_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.FanucStreamStatusClient = M.new_fanuc_stream_status_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 6
M.MUJOCO_NV = 6
M.MUJOCO_NU = 6
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,',
    ',rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',fanuc_stream,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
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
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
