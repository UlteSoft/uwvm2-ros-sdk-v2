--  Complete fanuc RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.fanuc.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 132352;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1130163310;
   Profile_Count           : constant Interfaces.Unsigned_32 := 28;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 151;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 151;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 102;
   Route_Count             : constant Interfaces.Unsigned_32 := 1274;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 449;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 825;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 65;
   PROFILE_GROOVY_0_1_0 : constant Interfaces.Unsigned_32 := 2064046720;
   PROFILE_HUMBLE_1_0_0 : constant Interfaces.Unsigned_32 := 2366703953;
   PROFILE_HUMBLE_1_0_1 : constant Interfaces.Unsigned_32 := 2349926334;
   PROFILE_HUMBLE_1_0_2 : constant Interfaces.Unsigned_32 := 2333148715;
   PROFILE_HUMBLE_1_0_3 : constant Interfaces.Unsigned_32 := 2316371096;
   PROFILE_HUMBLE_1_0_4 : constant Interfaces.Unsigned_32 := 2433814429;
   PROFILE_HUMBLE_1_1_0 : constant Interfaces.Unsigned_32 := 640984170;
   PROFILE_HUMBLE_1_1_1 : constant Interfaces.Unsigned_32 := 657761789;
   PROFILE_HUMBLE_1_2_0 : constant Interfaces.Unsigned_32 := 3793898267;
   PROFILE_HUMBLE_1_2_1 : constant Interfaces.Unsigned_32 := 3777120648;
   PROFILE_HUMBLE_1_2_2 : constant Interfaces.Unsigned_32 := 3827453505;
   PROFILE_HUMBLE_1_2_3 : constant Interfaces.Unsigned_32 := 3810675886;
   PROFILE_HUMBLE_1_3_0 : constant Interfaces.Unsigned_32 := 2068178484;
   PROFILE_HUMBLE_1_4_0 : constant Interfaces.Unsigned_32 := 1633839325;
   PROFILE_HUMBLE_1_5_0 : constant Interfaces.Unsigned_32 := 1508325206;
   PROFILE_HUMBLE_1_6_0 : constant Interfaces.Unsigned_32 := 3066256519;
   PROFILE_HUMBLE_1_7_0 : constant Interfaces.Unsigned_32 := 2956307872;
   PROFILE_HYDRO_0_3_2 : constant Interfaces.Unsigned_32 := 835905910;
   PROFILE_INDIGO_0_5_0 : constant Interfaces.Unsigned_32 := 159277864;
   PROFILE_JAZZY_2_0_0 : constant Interfaces.Unsigned_32 := 1436092777;
   PROFILE_JAZZY_2_1_0 : constant Interfaces.Unsigned_32 := 4005340290;
   PROFILE_JAZZY_2_2_0 : constant Interfaces.Unsigned_32 := 2878852563;
   PROFILE_JAZZY_2_3_0 : constant Interfaces.Unsigned_32 := 3290222252;
   PROFILE_JAZZY_2_4_0 : constant Interfaces.Unsigned_32 := 708451029;
   PROFILE_JAZZY_2_5_0 : constant Interfaces.Unsigned_32 := 1130163310;
   PROFILE_KINETIC_0_5_1 : constant Interfaces.Unsigned_32 := 2777073044;
   PROFILE_MELODIC_0_5_1 : constant Interfaces.Unsigned_32 := 2169937686;
   PROFILE_NOETIC_0_6_0 : constant Interfaces.Unsigned_32 := 1779330961;
   WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD : constant Interfaces.Unsigned_32 := 7549850;
   WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET : constant Interfaces.Unsigned_32 := 4217298;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE : constant Interfaces.Unsigned_32 := 76365647;
   WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE : constant Interfaces.Unsigned_32 := 91557056;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE : constant Interfaces.Unsigned_32 := 98146261;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS : constant Interfaces.Unsigned_32 := 120001644;
   WIRE_TYPE_STD_MSGS_MSG_INT32 : constant Interfaces.Unsigned_32 := 122833988;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST : constant Interfaces.Unsigned_32 := 128706345;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST : constant Interfaces.Unsigned_32 := 188206925;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT : constant Interfaces.Unsigned_32 := 190631043;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE : constant Interfaces.Unsigned_32 := 203924403;
   WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET : constant Interfaces.Unsigned_32 := 309950424;
   WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR : constant Interfaces.Unsigned_32 := 327343621;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET : constant Interfaces.Unsigned_32 := 360963097;
   WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE : constant Interfaces.Unsigned_32 := 364947643;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE : constant Interfaces.Unsigned_32 := 444847766;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST : constant Interfaces.Unsigned_32 := 468073363;
   WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST : constant Interfaces.Unsigned_32 := 510452556;
   WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST : constant Interfaces.Unsigned_32 := 555678950;
   WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST : constant Interfaces.Unsigned_32 := 597069742;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST : constant Interfaces.Unsigned_32 := 597920491;
   WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE : constant Interfaces.Unsigned_32 := 610618826;
   WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE : constant Interfaces.Unsigned_32 := 629255185;
   WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE : constant Interfaces.Unsigned_32 := 629370855;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE : constant Interfaces.Unsigned_32 := 657640201;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 674125851;
   WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST : constant Interfaces.Unsigned_32 := 694009218;
   WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT : constant Interfaces.Unsigned_32 := 726096617;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE : constant Interfaces.Unsigned_32 := 759866790;
   WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE : constant Interfaces.Unsigned_32 := 828454894;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE : constant Interfaces.Unsigned_32 := 856739846;
   WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS : constant Interfaces.Unsigned_32 := 874311890;
   WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST : constant Interfaces.Unsigned_32 := 881556581;
   WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE : constant Interfaces.Unsigned_32 := 950062172;
   WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS : constant Interfaces.Unsigned_32 := 1010178396;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST : constant Interfaces.Unsigned_32 := 1059825103;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 1082430533;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 1127843338;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE : constant Interfaces.Unsigned_32 := 1146895861;
   WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST : constant Interfaces.Unsigned_32 := 1218254545;
   WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET : constant Interfaces.Unsigned_32 := 1218665202;
   WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM : constant Interfaces.Unsigned_32 := 1258377254;
   WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY : constant Interfaces.Unsigned_32 := 1303890382;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE : constant Interfaces.Unsigned_32 := 1385888647;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE : constant Interfaces.Unsigned_32 := 1393132770;
   WIRE_TYPE_FANUC_MSGS_MSG_IOCMD : constant Interfaces.Unsigned_32 := 1454616436;
   WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE : constant Interfaces.Unsigned_32 := 1466235283;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 1468727807;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST : constant Interfaces.Unsigned_32 := 1480773790;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST : constant Interfaces.Unsigned_32 := 1489170575;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE : constant Interfaces.Unsigned_32 := 1491160425;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST : constant Interfaces.Unsigned_32 := 1600041227;
   WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE : constant Interfaces.Unsigned_32 := 1699882006;
   WIRE_TYPE_RMI_MSGS_MSG_JOINT : constant Interfaces.Unsigned_32 := 1711735479;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE : constant Interfaces.Unsigned_32 := 1728292410;
   WIRE_TYPE_FANUC_MSGS_MSG_NUMREG : constant Interfaces.Unsigned_32 := 1748400066;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE : constant Interfaces.Unsigned_32 := 1772975811;
   WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS : constant Interfaces.Unsigned_32 := 1776930149;
   WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO : constant Interfaces.Unsigned_32 := 1798212948;
   WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST : constant Interfaces.Unsigned_32 := 1819070637;
   WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET : constant Interfaces.Unsigned_32 := 1831910208;
   WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST : constant Interfaces.Unsigned_32 := 1904241964;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE : constant Interfaces.Unsigned_32 := 1970869057;
   WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE : constant Interfaces.Unsigned_32 := 1992671492;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION : constant Interfaces.Unsigned_32 := 2007778622;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE : constant Interfaces.Unsigned_32 := 2054636750;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 2062206021;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST : constant Interfaces.Unsigned_32 := 2066363106;
   WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST : constant Interfaces.Unsigned_32 := 2076120976;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION : constant Interfaces.Unsigned_32 := 2076999440;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2078656193;
   WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE : constant Interfaces.Unsigned_32 := 2148974604;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 2170580265;
   WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS : constant Interfaces.Unsigned_32 := 2192752418;
   WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET : constant Interfaces.Unsigned_32 := 2193604909;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST : constant Interfaces.Unsigned_32 := 2215336735;
   WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST : constant Interfaces.Unsigned_32 := 2216444508;
   WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST : constant Interfaces.Unsigned_32 := 2220681192;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH : constant Interfaces.Unsigned_32 := 2294980202;
   WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST : constant Interfaces.Unsigned_32 := 2320868730;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST : constant Interfaces.Unsigned_32 := 2372619850;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST : constant Interfaces.Unsigned_32 := 2419850257;
   WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2427441892;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST : constant Interfaces.Unsigned_32 := 2478991880;
   WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING : constant Interfaces.Unsigned_32 := 2498559081;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE : constant Interfaces.Unsigned_32 := 2561557520;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE : constant Interfaces.Unsigned_32 := 2623665687;
   WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE : constant Interfaces.Unsigned_32 := 2662755642;
   WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE : constant Interfaces.Unsigned_32 := 2692536560;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL : constant Interfaces.Unsigned_32 := 2709551861;
   WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE : constant Interfaces.Unsigned_32 := 2726697022;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST : constant Interfaces.Unsigned_32 := 2738983420;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE : constant Interfaces.Unsigned_32 := 2750721497;
   WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST : constant Interfaces.Unsigned_32 := 2790603592;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2793640100;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE : constant Interfaces.Unsigned_32 := 2796348693;
   WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST : constant Interfaces.Unsigned_32 := 2802089958;
   WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE : constant Interfaces.Unsigned_32 := 2818941008;
   WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST : constant Interfaces.Unsigned_32 := 2821907503;
   WIRE_TYPE_RMI_MSGS_MSG_COMMAND : constant Interfaces.Unsigned_32 := 2832082930;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED : constant Interfaces.Unsigned_32 := 2868157576;
   WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE : constant Interfaces.Unsigned_32 := 2891020581;
   WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN : constant Interfaces.Unsigned_32 := 2917943325;
   WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET : constant Interfaces.Unsigned_32 := 2918260762;
   WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE : constant Interfaces.Unsigned_32 := 2926392392;
   WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE : constant Interfaces.Unsigned_32 := 2969017396;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2975255862;
   WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE : constant Interfaces.Unsigned_32 := 2982272796;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE : constant Interfaces.Unsigned_32 := 3013927690;
   WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO : constant Interfaces.Unsigned_32 := 3018025292;
   WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE : constant Interfaces.Unsigned_32 := 3035031639;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT : constant Interfaces.Unsigned_32 := 3073711352;
   WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET : constant Interfaces.Unsigned_32 := 3181249567;
   WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE : constant Interfaces.Unsigned_32 := 3206014239;
   WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE : constant Interfaces.Unsigned_32 := 3258959983;
   WIRE_TYPE_FANUC_MSGS_MSG_FRAME : constant Interfaces.Unsigned_32 := 3415778373;
   WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE : constant Interfaces.Unsigned_32 := 3450461199;
   WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET : constant Interfaces.Unsigned_32 := 3467115303;
   WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET : constant Interfaces.Unsigned_32 := 3473914469;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 3490289368;
   WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST : constant Interfaces.Unsigned_32 := 3513960664;
   WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST : constant Interfaces.Unsigned_32 := 3524519714;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION : constant Interfaces.Unsigned_32 := 3581477712;
   WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE : constant Interfaces.Unsigned_32 := 3584878322;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO : constant Interfaces.Unsigned_32 := 3610239674;
   WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE : constant Interfaces.Unsigned_32 := 3622615904;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 3637406015;
   WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST : constant Interfaces.Unsigned_32 := 3685928272;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY : constant Interfaces.Unsigned_32 := 3690838273;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 3732943991;
   WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST : constant Interfaces.Unsigned_32 := 3840958099;
   WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS : constant Interfaces.Unsigned_32 := 3864657474;
   WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST : constant Interfaces.Unsigned_32 := 3964687389;
   WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG : constant Interfaces.Unsigned_32 := 3987074524;
   WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID : constant Interfaces.Unsigned_32 := 4013926049;
   WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST : constant Interfaces.Unsigned_32 := 4022790034;
   WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE : constant Interfaces.Unsigned_32 := 4033752129;
   WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST : constant Interfaces.Unsigned_32 := 4063221494;
   WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD : constant Interfaces.Unsigned_32 := 4066166876;
   WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST : constant Interfaces.Unsigned_32 := 4077657142;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK : constant Interfaces.Unsigned_32 := 4103457345;
   WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST : constant Interfaces.Unsigned_32 := 4130791273;
   WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET : constant Interfaces.Unsigned_32 := 4133314337;
   WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE : constant Interfaces.Unsigned_32 := 4226210830;
   WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET : constant Interfaces.Unsigned_32 := 4271244445;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED : constant Interfaces.Integer_32 := 6;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED : constant Interfaces.Integer_32 := 5;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING : constant Interfaces.Integer_32 := 2;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED : constant Interfaces.Integer_32 := 4;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -5;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL : constant Interfaces.Integer_32 := -1;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS : constant Interfaces.Integer_32 := -2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP : constant Interfaces.Integer_32 := -3;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -4;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL : constant Interfaces.Integer_32 := 0;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION : constant Interfaces.Integer_32 := 5;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION : constant Interfaces.Integer_32 := 4;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS : constant Interfaces.Integer_32 := 1;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS : constant Interfaces.Integer_32 := 3;
   CONST_FANUC_MSGS_MSG_IOTYPE_AI : constant String := "AI";
   CONST_FANUC_MSGS_MSG_IOTYPE_AO : constant String := "AO";
   CONST_FANUC_MSGS_MSG_IOTYPE_DI : constant String := "DI";
   CONST_FANUC_MSGS_MSG_IOTYPE_DO : constant String := "DO";
   CONST_FANUC_MSGS_MSG_IOTYPE_F : constant String := "F";
   CONST_FANUC_MSGS_MSG_IOTYPE_GI : constant String := "GI";
   CONST_FANUC_MSGS_MSG_IOTYPE_GO : constant String := "GO";
   CONST_FANUC_MSGS_MSG_IOTYPE_M : constant String := "M";
   CONST_FANUC_MSGS_MSG_IOTYPE_RI : constant String := "RI";
   CONST_FANUC_MSGS_MSG_IOTYPE_RO : constant String := "RO";
   CONST_FANUC_MSGS_MSG_IOTYPE_SI : constant String := "SI";
   CONST_FANUC_MSGS_MSG_IOTYPE_SO : constant String := "SO";
   CONST_FANUC_MSGS_MSG_IOTYPE_UI : constant String := "UI";
   CONST_FANUC_MSGS_MSG_IOTYPE_UO : constant String := "UO";
   CONST_FANUC_MSGS_MSG_IOTYPE_WI : constant String := "WI";
   CONST_FANUC_MSGS_MSG_IOTYPE_WO : constant String := "WO";
   CONST_FANUC_MSGS_MSG_IOTYPE_WSI : constant String := "WSI";
   CONST_FANUC_MSGS_MSG_IOTYPE_WSO : constant String := "WSO";
   CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL : constant Interfaces.Integer_32 := 3;
   CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP : constant Interfaces.Integer_32 := 4;
   CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE : constant Interfaces.Integer_32 := 0;
   CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE : constant Interfaces.Integer_32 := 1;
   CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP : constant Interfaces.Integer_32 := 2;
   CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START : constant Interfaces.Integer_32 := 1;
   CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP : constant Interfaces.Integer_32 := 0;
   CONST_RMI_MSGS_MSG_CALLPARAM_AR : constant String := "AR";
   CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT : constant String := "FLOAT";
   CONST_RMI_MSGS_MSG_CALLPARAM_INT : constant String := "INT";
   CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER : constant String := "INT";
   CONST_RMI_MSGS_MSG_CALLPARAM_P : constant String := "P";
   CONST_RMI_MSGS_MSG_CALLPARAM_PR : constant String := "PR";
   CONST_RMI_MSGS_MSG_CALLPARAM_R : constant String := "R";
   CONST_RMI_MSGS_MSG_CALLPARAM_SR : constant String := "SR";
   CONST_RMI_MSGS_MSG_CALLPARAM_STR : constant String := "String";
   CONST_RMI_MSGS_MSG_CALLPARAM_STRING : constant String := "String";
   CONST_RMI_MSGS_MSG_COMMAND_ABORT : constant String := "ABORT";
   CONST_RMI_MSGS_MSG_COMMAND_INIT : constant String := "INITIALIZE";
   CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE : constant String := "INITIALIZE";
   CONST_RMI_MSGS_MSG_COMMAND_PAUSE : constant String := "PAUSE";
   CONST_RMI_MSGS_MSG_COMMAND_RESUME : constant String := "RESUME";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN : constant String := "MSPIDN";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP : constant String := "MSPIUP";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN : constant String := "PSPIDN";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP : constant String := "PSPIUP";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN : constant String := "ZERODN";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP : constant String := "ZEROUP";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF : constant String := "OFF";
   CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON : constant String := "ON";
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB : constant String := "DB";
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA : constant String := "TA";
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB : constant String := "TB";
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO : constant Interfaces.Integer_32 := 1;
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT : constant Interfaces.Integer_32 := 1;
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO : constant Interfaces.Integer_32 := 2;
   CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT : constant Interfaces.Integer_32 := 2;
   CONST_RMI_MSGS_MSG_MOTIONTYPE_C : constant String := "C";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR : constant String := "C";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_J : constant String := "J";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT : constant String := "J";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_L : constant String := "L";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR : constant String := "L";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_S : constant String := "S";
   CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE : constant String := "S";
   CONST_RMI_MSGS_MSG_REPRESENTATION_C : constant String := "CARTESIAN";
   CONST_RMI_MSGS_MSG_REPRESENTATION_CART : constant String := "CARTESIAN";
   CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN : constant String := "CARTESIAN";
   CONST_RMI_MSGS_MSG_REPRESENTATION_J : constant String := "JOINT";
   CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT : constant String := "JOINT";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN : constant String := "InchMin";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC : constant String := "mmSec";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC : constant String := "mSec";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT : constant String := "Percent";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE : constant String := "Percent";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC : constant String := "Time";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS : constant String := "Time";
   CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME : constant String := "Time";
   CONST_RMI_MSGS_MSG_TERMTYPE_CD : constant String := "CD";
   CONST_RMI_MSGS_MSG_TERMTYPE_CNT : constant String := "CNT";
   CONST_RMI_MSGS_MSG_TERMTYPE_CR : constant String := "CR";
   CONST_RMI_MSGS_MSG_TERMTYPE_FINE : constant String := "FINE";

   function Version return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_version";
   function Profile return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_profile";
   function Recode_Observation (Src : System.Address; N : Interfaces.C.size_t;
      Dst : System.Address; Cap : Interfaces.C.size_t; Reading : Interfaces.C.int;
      Bits : Interfaces.Unsigned_64) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_recode_observation";
   function Verify_Robot_Client return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_robot";
   function Verify_Agp return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_agp";
   function Verify_Parity return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_parity";
   function Agp_Page_Count (Total_Len : Interfaces.Unsigned_64; Page_Cap : Interfaces.Unsigned_32) return Interfaces.Unsigned_64
     with Import, Convention => C, External_Name => "wros_plat_agp_page_count";
   Domain_Dof              : constant Interfaces.Unsigned_32 := 6;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 125;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 6;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "fanuc_stream/msg/CommandPacket";
   First_Native_Group      : constant String := "fanuc_stream";
   Fanuc_Rmi_Connect : constant Interfaces.Integer_32 := 1;
   Fanuc_Rmi_Init : constant Interfaces.Integer_32 := 2;
   Fanuc_Stream_Start : constant Interfaces.Integer_32 := 1;
   Fanuc_Stream_Stop : constant Interfaces.Integer_32 := 2;
   Fanuc_Motion_Joint : constant Interfaces.Integer_32 := 0;
   Fanuc_Motion_Cartesian : constant Interfaces.Integer_32 := 1;
   Fanuc_Do_On : constant Interfaces.Integer_32 := 1;
   Fanuc_Safety_Normal : constant Interfaces.Integer_32 := 0;
   -- Record FanucRmiModeCmd: FANUC RMI Connect/Initialize and Stream Motion start packet
   type Fanuc_Rmi_Mode_Cmd is record
      Rmi_Op_Code : Interfaces.Integer_32;
      Stream_Mode_Bit : Interfaces.Integer_32;
      Motion_Group_Idx : Interfaces.Integer_32;
      Speed_Override_Pct : Interfaces.Integer_32;
      Seq_Sync_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fanuc_Rmi_Mode_Cmd);
   -- Record FanucStreamJointCmd: 8ms (125Hz) FANUC Stream Motion joint angle packet
   type Fanuc_Stream_Joint_Cmd is record
      Coord_Select_Code : Interfaces.Integer_32;
      Axis_Index : Interfaces.Integer_32;
      Joint_Cmd_Mdeg : Interfaces.Integer_32;
      Io_Type_Code : Interfaces.Integer_32;
      Last_Packet_Flag : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fanuc_Stream_Joint_Cmd);
   -- Record FanucToolIoRegCmd: FANUC numeric register and Digital/Robot Output write
   type Fanuc_Tool_Io_Reg_Cmd is record
      Reg_Kind_Code : Interfaces.Integer_32;
      Port_Index : Interfaces.Integer_32;
      Reg_Int_Val : Interfaces.Integer_32;
      Do_Bit_Val : Interfaces.Integer_32;
      Group_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fanuc_Tool_Io_Reg_Cmd);
   -- Record FanucStreamStatusTelemetry: FANUC ForceSensor, servo ready, and Stream Motion echo telemetry
   type Fanuc_Stream_Status_Telemetry is record
      Stream_Status_Code : Interfaces.Integer_32;
      Servo_Ready_Bit : Interfaces.Integer_32;
      Meas_Force_Mn : Interfaces.Integer_32;
      Meas_Joint_Mdeg : Interfaces.Integer_32;
      Fault_Code : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fanuc_Stream_Status_Telemetry);
   function Domain_Dof_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_dof";
   function Domain_Hz_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_control_hz";
   function Verify_Domain_Workflow return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_domain_workflow";
   function Has_First_Native_Method return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_first_native_method";
   function Has_Native_Method_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_method_n";
   function Has_Native_Group_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_group_n";
   function Mujoco_Admit_Target_Mrad (Angle_Mrad : Interfaces.Integer_32) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_admit_target_mrad";
   function Mujoco_Compute_Pd_Milli (Target_Mrad, Qpos_Mrad, Qvel_Mrad_S : Interfaces.Integer_32) return Interfaces.Integer_32
     with Import, Convention => C, External_Name => "wros_plat_mujoco_compute_pd_milli";
   function Mujoco_Encode_Driver_Submit (Seq, Deadline_Ns : Interfaces.Unsigned_64; Angle_Mrad : Interfaces.Integer_32; Dst : System.Address; Cap : Interfaces.C.size_t) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_mujoco_encode_driver_submit";
   function Mujoco_Decode_Driver_Result (Frame : System.Address; Len : Interfaces.C.size_t; Status_Out, Body_Len_Out, Seq_Out : System.Address) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_decode_driver_result";
   function Verify_Mujoco_Protocol return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_mujoco_protocol";
   -- Subsystem FanucRmiControllerClient (Fanuc_Rmi_Controller_Client): FANUC::RMI::FRC_Initialize / StartStreamMotion
   function Fanuc_Rmi_Controller_Client_Initialize_Rmi_And_Start_Stream (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fanuc_rmi_controller_client_initialize_rmi_and_start_stream";
   -- Subsystem FanucStreamMotionClient (Fanuc_Stream_Motion_Client): FANUC::StreamMotion::CommandPacket
   function Fanuc_Stream_Motion_Client_Send_Stream_Joint_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fanuc_stream_motion_client_send_stream_joint_command";
   -- Subsystem FanucToolIoRegisterClient (Fanuc_Tool_Io_Register_Client): FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT
   function Fanuc_Tool_Io_Register_Client_Write_Register_Or_Dout (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fanuc_tool_io_register_client_write_register_or_dout";
   -- Subsystem FanucStreamStatusClient (Fanuc_Stream_Status_Client): fanuc_msgs::msg::ForceSensor / StreamState
   function Fanuc_Stream_Status_Client_Read_Force_And_Stream_Status (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fanuc_stream_status_client_read_force_and_stream_status";
   function wros_plat_encode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_encode_at";
   function wros_plat_decode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_decode_at";
   function wros_plat_feedback_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_submit_at";
   function wros_plat_feedback_take_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_take_at";
   function wros_plat_command_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_submit_at";
   function wros_plat_command_result_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_result_at";
end Wros_Robot;
