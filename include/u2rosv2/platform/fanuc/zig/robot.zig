//! Complete fanuc Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.fanuc.v1";
pub const default_version: u32 = 132352;
pub const default_profile_id: u32 = 1130163310;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 151;
pub const profile_count: usize = 28;
pub const official_record_count: usize = 151;
pub const official_constant_count: usize = 102;
pub const route_count: usize = 1274;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 449;
pub const command_route_count: usize = 825;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 65;

pub const profiles = struct {
    pub const PROFILE_GROOVY_0_1_0: u32 = 2064046720;
    pub const PROFILE_HUMBLE_1_0_0: u32 = 2366703953;
    pub const PROFILE_HUMBLE_1_0_1: u32 = 2349926334;
    pub const PROFILE_HUMBLE_1_0_2: u32 = 2333148715;
    pub const PROFILE_HUMBLE_1_0_3: u32 = 2316371096;
    pub const PROFILE_HUMBLE_1_0_4: u32 = 2433814429;
    pub const PROFILE_HUMBLE_1_1_0: u32 = 640984170;
    pub const PROFILE_HUMBLE_1_1_1: u32 = 657761789;
    pub const PROFILE_HUMBLE_1_2_0: u32 = 3793898267;
    pub const PROFILE_HUMBLE_1_2_1: u32 = 3777120648;
    pub const PROFILE_HUMBLE_1_2_2: u32 = 3827453505;
    pub const PROFILE_HUMBLE_1_2_3: u32 = 3810675886;
    pub const PROFILE_HUMBLE_1_3_0: u32 = 2068178484;
    pub const PROFILE_HUMBLE_1_4_0: u32 = 1633839325;
    pub const PROFILE_HUMBLE_1_5_0: u32 = 1508325206;
    pub const PROFILE_HUMBLE_1_6_0: u32 = 3066256519;
    pub const PROFILE_HUMBLE_1_7_0: u32 = 2956307872;
    pub const PROFILE_HYDRO_0_3_2: u32 = 835905910;
    pub const PROFILE_INDIGO_0_5_0: u32 = 159277864;
    pub const PROFILE_JAZZY_2_0_0: u32 = 1436092777;
    pub const PROFILE_JAZZY_2_1_0: u32 = 4005340290;
    pub const PROFILE_JAZZY_2_2_0: u32 = 2878852563;
    pub const PROFILE_JAZZY_2_3_0: u32 = 3290222252;
    pub const PROFILE_JAZZY_2_4_0: u32 = 708451029;
    pub const PROFILE_JAZZY_2_5_0: u32 = 1130163310;
    pub const PROFILE_KINETIC_0_5_1: u32 = 2777073044;
    pub const PROFILE_MELODIC_0_5_1: u32 = 2169937686;
    pub const PROFILE_NOETIC_0_6_0: u32 = 1779330961;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD: u32 = 7549850;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET: u32 = 4217298;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE: u32 = 76365647;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE: u32 = 91557056;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE: u32 = 98146261;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_STD_MSGS_MSG_INT32: u32 = 122833988;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST: u32 = 128706345;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST: u32 = 188206925;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE: u32 = 203924403;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET: u32 = 309950424;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR: u32 = 327343621;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET: u32 = 360963097;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE: u32 = 364947643;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST: u32 = 468073363;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST: u32 = 510452556;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST: u32 = 555678950;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST: u32 = 597069742;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST: u32 = 597920491;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE: u32 = 610618826;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE: u32 = 629255185;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE: u32 = 629370855;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE: u32 = 657640201;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST: u32 = 694009218;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT: u32 = 726096617;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE: u32 = 759866790;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE: u32 = 828454894;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS: u32 = 874311890;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST: u32 = 881556581;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE: u32 = 950062172;
    pub const WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS: u32 = 1010178396;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST: u32 = 1059825103;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE: u32 = 1146895861;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST: u32 = 1218254545;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET: u32 = 1218665202;
    pub const WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM: u32 = 1258377254;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE: u32 = 1393132770;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOCMD: u32 = 1454616436;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE: u32 = 1466235283;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST: u32 = 1480773790;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST: u32 = 1489170575;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE: u32 = 1491160425;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST: u32 = 1600041227;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE: u32 = 1699882006;
    pub const WIRE_TYPE_RMI_MSGS_MSG_JOINT: u32 = 1711735479;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE: u32 = 1728292410;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_NUMREG: u32 = 1748400066;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE: u32 = 1772975811;
    pub const WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS: u32 = 1776930149;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO: u32 = 1798212948;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST: u32 = 1819070637;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET: u32 = 1831910208;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST: u32 = 1904241964;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE: u32 = 1970869057;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE: u32 = 1992671492;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE: u32 = 2054636750;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST: u32 = 2066363106;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST: u32 = 2076120976;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE: u32 = 2148974604;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS: u32 = 2192752418;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET: u32 = 2193604909;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST: u32 = 2215336735;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST: u32 = 2216444508;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST: u32 = 2220681192;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST: u32 = 2320868730;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST: u32 = 2372619850;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST: u32 = 2419850257;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE: u32 = 2427441892;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING: u32 = 2498559081;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE: u32 = 2561557520;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE: u32 = 2623665687;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE: u32 = 2662755642;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE: u32 = 2692536560;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE: u32 = 2726697022;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST: u32 = 2738983420;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE: u32 = 2750721497;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST: u32 = 2790603592;
    pub const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE: u32 = 2796348693;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST: u32 = 2802089958;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST: u32 = 2821907503;
    pub const WIRE_TYPE_RMI_MSGS_MSG_COMMAND: u32 = 2832082930;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE: u32 = 2891020581;
    pub const WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN: u32 = 2917943325;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET: u32 = 2918260762;
    pub const WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE: u32 = 2926392392;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE: u32 = 2969017396;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE: u32 = 2982272796;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE: u32 = 3013927690;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO: u32 = 3018025292;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE: u32 = 3035031639;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET: u32 = 3181249567;
    pub const WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE: u32 = 3206014239;
    pub const WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE: u32 = 3258959983;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_FRAME: u32 = 3415778373;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE: u32 = 3450461199;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET: u32 = 3467115303;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET: u32 = 3473914469;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST: u32 = 3513960664;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST: u32 = 3524519714;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION: u32 = 3581477712;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE: u32 = 3584878322;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE: u32 = 3622615904;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST: u32 = 3685928272;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST: u32 = 3840958099;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS: u32 = 3864657474;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST: u32 = 3964687389;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG: u32 = 3987074524;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST: u32 = 4022790034;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE: u32 = 4033752129;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST: u32 = 4063221494;
    pub const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD: u32 = 4066166876;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST: u32 = 4077657142;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST: u32 = 4130791273;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET: u32 = 4133314337;
    pub const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE: u32 = 4226210830;
    pub const WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET: u32 = 4271244445;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_AI: []const u8 = "AI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_AO: []const u8 = "AO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_DI: []const u8 = "DI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_DO: []const u8 = "DO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_F: []const u8 = "F";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_GI: []const u8 = "GI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_GO: []const u8 = "GO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_M: []const u8 = "M";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_RI: []const u8 = "RI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_RO: []const u8 = "RO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_SI: []const u8 = "SI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_SO: []const u8 = "SO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_UI: []const u8 = "UI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_UO: []const u8 = "UO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WI: []const u8 = "WI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WO: []const u8 = "WO";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WSI: []const u8 = "WSI";
    pub const CONST_FANUC_MSGS_MSG_IOTYPE_WSO: []const u8 = "WSO";
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL: i32 = 3;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP: i32 = 4;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE: i32 = 0;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE: i32 = 1;
    pub const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP: i32 = 2;
    pub const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START: i32 = 1;
    pub const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP: i32 = 0;
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_AR: []const u8 = "AR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT: []const u8 = "FLOAT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_INT: []const u8 = "INT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER: []const u8 = "INT";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_P: []const u8 = "P";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_PR: []const u8 = "PR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_R: []const u8 = "R";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_SR: []const u8 = "SR";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_STR: []const u8 = "String";
    pub const CONST_RMI_MSGS_MSG_CALLPARAM_STRING: []const u8 = "String";
    pub const CONST_RMI_MSGS_MSG_COMMAND_ABORT: []const u8 = "ABORT";
    pub const CONST_RMI_MSGS_MSG_COMMAND_INIT: []const u8 = "INITIALIZE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE: []const u8 = "INITIALIZE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_PAUSE: []const u8 = "PAUSE";
    pub const CONST_RMI_MSGS_MSG_COMMAND_RESUME: []const u8 = "RESUME";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN: []const u8 = "MSPIDN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP: []const u8 = "MSPIUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN: []const u8 = "PSPIDN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP: []const u8 = "PSPIUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN: []const u8 = "ZERODN";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP: []const u8 = "ZEROUP";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF: []const u8 = "OFF";
    pub const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON: []const u8 = "ON";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB: []const u8 = "DB";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA: []const u8 = "TA";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB: []const u8 = "TB";
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO: i32 = 1;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT: i32 = 1;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO: i32 = 2;
    pub const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT: i32 = 2;
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_C: []const u8 = "C";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR: []const u8 = "C";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_J: []const u8 = "J";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT: []const u8 = "J";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_L: []const u8 = "L";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR: []const u8 = "L";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_S: []const u8 = "S";
    pub const CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE: []const u8 = "S";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_C: []const u8 = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_CART: []const u8 = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN: []const u8 = "CARTESIAN";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_J: []const u8 = "JOINT";
    pub const CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT: []const u8 = "JOINT";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN: []const u8 = "InchMin";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC: []const u8 = "mmSec";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC: []const u8 = "mSec";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT: []const u8 = "Percent";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE: []const u8 = "Percent";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC: []const u8 = "Time";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS: []const u8 = "Time";
    pub const CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME: []const u8 = "Time";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CD: []const u8 = "CD";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CNT: []const u8 = "CNT";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_CR: []const u8 = "CR";
    pub const CONST_RMI_MSGS_MSG_TERMTYPE_FINE: []const u8 = "FINE";
};

