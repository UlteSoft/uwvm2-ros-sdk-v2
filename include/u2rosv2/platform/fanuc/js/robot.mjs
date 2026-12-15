/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for fanuc. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1";
export const DEFAULT_VERSION = 132352;
export const DEFAULT_PROFILE_ID = 1130163310;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 28;
export const WIRE_TYPE_COUNT = 151;
export const OFFICIAL_RECORD_COUNT = 151;
export const OFFICIAL_CONSTANT_COUNT = 102;
export const ROUTE_COUNT = 1274;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 449;
export const COMMAND_ROUTE_COUNT = 825;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 64;

export const Profiles = Object.freeze({
    PROFILE_GROOVY_0_1_0: 2064046720,
    PROFILE_HUMBLE_1_0_0: 2366703953,
    PROFILE_HUMBLE_1_0_1: 2349926334,
    PROFILE_HUMBLE_1_0_2: 2333148715,
    PROFILE_HUMBLE_1_0_3: 2316371096,
    PROFILE_HUMBLE_1_0_4: 2433814429,
    PROFILE_HUMBLE_1_1_0: 640984170,
    PROFILE_HUMBLE_1_1_1: 657761789,
    PROFILE_HUMBLE_1_2_0: 3793898267,
    PROFILE_HUMBLE_1_2_1: 3777120648,
    PROFILE_HUMBLE_1_2_2: 3827453505,
    PROFILE_HUMBLE_1_2_3: 3810675886,
    PROFILE_HUMBLE_1_3_0: 2068178484,
    PROFILE_HUMBLE_1_4_0: 1633839325,
    PROFILE_HUMBLE_1_5_0: 1508325206,
    PROFILE_HUMBLE_1_6_0: 3066256519,
    PROFILE_HUMBLE_1_7_0: 2956307872,
    PROFILE_HYDRO_0_3_2: 835905910,
    PROFILE_INDIGO_0_5_0: 159277864,
    PROFILE_JAZZY_2_0_0: 1436092777,
    PROFILE_JAZZY_2_1_0: 4005340290,
    PROFILE_JAZZY_2_2_0: 2878852563,
    PROFILE_JAZZY_2_3_0: 3290222252,
    PROFILE_JAZZY_2_4_0: 708451029,
    PROFILE_JAZZY_2_5_0: 1130163310,
    PROFILE_KINETIC_0_5_1: 2777073044,
    PROFILE_MELODIC_0_5_1: 2169937686,
    PROFILE_NOETIC_0_6_0: 1779330961,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD: 7549850,
    WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET: 4217298,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE: 76365647,
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE: 91557056,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE: 98146261,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_STD_MSGS_MSG_INT32: 122833988,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST: 128706345,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST: 188206925,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE: 203924403,
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET: 309950424,
    WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR: 327343621,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET: 360963097,
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE: 364947643,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: 444847766,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST: 468073363,
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST: 510452556,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST: 555678950,
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST: 597069742,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST: 597920491,
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE: 610618826,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE: 629255185,
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE: 629370855,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE: 657640201,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST: 694009218,
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT: 726096617,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE: 759866790,
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE: 828454894,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS: 874311890,
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST: 881556581,
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE: 950062172,
    WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS: 1010178396,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST: 1059825103,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE: 1146895861,
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST: 1218254545,
    WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET: 1218665202,
    WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM: 1258377254,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: 1303890382,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE: 1393132770,
    WIRE_TYPE_FANUC_MSGS_MSG_IOCMD: 1454616436,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE: 1466235283,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST: 1480773790,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST: 1489170575,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE: 1491160425,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST: 1600041227,
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE: 1699882006,
    WIRE_TYPE_RMI_MSGS_MSG_JOINT: 1711735479,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE: 1728292410,
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREG: 1748400066,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE: 1772975811,
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS: 1776930149,
    WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO: 1798212948,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST: 1819070637,
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET: 1831910208,
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST: 1904241964,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE: 1970869057,
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE: 1992671492,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: 2007778622,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE: 2054636750,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST: 2066363106,
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST: 2076120976,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE: 2148974604,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS: 2192752418,
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET: 2193604909,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST: 2215336735,
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST: 2216444508,
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST: 2220681192,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: 2294980202,
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST: 2320868730,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST: 2372619850,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST: 2419850257,
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE: 2427441892,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: 2478991880,
    WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING: 2498559081,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE: 2561557520,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE: 2623665687,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE: 2662755642,
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE: 2692536560,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE: 2726697022,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST: 2738983420,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE: 2750721497,
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST: 2790603592,
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: 2793640100,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE: 2796348693,
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST: 2802089958,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST: 2821907503,
    WIRE_TYPE_RMI_MSGS_MSG_COMMAND: 2832082930,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: 2868157576,
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE: 2891020581,
    WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN: 2917943325,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET: 2918260762,
    WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE: 2926392392,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE: 2969017396,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE: 2982272796,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE: 3013927690,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO: 3018025292,
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE: 3035031639,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: 3073711352,
    WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET: 3181249567,
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE: 3206014239,
    WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE: 3258959983,
    WIRE_TYPE_FANUC_MSGS_MSG_FRAME: 3415778373,
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE: 3450461199,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET: 3467115303,
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET: 3473914469,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST: 3513960664,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST: 3524519714,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION: 3581477712,
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE: 3584878322,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE: 3622615904,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST: 3685928272,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST: 3840958099,
    WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS: 3864657474,
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST: 3964687389,
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG: 3987074524,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST: 4022790034,
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE: 4033752129,
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST: 4063221494,
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD: 4066166876,
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST: 4077657142,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST: 4130791273,
    WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET: 4133314337,
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE: 4226210830,
    WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET: 4271244445,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: 3,
    CONST_FANUC_MSGS_MSG_IOTYPE_AI: "AI",
    CONST_FANUC_MSGS_MSG_IOTYPE_AO: "AO",
    CONST_FANUC_MSGS_MSG_IOTYPE_DI: "DI",
    CONST_FANUC_MSGS_MSG_IOTYPE_DO: "DO",
    CONST_FANUC_MSGS_MSG_IOTYPE_F: "F",
    CONST_FANUC_MSGS_MSG_IOTYPE_GI: "GI",
    CONST_FANUC_MSGS_MSG_IOTYPE_GO: "GO",
    CONST_FANUC_MSGS_MSG_IOTYPE_M: "M",
    CONST_FANUC_MSGS_MSG_IOTYPE_RI: "RI",
    CONST_FANUC_MSGS_MSG_IOTYPE_RO: "RO",
    CONST_FANUC_MSGS_MSG_IOTYPE_SI: "SI",
    CONST_FANUC_MSGS_MSG_IOTYPE_SO: "SO",
    CONST_FANUC_MSGS_MSG_IOTYPE_UI: "UI",
    CONST_FANUC_MSGS_MSG_IOTYPE_UO: "UO",
    CONST_FANUC_MSGS_MSG_IOTYPE_WI: "WI",
    CONST_FANUC_MSGS_MSG_IOTYPE_WO: "WO",
    CONST_FANUC_MSGS_MSG_IOTYPE_WSI: "WSI",
    CONST_FANUC_MSGS_MSG_IOTYPE_WSO: "WSO",
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL: 3,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP: 4,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE: 0,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE: 1,
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP: 2,
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START: 1,
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP: 0,
    CONST_RMI_MSGS_MSG_CALLPARAM_AR: "AR",
    CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT: "FLOAT",
    CONST_RMI_MSGS_MSG_CALLPARAM_INT: "INT",
    CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER: "INT",
    CONST_RMI_MSGS_MSG_CALLPARAM_P: "P",
    CONST_RMI_MSGS_MSG_CALLPARAM_PR: "PR",
    CONST_RMI_MSGS_MSG_CALLPARAM_R: "R",
    CONST_RMI_MSGS_MSG_CALLPARAM_SR: "SR",
    CONST_RMI_MSGS_MSG_CALLPARAM_STR: "String",
    CONST_RMI_MSGS_MSG_CALLPARAM_STRING: "String",
    CONST_RMI_MSGS_MSG_COMMAND_ABORT: "ABORT",
    CONST_RMI_MSGS_MSG_COMMAND_INIT: "INITIALIZE",
    CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE: "INITIALIZE",
    CONST_RMI_MSGS_MSG_COMMAND_PAUSE: "PAUSE",
    CONST_RMI_MSGS_MSG_COMMAND_RESUME: "RESUME",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN: "MSPIDN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP: "MSPIUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN: "PSPIDN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP: "PSPIUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN: "ZERODN",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP: "ZEROUP",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF: "OFF",
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON: "ON",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB: "DB",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA: "TA",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB: "TB",
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO: 1,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT: 1,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO: 2,
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT: 2,
    CONST_RMI_MSGS_MSG_MOTIONTYPE_C: "C",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR: "C",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_J: "J",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT: "J",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_L: "L",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR: "L",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_S: "S",
    CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE: "S",
    CONST_RMI_MSGS_MSG_REPRESENTATION_C: "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_CART: "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN: "CARTESIAN",
    CONST_RMI_MSGS_MSG_REPRESENTATION_J: "JOINT",
    CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT: "JOINT",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN: "InchMin",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC: "mmSec",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC: "mSec",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT: "Percent",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE: "Percent",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC: "Time",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS: "Time",
    CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME: "Time",
    CONST_RMI_MSGS_MSG_TERMTYPE_CD: "CD",
    CONST_RMI_MSGS_MSG_TERMTYPE_CNT: "CNT",
    CONST_RMI_MSGS_MSG_TERMTYPE_CR: "CR",
    CONST_RMI_MSGS_MSG_TERMTYPE_FINE: "FINE",
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
    "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
    "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io", "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg",
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command", "/stop_motion", "/joint_trajectory_action/cancel",
    "/joint_trajectory_action/goal"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00]);
