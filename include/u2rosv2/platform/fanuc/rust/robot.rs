//! Complete fanuc Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.fanuc.v1";
pub const DEFAULT_VERSION: u32 = 132352u32;
pub const DEFAULT_PROFILE_ID: u32 = 1130163310u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 151;
pub const PROFILE_COUNT: usize = 28;
pub const OFFICIAL_RECORD_COUNT: usize = 151;
pub const OFFICIAL_CONSTANT_COUNT: usize = 102;
pub const ROUTE_COUNT: usize = 1274;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 449;
pub const COMMAND_ROUTE_COUNT: usize = 825;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 65;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_GROOVY_0_1_0: u32 = 2064046720u32;
    pub const PROFILE_HUMBLE_1_0_0: u32 = 2366703953u32;
    pub const PROFILE_HUMBLE_1_0_1: u32 = 2349926334u32;
    pub const PROFILE_HUMBLE_1_0_2: u32 = 2333148715u32;
    pub const PROFILE_HUMBLE_1_0_3: u32 = 2316371096u32;
    pub const PROFILE_HUMBLE_1_0_4: u32 = 2433814429u32;
    pub const PROFILE_HUMBLE_1_1_0: u32 = 640984170u32;
    pub const PROFILE_HUMBLE_1_1_1: u32 = 657761789u32;
    pub const PROFILE_HUMBLE_1_2_0: u32 = 3793898267u32;
    pub const PROFILE_HUMBLE_1_2_1: u32 = 3777120648u32;
    pub const PROFILE_HUMBLE_1_2_2: u32 = 3827453505u32;
    pub const PROFILE_HUMBLE_1_2_3: u32 = 3810675886u32;
    pub const PROFILE_HUMBLE_1_3_0: u32 = 2068178484u32;
    pub const PROFILE_HUMBLE_1_4_0: u32 = 1633839325u32;
    pub const PROFILE_HUMBLE_1_5_0: u32 = 1508325206u32;
    pub const PROFILE_HUMBLE_1_6_0: u32 = 3066256519u32;
    pub const PROFILE_HUMBLE_1_7_0: u32 = 2956307872u32;
    pub const PROFILE_HYDRO_0_3_2: u32 = 835905910u32;
    pub const PROFILE_INDIGO_0_5_0: u32 = 159277864u32;
    pub const PROFILE_JAZZY_2_0_0: u32 = 1436092777u32;
    pub const PROFILE_JAZZY_2_1_0: u32 = 4005340290u32;
    pub const PROFILE_JAZZY_2_2_0: u32 = 2878852563u32;
    pub const PROFILE_JAZZY_2_3_0: u32 = 3290222252u32;
    pub const PROFILE_JAZZY_2_4_0: u32 = 708451029u32;
    pub const PROFILE_JAZZY_2_5_0: u32 = 1130163310u32;
    pub const PROFILE_KINETIC_0_5_1: u32 = 2777073044u32;
    pub const PROFILE_MELODIC_0_5_1: u32 = 2169937686u32;
    pub const PROFILE_NOETIC_0_6_0: u32 = 1779330961u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD: u32 = 7549850u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET: u32 = 4217298u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE: u32 = 76365647u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE: u32 = 91557056u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE: u32 = 98146261u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_INT32: u32 = 122833988u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST: u32 = 128706345u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST: u32 = 188206925u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE: u32 = 203924403u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET: u32 = 309950424u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR: u32 = 327343621u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET: u32 = 360963097u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE: u32 = 364947643u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST: u32 = 468073363u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST: u32 = 510452556u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST: u32 = 555678950u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST: u32 = 597069742u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST: u32 = 597920491u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE: u32 = 610618826u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE: u32 = 629255185u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE: u32 = 629370855u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE: u32 = 657640201u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST: u32 = 694009218u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT: u32 = 726096617u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE: u32 = 759866790u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE: u32 = 828454894u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS: u32 = 874311890u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST: u32 = 881556581u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE: u32 = 950062172u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS: u32 = 1010178396u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST: u32 = 1059825103u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE: u32 = 1146895861u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST: u32 = 1218254545u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET: u32 = 1218665202u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM: u32 = 1258377254u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE: u32 = 1393132770u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOCMD: u32 = 1454616436u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE: u32 = 1466235283u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST: u32 = 1480773790u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST: u32 = 1489170575u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE: u32 = 1491160425u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST: u32 = 1600041227u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE: u32 = 1699882006u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_JOINT: u32 = 1711735479u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE: u32 = 1728292410u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREG: u32 = 1748400066u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE: u32 = 1772975811u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS: u32 = 1776930149u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO: u32 = 1798212948u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST: u32 = 1819070637u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET: u32 = 1831910208u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST: u32 = 1904241964u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE: u32 = 1970869057u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE: u32 = 1992671492u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE: u32 = 2054636750u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST: u32 = 2066363106u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST: u32 = 2076120976u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE: u32 = 2148974604u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS: u32 = 2192752418u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET: u32 = 2193604909u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST: u32 = 2215336735u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST: u32 = 2216444508u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST: u32 = 2220681192u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST: u32 = 2320868730u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST: u32 = 2372619850u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST: u32 = 2419850257u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE: u32 = 2427441892u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING: u32 = 2498559081u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE: u32 = 2561557520u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE: u32 = 2623665687u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE: u32 = 2662755642u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE: u32 = 2692536560u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE: u32 = 2726697022u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST: u32 = 2738983420u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE: u32 = 2750721497u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST: u32 = 2790603592u32;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE: u32 = 2796348693u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST: u32 = 2802089958u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST: u32 = 2821907503u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_COMMAND: u32 = 2832082930u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE: u32 = 2891020581u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN: u32 = 2917943325u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET: u32 = 2918260762u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE: u32 = 2926392392u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE: u32 = 2969017396u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE: u32 = 2982272796u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE: u32 = 3013927690u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO: u32 = 3018025292u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE: u32 = 3035031639u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET: u32 = 3181249567u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE: u32 = 3206014239u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE: u32 = 3258959983u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_FRAME: u32 = 3415778373u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE: u32 = 3450461199u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET: u32 = 3467115303u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET: u32 = 3473914469u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST: u32 = 3513960664u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST: u32 = 3524519714u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION: u32 = 3581477712u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE: u32 = 3584878322u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE: u32 = 3622615904u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST: u32 = 3685928272u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST: u32 = 3840958099u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS: u32 = 3864657474u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST: u32 = 3964687389u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG: u32 = 3987074524u32;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST: u32 = 4022790034u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE: u32 = 4033752129u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST: u32 = 4063221494u32;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD: u32 = 4066166876u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST: u32 = 4077657142u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345u32;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST: u32 = 4130791273u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET: u32 = 4133314337u32;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE: u32 = 4226210830u32;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET: u32 = 4271244445u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3i32;
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_AI: &str = "AI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_AO: &str = "AO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_DI: &str = "DI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_DO: &str = "DO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_F: &str = "F";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_GI: &str = "GI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_GO: &str = "GO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_M: &str = "M";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_RI: &str = "RI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_RO: &str = "RO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_SI: &str = "SI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_SO: &str = "SO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_UI: &str = "UI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_UO: &str = "UO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WI: &str = "WI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WO: &str = "WO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WSI: &str = "WSI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WSO: &str = "WSO";
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL: i32 = 3i32;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP: i32 = 4i32;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE: i32 = 0i32;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE: i32 = 1i32;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP: i32 = 2i32;
    pub const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START: i32 = 1i32;
    pub const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP: i32 = 0i32;
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_AR: &str = "AR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT: &str = "FLOAT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_INT: &str = "INT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER: &str = "INT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_P: &str = "P";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_PR: &str = "PR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_R: &str = "R";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_SR: &str = "SR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_STR: &str = "String";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_STRING: &str = "String";
    pub const CONST_RMI_MSGS_MSG_COMMAND_ABORT: &str = "ABORT";
    pub const CONST_RMI_MSGS_MSG_COMMAND_INIT: &str = "INITIALIZE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE: &str = "INITIALIZE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_PAUSE: &str = "PAUSE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_RESUME: &str = "RESUME";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN: &str = "MSPIDN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP: &str = "MSPIUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN: &str = "PSPIDN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP: &str = "PSPIUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN: &str = "ZERODN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP: &str = "ZEROUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF: &str = "OFF";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON: &str = "ON";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB: &str = "DB";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA: &str = "TA";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB: &str = "TB";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO: i32 = 1i32;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT: i32 = 1i32;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO: i32 = 2i32;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT: i32 = 2i32;
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_C: &str = "C";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR: &str = "C";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_J: &str = "J";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT: &str = "J";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_L: &str = "L";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR: &str = "L";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_S: &str = "S";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE: &str = "S";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_C: &str = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_CART: &str = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN: &str = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_J: &str = "JOINT";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT: &str = "JOINT";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN: &str = "InchMin";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC: &str = "mmSec";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC: &str = "mSec";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT: &str = "Percent";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE: &str = "Percent";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC: &str = "Time";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS: &str = "Time";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME: &str = "Time";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CD: &str = "CD";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CNT: &str = "CNT";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CR: &str = "CR";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_FINE: &str = "FINE";
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
    ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
    ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.fanuc.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.fanuc.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 32] = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 35],
    positions: [usize; 4],
    wire_len: usize,
    pub force_x: f32,
    pub force_z: f32,
    pub moment_z: f32,
    pub fs_type: u32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 32;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 35], wire_len: 0, positions: [0; 4],
            force_x: -2.5f32,
            force_z: 8.25f32,
            moment_z: -0.125f32,
            fs_type: 2u32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 4] = [
            (0, 0),
            (2, 0),
            (5, 0),
            (6, 0),
        ];
        let mut bits = [0u64; 4];
        let mut positions = [0usize; 4];
        let mut wire = [0u8; 35];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            force_x: f32::from_bits(bits[0] as u32),
            force_z: f32::from_bits(bits[1] as u32),
            moment_z: f32::from_bits(bits[2] as u32),
            fs_type: bits[3] as u32,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 4 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.force_x.to_le_bytes());
        if frame[1] == 0 { out[at0..at0 + 4].reverse(); }
        let at1 = if self.wire_len == 0 { 12 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.force_z.to_le_bytes());
        if frame[1] == 0 { out[at1..at1 + 4].reverse(); }
        let at2 = if self.wire_len == 0 { 24 } else { self.positions[2] };
        out[at2..at2 + 4].copy_from_slice(&self.moment_z.to_le_bytes());
        if frame[1] == 0 { out[at2..at2 + 4].reverse(); }
        let at3 = if self.wire_len == 0 { 28 } else { self.positions[3] };
        out[at3..at3 + 4].copy_from_slice(&self.fs_type.to_le_bytes());
        if frame[1] == 0 { out[at3..at3 + 4].reverse(); }
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 35];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 6;
pub const DOMAIN_CONTROL_HZ: u32 = 125u32;
pub const FANUC_RMI_CONNECT: i32 = 1;
pub const FANUC_RMI_INIT: i32 = 2;
pub const FANUC_STREAM_START: i32 = 1;
pub const FANUC_STREAM_STOP: i32 = 2;
pub const FANUC_MOTION_JOINT: i32 = 0;
pub const FANUC_MOTION_CARTESIAN: i32 = 1;
pub const FANUC_DO_ON: i32 = 1;
pub const FANUC_SAFETY_NORMAL: i32 = 0;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FanucRmiModeCmd {
    pub rmi_op_code: i32,
    pub stream_mode_bit: i32,
    pub motion_group_idx: i32,
    pub speed_override_pct: i32,
    pub seq_sync_id: i32,
}
impl FanucRmiModeCmd {
    pub const MAGIC: i32 = 1464994561;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            rmi_op_code: 2,
            stream_mode_bit: 1,
            motion_group_idx: 1,
            speed_override_pct: 60,
            seq_sync_id: 100,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            rmi_op_code: 88,
            stream_mode_bit: 1,
            motion_group_idx: 1,
            speed_override_pct: 60,
            seq_sync_id: 100,
        }
    }
    pub fn validate(&self) -> bool {
        if self.rmi_op_code < 0 || self.rmi_op_code > 5 { return false; }
        if self.stream_mode_bit < 0 || self.stream_mode_bit > 1 { return false; }
        if self.motion_group_idx < 1 || self.motion_group_idx > 4 { return false; }
        if self.speed_override_pct < 1 || self.speed_override_pct > 100 { return false; }
        if self.seq_sync_id < 1 || self.seq_sync_id > 999999 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.rmi_op_code);
        wros_write_i32_le(out, 8, self.stream_mode_bit);
        wros_write_i32_le(out, 12, self.motion_group_idx);
        wros_write_i32_le(out, 16, self.speed_override_pct);
        wros_write_i32_le(out, 20, self.seq_sync_id);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            rmi_op_code: wros_read_i32_le(data, 4),
            stream_mode_bit: wros_read_i32_le(data, 8),
            motion_group_idx: wros_read_i32_le(data, 12),
            speed_override_pct: wros_read_i32_le(data, 16),
            seq_sync_id: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FanucStreamJointCmd {
    pub coord_select_code: i32,
    pub axis_index: i32,
    pub joint_cmd_mdeg: i32,
    pub io_type_code: i32,
    pub last_packet_flag: i32,
}
impl FanucStreamJointCmd {
    pub const MAGIC: i32 = 1464994562;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            coord_select_code: 0,
            axis_index: 1,
            joint_cmd_mdeg: 25000,
            io_type_code: 0,
            last_packet_flag: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            coord_select_code: 9,
            axis_index: 1,
            joint_cmd_mdeg: 25000,
            io_type_code: 0,
            last_packet_flag: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.coord_select_code < 0 || self.coord_select_code > 1 { return false; }
        if self.axis_index < 0 || self.axis_index > 5 { return false; }
        if self.joint_cmd_mdeg < -360000 || self.joint_cmd_mdeg > 360000 { return false; }
        if self.io_type_code < 0 || self.io_type_code > 4 { return false; }
        if self.last_packet_flag < 0 || self.last_packet_flag > 1 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.coord_select_code);
        wros_write_i32_le(out, 8, self.axis_index);
        wros_write_i32_le(out, 12, self.joint_cmd_mdeg);
        wros_write_i32_le(out, 16, self.io_type_code);
        wros_write_i32_le(out, 20, self.last_packet_flag);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            coord_select_code: wros_read_i32_le(data, 4),
            axis_index: wros_read_i32_le(data, 8),
            joint_cmd_mdeg: wros_read_i32_le(data, 12),
            io_type_code: wros_read_i32_le(data, 16),
            last_packet_flag: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FanucToolIoRegCmd {
    pub reg_kind_code: i32,
    pub port_index: i32,
    pub reg_int_val: i32,
    pub do_bit_val: i32,
    pub group_mask: i32,
}
impl FanucToolIoRegCmd {
    pub const MAGIC: i32 = 1464994563;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            reg_kind_code: 1,
            port_index: 10,
            reg_int_val: 250,
            do_bit_val: 1,
            group_mask: 1,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            reg_kind_code: 25,
            port_index: 10,
            reg_int_val: 250,
            do_bit_val: 1,
            group_mask: 1,
        }
    }
    pub fn validate(&self) -> bool {
        if self.reg_kind_code < 0 || self.reg_kind_code > 3 { return false; }
        if self.port_index < 1 || self.port_index > 512 { return false; }
        if self.reg_int_val < -100000 || self.reg_int_val > 100000 { return false; }
        if self.do_bit_val < 0 || self.do_bit_val > 1 { return false; }
        if self.group_mask < 1 || self.group_mask > 15 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.reg_kind_code);
        wros_write_i32_le(out, 8, self.port_index);
        wros_write_i32_le(out, 12, self.reg_int_val);
        wros_write_i32_le(out, 16, self.do_bit_val);
        wros_write_i32_le(out, 20, self.group_mask);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            reg_kind_code: wros_read_i32_le(data, 4),
            port_index: wros_read_i32_le(data, 8),
            reg_int_val: wros_read_i32_le(data, 12),
            do_bit_val: wros_read_i32_le(data, 16),
            group_mask: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct FanucStreamStatusTelemetry {
    pub stream_status_code: i32,
    pub servo_ready_bit: i32,
    pub meas_force_mn: i32,
    pub meas_joint_mdeg: i32,
    pub fault_code: i32,
}
impl FanucStreamStatusTelemetry {
    pub const MAGIC: i32 = 1464994564;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            stream_status_code: 1,
            servo_ready_bit: 1,
            meas_force_mn: 4200,
            meas_joint_mdeg: 24980,
            fault_code: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            stream_status_code: 77,
            servo_ready_bit: 1,
            meas_force_mn: 4200,
            meas_joint_mdeg: 24980,
            fault_code: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.stream_status_code < 0 || self.stream_status_code > 8 { return false; }
        if self.servo_ready_bit < 0 || self.servo_ready_bit > 1 { return false; }
        if self.meas_force_mn < -500000 || self.meas_force_mn > 500000 { return false; }
        if self.meas_joint_mdeg < -360000 || self.meas_joint_mdeg > 360000 { return false; }
        if self.fault_code < 0 || self.fault_code > 99999 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.stream_status_code);
        wros_write_i32_le(out, 8, self.servo_ready_bit);
        wros_write_i32_le(out, 12, self.meas_force_mn);
        wros_write_i32_le(out, 16, self.meas_joint_mdeg);
        wros_write_i32_le(out, 20, self.fault_code);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            stream_status_code: wros_read_i32_le(data, 4),
            servo_ready_bit: wros_read_i32_le(data, 8),
            meas_force_mn: wros_read_i32_le(data, 12),
            meas_joint_mdeg: wros_read_i32_le(data, 16),
            fault_code: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FanucRmiControllerClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FanucRmiControllerClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn initialize_rmi_and_start_stream_io(&mut self, cmd: &FanucRmiModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn initialize_rmi_and_start_stream(&mut self, cmd: &FanucRmiModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.initialize_rmi_and_start_stream_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FanucStreamMotionClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FanucStreamMotionClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn send_stream_joint_command_io(&mut self, cmd: &FanucStreamJointCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn send_stream_joint_command(&mut self, cmd: &FanucStreamJointCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.send_stream_joint_command_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FanucToolIoRegisterClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FanucToolIoRegisterClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn write_register_or_dout_io(&mut self, cmd: &FanucToolIoRegCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn write_register_or_dout(&mut self, cmd: &FanucToolIoRegCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.write_register_or_dout_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct FanucStreamStatusClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl FanucStreamStatusClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn read_force_and_stream_status_io(&mut self, cmd: &FanucStreamStatusTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn read_force_and_stream_status(&mut self, cmd: &FanucStreamStatusTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.read_force_and_stream_status_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,",
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",fanuc_stream,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 1;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "J1";
pub const MUJOCO_ACTUATOR: &str = "J1";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 6;
pub const MUJOCO_NV: usize = 6;
pub const MUJOCO_NU: usize = 6;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = 23283;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