const official_record_chunks = [_][]const u8{
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
    ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
    ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
};
const route_chunks = [_][]const u8{
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
};
const feedback_route_chunks = [_][]const u8{
    ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,",
};
const command_route_chunks = [_][]const u8{
    ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.fanuc.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [35]u8 = @splat(0),
    positions: [4]usize = @splat(0),
    wire_len: usize = 0,
    force_x: f32,
    force_z: f32,
    moment_z: f32,
    fs_type: u32,

    pub fn sample() ObservationRecord {
        return .{
            .force_x = -2.5,
            .force_z = 8.25,
            .moment_z = -0.125,
            .fs_type = 2,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 2, 0 }, .{ 5, 0 }, .{ 6, 0 } };
        var bits: [4]u64 = undefined;
        var positions: [4]usize = undefined;
        var wire: [35]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 1, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .force_x = @as(f32, @bitCast(@as(u32, @truncate(bits[0])))),
            .force_z = @as(f32, @bitCast(@as(u32, @truncate(bits[1])))),
            .moment_z = @as(f32, @bitCast(@as(u32, @truncate(bits[2])))),
            .fs_type = @as(u32, @truncate(bits[3])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 4 else self.positions[0];
        if (at0 > frame.len or 4 > frame.len - at0) return null;
        std.mem.writeInt(u32, out[at0..][0..4], @bitCast(self.force_x), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at0..][0..4]);
        const at1: usize = if (self.wire_len == 0) 12 else self.positions[1];
        if (at1 > frame.len or 4 > frame.len - at1) return null;
        std.mem.writeInt(u32, out[at1..][0..4], @bitCast(self.force_z), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at1..][0..4]);
        const at2: usize = if (self.wire_len == 0) 24 else self.positions[2];
        if (at2 > frame.len or 4 > frame.len - at2) return null;
        std.mem.writeInt(u32, out[at2..][0..4], @bitCast(self.moment_z), .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at2..][0..4]);
        const at3: usize = if (self.wire_len == 0) 28 else self.positions[3];
        if (at3 > frame.len or 4 > frame.len - at3) return null;
        std.mem.writeInt(u32, out[at3..][0..4], self.fs_type, .little);
        if (frame[1] == 0) std.mem.reverse(u8, out[at3..][0..4]);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [35]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 6;
