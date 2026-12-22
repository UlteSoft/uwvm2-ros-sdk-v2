# Complete fanuc Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.fanuc.v1"
const DefaultVersion* = 132352'u32
const DefaultProfileId* = 1130163310'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 151
const ProfileCount* = 28
const OfficialRecordCount* = 151
const OfficialConstantCount* = 102
const RouteCount* = 1274
const RouteSampleCount* = 16
const FeedbackRouteCount* = 449
const CommandRouteCount* = 825
const RtOpCount* = 0
const NativeMethodCount* = 65

const PROFILE_GROOVY_0_1_0* = 2064046720'u32
const PROFILE_HUMBLE_1_0_0* = 2366703953'u32
const PROFILE_HUMBLE_1_0_1* = 2349926334'u32
const PROFILE_HUMBLE_1_0_2* = 2333148715'u32
const PROFILE_HUMBLE_1_0_3* = 2316371096'u32
const PROFILE_HUMBLE_1_0_4* = 2433814429'u32
const PROFILE_HUMBLE_1_1_0* = 640984170'u32
const PROFILE_HUMBLE_1_1_1* = 657761789'u32
const PROFILE_HUMBLE_1_2_0* = 3793898267'u32
const PROFILE_HUMBLE_1_2_1* = 3777120648'u32
const PROFILE_HUMBLE_1_2_2* = 3827453505'u32
const PROFILE_HUMBLE_1_2_3* = 3810675886'u32
const PROFILE_HUMBLE_1_3_0* = 2068178484'u32
const PROFILE_HUMBLE_1_4_0* = 1633839325'u32
const PROFILE_HUMBLE_1_5_0* = 1508325206'u32
const PROFILE_HUMBLE_1_6_0* = 3066256519'u32
const PROFILE_HUMBLE_1_7_0* = 2956307872'u32
const PROFILE_HYDRO_0_3_2* = 835905910'u32
const PROFILE_INDIGO_0_5_0* = 159277864'u32
const PROFILE_JAZZY_2_0_0* = 1436092777'u32
const PROFILE_JAZZY_2_1_0* = 4005340290'u32
const PROFILE_JAZZY_2_2_0* = 2878852563'u32
const PROFILE_JAZZY_2_3_0* = 3290222252'u32
const PROFILE_JAZZY_2_4_0* = 708451029'u32
const PROFILE_JAZZY_2_5_0* = 1130163310'u32
const PROFILE_KINETIC_0_5_1* = 2777073044'u32
const PROFILE_MELODIC_0_5_1* = 2169937686'u32
const PROFILE_NOETIC_0_6_0* = 1779330961'u32
const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD* = 7549850'u32
const WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET* = 4217298'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE* = 76365647'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE* = 91557056'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE* = 98146261'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_STD_MSGS_MSG_INT32* = 122833988'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST* = 128706345'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST* = 188206925'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE* = 203924403'u32
const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET* = 309950424'u32
const WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR* = 327343621'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET* = 360963097'u32
const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE* = 364947643'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE* = 444847766'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST* = 468073363'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST* = 510452556'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST* = 555678950'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST* = 597069742'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST* = 597920491'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE* = 610618826'u32
const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE* = 629255185'u32
const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE* = 629370855'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE* = 657640201'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST* = 694009218'u32
const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT* = 726096617'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE* = 759866790'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE* = 828454894'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS* = 874311890'u32
const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST* = 881556581'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE* = 950062172'u32
const WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS* = 1010178396'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST* = 1059825103'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE* = 1146895861'u32
const WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST* = 1218254545'u32
const WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET* = 1218665202'u32
const WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM* = 1258377254'u32
const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY* = 1303890382'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE* = 1393132770'u32
const WIRE_TYPE_FANUC_MSGS_MSG_IOCMD* = 1454616436'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE* = 1466235283'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST* = 1480773790'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST* = 1489170575'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE* = 1491160425'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST* = 1600041227'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE* = 1699882006'u32
const WIRE_TYPE_RMI_MSGS_MSG_JOINT* = 1711735479'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE* = 1728292410'u32
const WIRE_TYPE_FANUC_MSGS_MSG_NUMREG* = 1748400066'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE* = 1772975811'u32
const WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS* = 1776930149'u32
const WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO* = 1798212948'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST* = 1819070637'u32
const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET* = 1831910208'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST* = 1904241964'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE* = 1970869057'u32
const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE* = 1992671492'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION* = 2007778622'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE* = 2054636750'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST* = 2066363106'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST* = 2076120976'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE* = 2148974604'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS* = 2192752418'u32
const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET* = 2193604909'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST* = 2215336735'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST* = 2216444508'u32
const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST* = 2220681192'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH* = 2294980202'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST* = 2320868730'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST* = 2372619850'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST* = 2419850257'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE* = 2427441892'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST* = 2478991880'u32
const WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING* = 2498559081'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE* = 2561557520'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE* = 2623665687'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE* = 2662755642'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE* = 2692536560'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE* = 2726697022'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST* = 2738983420'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE* = 2750721497'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST* = 2790603592'u32
const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE* = 2793640100'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE* = 2796348693'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST* = 2802089958'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST* = 2821907503'u32
const WIRE_TYPE_RMI_MSGS_MSG_COMMAND* = 2832082930'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED* = 2868157576'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE* = 2891020581'u32
const WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN* = 2917943325'u32
const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET* = 2918260762'u32
const WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE* = 2926392392'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE* = 2969017396'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE* = 2982272796'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE* = 3013927690'u32
const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO* = 3018025292'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE* = 3035031639'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT* = 3073711352'u32
const WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET* = 3181249567'u32
const WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE* = 3206014239'u32
const WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE* = 3258959983'u32
const WIRE_TYPE_FANUC_MSGS_MSG_FRAME* = 3415778373'u32
const WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE* = 3450461199'u32
const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET* = 3467115303'u32
const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET* = 3473914469'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST* = 3513960664'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST* = 3524519714'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION* = 3581477712'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE* = 3584878322'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE* = 3622615904'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST* = 3685928272'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST* = 3840958099'u32
const WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS* = 3864657474'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST* = 3964687389'u32
const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG* = 3987074524'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST* = 4022790034'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE* = 4033752129'u32
const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST* = 4063221494'u32
const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD* = 4066166876'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST* = 4077657142'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST* = 4130791273'u32
const WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET* = 4133314337'u32
const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE* = 4226210830'u32
const WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET* = 4271244445'u32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED* = 1'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED* = 3'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED* = 1'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID* = 2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL* = -1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS* = -2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL* = 0'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION* = 5'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION* = 4'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS* = 1'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS* = 2'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS* = 3'i32
const CONST_FANUC_MSGS_MSG_IOTYPE_AI* = "AI"
const CONST_FANUC_MSGS_MSG_IOTYPE_AO* = "AO"
const CONST_FANUC_MSGS_MSG_IOTYPE_DI* = "DI"
const CONST_FANUC_MSGS_MSG_IOTYPE_DO* = "DO"
const CONST_FANUC_MSGS_MSG_IOTYPE_F* = "F"
const CONST_FANUC_MSGS_MSG_IOTYPE_GI* = "GI"
const CONST_FANUC_MSGS_MSG_IOTYPE_GO* = "GO"
const CONST_FANUC_MSGS_MSG_IOTYPE_M* = "M"
const CONST_FANUC_MSGS_MSG_IOTYPE_RI* = "RI"
const CONST_FANUC_MSGS_MSG_IOTYPE_RO* = "RO"
const CONST_FANUC_MSGS_MSG_IOTYPE_SI* = "SI"
const CONST_FANUC_MSGS_MSG_IOTYPE_SO* = "SO"
const CONST_FANUC_MSGS_MSG_IOTYPE_UI* = "UI"
const CONST_FANUC_MSGS_MSG_IOTYPE_UO* = "UO"
const CONST_FANUC_MSGS_MSG_IOTYPE_WI* = "WI"
const CONST_FANUC_MSGS_MSG_IOTYPE_WO* = "WO"
const CONST_FANUC_MSGS_MSG_IOTYPE_WSI* = "WSI"
const CONST_FANUC_MSGS_MSG_IOTYPE_WSO* = "WSO"
const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL* = 3'i32
const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP* = 4'i32
const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE* = 0'i32
const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE* = 1'i32
const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP* = 2'i32
const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START* = 1'i32
const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP* = 0'i32
const CONST_RMI_MSGS_MSG_CALLPARAM_AR* = "AR"
const CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT* = "FLOAT"
const CONST_RMI_MSGS_MSG_CALLPARAM_INT* = "INT"
const CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER* = "INT"
const CONST_RMI_MSGS_MSG_CALLPARAM_P* = "P"
const CONST_RMI_MSGS_MSG_CALLPARAM_PR* = "PR"
const CONST_RMI_MSGS_MSG_CALLPARAM_R* = "R"
const CONST_RMI_MSGS_MSG_CALLPARAM_SR* = "SR"
const CONST_RMI_MSGS_MSG_CALLPARAM_STR* = "String"
const CONST_RMI_MSGS_MSG_CALLPARAM_STRING* = "String"
const CONST_RMI_MSGS_MSG_COMMAND_ABORT* = "ABORT"
const CONST_RMI_MSGS_MSG_COMMAND_INIT* = "INITIALIZE"
const CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE* = "INITIALIZE"
const CONST_RMI_MSGS_MSG_COMMAND_PAUSE* = "PAUSE"
const CONST_RMI_MSGS_MSG_COMMAND_RESUME* = "RESUME"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN* = "MSPIDN"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP* = "MSPIUP"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN* = "PSPIDN"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP* = "PSPIUP"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN* = "ZERODN"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP* = "ZEROUP"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF* = "OFF"
const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON* = "ON"
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB* = "DB"
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA* = "TA"
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB* = "TB"
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO* = 1'i32
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT* = 1'i32
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO* = 2'i32
const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT* = 2'i32
const CONST_RMI_MSGS_MSG_MOTIONTYPE_C* = "C"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR* = "C"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_J* = "J"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT* = "J"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_L* = "L"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR* = "L"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_S* = "S"
const CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE* = "S"
const CONST_RMI_MSGS_MSG_REPRESENTATION_C* = "CARTESIAN"
const CONST_RMI_MSGS_MSG_REPRESENTATION_CART* = "CARTESIAN"
const CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN* = "CARTESIAN"
const CONST_RMI_MSGS_MSG_REPRESENTATION_J* = "JOINT"
const CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT* = "JOINT"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN* = "InchMin"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC* = "mmSec"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC* = "mSec"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT* = "Percent"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE* = "Percent"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC* = "Time"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS* = "Time"
const CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME* = "Time"
const CONST_RMI_MSGS_MSG_TERMTYPE_CD* = "CD"
const CONST_RMI_MSGS_MSG_TERMTYPE_CNT* = "CNT"
const CONST_RMI_MSGS_MSG_TERMTYPE_CR* = "CR"
const CONST_RMI_MSGS_MSG_TERMTYPE_FINE* = "FINE"

