/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for fanuc. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.fanuc.v1";
export const DEFAULT_VERSION: u32 = 132352;
export const DEFAULT_PROFILE_ID: u32 = 1130163310;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 28;
export const WIRE_TYPE_COUNT: i32 = 151;
export const OFFICIAL_RECORD_COUNT: i32 = 151;
export const OFFICIAL_CONSTANT_COUNT: i32 = 102;
export const ROUTE_COUNT: i32 = 1274;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 449;
export const COMMAND_ROUTE_COUNT: i32 = 825;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 65;
export const PROFILE_GROOVY_0_1_0: u32 = 2064046720;
export const PROFILE_HUMBLE_1_0_0: u32 = 2366703953;
export const PROFILE_HUMBLE_1_0_1: u32 = 2349926334;
export const PROFILE_HUMBLE_1_0_2: u32 = 2333148715;
export const PROFILE_HUMBLE_1_0_3: u32 = 2316371096;
export const PROFILE_HUMBLE_1_0_4: u32 = 2433814429;
export const PROFILE_HUMBLE_1_1_0: u32 = 640984170;
export const PROFILE_HUMBLE_1_1_1: u32 = 657761789;
export const PROFILE_HUMBLE_1_2_0: u32 = 3793898267;
export const PROFILE_HUMBLE_1_2_1: u32 = 3777120648;
export const PROFILE_HUMBLE_1_2_2: u32 = 3827453505;
export const PROFILE_HUMBLE_1_2_3: u32 = 3810675886;
export const PROFILE_HUMBLE_1_3_0: u32 = 2068178484;
export const PROFILE_HUMBLE_1_4_0: u32 = 1633839325;
export const PROFILE_HUMBLE_1_5_0: u32 = 1508325206;
export const PROFILE_HUMBLE_1_6_0: u32 = 3066256519;
export const PROFILE_HUMBLE_1_7_0: u32 = 2956307872;
export const PROFILE_HYDRO_0_3_2: u32 = 835905910;
export const PROFILE_INDIGO_0_5_0: u32 = 159277864;
export const PROFILE_JAZZY_2_0_0: u32 = 1436092777;
export const PROFILE_JAZZY_2_1_0: u32 = 4005340290;
export const PROFILE_JAZZY_2_2_0: u32 = 2878852563;
export const PROFILE_JAZZY_2_3_0: u32 = 3290222252;
export const PROFILE_JAZZY_2_4_0: u32 = 708451029;
export const PROFILE_JAZZY_2_5_0: u32 = 1130163310;
export const PROFILE_KINETIC_0_5_1: u32 = 2777073044;
export const PROFILE_MELODIC_0_5_1: u32 = 2169937686;
export const PROFILE_NOETIC_0_6_0: u32 = 1779330961;
export const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD: u32 = 7549850;
export const WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET: u32 = 4217298;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE: u32 = 76365647;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE: u32 = 91557056;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE: u32 = 98146261;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
export const WIRE_TYPE_STD_MSGS_MSG_INT32: u32 = 122833988;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST: u32 = 128706345;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST: u32 = 188206925;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE: u32 = 203924403;
export const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET: u32 = 309950424;
export const WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR: u32 = 327343621;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET: u32 = 360963097;
export const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE: u32 = 364947643;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE: u32 = 444847766;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST: u32 = 468073363;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST: u32 = 510452556;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST: u32 = 555678950;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST: u32 = 597069742;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST: u32 = 597920491;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE: u32 = 610618826;
export const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE: u32 = 629255185;
export const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE: u32 = 629370855;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE: u32 = 657640201;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST: u32 = 694009218;
export const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT: u32 = 726096617;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE: u32 = 759866790;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE: u32 = 828454894;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
export const WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS: u32 = 874311890;
export const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST: u32 = 881556581;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE: u32 = 950062172;
export const WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS: u32 = 1010178396;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST: u32 = 1059825103;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE: u32 = 1146895861;
export const WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST: u32 = 1218254545;
export const WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET: u32 = 1218665202;
export const WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM: u32 = 1258377254;
export const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE: u32 = 1393132770;
export const WIRE_TYPE_FANUC_MSGS_MSG_IOCMD: u32 = 1454616436;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE: u32 = 1466235283;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST: u32 = 1480773790;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST: u32 = 1489170575;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE: u32 = 1491160425;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST: u32 = 1600041227;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE: u32 = 1699882006;
export const WIRE_TYPE_RMI_MSGS_MSG_JOINT: u32 = 1711735479;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE: u32 = 1728292410;
export const WIRE_TYPE_FANUC_MSGS_MSG_NUMREG: u32 = 1748400066;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE: u32 = 1772975811;
export const WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS: u32 = 1776930149;
export const WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO: u32 = 1798212948;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST: u32 = 1819070637;
export const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET: u32 = 1831910208;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST: u32 = 1904241964;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE: u32 = 1970869057;
export const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE: u32 = 1992671492;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE: u32 = 2054636750;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST: u32 = 2066363106;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST: u32 = 2076120976;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
export const WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE: u32 = 2148974604;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
export const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS: u32 = 2192752418;
export const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET: u32 = 2193604909;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST: u32 = 2215336735;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST: u32 = 2216444508;
export const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST: u32 = 2220681192;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: u32 = 2294980202;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST: u32 = 2320868730;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST: u32 = 2372619850;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST: u32 = 2419850257;
export const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE: u32 = 2427441892;
export const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST: u32 = 2478991880;
export const WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING: u32 = 2498559081;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE: u32 = 2561557520;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE: u32 = 2623665687;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE: u32 = 2662755642;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE: u32 = 2692536560;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE: u32 = 2726697022;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST: u32 = 2738983420;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE: u32 = 2750721497;
export const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST: u32 = 2790603592;
export const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE: u32 = 2793640100;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE: u32 = 2796348693;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST: u32 = 2802089958;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST: u32 = 2821907503;
export const WIRE_TYPE_RMI_MSGS_MSG_COMMAND: u32 = 2832082930;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED: u32 = 2868157576;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE: u32 = 2891020581;
export const WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN: u32 = 2917943325;
export const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET: u32 = 2918260762;
export const WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE: u32 = 2926392392;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE: u32 = 2969017396;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
export const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE: u32 = 2982272796;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE: u32 = 3013927690;
export const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO: u32 = 3018025292;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE: u32 = 3035031639;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
export const WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET: u32 = 3181249567;
export const WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE: u32 = 3206014239;
export const WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE: u32 = 3258959983;
export const WIRE_TYPE_FANUC_MSGS_MSG_FRAME: u32 = 3415778373;
export const WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE: u32 = 3450461199;
export const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET: u32 = 3467115303;
export const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET: u32 = 3473914469;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST: u32 = 3513960664;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST: u32 = 3524519714;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION: u32 = 3581477712;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE: u32 = 3584878322;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE: u32 = 3622615904;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
export const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST: u32 = 3685928272;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST: u32 = 3840958099;
export const WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS: u32 = 3864657474;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST: u32 = 3964687389;
export const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG: u32 = 3987074524;
export const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST: u32 = 4022790034;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE: u32 = 4033752129;
export const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST: u32 = 4063221494;
export const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD: u32 = 4066166876;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST: u32 = 4077657142;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
export const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST: u32 = 4130791273;
export const WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET: u32 = 4133314337;
export const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE: u32 = 4226210830;
export const WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET: u32 = 4271244445;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
export const CONST_FANUC_MSGS_MSG_IOTYPE_AI: string = "AI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_AO: string = "AO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_DI: string = "DI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_DO: string = "DO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_F: string = "F";
export const CONST_FANUC_MSGS_MSG_IOTYPE_GI: string = "GI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_GO: string = "GO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_M: string = "M";
export const CONST_FANUC_MSGS_MSG_IOTYPE_RI: string = "RI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_RO: string = "RO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_SI: string = "SI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_SO: string = "SO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_UI: string = "UI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_UO: string = "UO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_WI: string = "WI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_WO: string = "WO";
export const CONST_FANUC_MSGS_MSG_IOTYPE_WSI: string = "WSI";
export const CONST_FANUC_MSGS_MSG_IOTYPE_WSO: string = "WSO";
export const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL: i32 = 3;
export const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP: i32 = 4;
export const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE: i32 = 0;
export const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE: i32 = 1;
export const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP: i32 = 2;
export const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START: i32 = 1;
export const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP: i32 = 0;
export const CONST_RMI_MSGS_MSG_CALLPARAM_AR: string = "AR";
export const CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT: string = "FLOAT";
export const CONST_RMI_MSGS_MSG_CALLPARAM_INT: string = "INT";
export const CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER: string = "INT";
export const CONST_RMI_MSGS_MSG_CALLPARAM_P: string = "P";
export const CONST_RMI_MSGS_MSG_CALLPARAM_PR: string = "PR";
export const CONST_RMI_MSGS_MSG_CALLPARAM_R: string = "R";
export const CONST_RMI_MSGS_MSG_CALLPARAM_SR: string = "SR";
export const CONST_RMI_MSGS_MSG_CALLPARAM_STR: string = "String";
export const CONST_RMI_MSGS_MSG_CALLPARAM_STRING: string = "String";
export const CONST_RMI_MSGS_MSG_COMMAND_ABORT: string = "ABORT";
export const CONST_RMI_MSGS_MSG_COMMAND_INIT: string = "INITIALIZE";
export const CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE: string = "INITIALIZE";
export const CONST_RMI_MSGS_MSG_COMMAND_PAUSE: string = "PAUSE";
export const CONST_RMI_MSGS_MSG_COMMAND_RESUME: string = "RESUME";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN: string = "MSPIDN";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP: string = "MSPIUP";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN: string = "PSPIDN";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP: string = "PSPIUP";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN: string = "ZERODN";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP: string = "ZEROUP";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF: string = "OFF";
export const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON: string = "ON";
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB: string = "DB";
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA: string = "TA";
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB: string = "TB";
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO: i32 = 1;
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT: i32 = 1;
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO: i32 = 2;
export const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT: i32 = 2;
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_C: string = "C";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR: string = "C";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_J: string = "J";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT: string = "J";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_L: string = "L";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR: string = "L";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_S: string = "S";
export const CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE: string = "S";
export const CONST_RMI_MSGS_MSG_REPRESENTATION_C: string = "CARTESIAN";
export const CONST_RMI_MSGS_MSG_REPRESENTATION_CART: string = "CARTESIAN";
export const CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN: string = "CARTESIAN";
export const CONST_RMI_MSGS_MSG_REPRESENTATION_J: string = "JOINT";
export const CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT: string = "JOINT";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN: string = "InchMin";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC: string = "mmSec";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC: string = "mSec";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT: string = "Percent";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE: string = "Percent";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC: string = "Time";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS: string = "Time";
export const CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME: string = "Time";
export const CONST_RMI_MSGS_MSG_TERMTYPE_CD: string = "CD";
export const CONST_RMI_MSGS_MSG_TERMTYPE_CNT: string = "CNT";
export const CONST_RMI_MSGS_MSG_TERMTYPE_CR: string = "CR";
export const CONST_RMI_MSGS_MSG_TERMTYPE_FINE: string = "FINE";

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,";
        case 1: return ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,";
        case 2: return ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.fanuc.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.fanuc.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4, 4, 4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(4);
    force_x: f32 = <f32>0.0;
    force_z: f32 = <f32>0.0;
    moment_z: f32 = <f32>0.0;
    fs_type: u32 = <u32>0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.force_x = <f32>(-2.5);
        rec.force_z = <f32>(8.25);
        rec.moment_z = <f32>(-0.125);
        rec.fs_type = <u32>(2);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 1, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.force_x = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 2, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.force_z = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 5, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.moment_z = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 1, 6, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.fs_type = <u32>lastProjectedBits;
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 4;
        { const bw: u64 = <u64>reinterpret<u32>(this.force_x);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at0, b = at0 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at1 = frame ? this.positions[1] : 12;
        { const bw: u64 = <u64>reinterpret<u32>(this.force_z);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at1, b = at1 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at2 = frame ? this.positions[2] : 24;
        { const bw: u64 = <u64>reinterpret<u32>(this.moment_z);
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
          out[at2 + 2] = <u8>((bw >> 16) & 0xff);
          out[at2 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at2, b = at2 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        const at3 = frame ? this.positions[3] : 28;
        { const bw: u64 = <u64>this.fs_type;
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
          out[at3 + 2] = <u8>((bw >> 16) & 0xff);
          out[at3 + 3] = <u8>((bw >> 24) & 0xff);
        }
            if (frame && frame[1] == 0) {
                for (let a = at3, b = at3 + 3; a < b; ++a, --b) {
                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 6;
export const DOMAIN_CONTROL_HZ: i32 = 125;
export const FANUC_RMI_CONNECT: i32 = 1;
export const FANUC_RMI_INIT: i32 = 2;
export const FANUC_STREAM_START: i32 = 1;
export const FANUC_STREAM_STOP: i32 = 2;
export const FANUC_MOTION_JOINT: i32 = 0;
export const FANUC_MOTION_CARTESIAN: i32 = 1;
export const FANUC_DO_ON: i32 = 1;
export const FANUC_SAFETY_NORMAL: i32 = 0;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class FanucRmiModeCmd {
    static readonly MAGIC: i32 = 1464994561;
    rmiOpCode: i32 = 2;
    streamModeBit: i32 = 1;
    motionGroupIdx: i32 = 1;
    speedOverridePct: i32 = 60;
    seqSyncId: i32 = 100;
    static sample(): FanucRmiModeCmd { return new FanucRmiModeCmd(); }
    validate(): bool {
        if (this.rmiOpCode < 0 || this.rmiOpCode > 5) return false;
        if (this.streamModeBit < 0 || this.streamModeBit > 1) return false;
        if (this.motionGroupIdx < 1 || this.motionGroupIdx > 4) return false;
        if (this.speedOverridePct < 1 || this.speedOverridePct > 100) return false;
        if (this.seqSyncId < 1 || this.seqSyncId > 999999) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FanucRmiModeCmd.MAGIC);
        writeI32Le(out, 4, this.rmiOpCode);
        writeI32Le(out, 8, this.streamModeBit);
        writeI32Le(out, 12, this.motionGroupIdx);
        writeI32Le(out, 16, this.speedOverridePct);
        writeI32Le(out, 20, this.seqSyncId);
        return 24;
    }
    static decode(data: Uint8Array): FanucRmiModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FanucRmiModeCmd.MAGIC) return null;
        const r = new FanucRmiModeCmd();
        r.rmiOpCode = readI32Le(data, 4);
        r.streamModeBit = readI32Le(data, 8);
        r.motionGroupIdx = readI32Le(data, 12);
        r.speedOverridePct = readI32Le(data, 16);
        r.seqSyncId = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FanucStreamJointCmd {
    static readonly MAGIC: i32 = 1464994562;
    coordSelectCode: i32 = 0;
    axisIndex: i32 = 1;
    jointCmdMdeg: i32 = 25000;
    ioTypeCode: i32 = 0;
    lastPacketFlag: i32 = 0;
    static sample(): FanucStreamJointCmd { return new FanucStreamJointCmd(); }
    validate(): bool {
        if (this.coordSelectCode < 0 || this.coordSelectCode > 1) return false;
        if (this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (this.jointCmdMdeg < -360000 || this.jointCmdMdeg > 360000) return false;
        if (this.ioTypeCode < 0 || this.ioTypeCode > 4) return false;
        if (this.lastPacketFlag < 0 || this.lastPacketFlag > 1) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FanucStreamJointCmd.MAGIC);
        writeI32Le(out, 4, this.coordSelectCode);
        writeI32Le(out, 8, this.axisIndex);
        writeI32Le(out, 12, this.jointCmdMdeg);
        writeI32Le(out, 16, this.ioTypeCode);
        writeI32Le(out, 20, this.lastPacketFlag);
        return 24;
    }
    static decode(data: Uint8Array): FanucStreamJointCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FanucStreamJointCmd.MAGIC) return null;
        const r = new FanucStreamJointCmd();
        r.coordSelectCode = readI32Le(data, 4);
        r.axisIndex = readI32Le(data, 8);
        r.jointCmdMdeg = readI32Le(data, 12);
        r.ioTypeCode = readI32Le(data, 16);
        r.lastPacketFlag = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FanucToolIoRegCmd {
    static readonly MAGIC: i32 = 1464994563;
    regKindCode: i32 = 1;
    portIndex: i32 = 10;
    regIntVal: i32 = 250;
    doBitVal: i32 = 1;
    groupMask: i32 = 1;
    static sample(): FanucToolIoRegCmd { return new FanucToolIoRegCmd(); }
    validate(): bool {
        if (this.regKindCode < 0 || this.regKindCode > 3) return false;
        if (this.portIndex < 1 || this.portIndex > 512) return false;
        if (this.regIntVal < -100000 || this.regIntVal > 100000) return false;
        if (this.doBitVal < 0 || this.doBitVal > 1) return false;
        if (this.groupMask < 1 || this.groupMask > 15) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FanucToolIoRegCmd.MAGIC);
        writeI32Le(out, 4, this.regKindCode);
        writeI32Le(out, 8, this.portIndex);
        writeI32Le(out, 12, this.regIntVal);
        writeI32Le(out, 16, this.doBitVal);
        writeI32Le(out, 20, this.groupMask);
        return 24;
    }
    static decode(data: Uint8Array): FanucToolIoRegCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != FanucToolIoRegCmd.MAGIC) return null;
        const r = new FanucToolIoRegCmd();
        r.regKindCode = readI32Le(data, 4);
        r.portIndex = readI32Le(data, 8);
        r.regIntVal = readI32Le(data, 12);
        r.doBitVal = readI32Le(data, 16);
        r.groupMask = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FanucStreamStatusTelemetry {
    static readonly MAGIC: i32 = 1464994564;
    streamStatusCode: i32 = 1;
    servoReadyBit: i32 = 1;
    measForceMn: i32 = 4200;
    measJointMdeg: i32 = 24980;
    faultCode: i32 = 0;
    static sample(): FanucStreamStatusTelemetry { return new FanucStreamStatusTelemetry(); }
    validate(): bool {
        if (this.streamStatusCode < 0 || this.streamStatusCode > 8) return false;
        if (this.servoReadyBit < 0 || this.servoReadyBit > 1) return false;
        if (this.measForceMn < -500000 || this.measForceMn > 500000) return false;
        if (this.measJointMdeg < -360000 || this.measJointMdeg > 360000) return false;
        if (this.faultCode < 0 || this.faultCode > 99999) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, FanucStreamStatusTelemetry.MAGIC);
        writeI32Le(out, 4, this.streamStatusCode);
        writeI32Le(out, 8, this.servoReadyBit);
        writeI32Le(out, 12, this.measForceMn);
        writeI32Le(out, 16, this.measJointMdeg);
        writeI32Le(out, 20, this.faultCode);
        return 24;
    }
    static decode(data: Uint8Array): FanucStreamStatusTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != FanucStreamStatusTelemetry.MAGIC) return null;
        const r = new FanucStreamStatusTelemetry();
        r.streamStatusCode = readI32Le(data, 4);
        r.servoReadyBit = readI32Le(data, 8);
        r.measForceMn = readI32Le(data, 12);
        r.measJointMdeg = readI32Le(data, 16);
        r.faultCode = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class FanucRmiControllerClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    initializeRmiAndStartStreamIo(cmd: FanucRmiModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    initializeRmiAndStartStream(cmd: FanucRmiModeCmd, dst: Uint8Array): i32 {
        const r = this.initializeRmiAndStartStreamIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FanucStreamMotionClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    sendStreamJointCommandIo(cmd: FanucStreamJointCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    sendStreamJointCommand(cmd: FanucStreamJointCmd, dst: Uint8Array): i32 {
        const r = this.sendStreamJointCommandIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FanucToolIoRegisterClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    writeRegisterOrDoutIo(cmd: FanucToolIoRegCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    writeRegisterOrDout(cmd: FanucToolIoRegCmd, dst: Uint8Array): i32 {
        const r = this.writeRegisterOrDoutIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class FanucStreamStatusClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    readForceAndStreamStatusIo(cmd: FanucStreamStatusTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    readForceAndStreamStatus(cmd: FanucStreamStatusTelemetry, dst: Uint8Array): i32 {
        const r = this.readForceAndStreamStatusIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 6;
export const MUJOCO_NV: i32 = 6;
export const MUJOCO_NU: i32 = 6;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,";
    if (idx == 1) return ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",fanuc_stream,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 2; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