pub const domain_control_hz: u32 = 125;
pub const domain_enums = struct {
    pub const FANUC_RMI_CONNECT: i32 = 1;
    pub const FANUC_RMI_INIT: i32 = 2;
    pub const FANUC_STREAM_START: i32 = 1;
    pub const FANUC_STREAM_STOP: i32 = 2;
    pub const FANUC_MOTION_JOINT: i32 = 0;
    pub const FANUC_MOTION_CARTESIAN: i32 = 1;
    pub const FANUC_DO_ON: i32 = 1;
    pub const FANUC_SAFETY_NORMAL: i32 = 0;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const FanucRmiModeCmd = struct {
    pub const magic: i32 = 1464994561;
    pub const wire_bytes: usize = 24;
    rmi_op_code: i32,
    stream_mode_bit: i32,
    motion_group_idx: i32,
    speed_override_pct: i32,
    seq_sync_id: i32,

    pub fn sample() FanucRmiModeCmd {
        return .{
            .rmi_op_code = 2,
            .stream_mode_bit = 1,
            .motion_group_idx = 1,
            .speed_override_pct = 60,
            .seq_sync_id = 100,
        };
    }
    pub fn invalidSample() FanucRmiModeCmd {
        return .{
            .rmi_op_code = 88,
            .stream_mode_bit = 1,
            .motion_group_idx = 1,
            .speed_override_pct = 60,
            .seq_sync_id = 100,
        };
    }
    pub fn validate(self: FanucRmiModeCmd) bool {
        if (self.rmi_op_code < 0 or self.rmi_op_code > 5) return false;
        if (self.stream_mode_bit < 0 or self.stream_mode_bit > 1) return false;
        if (self.motion_group_idx < 1 or self.motion_group_idx > 4) return false;
        if (self.speed_override_pct < 1 or self.speed_override_pct > 100) return false;
        if (self.seq_sync_id < 1 or self.seq_sync_id > 999999) return false;
        return true;
    }
    pub fn encode(self: FanucRmiModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.rmi_op_code);
        writeI32Le(out, 8, self.stream_mode_bit);
        writeI32Le(out, 12, self.motion_group_idx);
        writeI32Le(out, 16, self.speed_override_pct);
        writeI32Le(out, 20, self.seq_sync_id);
        return 24;
    }
    pub fn decode(data: []const u8) ?FanucRmiModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FanucRmiModeCmd{
            .rmi_op_code = readI32Le(data, 4),
            .stream_mode_bit = readI32Le(data, 8),
            .motion_group_idx = readI32Le(data, 12),
            .speed_override_pct = readI32Le(data, 16),
            .seq_sync_id = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FanucStreamJointCmd = struct {
    pub const magic: i32 = 1464994562;
    pub const wire_bytes: usize = 24;
    coord_select_code: i32,
    axis_index: i32,
    joint_cmd_mdeg: i32,
    io_type_code: i32,
    last_packet_flag: i32,

    pub fn sample() FanucStreamJointCmd {
        return .{
            .coord_select_code = 0,
            .axis_index = 1,
            .joint_cmd_mdeg = 25000,
            .io_type_code = 0,
            .last_packet_flag = 0,
        };
    }
    pub fn invalidSample() FanucStreamJointCmd {
        return .{
            .coord_select_code = 9,
            .axis_index = 1,
            .joint_cmd_mdeg = 25000,
            .io_type_code = 0,
            .last_packet_flag = 0,
        };
    }
    pub fn validate(self: FanucStreamJointCmd) bool {
        if (self.coord_select_code < 0 or self.coord_select_code > 1) return false;
        if (self.axis_index < 0 or self.axis_index > 5) return false;
        if (self.joint_cmd_mdeg < -360000 or self.joint_cmd_mdeg > 360000) return false;
        if (self.io_type_code < 0 or self.io_type_code > 4) return false;
        if (self.last_packet_flag < 0 or self.last_packet_flag > 1) return false;
        return true;
    }
    pub fn encode(self: FanucStreamJointCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.coord_select_code);
        writeI32Le(out, 8, self.axis_index);
        writeI32Le(out, 12, self.joint_cmd_mdeg);
        writeI32Le(out, 16, self.io_type_code);
        writeI32Le(out, 20, self.last_packet_flag);
        return 24;
    }
    pub fn decode(data: []const u8) ?FanucStreamJointCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FanucStreamJointCmd{
            .coord_select_code = readI32Le(data, 4),
            .axis_index = readI32Le(data, 8),
            .joint_cmd_mdeg = readI32Le(data, 12),
            .io_type_code = readI32Le(data, 16),
            .last_packet_flag = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FanucToolIoRegCmd = struct {
    pub const magic: i32 = 1464994563;
    pub const wire_bytes: usize = 24;
    reg_kind_code: i32,
    port_index: i32,
    reg_int_val: i32,
    do_bit_val: i32,
    group_mask: i32,

    pub fn sample() FanucToolIoRegCmd {
        return .{
            .reg_kind_code = 1,
            .port_index = 10,
            .reg_int_val = 250,
            .do_bit_val = 1,
            .group_mask = 1,
        };
    }
    pub fn invalidSample() FanucToolIoRegCmd {
        return .{
            .reg_kind_code = 25,
            .port_index = 10,
            .reg_int_val = 250,
            .do_bit_val = 1,
            .group_mask = 1,
        };
    }
    pub fn validate(self: FanucToolIoRegCmd) bool {
        if (self.reg_kind_code < 0 or self.reg_kind_code > 3) return false;
        if (self.port_index < 1 or self.port_index > 512) return false;
        if (self.reg_int_val < -100000 or self.reg_int_val > 100000) return false;
        if (self.do_bit_val < 0 or self.do_bit_val > 1) return false;
        if (self.group_mask < 1 or self.group_mask > 15) return false;
        return true;
    }
    pub fn encode(self: FanucToolIoRegCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.reg_kind_code);
        writeI32Le(out, 8, self.port_index);
        writeI32Le(out, 12, self.reg_int_val);
        writeI32Le(out, 16, self.do_bit_val);
        writeI32Le(out, 20, self.group_mask);
        return 24;
    }
    pub fn decode(data: []const u8) ?FanucToolIoRegCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FanucToolIoRegCmd{
            .reg_kind_code = readI32Le(data, 4),
            .port_index = readI32Le(data, 8),
            .reg_int_val = readI32Le(data, 12),
            .do_bit_val = readI32Le(data, 16),
            .group_mask = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FanucStreamStatusTelemetry = struct {
    pub const magic: i32 = 1464994564;
    pub const wire_bytes: usize = 24;
    stream_status_code: i32,
    servo_ready_bit: i32,
    meas_force_mn: i32,
    meas_joint_mdeg: i32,
    fault_code: i32,

    pub fn sample() FanucStreamStatusTelemetry {
        return .{
            .stream_status_code = 1,
            .servo_ready_bit = 1,
            .meas_force_mn = 4200,
            .meas_joint_mdeg = 24980,
            .fault_code = 0,
        };
    }
    pub fn invalidSample() FanucStreamStatusTelemetry {
        return .{
            .stream_status_code = 77,
            .servo_ready_bit = 1,
            .meas_force_mn = 4200,
            .meas_joint_mdeg = 24980,
            .fault_code = 0,
        };
    }
    pub fn validate(self: FanucStreamStatusTelemetry) bool {
        if (self.stream_status_code < 0 or self.stream_status_code > 8) return false;
        if (self.servo_ready_bit < 0 or self.servo_ready_bit > 1) return false;
        if (self.meas_force_mn < -500000 or self.meas_force_mn > 500000) return false;
        if (self.meas_joint_mdeg < -360000 or self.meas_joint_mdeg > 360000) return false;
        if (self.fault_code < 0 or self.fault_code > 99999) return false;
        return true;
    }
    pub fn encode(self: FanucStreamStatusTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.stream_status_code);
        writeI32Le(out, 8, self.servo_ready_bit);
        writeI32Le(out, 12, self.meas_force_mn);
        writeI32Le(out, 16, self.meas_joint_mdeg);
        writeI32Le(out, 20, self.fault_code);
        return 24;
    }
    pub fn decode(data: []const u8) ?FanucStreamStatusTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = FanucStreamStatusTelemetry{
            .stream_status_code = readI32Le(data, 4),
            .servo_ready_bit = readI32Le(data, 8),
            .meas_force_mn = readI32Le(data, 12),
            .meas_joint_mdeg = readI32Le(data, 16),
            .fault_code = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const FanucRmiControllerClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FanucRmiControllerClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn initializeRmiAndStartStreamIo(self: *FanucRmiControllerClient, cmd: FanucRmiModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn initializeRmiAndStartStream(self: *FanucRmiControllerClient, cmd: FanucRmiModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FanucStreamMotionClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FanucStreamMotionClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn sendStreamJointCommandIo(self: *FanucStreamMotionClient, cmd: FanucStreamJointCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn sendStreamJointCommand(self: *FanucStreamMotionClient, cmd: FanucStreamJointCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FanucToolIoRegisterClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FanucToolIoRegisterClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn writeRegisterOrDoutIo(self: *FanucToolIoRegisterClient, cmd: FanucToolIoRegCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn writeRegisterOrDout(self: *FanucToolIoRegisterClient, cmd: FanucToolIoRegCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const FanucStreamStatusClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) FanucStreamStatusClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn readForceAndStreamStatusIo(self: *FanucStreamStatusClient, cmd: FanucStreamStatusTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn readForceAndStreamStatus(self: *FanucStreamStatusClient, cmd: FanucStreamStatusTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,",
};
const native_group_chunks = [_][]const u8{
    ",fanuc_stream,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 1;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "J1";
pub const mujoco_actuator: []const u8 = "J1";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 6;
pub const mujoco_nv: usize = 6;
pub const mujoco_nu: usize = 6;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = 23283;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
