module uwrosv2.fanuc.robot;
public import uwrosv2.fanuc.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1";
enum uint DEFAULT_VERSION = 132352u;
enum uint DEFAULT_PROFILE_ID = 1130163310u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 151;
enum size_t PROFILE_COUNT = 28;
enum size_t OFFICIAL_RECORD_COUNT = 151;
enum size_t OFFICIAL_CONSTANT_COUNT = 102;
enum size_t ROUTE_COUNT = 1274;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 449;
enum size_t COMMAND_ROUTE_COUNT = 825;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 65;
enum uint PROFILE_GROOVY_0_1_0 = 2064046720u;
enum uint PROFILE_HUMBLE_1_0_0 = 2366703953u;
enum uint PROFILE_HUMBLE_1_0_1 = 2349926334u;
enum uint PROFILE_HUMBLE_1_0_2 = 2333148715u;
enum uint PROFILE_HUMBLE_1_0_3 = 2316371096u;
enum uint PROFILE_HUMBLE_1_0_4 = 2433814429u;
enum uint PROFILE_HUMBLE_1_1_0 = 640984170u;
enum uint PROFILE_HUMBLE_1_1_1 = 657761789u;
enum uint PROFILE_HUMBLE_1_2_0 = 3793898267u;
enum uint PROFILE_HUMBLE_1_2_1 = 3777120648u;
enum uint PROFILE_HUMBLE_1_2_2 = 3827453505u;
enum uint PROFILE_HUMBLE_1_2_3 = 3810675886u;
enum uint PROFILE_HUMBLE_1_3_0 = 2068178484u;
enum uint PROFILE_HUMBLE_1_4_0 = 1633839325u;
enum uint PROFILE_HUMBLE_1_5_0 = 1508325206u;
enum uint PROFILE_HUMBLE_1_6_0 = 3066256519u;
enum uint PROFILE_HUMBLE_1_7_0 = 2956307872u;
enum uint PROFILE_HYDRO_0_3_2 = 835905910u;
enum uint PROFILE_INDIGO_0_5_0 = 159277864u;
enum uint PROFILE_JAZZY_2_0_0 = 1436092777u;
enum uint PROFILE_JAZZY_2_1_0 = 4005340290u;
enum uint PROFILE_JAZZY_2_2_0 = 2878852563u;
enum uint PROFILE_JAZZY_2_3_0 = 3290222252u;
enum uint PROFILE_JAZZY_2_4_0 = 708451029u;
enum uint PROFILE_JAZZY_2_5_0 = 1130163310u;
enum uint PROFILE_KINETIC_0_5_1 = 2777073044u;
enum uint PROFILE_MELODIC_0_5_1 = 2169937686u;
enum uint PROFILE_NOETIC_0_6_0 = 1779330961u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254u;
enum uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494u;
enum uint WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337u;
enum uint WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830u;
enum uint WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum string CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_F = "F";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_M = "M";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI";
enum string CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO";
enum int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3;
enum int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4;
enum int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0;
enum int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1;
enum int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2;
enum int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1;
enum int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0;
enum string CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_P = "P";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_R = "R";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String";
enum string CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String";
enum string CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT";
enum string CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE";
enum string CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE";
enum string CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE";
enum string CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF";
enum string CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON";
enum string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB";
enum string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA";
enum string CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB";
enum int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1;
enum int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1;
enum int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2;
enum int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2;
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S";
enum string CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S";
enum string CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN";
enum string CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN";
enum string CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN";
enum string CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT";
enum string CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time";
enum string CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time";
enum string CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD";
enum string CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT";
enum string CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR";
enum string CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE";

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
        ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
        ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,"
    ];
    static immutable string[1] cmd = [
        ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_fanuc_version();
    uint uwrosv2_d_plat_fanuc_profile();
    uint uwrosv2_d_plat_fanuc_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_fanuc_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_fanuc_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fanuc_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fanuc_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_fanuc_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[35] wire;
    private size_t[4] positions;
    private size_t wireSize;
    float force_x;
    float force_z;
    float moment_z;
    uint fs_type;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.force_x = -2.5f;
        rec.force_z = 8.25f;
        rec.moment_z = -0.125f;
        rec.fs_type = 2;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_force_x(data, rec.force_x, &rec.positions[0])) return false;
        if (!read_force_z(data, rec.force_z, &rec.positions[1])) return false;
        if (!read_moment_z(data, rec.moment_z, &rec.positions[2])) return false;
        if (!read_fs_type(data, rec.fs_type, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = force_x; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at0+k]; outBuf[at0+k] = outBuf[at0+3-k]; outBuf[at0+3-k] = t;
        }
        size_t at1 = wireSize ? positions[1] : 12;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = force_z; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at1+k]; outBuf[at1+k] = outBuf[at1+3-k]; outBuf[at1+3-k] = t;
        }
        size_t at2 = wireSize ? positions[2] : 24;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = moment_z; ulong rawB = cv.u;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at2+k]; outBuf[at2+k] = outBuf[at2+3-k]; outBuf[at2+3-k] = t;
        }
        size_t at3 = wireSize ? positions[3] : 28;
        {
            ulong rawB = cast(ulong)fs_type;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        if (frame[1] == 0) foreach (k; 0 .. 2) {
            auto t = outBuf[at3+k]; outBuf[at3+k] = outBuf[at3+3-k]; outBuf[at3+3-k] = t;
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_fanuc_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_fanuc_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_fanuc_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[35] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 125u;
enum int FANUC_RMI_CONNECT = 1;
enum int FANUC_RMI_INIT = 2;
enum int FANUC_STREAM_START = 1;
enum int FANUC_STREAM_STOP = 2;
enum int FANUC_MOTION_JOINT = 0;
enum int FANUC_MOTION_CARTESIAN = 1;
enum int FANUC_DO_ON = 1;
enum int FANUC_SAFETY_NORMAL = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct FanucRmiModeCmd {
    enum int MAGIC = 1464994561;
    int rmiOpCode;
    int streamModeBit;
    int motionGroupIdx;
    int speedOverridePct;
    int seqSyncId;
    @nogc nothrow static FanucRmiModeCmd sample() {
        FanucRmiModeCmd r;
        r.rmiOpCode = 2;
        r.streamModeBit = 1;
        r.motionGroupIdx = 1;
        r.speedOverridePct = 60;
        r.seqSyncId = 100;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (rmiOpCode < 0 || rmiOpCode > 5) return false;
        if (streamModeBit < 0 || streamModeBit > 1) return false;
        if (motionGroupIdx < 1 || motionGroupIdx > 4) return false;
        if (speedOverridePct < 1 || speedOverridePct > 100) return false;
        if (seqSyncId < 1 || seqSyncId > 999999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, rmiOpCode);
        wrosWriteI32Le(outBuf, 8, streamModeBit);
        wrosWriteI32Le(outBuf, 12, motionGroupIdx);
        wrosWriteI32Le(outBuf, 16, speedOverridePct);
        wrosWriteI32Le(outBuf, 20, seqSyncId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FanucRmiModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.rmiOpCode = wrosReadI32Le(data, 4);
        outRec.streamModeBit = wrosReadI32Le(data, 8);
        outRec.motionGroupIdx = wrosReadI32Le(data, 12);
        outRec.speedOverridePct = wrosReadI32Le(data, 16);
        outRec.seqSyncId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FanucStreamJointCmd {
    enum int MAGIC = 1464994562;
    int coordSelectCode;
    int axisIndex;
    int jointCmdMdeg;
    int ioTypeCode;
    int lastPacketFlag;
    @nogc nothrow static FanucStreamJointCmd sample() {
        FanucStreamJointCmd r;
        r.coordSelectCode = 0;
        r.axisIndex = 1;
        r.jointCmdMdeg = 25000;
        r.ioTypeCode = 0;
        r.lastPacketFlag = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (coordSelectCode < 0 || coordSelectCode > 1) return false;
        if (axisIndex < 0 || axisIndex > 5) return false;
        if (jointCmdMdeg < -360000 || jointCmdMdeg > 360000) return false;
        if (ioTypeCode < 0 || ioTypeCode > 4) return false;
        if (lastPacketFlag < 0 || lastPacketFlag > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, coordSelectCode);
        wrosWriteI32Le(outBuf, 8, axisIndex);
        wrosWriteI32Le(outBuf, 12, jointCmdMdeg);
        wrosWriteI32Le(outBuf, 16, ioTypeCode);
        wrosWriteI32Le(outBuf, 20, lastPacketFlag);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FanucStreamJointCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.coordSelectCode = wrosReadI32Le(data, 4);
        outRec.axisIndex = wrosReadI32Le(data, 8);
        outRec.jointCmdMdeg = wrosReadI32Le(data, 12);
        outRec.ioTypeCode = wrosReadI32Le(data, 16);
        outRec.lastPacketFlag = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FanucToolIoRegCmd {
    enum int MAGIC = 1464994563;
    int regKindCode;
    int portIndex;
    int regIntVal;
    int doBitVal;
    int groupMask;
    @nogc nothrow static FanucToolIoRegCmd sample() {
        FanucToolIoRegCmd r;
        r.regKindCode = 1;
        r.portIndex = 10;
        r.regIntVal = 250;
        r.doBitVal = 1;
        r.groupMask = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (regKindCode < 0 || regKindCode > 3) return false;
        if (portIndex < 1 || portIndex > 512) return false;
        if (regIntVal < -100000 || regIntVal > 100000) return false;
        if (doBitVal < 0 || doBitVal > 1) return false;
        if (groupMask < 1 || groupMask > 15) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, regKindCode);
        wrosWriteI32Le(outBuf, 8, portIndex);
        wrosWriteI32Le(outBuf, 12, regIntVal);
        wrosWriteI32Le(outBuf, 16, doBitVal);
        wrosWriteI32Le(outBuf, 20, groupMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FanucToolIoRegCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.regKindCode = wrosReadI32Le(data, 4);
        outRec.portIndex = wrosReadI32Le(data, 8);
        outRec.regIntVal = wrosReadI32Le(data, 12);
        outRec.doBitVal = wrosReadI32Le(data, 16);
        outRec.groupMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FanucStreamStatusTelemetry {
    enum int MAGIC = 1464994564;
    int streamStatusCode;
    int servoReadyBit;
    int measForceMn;
    int measJointMdeg;
    int faultCode;
    @nogc nothrow static FanucStreamStatusTelemetry sample() {
        FanucStreamStatusTelemetry r;
        r.streamStatusCode = 1;
        r.servoReadyBit = 1;
        r.measForceMn = 4200;
        r.measJointMdeg = 24980;
        r.faultCode = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (streamStatusCode < 0 || streamStatusCode > 8) return false;
        if (servoReadyBit < 0 || servoReadyBit > 1) return false;
        if (measForceMn < -500000 || measForceMn > 500000) return false;
        if (measJointMdeg < -360000 || measJointMdeg > 360000) return false;
        if (faultCode < 0 || faultCode > 99999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, streamStatusCode);
        wrosWriteI32Le(outBuf, 8, servoReadyBit);
        wrosWriteI32Le(outBuf, 12, measForceMn);
        wrosWriteI32Le(outBuf, 16, measJointMdeg);
        wrosWriteI32Le(outBuf, 20, faultCode);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out FanucStreamStatusTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.streamStatusCode = wrosReadI32Le(data, 4);
        outRec.servoReadyBit = wrosReadI32Le(data, 8);
        outRec.measForceMn = wrosReadI32Le(data, 12);
        outRec.measJointMdeg = wrosReadI32Le(data, 16);
        outRec.faultCode = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct FanucRmiControllerClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint initializeRmiAndStartStream(ref const FanucRmiModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FanucStreamMotionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendStreamJointCommand(ref const FanucStreamJointCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FanucToolIoRegisterClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint writeRegisterOrDout(ref const FanucToolIoRegCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct FanucStreamStatusClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint readForceAndStreamStatus(ref const FanucStreamStatusTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "J1";
enum string MUJOCO_ACTUATOR = "J1";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 6;
enum size_t MUJOCO_NV = 6;
enum size_t MUJOCO_NU = 6;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[2] chunks = [
        ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
        ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",fanuc_stream,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