const OfficialRecordChunks = [
  ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
  ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
  ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
]
const RouteChunks = [
  ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
]
const FeedbackRouteChunks = [
  ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,",
]
const CommandRouteChunks = [
  ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_fanuc_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_fanuc_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_fanuc_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_fanuc_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_fanuc_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_fanuc_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_fanuc_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_fanuc_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_fanuc_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_fanuc_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_fanuc_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[35, byte]
    positions: array[4, int]
    wireSize: int
    force_x*: float32
    force_z*: float32
    moment_z*: float32
    fs_type*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.force_x = -2.5'f32
  result.force_z = 8.25'f32
  result.moment_z = -0.125'f32
  result.fs_type = uint32(2)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_force_x: float32
  if not read_force_x(data, v_force_x, addr recOut.positions[0]): return false
  recOut.force_x = v_force_x
  var v_force_z: float32
  if not read_force_z(data, v_force_z, addr recOut.positions[1]): return false
  recOut.force_z = v_force_z
  var v_moment_z: float32
  if not read_moment_z(data, v_moment_z, addr recOut.positions[2]): return false
  recOut.moment_z = v_moment_z
  var v_fs_type: uint32
  if not read_fs_type(data, v_fs_type, addr recOut.positions[3]): return false
  recOut.fs_type = v_fs_type
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  let u_force_x = uint64(cast[uint32](rec.force_x))
  outBuf[at0 + 0] = uint8((u_force_x shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_force_x shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_force_x shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_force_x shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at0+k], outBuf[at0+3-k])
  let at1 = if rec.wireSize == 0: 12 else: rec.positions[1]
  let u_force_z = uint64(cast[uint32](rec.force_z))
  outBuf[at1 + 0] = uint8((u_force_z shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_force_z shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_force_z shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_force_z shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at1+k], outBuf[at1+3-k])
  let at2 = if rec.wireSize == 0: 24 else: rec.positions[2]
  let u_moment_z = uint64(cast[uint32](rec.moment_z))
  outBuf[at2 + 0] = uint8((u_moment_z shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_moment_z shr 8) and 0xff'u64)
  outBuf[at2 + 2] = uint8((u_moment_z shr 16) and 0xff'u64)
  outBuf[at2 + 3] = uint8((u_moment_z shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at2+k], outBuf[at2+3-k])
  let at3 = if rec.wireSize == 0: 28 else: rec.positions[3]
  let u_fs_type = uint64(rec.fs_type)
  outBuf[at3 + 0] = uint8((u_fs_type shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_fs_type shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_fs_type shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_fs_type shr 24) and 0xff'u64)
  if outBuf[1] == 0:
    for k in 0 ..< 2: swap(outBuf[at3+k], outBuf[at3+3-k])
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[35, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 6
const DomainControlHz* = 125'u32
const FANUC_RMI_CONNECT* = 1'i32
const FANUC_RMI_INIT* = 2'i32
const FANUC_STREAM_START* = 1'i32
const FANUC_STREAM_STOP* = 2'i32
const FANUC_MOTION_JOINT* = 0'i32
const FANUC_MOTION_CARTESIAN* = 1'i32
const FANUC_DO_ON* = 1'i32
const FANUC_SAFETY_NORMAL* = 0'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  FanucRmiModeCmd* = object
    rmiOpCode*: int32
    streamModeBit*: int32
    motionGroupIdx*: int32
    speedOverridePct*: int32
    seqSyncId*: int32
  FanucStreamJointCmd* = object
    coordSelectCode*: int32
    axisIndex*: int32
    jointCmdMdeg*: int32
    ioTypeCode*: int32
    lastPacketFlag*: int32
  FanucToolIoRegCmd* = object
    regKindCode*: int32
    portIndex*: int32
    regIntVal*: int32
    doBitVal*: int32
    groupMask*: int32
  FanucStreamStatusTelemetry* = object
    streamStatusCode*: int32
    servoReadyBit*: int32
    measForceMn*: int32
    measJointMdeg*: int32
    faultCode*: int32
  FanucRmiControllerClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FanucStreamMotionClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FanucToolIoRegisterClient* = object
    client*: RobotClient
    nextSeq*: uint64
  FanucStreamStatusClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleFanucRmiModeCmd*(): FanucRmiModeCmd =
  result.rmiOpCode = 2'i32
  result.streamModeBit = 1'i32
  result.motionGroupIdx = 1'i32
  result.speedOverridePct = 60'i32
  result.seqSyncId = 100'i32

proc validate*(r: FanucRmiModeCmd): bool =
  if r.rmiOpCode < 0'i32 or r.rmiOpCode > 5'i32: return false
  if r.streamModeBit < 0'i32 or r.streamModeBit > 1'i32: return false
  if r.motionGroupIdx < 1'i32 or r.motionGroupIdx > 4'i32: return false
  if r.speedOverridePct < 1'i32 or r.speedOverridePct > 100'i32: return false
  if r.seqSyncId < 1'i32 or r.seqSyncId > 999999'i32: return false
  true

proc encode*(r: FanucRmiModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994561'i32)
  wrosWriteI32Le(outBuf, 4, r.rmiOpCode)
  wrosWriteI32Le(outBuf, 8, r.streamModeBit)
  wrosWriteI32Le(outBuf, 12, r.motionGroupIdx)
  wrosWriteI32Le(outBuf, 16, r.speedOverridePct)
  wrosWriteI32Le(outBuf, 20, r.seqSyncId)
  24

proc decodeFanucRmiModeCmd*(data: openArray[byte], recOut: var FanucRmiModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994561'i32: return false
  recOut.rmiOpCode = wrosReadI32Le(data, 4)
  recOut.streamModeBit = wrosReadI32Le(data, 8)
  recOut.motionGroupIdx = wrosReadI32Le(data, 12)
  recOut.speedOverridePct = wrosReadI32Le(data, 16)
  recOut.seqSyncId = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFanucStreamJointCmd*(): FanucStreamJointCmd =
  result.coordSelectCode = 0'i32
  result.axisIndex = 1'i32
  result.jointCmdMdeg = 25000'i32
  result.ioTypeCode = 0'i32
  result.lastPacketFlag = 0'i32

proc validate*(r: FanucStreamJointCmd): bool =
  if r.coordSelectCode < 0'i32 or r.coordSelectCode > 1'i32: return false
  if r.axisIndex < 0'i32 or r.axisIndex > 5'i32: return false
  if r.jointCmdMdeg < -360000'i32 or r.jointCmdMdeg > 360000'i32: return false
  if r.ioTypeCode < 0'i32 or r.ioTypeCode > 4'i32: return false
  if r.lastPacketFlag < 0'i32 or r.lastPacketFlag > 1'i32: return false
  true

proc encode*(r: FanucStreamJointCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994562'i32)
  wrosWriteI32Le(outBuf, 4, r.coordSelectCode)
  wrosWriteI32Le(outBuf, 8, r.axisIndex)
  wrosWriteI32Le(outBuf, 12, r.jointCmdMdeg)
  wrosWriteI32Le(outBuf, 16, r.ioTypeCode)
  wrosWriteI32Le(outBuf, 20, r.lastPacketFlag)
  24

proc decodeFanucStreamJointCmd*(data: openArray[byte], recOut: var FanucStreamJointCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994562'i32: return false
  recOut.coordSelectCode = wrosReadI32Le(data, 4)
  recOut.axisIndex = wrosReadI32Le(data, 8)
  recOut.jointCmdMdeg = wrosReadI32Le(data, 12)
  recOut.ioTypeCode = wrosReadI32Le(data, 16)
  recOut.lastPacketFlag = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFanucToolIoRegCmd*(): FanucToolIoRegCmd =
  result.regKindCode = 1'i32
  result.portIndex = 10'i32
  result.regIntVal = 250'i32
  result.doBitVal = 1'i32
  result.groupMask = 1'i32

proc validate*(r: FanucToolIoRegCmd): bool =
  if r.regKindCode < 0'i32 or r.regKindCode > 3'i32: return false
  if r.portIndex < 1'i32 or r.portIndex > 512'i32: return false
  if r.regIntVal < -100000'i32 or r.regIntVal > 100000'i32: return false
  if r.doBitVal < 0'i32 or r.doBitVal > 1'i32: return false
  if r.groupMask < 1'i32 or r.groupMask > 15'i32: return false
  true

proc encode*(r: FanucToolIoRegCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994563'i32)
  wrosWriteI32Le(outBuf, 4, r.regKindCode)
  wrosWriteI32Le(outBuf, 8, r.portIndex)
  wrosWriteI32Le(outBuf, 12, r.regIntVal)
  wrosWriteI32Le(outBuf, 16, r.doBitVal)
  wrosWriteI32Le(outBuf, 20, r.groupMask)
  24

proc decodeFanucToolIoRegCmd*(data: openArray[byte], recOut: var FanucToolIoRegCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994563'i32: return false
  recOut.regKindCode = wrosReadI32Le(data, 4)
  recOut.portIndex = wrosReadI32Le(data, 8)
  recOut.regIntVal = wrosReadI32Le(data, 12)
  recOut.doBitVal = wrosReadI32Le(data, 16)
  recOut.groupMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleFanucStreamStatusTelemetry*(): FanucStreamStatusTelemetry =
  result.streamStatusCode = 1'i32
  result.servoReadyBit = 1'i32
  result.measForceMn = 4200'i32
  result.measJointMdeg = 24980'i32
  result.faultCode = 0'i32

proc validate*(r: FanucStreamStatusTelemetry): bool =
  if r.streamStatusCode < 0'i32 or r.streamStatusCode > 8'i32: return false
  if r.servoReadyBit < 0'i32 or r.servoReadyBit > 1'i32: return false
  if r.measForceMn < -500000'i32 or r.measForceMn > 500000'i32: return false
  if r.measJointMdeg < -360000'i32 or r.measJointMdeg > 360000'i32: return false
  if r.faultCode < 0'i32 or r.faultCode > 99999'i32: return false
  true

proc encode*(r: FanucStreamStatusTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464994564'i32)
  wrosWriteI32Le(outBuf, 4, r.streamStatusCode)
  wrosWriteI32Le(outBuf, 8, r.servoReadyBit)
  wrosWriteI32Le(outBuf, 12, r.measForceMn)
  wrosWriteI32Le(outBuf, 16, r.measJointMdeg)
  wrosWriteI32Le(outBuf, 20, r.faultCode)
  24

proc decodeFanucStreamStatusTelemetry*(data: openArray[byte], recOut: var FanucStreamStatusTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464994564'i32: return false
  recOut.streamStatusCode = wrosReadI32Le(data, 4)
  recOut.servoReadyBit = wrosReadI32Le(data, 8)
  recOut.measForceMn = wrosReadI32Le(data, 12)
  recOut.measJointMdeg = wrosReadI32Le(data, 16)
  recOut.faultCode = wrosReadI32Le(data, 20)
  recOut.validate()

proc initFanucRmiControllerClient*(client: RobotClient): FanucRmiControllerClient =
  FanucRmiControllerClient(client: client, nextSeq: 1'u64)

proc initializeRmiAndStartStream*(s: var FanucRmiControllerClient, cmd: FanucRmiModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFanucStreamMotionClient*(client: RobotClient): FanucStreamMotionClient =
  FanucStreamMotionClient(client: client, nextSeq: 1'u64)

proc sendStreamJointCommand*(s: var FanucStreamMotionClient, cmd: FanucStreamJointCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFanucToolIoRegisterClient*(client: RobotClient): FanucToolIoRegisterClient =
  FanucToolIoRegisterClient(client: client, nextSeq: 1'u64)

proc writeRegisterOrDout*(s: var FanucToolIoRegisterClient, cmd: FanucToolIoRegCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initFanucStreamStatusClient*(client: RobotClient): FanucStreamStatusClient =
  FanucStreamStatusClient(client: client, nextSeq: 1'u64)

proc readForceAndStreamStatus*(s: var FanucStreamStatusClient, cmd: FanucStreamStatusTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
  ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,",
]
const NativeGroupChunks = [
  ",fanuc_stream,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
const MujocoNu* = 6
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
