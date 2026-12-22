module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.fanuc.v1"
let defaultVersion = 132352u
let defaultProfileId = 1130163310u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 28
let wireTypeCount = 151
let officialRecordCount = 151
let officialConstantCount = 102
let routeCount = 1274
let routeSampleCount = 16
let feedbackRouteCount = 449
let commandRouteCount = 825
let rtOpCount = 0
let nativeMethodCount = 65
let PROFILE_GROOVY_0_1_0 = 2064046720u
let PROFILE_HUMBLE_1_0_0 = 2366703953u
let PROFILE_HUMBLE_1_0_1 = 2349926334u
let PROFILE_HUMBLE_1_0_2 = 2333148715u
let PROFILE_HUMBLE_1_0_3 = 2316371096u
let PROFILE_HUMBLE_1_0_4 = 2433814429u
let PROFILE_HUMBLE_1_1_0 = 640984170u
let PROFILE_HUMBLE_1_1_1 = 657761789u
let PROFILE_HUMBLE_1_2_0 = 3793898267u
let PROFILE_HUMBLE_1_2_1 = 3777120648u
let PROFILE_HUMBLE_1_2_2 = 3827453505u
let PROFILE_HUMBLE_1_2_3 = 3810675886u
let PROFILE_HUMBLE_1_3_0 = 2068178484u
let PROFILE_HUMBLE_1_4_0 = 1633839325u
let PROFILE_HUMBLE_1_5_0 = 1508325206u
let PROFILE_HUMBLE_1_6_0 = 3066256519u
let PROFILE_HUMBLE_1_7_0 = 2956307872u
let PROFILE_HYDRO_0_3_2 = 835905910u
let PROFILE_INDIGO_0_5_0 = 159277864u
let PROFILE_JAZZY_2_0_0 = 1436092777u
let PROFILE_JAZZY_2_1_0 = 4005340290u
let PROFILE_JAZZY_2_2_0 = 2878852563u
let PROFILE_JAZZY_2_3_0 = 3290222252u
let PROFILE_JAZZY_2_4_0 = 708451029u
let PROFILE_JAZZY_2_5_0 = 1130163310u
let PROFILE_KINETIC_0_5_1 = 2777073044u
let PROFILE_MELODIC_0_5_1 = 2169937686u
let PROFILE_NOETIC_0_6_0 = 1779330961u
let WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850u
let WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647u
let WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403u
let WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424u
let WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097u
let WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363u
let WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556u
let WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950u
let WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491u
let WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826u
let WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185u
let WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218u
let WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790u
let WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890u
let WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581u
let WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172u
let WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861u
let WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545u
let WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202u
let WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254u
let WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770u
let WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436u
let WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227u
let WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006u
let WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410u
let WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811u
let WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149u
let WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948u
let WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637u
let WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208u
let WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057u
let WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106u
let WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418u
let WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735u
let WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508u
let WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u
let WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257u
let WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u
let WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687u
let WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642u
let WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497u
let WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592u
let WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693u
let WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503u
let WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576u
let WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581u
let WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325u
let WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762u
let WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392u
let WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690u
let WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292u
let WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639u
let WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u
let WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567u
let WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239u
let WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983u
let WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373u
let WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199u
let WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303u
let WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664u
let WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712u
let WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099u
let WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474u
let WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389u
let WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034u
let WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129u
let WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494u
let WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876u
let WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
let WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273u
let WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337u
let WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830u
let WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445u
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
let CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI"
let CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO"
let CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI"
let CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO"
let CONST_FANUC_MSGS_MSG_IOTYPE_F = "F"
let CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI"
let CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO"
let CONST_FANUC_MSGS_MSG_IOTYPE_M = "M"
let CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI"
let CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO"
let CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI"
let CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO"
let CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI"
let CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO"
let CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI"
let CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO"
let CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI"
let CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO"
let CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3
let CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4
let CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0
let CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1
let CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2
let CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1
let CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0
let CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR"
let CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT"
let CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT"
let CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT"
let CONST_RMI_MSGS_MSG_CALLPARAM_P = "P"
let CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR"
let CONST_RMI_MSGS_MSG_CALLPARAM_R = "R"
let CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR"
let CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String"
let CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String"
let CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT"
let CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE"
let CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE"
let CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE"
let CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF"
let CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON"
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB"
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA"
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB"
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2
let CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2
let CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S"
let CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S"
let CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN"
let CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN"
let CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN"
let CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT"
let CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time"
let CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time"
let CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD"
let CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT"
let CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR"
let CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE"

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,"
    | 1 -> ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,"
    | 2 -> ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 3 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_fanuc_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 125