const _OBS_REQS = [[0, 0], [2, 0], [5, 0], [6, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.force_x = init.force_x !== undefined ? init.force_x : Math.fround(-2.5);
        this.force_z = init.force_z !== undefined ? init.force_z : Math.fround(8.25);
        this.moment_z = init.moment_z !== undefined ? init.moment_z : Math.fround(-0.125);
        this.fs_type = init.fs_type !== undefined ? init.fs_type : 2;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.force_x = res[0];
        rec.force_z = res[1];
        rec.moment_z = res[2];
        rec.fs_type = res[3];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setFloat32(pos0, this.force_x, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [12, true];
        view.setFloat32(pos1, this.force_z, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [24, true];
        view.setFloat32(pos2, this.moment_z, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [28, true];
        view.setUint32(pos3, this.fs_type, le3);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["fanuc.wire.encode", "fanuc.wire.decode", "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["fanuc.version"](); }
    profile() { return globalThis.wros.raw["fanuc.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("fanuc.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("fanuc.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("fanuc.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("fanuc.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("fanuc.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("fanuc.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 6;
export const DOMAIN_CONTROL_HZ = 125;
export const DomainEnums = Object.freeze({
    FANUC_RMI_CONNECT: 1,
    FANUC_RMI_INIT: 2,
    FANUC_STREAM_START: 1,
    FANUC_STREAM_STOP: 2,
    FANUC_MOTION_JOINT: 0,
    FANUC_MOTION_CARTESIAN: 1,
    FANUC_DO_ON: 1,
    FANUC_SAFETY_NORMAL: 0,
});

export class FanucRmiModeCmd {
    constructor(init = {}) {
        this.rmiOpCode = init.rmiOpCode !== undefined ? init.rmiOpCode : 2;
        this.streamModeBit = init.streamModeBit !== undefined ? init.streamModeBit : 1;
        this.motionGroupIdx = init.motionGroupIdx !== undefined ? init.motionGroupIdx : 1;
        this.speedOverridePct = init.speedOverridePct !== undefined ? init.speedOverridePct : 60;
        this.seqSyncId = init.seqSyncId !== undefined ? init.seqSyncId : 100;
    }
    static sample() { return new FanucRmiModeCmd(); }
    validate() {
        if (!Number.isInteger(this.rmiOpCode) || this.rmiOpCode < 0 || this.rmiOpCode > 5) return false;
        if (!Number.isInteger(this.streamModeBit) || this.streamModeBit < 0 || this.streamModeBit > 1) return false;
        if (!Number.isInteger(this.motionGroupIdx) || this.motionGroupIdx < 1 || this.motionGroupIdx > 4) return false;
        if (!Number.isInteger(this.speedOverridePct) || this.speedOverridePct < 1 || this.speedOverridePct > 100) return false;
        if (!Number.isInteger(this.seqSyncId) || this.seqSyncId < 1 || this.seqSyncId > 999999) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 11; out[2] = 82; out[3] = 87;
        const v0 = this.rmiOpCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.streamModeBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.motionGroupIdx | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.speedOverridePct | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.seqSyncId | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994561) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 1 || v2 > 4) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 100) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 999999) return null;
        const r = Object.create(FanucRmiModeCmd.prototype);
        r.rmiOpCode = v0;
        r.streamModeBit = v1;
        r.motionGroupIdx = v2;
        r.speedOverridePct = v3;
        r.seqSyncId = v4;
        return r;
    }
}

export class FanucStreamJointCmd {
    constructor(init = {}) {
        this.coordSelectCode = init.coordSelectCode !== undefined ? init.coordSelectCode : 0;
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 1;
        this.jointCmdMdeg = init.jointCmdMdeg !== undefined ? init.jointCmdMdeg : 25000;
        this.ioTypeCode = init.ioTypeCode !== undefined ? init.ioTypeCode : 0;
        this.lastPacketFlag = init.lastPacketFlag !== undefined ? init.lastPacketFlag : 0;
    }
    static sample() { return new FanucStreamJointCmd(); }
    validate() {
        if (!Number.isInteger(this.coordSelectCode) || this.coordSelectCode < 0 || this.coordSelectCode > 1) return false;
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (!Number.isInteger(this.jointCmdMdeg) || this.jointCmdMdeg < -360000 || this.jointCmdMdeg > 360000) return false;
        if (!Number.isInteger(this.ioTypeCode) || this.ioTypeCode < 0 || this.ioTypeCode > 4) return false;
        if (!Number.isInteger(this.lastPacketFlag) || this.lastPacketFlag < 0 || this.lastPacketFlag > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 11; out[2] = 82; out[3] = 87;
        const v0 = this.coordSelectCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.axisIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.jointCmdMdeg | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.ioTypeCode | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.lastPacketFlag | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994562) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -360000 || v2 > 360000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 4) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(FanucStreamJointCmd.prototype);
        r.coordSelectCode = v0;
        r.axisIndex = v1;
        r.jointCmdMdeg = v2;
        r.ioTypeCode = v3;
        r.lastPacketFlag = v4;
        return r;
    }
}

export class FanucToolIoRegCmd {
    constructor(init = {}) {
        this.regKindCode = init.regKindCode !== undefined ? init.regKindCode : 1;
        this.portIndex = init.portIndex !== undefined ? init.portIndex : 10;
        this.regIntVal = init.regIntVal !== undefined ? init.regIntVal : 250;
        this.doBitVal = init.doBitVal !== undefined ? init.doBitVal : 1;
        this.groupMask = init.groupMask !== undefined ? init.groupMask : 1;
    }
    static sample() { return new FanucToolIoRegCmd(); }
    validate() {
        if (!Number.isInteger(this.regKindCode) || this.regKindCode < 0 || this.regKindCode > 3) return false;
        if (!Number.isInteger(this.portIndex) || this.portIndex < 1 || this.portIndex > 512) return false;
        if (!Number.isInteger(this.regIntVal) || this.regIntVal < -100000 || this.regIntVal > 100000) return false;
        if (!Number.isInteger(this.doBitVal) || this.doBitVal < 0 || this.doBitVal > 1) return false;
        if (!Number.isInteger(this.groupMask) || this.groupMask < 1 || this.groupMask > 15) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 11; out[2] = 82; out[3] = 87;
        const v0 = this.regKindCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.portIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.regIntVal | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.doBitVal | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.groupMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994563) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 512) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -100000 || v2 > 100000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 15) return null;
        const r = Object.create(FanucToolIoRegCmd.prototype);
        r.regKindCode = v0;
        r.portIndex = v1;
        r.regIntVal = v2;
        r.doBitVal = v3;
        r.groupMask = v4;
        return r;
    }
}

export class FanucStreamStatusTelemetry {
    constructor(init = {}) {
        this.streamStatusCode = init.streamStatusCode !== undefined ? init.streamStatusCode : 1;
        this.servoReadyBit = init.servoReadyBit !== undefined ? init.servoReadyBit : 1;
        this.measForceMn = init.measForceMn !== undefined ? init.measForceMn : 4200;
        this.measJointMdeg = init.measJointMdeg !== undefined ? init.measJointMdeg : 24980;
        this.faultCode = init.faultCode !== undefined ? init.faultCode : 0;
    }
    static sample() { return new FanucStreamStatusTelemetry(); }
    validate() {
        if (!Number.isInteger(this.streamStatusCode) || this.streamStatusCode < 0 || this.streamStatusCode > 8) return false;
        if (!Number.isInteger(this.servoReadyBit) || this.servoReadyBit < 0 || this.servoReadyBit > 1) return false;
        if (!Number.isInteger(this.measForceMn) || this.measForceMn < -500000 || this.measForceMn > 500000) return false;
        if (!Number.isInteger(this.measJointMdeg) || this.measJointMdeg < -360000 || this.measJointMdeg > 360000) return false;
        if (!Number.isInteger(this.faultCode) || this.faultCode < 0 || this.faultCode > 99999) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 11; out[2] = 82; out[3] = 87;
        const v0 = this.streamStatusCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.servoReadyBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.measForceMn | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.measJointMdeg | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.faultCode | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464994564) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 8) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -500000 || v2 > 500000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -360000 || v3 > 360000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 99999) return null;
        const r = Object.create(FanucStreamStatusTelemetry.prototype);
        r.streamStatusCode = v0;
        r.servoReadyBit = v1;
        r.measForceMn = v2;
        r.measJointMdeg = v3;
        r.faultCode = v4;
        return r;
    }
}

export class FanucRmiControllerClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    initializeRmiAndStartStream(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FanucStreamMotionClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendStreamJointCommand(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FanucToolIoRegisterClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    writeRegisterOrDout(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class FanucStreamStatusClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    readForceAndStreamStatus(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 6;
export const MUJOCO_NV = 6;
export const MUJOCO_NU = 6;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,",
];
const NATIVE_GROUP_CHUNKS = [
    ",fanuc_stream,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
