package u2rosv2.platform.fanuc;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for fanuc. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1";
    public static final int DEFAULT_VERSION = (int)(132352L);
    public static final int DEFAULT_PROFILE_ID = (int)(1130163310L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 28;
    public static final int WIRE_TYPE_COUNT = 151;
    public static final int OFFICIAL_RECORD_COUNT = 151;
    public static final int OFFICIAL_CONSTANT_COUNT = 102;
    public static final int ROUTE_COUNT = 1274;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 449;
    public static final int COMMAND_ROUTE_COUNT = 825;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 65;
    public static final int PROFILE_GROOVY_0_1_0 = (int)(2064046720L);
    public static final int PROFILE_HUMBLE_1_0_0 = (int)(2366703953L);
    public static final int PROFILE_HUMBLE_1_0_1 = (int)(2349926334L);
    public static final int PROFILE_HUMBLE_1_0_2 = (int)(2333148715L);
    public static final int PROFILE_HUMBLE_1_0_3 = (int)(2316371096L);
    public static final int PROFILE_HUMBLE_1_0_4 = (int)(2433814429L);
    public static final int PROFILE_HUMBLE_1_1_0 = (int)(640984170L);
    public static final int PROFILE_HUMBLE_1_1_1 = (int)(657761789L);
    public static final int PROFILE_HUMBLE_1_2_0 = (int)(3793898267L);
    public static final int PROFILE_HUMBLE_1_2_1 = (int)(3777120648L);
    public static final int PROFILE_HUMBLE_1_2_2 = (int)(3827453505L);
    public static final int PROFILE_HUMBLE_1_2_3 = (int)(3810675886L);
    public static final int PROFILE_HUMBLE_1_3_0 = (int)(2068178484L);
    public static final int PROFILE_HUMBLE_1_4_0 = (int)(1633839325L);
    public static final int PROFILE_HUMBLE_1_5_0 = (int)(1508325206L);
    public static final int PROFILE_HUMBLE_1_6_0 = (int)(3066256519L);
    public static final int PROFILE_HUMBLE_1_7_0 = (int)(2956307872L);
    public static final int PROFILE_HYDRO_0_3_2 = (int)(835905910L);
    public static final int PROFILE_INDIGO_0_5_0 = (int)(159277864L);
    public static final int PROFILE_JAZZY_2_0_0 = (int)(1436092777L);
    public static final int PROFILE_JAZZY_2_1_0 = (int)(4005340290L);
    public static final int PROFILE_JAZZY_2_2_0 = (int)(2878852563L);
    public static final int PROFILE_JAZZY_2_3_0 = (int)(3290222252L);
    public static final int PROFILE_JAZZY_2_4_0 = (int)(708451029L);
    public static final int PROFILE_JAZZY_2_5_0 = (int)(1130163310L);
    public static final int PROFILE_KINETIC_0_5_1 = (int)(2777073044L);
    public static final int PROFILE_MELODIC_0_5_1 = (int)(2169937686L);
    public static final int PROFILE_NOETIC_0_6_0 = (int)(1779330961L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = (int)(7549850L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = (int)(4217298L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = (int)(76365647L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = (int)(91557056L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = (int)(98146261L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_INT32 = (int)(122833988L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = (int)(128706345L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = (int)(188206925L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = (int)(203924403L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = (int)(309950424L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = (int)(327343621L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = (int)(360963097L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = (int)(364947643L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = (int)(444847766L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = (int)(468073363L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = (int)(510452556L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = (int)(555678950L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = (int)(597069742L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = (int)(597920491L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = (int)(610618826L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = (int)(629255185L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = (int)(629370855L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = (int)(657640201L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = (int)(694009218L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = (int)(726096617L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = (int)(759866790L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = (int)(828454894L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = (int)(874311890L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = (int)(881556581L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = (int)(950062172L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = (int)(1010178396L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = (int)(1059825103L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = (int)(1146895861L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = (int)(1218254545L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = (int)(1218665202L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = (int)(1258377254L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = (int)(1303890382L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = (int)(1393132770L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = (int)(1454616436L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = (int)(1466235283L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = (int)(1480773790L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = (int)(1489170575L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = (int)(1491160425L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = (int)(1600041227L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = (int)(1699882006L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_JOINT = (int)(1711735479L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = (int)(1728292410L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = (int)(1748400066L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = (int)(1772975811L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = (int)(1776930149L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = (int)(1798212948L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = (int)(1819070637L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = (int)(1831910208L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = (int)(1904241964L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = (int)(1970869057L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = (int)(1992671492L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = (int)(2007778622L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = (int)(2054636750L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = (int)(2066363106L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = (int)(2076120976L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = (int)(2148974604L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = (int)(2192752418L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = (int)(2193604909L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = (int)(2215336735L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = (int)(2216444508L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = (int)(2220681192L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = (int)(2294980202L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = (int)(2320868730L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = (int)(2372619850L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = (int)(2419850257L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = (int)(2427441892L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = (int)(2478991880L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = (int)(2498559081L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = (int)(2561557520L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = (int)(2623665687L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = (int)(2662755642L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = (int)(2692536560L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = (int)(2726697022L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = (int)(2738983420L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = (int)(2750721497L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = (int)(2790603592L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = (int)(2793640100L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = (int)(2796348693L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = (int)(2802089958L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = (int)(2821907503L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_COMMAND = (int)(2832082930L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = (int)(2868157576L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = (int)(2891020581L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = (int)(2917943325L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = (int)(2918260762L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = (int)(2926392392L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = (int)(2969017396L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = (int)(2982272796L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = (int)(3013927690L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = (int)(3018025292L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = (int)(3035031639L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = (int)(3073711352L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = (int)(3181249567L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = (int)(3206014239L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = (int)(3258959983L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_FRAME = (int)(3415778373L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = (int)(3450461199L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = (int)(3467115303L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = (int)(3473914469L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = (int)(3513960664L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = (int)(3524519714L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = (int)(3581477712L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = (int)(3584878322L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = (int)(3622615904L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = (int)(3685928272L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = (int)(3840958099L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = (int)(3864657474L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = (int)(3964687389L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = (int)(3987074524L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = (int)(4022790034L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = (int)(4033752129L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = (int)(4063221494L);
    public static final int WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = (int)(4066166876L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = (int)(4077657142L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = (int)(4130791273L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = (int)(4133314337L);
    public static final int WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = (int)(4226210830L);
    public static final int WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = (int)(4271244445L);
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_F = "F";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_M = "M";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI";
    public static final String CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO";
    public static final int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3;
    public static final int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4;
    public static final int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0;
    public static final int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1;
    public static final int CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2;
    public static final int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1;
    public static final int CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0;
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_P = "P";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_R = "R";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String";
    public static final String CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String";
    public static final String CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT";
    public static final String CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE";
    public static final String CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE";
    public static final String CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE";
    public static final String CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF";
    public static final String CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON";
    public static final String CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB";
    public static final String CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA";
    public static final String CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB";
    public static final int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1;
    public static final int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1;
    public static final int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2;
    public static final int CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2;
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S";
    public static final String CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S";
    public static final String CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN";
    public static final String CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN";
    public static final String CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN";
    public static final String CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT";
    public static final String CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time";
    public static final String CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time";
    public static final String CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD";
    public static final String CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT";
    public static final String CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR";
    public static final String CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE";

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,";
            case 1: return ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,";
            case 2: return ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 3; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_fanuc_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_fanuc_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_fanuc_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_fanuc_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_fanuc_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fanuc_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fanuc_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_fanuc_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x20, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x04, (byte)0x41, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbe, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public float force_x;
        public float force_z;
        public float moment_z;
        public long fs_type;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.force_x = -2.5f;
            rec.force_z = 8.25f;
            rec.moment_z = -0.125f;
            rec.fs_type = 2L;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 5, 0, 6, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.force_x = Float.intBitsToFloat((int)(bits[0] & 0xffffffffL));
            rec.force_z = Float.intBitsToFloat((int)(bits[1] & 0xffffffffL));
            rec.moment_z = Float.intBitsToFloat((int)(bits[2] & 0xffffffffL));
            rec.fs_type = (bits[3] & 0xffffffffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            { long bw = (Float.floatToRawIntBits(this.force_x) & 0xffffffffL);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at0, b = at0 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at1 = wire == null ? 12 : positions[1];
            { long bw = (Float.floatToRawIntBits(this.force_z) & 0xffffffffL);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at1, b = at1 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at2 = wire == null ? 24 : positions[2];
            { long bw = (Float.floatToRawIntBits(this.moment_z) & 0xffffffffL);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at2, b = at2 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at3 = wire == null ? 28 : positions[3];
            { long bw = ((long)this.fs_type);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at3, b = at3 + 3; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 6;
    public static final int DOMAIN_CONTROL_HZ = 125;
    public static final int FANUC_RMI_CONNECT = 1;
    public static final int FANUC_RMI_INIT = 2;
    public static final int FANUC_STREAM_START = 1;
    public static final int FANUC_STREAM_STOP = 2;
    public static final int FANUC_MOTION_JOINT = 0;
    public static final int FANUC_MOTION_CARTESIAN = 1;
    public static final int FANUC_DO_ON = 1;
    public static final int FANUC_SAFETY_NORMAL = 0;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class FanucRmiModeCmd {
        public static final int MAGIC = 1464994561;
        public int rmiOpCode;
        public int streamModeBit;
        public int motionGroupIdx;
        public int speedOverridePct;
        public int seqSyncId;
        public FanucRmiModeCmd() {
            this.rmiOpCode = 2;
            this.streamModeBit = 1;
            this.motionGroupIdx = 1;
            this.speedOverridePct = 60;
            this.seqSyncId = 100;
        }
        public static FanucRmiModeCmd sample() { return new FanucRmiModeCmd(); }
        public boolean validate() {
            if (this.rmiOpCode < 0 || this.rmiOpCode > 5) return false;
            if (this.streamModeBit < 0 || this.streamModeBit > 1) return false;
            if (this.motionGroupIdx < 1 || this.motionGroupIdx > 4) return false;
            if (this.speedOverridePct < 1 || this.speedOverridePct > 100) return false;
            if (this.seqSyncId < 1 || this.seqSyncId > 999999) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.rmiOpCode);
            writeI32Le(out, 8, this.streamModeBit);
            writeI32Le(out, 12, this.motionGroupIdx);
            writeI32Le(out, 16, this.speedOverridePct);
            writeI32Le(out, 20, this.seqSyncId);
            return 24;
        }
        public static FanucRmiModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FanucRmiModeCmd r = new FanucRmiModeCmd();
            r.rmiOpCode = readI32Le(data, 4);
            r.streamModeBit = readI32Le(data, 8);
            r.motionGroupIdx = readI32Le(data, 12);
            r.speedOverridePct = readI32Le(data, 16);
            r.seqSyncId = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FanucStreamJointCmd {
        public static final int MAGIC = 1464994562;
        public int coordSelectCode;
        public int axisIndex;
        public int jointCmdMdeg;
        public int ioTypeCode;
        public int lastPacketFlag;
        public FanucStreamJointCmd() {
            this.coordSelectCode = 0;
            this.axisIndex = 1;
            this.jointCmdMdeg = 25000;
            this.ioTypeCode = 0;
            this.lastPacketFlag = 0;
        }
        public static FanucStreamJointCmd sample() { return new FanucStreamJointCmd(); }
        public boolean validate() {
            if (this.coordSelectCode < 0 || this.coordSelectCode > 1) return false;
            if (this.axisIndex < 0 || this.axisIndex > 5) return false;
            if (this.jointCmdMdeg < -360000 || this.jointCmdMdeg > 360000) return false;
            if (this.ioTypeCode < 0 || this.ioTypeCode > 4) return false;
            if (this.lastPacketFlag < 0 || this.lastPacketFlag > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.coordSelectCode);
            writeI32Le(out, 8, this.axisIndex);
            writeI32Le(out, 12, this.jointCmdMdeg);
            writeI32Le(out, 16, this.ioTypeCode);
            writeI32Le(out, 20, this.lastPacketFlag);
            return 24;
        }
        public static FanucStreamJointCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FanucStreamJointCmd r = new FanucStreamJointCmd();
            r.coordSelectCode = readI32Le(data, 4);
            r.axisIndex = readI32Le(data, 8);
            r.jointCmdMdeg = readI32Le(data, 12);
            r.ioTypeCode = readI32Le(data, 16);
            r.lastPacketFlag = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FanucToolIoRegCmd {
        public static final int MAGIC = 1464994563;
        public int regKindCode;
        public int portIndex;
        public int regIntVal;
        public int doBitVal;
        public int groupMask;
        public FanucToolIoRegCmd() {
            this.regKindCode = 1;
            this.portIndex = 10;
            this.regIntVal = 250;
            this.doBitVal = 1;
            this.groupMask = 1;
        }
        public static FanucToolIoRegCmd sample() { return new FanucToolIoRegCmd(); }
        public boolean validate() {
            if (this.regKindCode < 0 || this.regKindCode > 3) return false;
            if (this.portIndex < 1 || this.portIndex > 512) return false;
            if (this.regIntVal < -100000 || this.regIntVal > 100000) return false;
            if (this.doBitVal < 0 || this.doBitVal > 1) return false;
            if (this.groupMask < 1 || this.groupMask > 15) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.regKindCode);
            writeI32Le(out, 8, this.portIndex);
            writeI32Le(out, 12, this.regIntVal);
            writeI32Le(out, 16, this.doBitVal);
            writeI32Le(out, 20, this.groupMask);
            return 24;
        }
        public static FanucToolIoRegCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FanucToolIoRegCmd r = new FanucToolIoRegCmd();
            r.regKindCode = readI32Le(data, 4);
            r.portIndex = readI32Le(data, 8);
            r.regIntVal = readI32Le(data, 12);
            r.doBitVal = readI32Le(data, 16);
            r.groupMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FanucStreamStatusTelemetry {
        public static final int MAGIC = 1464994564;
        public int streamStatusCode;
        public int servoReadyBit;
        public int measForceMn;
        public int measJointMdeg;
        public int faultCode;
        public FanucStreamStatusTelemetry() {
            this.streamStatusCode = 1;
            this.servoReadyBit = 1;
            this.measForceMn = 4200;
            this.measJointMdeg = 24980;
            this.faultCode = 0;
        }
        public static FanucStreamStatusTelemetry sample() { return new FanucStreamStatusTelemetry(); }
        public boolean validate() {
            if (this.streamStatusCode < 0 || this.streamStatusCode > 8) return false;
            if (this.servoReadyBit < 0 || this.servoReadyBit > 1) return false;
            if (this.measForceMn < -500000 || this.measForceMn > 500000) return false;
            if (this.measJointMdeg < -360000 || this.measJointMdeg > 360000) return false;
            if (this.faultCode < 0 || this.faultCode > 99999) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.streamStatusCode);
            writeI32Le(out, 8, this.servoReadyBit);
            writeI32Le(out, 12, this.measForceMn);
            writeI32Le(out, 16, this.measJointMdeg);
            writeI32Le(out, 20, this.faultCode);
            return 24;
        }
        public static FanucStreamStatusTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FanucStreamStatusTelemetry r = new FanucStreamStatusTelemetry();
            r.streamStatusCode = readI32Le(data, 4);
            r.servoReadyBit = readI32Le(data, 8);
            r.measForceMn = readI32Le(data, 12);
            r.measJointMdeg = readI32Le(data, 16);
            r.faultCode = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FanucRmiControllerClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FanucRmiControllerClient(RobotClient client) { this.client = client; }
        public IoResult initializeRmiAndStartStreamIo(FanucRmiModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int initializeRmiAndStartStream(FanucRmiModeCmd cmd, byte[] dst) {
            IoResult r = initializeRmiAndStartStreamIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FanucStreamMotionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FanucStreamMotionClient(RobotClient client) { this.client = client; }
        public IoResult sendStreamJointCommandIo(FanucStreamJointCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendStreamJointCommand(FanucStreamJointCmd cmd, byte[] dst) {
            IoResult r = sendStreamJointCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FanucToolIoRegisterClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FanucToolIoRegisterClient(RobotClient client) { this.client = client; }
        public IoResult writeRegisterOrDoutIo(FanucToolIoRegCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int writeRegisterOrDout(FanucToolIoRegCmd cmd, byte[] dst) {
            IoResult r = writeRegisterOrDoutIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FanucStreamStatusClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FanucStreamStatusClient(RobotClient client) { this.client = client; }
        public IoResult readForceAndStreamStatusIo(FanucStreamStatusTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int readForceAndStreamStatus(FanucStreamStatusTelemetry cmd, byte[] dst) {
            IoResult r = readForceAndStreamStatusIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 6;
    public static final int MUJOCO_NV = 6;
    public static final int MUJOCO_NU = 6;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,";
            case 1: return ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",fanuc_stream,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 2; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