let FANUC_RMI_CONNECT = 1
let FANUC_RMI_INIT = 2
let FANUC_STREAM_START = 1
let FANUC_STREAM_STOP = 2
let FANUC_MOTION_JOINT = 0
let FANUC_MOTION_CARTESIAN = 1
let FANUC_DO_ON = 1
let FANUC_SAFETY_NORMAL = 0

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type FanucRmiModeCmd = {
    RmiOpCode: int
    StreamModeBit: int
    MotionGroupIdx: int
    SpeedOverridePct: int
    SeqSyncId: int
} with
    member this.Validate() : bool =
        this.RmiOpCode >= 0 && this.RmiOpCode <= 5 && this.StreamModeBit >= 0 && this.StreamModeBit <= 1 && this.MotionGroupIdx >= 1 && this.MotionGroupIdx <= 4 && this.SpeedOverridePct >= 1 && this.SpeedOverridePct <= 100 && this.SeqSyncId >= 1 && this.SeqSyncId <= 999999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994561
        writeI32Le outBuf 4 this.RmiOpCode
        writeI32Le outBuf 8 this.StreamModeBit
        writeI32Le outBuf 12 this.MotionGroupIdx
        writeI32Le outBuf 16 this.SpeedOverridePct
        writeI32Le outBuf 20 this.SeqSyncId
        24
    static member Sample() : FanucRmiModeCmd = {
        RmiOpCode = 2
        StreamModeBit = 1
        MotionGroupIdx = 1
        SpeedOverridePct = 60
        SeqSyncId = 100
    }
    static member Decode(data: byte array) : FanucRmiModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994561 then None else
        let r = {
            RmiOpCode = readI32Le data 4
            StreamModeBit = readI32Le data 8
            MotionGroupIdx = readI32Le data 12
            SpeedOverridePct = readI32Le data 16
            SeqSyncId = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FanucStreamJointCmd = {
    CoordSelectCode: int
    AxisIndex: int
    JointCmdMdeg: int
    IoTypeCode: int
    LastPacketFlag: int
} with
    member this.Validate() : bool =
        this.CoordSelectCode >= 0 && this.CoordSelectCode <= 1 && this.AxisIndex >= 0 && this.AxisIndex <= 5 && this.JointCmdMdeg >= -360000 && this.JointCmdMdeg <= 360000 && this.IoTypeCode >= 0 && this.IoTypeCode <= 4 && this.LastPacketFlag >= 0 && this.LastPacketFlag <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994562
        writeI32Le outBuf 4 this.CoordSelectCode
        writeI32Le outBuf 8 this.AxisIndex
        writeI32Le outBuf 12 this.JointCmdMdeg
        writeI32Le outBuf 16 this.IoTypeCode
        writeI32Le outBuf 20 this.LastPacketFlag
        24
    static member Sample() : FanucStreamJointCmd = {
        CoordSelectCode = 0
        AxisIndex = 1
        JointCmdMdeg = 25000
        IoTypeCode = 0
        LastPacketFlag = 0
    }
    static member Decode(data: byte array) : FanucStreamJointCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994562 then None else
        let r = {
            CoordSelectCode = readI32Le data 4
            AxisIndex = readI32Le data 8
            JointCmdMdeg = readI32Le data 12
            IoTypeCode = readI32Le data 16
            LastPacketFlag = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FanucToolIoRegCmd = {
    RegKindCode: int
    PortIndex: int
    RegIntVal: int
    DoBitVal: int
    GroupMask: int
} with
    member this.Validate() : bool =
        this.RegKindCode >= 0 && this.RegKindCode <= 3 && this.PortIndex >= 1 && this.PortIndex <= 512 && this.RegIntVal >= -100000 && this.RegIntVal <= 100000 && this.DoBitVal >= 0 && this.DoBitVal <= 1 && this.GroupMask >= 1 && this.GroupMask <= 15
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994563
        writeI32Le outBuf 4 this.RegKindCode
        writeI32Le outBuf 8 this.PortIndex
        writeI32Le outBuf 12 this.RegIntVal
        writeI32Le outBuf 16 this.DoBitVal
        writeI32Le outBuf 20 this.GroupMask
        24
    static member Sample() : FanucToolIoRegCmd = {
        RegKindCode = 1
        PortIndex = 10
        RegIntVal = 250
        DoBitVal = 1
        GroupMask = 1
    }
    static member Decode(data: byte array) : FanucToolIoRegCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994563 then None else
        let r = {
            RegKindCode = readI32Le data 4
            PortIndex = readI32Le data 8
            RegIntVal = readI32Le data 12
            DoBitVal = readI32Le data 16
            GroupMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type FanucStreamStatusTelemetry = {
    StreamStatusCode: int
    ServoReadyBit: int
    MeasForceMn: int
    MeasJointMdeg: int
    FaultCode: int
} with
    member this.Validate() : bool =
        this.StreamStatusCode >= 0 && this.StreamStatusCode <= 8 && this.ServoReadyBit >= 0 && this.ServoReadyBit <= 1 && this.MeasForceMn >= -500000 && this.MeasForceMn <= 500000 && this.MeasJointMdeg >= -360000 && this.MeasJointMdeg <= 360000 && this.FaultCode >= 0 && this.FaultCode <= 99999
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464994564
        writeI32Le outBuf 4 this.StreamStatusCode
        writeI32Le outBuf 8 this.ServoReadyBit
        writeI32Le outBuf 12 this.MeasForceMn
        writeI32Le outBuf 16 this.MeasJointMdeg
        writeI32Le outBuf 20 this.FaultCode
        24
    static member Sample() : FanucStreamStatusTelemetry = {
        StreamStatusCode = 1
        ServoReadyBit = 1
        MeasForceMn = 4200
        MeasJointMdeg = 24980
        FaultCode = 0
    }
    static member Decode(data: byte array) : FanucStreamStatusTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464994564 then None else
        let r = {
            StreamStatusCode = readI32Le data 4
            ServoReadyBit = readI32Le data 8
            MeasForceMn = readI32Le data 12
            MeasJointMdeg = readI32Le data 16
            FaultCode = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    ForceX: float32
    ForceZ: float32
    MomentZ: float32
    FsType: uint32
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 12; 24; 28 |]
    ForceX = -2.5f
    ForceZ = 8.25f
    MomentZ = -0.125f
    FsType = 2u
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_force_x, at_force_x) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 2 0 with
    | None -> None
    | Some (b_force_z, at_force_z) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 5 0 with
    | None -> None
    | Some (b_moment_z, at_moment_z) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 6 0 with
    | None -> None
    | Some (b_fs_type, at_fs_type) ->
    Some {
        WireFrame = data
        Positions = [| at_force_x; at_force_z; at_moment_z; at_fs_type |]
        ForceX = BitConverter.ToSingle(BitConverter.GetBytes(b_force_x), 0)
        ForceZ = BitConverter.ToSingle(BitConverter.GetBytes(b_force_z), 0)
        MomentZ = BitConverter.ToSingle(BitConverter.GetBytes(b_moment_z), 0)
        FsType = BitConverter.ToUInt32(BitConverter.GetBytes(b_fs_type), 0)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    let fb_force_x = BitConverter.GetBytes(recVal.ForceX)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_force_x)
    Array.Copy(fb_force_x, 0, dst, at0, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at0, 4)
    let at1 = recVal.Positions.[1]
    let fb_force_z = BitConverter.GetBytes(recVal.ForceZ)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_force_z)
    Array.Copy(fb_force_z, 0, dst, at1, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at1, 4)
    let at2 = recVal.Positions.[2]
    let fb_moment_z = BitConverter.GetBytes(recVal.MomentZ)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_moment_z)
    Array.Copy(fb_moment_z, 0, dst, at2, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at2, 4)
    let at3 = recVal.Positions.[3]
    let fb_fs_type = BitConverter.GetBytes(recVal.FsType)
    if not BitConverter.IsLittleEndian then Array.Reverse(fb_fs_type)
    Array.Copy(fb_fs_type, 0, dst, at3, 4)
    if baseFrame.[1] = 0uy then Array.Reverse(dst, at3, 4)
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type FanucRmiControllerClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.InitializeRmiAndStartStream(cmd: FanucRmiModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FanucStreamMotionClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendStreamJointCommand(cmd: FanucStreamJointCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FanucToolIoRegisterClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.WriteRegisterOrDout(cmd: FanucToolIoRegCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type FanucStreamStatusClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadForceAndStreamStatus(cmd: FanucStreamStatusTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 6
let mujocoNv = 6
let mujocoNu = 6
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,"
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,"
|]
let private nativeGroupChunks : string array = [|
    ",fanuc_stream,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
