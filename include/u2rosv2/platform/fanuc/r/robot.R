# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for fanuc.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/fanuc/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.fanuc.v1"
wros_default_version <- 132352
wros_default_profile_id <- 1130163310
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 28L
wros_wire_type_count <- 151L
wros_official_record_count <- 151L
wros_official_constant_count <- 102L
wros_route_count <- 1274L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 449L
wros_command_route_count <- 825L
wros_rt_op_count <- 0L
wros_native_method_count <- 65L
wros_operations <- c(
  "fanuc.version", "fanuc.profile", "fanuc.wire.decode", "fanuc.wire.encode",
  "fanuc.feedback.submit", "fanuc.feedback.take", "fanuc.command.submit", "fanuc.command.result"
)
wros_profiles <- list(
  PROFILE_GROOVY_0_1_0 = 2064046720, PROFILE_HUMBLE_1_0_0 = 2366703953, PROFILE_HUMBLE_1_0_1 = 2349926334, PROFILE_HUMBLE_1_0_2 = 2333148715,
  PROFILE_HUMBLE_1_0_3 = 2316371096, PROFILE_HUMBLE_1_0_4 = 2433814429, PROFILE_HUMBLE_1_1_0 = 640984170, PROFILE_HUMBLE_1_1_1 = 657761789,
  PROFILE_HUMBLE_1_2_0 = 3793898267, PROFILE_HUMBLE_1_2_1 = 3777120648, PROFILE_HUMBLE_1_2_2 = 3827453505, PROFILE_HUMBLE_1_2_3 = 3810675886,
  PROFILE_HUMBLE_1_3_0 = 2068178484, PROFILE_HUMBLE_1_4_0 = 1633839325, PROFILE_HUMBLE_1_5_0 = 1508325206, PROFILE_HUMBLE_1_6_0 = 3066256519,
  PROFILE_HUMBLE_1_7_0 = 2956307872, PROFILE_HYDRO_0_3_2 = 835905910, PROFILE_INDIGO_0_5_0 = 159277864, PROFILE_JAZZY_2_0_0 = 1436092777,
  PROFILE_JAZZY_2_1_0 = 4005340290, PROFILE_JAZZY_2_2_0 = 2878852563, PROFILE_JAZZY_2_3_0 = 3290222252, PROFILE_JAZZY_2_4_0 = 708451029,
  PROFILE_JAZZY_2_5_0 = 1130163310, PROFILE_KINETIC_0_5_1 = 2777073044, PROFILE_MELODIC_0_5_1 = 2169937686, PROFILE_NOETIC_0_6_0 = 1779330961
)
wros_wire_types <- list(
  WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850, WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298, WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647, WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056,
  WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644, WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988, WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345,
  WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403, WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424,
  WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097, WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643,
  WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766, WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363, WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556, WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950,
  WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742, WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491, WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826, WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185,
  WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855, WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851, WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218,
  WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617, WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790, WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
  WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890, WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581, WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172, WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396,
  WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
  WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861, WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545, WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202, WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254,
  WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770, WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436,
  WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790, WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575,
  WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425, WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227, WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006, WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479,
  WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410, WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066, WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811, WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149,
  WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948, WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637, WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208, WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964,
  WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057, WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492, WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622, WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750,
  WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106, WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976, WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265, WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418,
  WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909, WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735, WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508, WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202, WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730, WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850, WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257,
  WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880, WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081, WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520,
  WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687, WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642, WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
  WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210, WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
  WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497, WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592, WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100, WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693,
  WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958, WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503, WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576, WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581, WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325, WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762,
  WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392, WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396, WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862, WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796,
  WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690, WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292, WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639, WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352,
  WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567, WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239, WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983, WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373,
  WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199, WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303, WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
  WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664, WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714, WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712,
  WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322, WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
  WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099, WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474, WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389, WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524,
  WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049, WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034, WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129, WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494,
  WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876, WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345, WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273,
  WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337, WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830, WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI", CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO",
  CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI", CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO", CONST_FANUC_MSGS_MSG_IOTYPE_F = "F", CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI",
  CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO", CONST_FANUC_MSGS_MSG_IOTYPE_M = "M", CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI", CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO",
  CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI", CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO", CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI", CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO",
  CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI", CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO", CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI", CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO",
  CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3L, CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4L, CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0L, CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1L,
  CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2L, CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1L, CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0L, CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR",
  CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT", CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT", CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT", CONST_RMI_MSGS_MSG_CALLPARAM_P = "P",
  CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR", CONST_RMI_MSGS_MSG_CALLPARAM_R = "R", CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR", CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String",
  CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String", CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT", CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE", CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE",
  CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE", CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP",
  CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP",
  CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF", CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON", CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB", CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA",
  CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB", CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1L, CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1L, CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2L,
  CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2L, CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C", CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C", CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J",
  CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J", CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L", CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L", CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S",
  CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S", CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN", CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN", CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN",
  CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT", CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT", CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin", CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec",
  CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec", CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent", CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent", CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time",
  CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time", CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time", CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD", CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT",
  CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR", CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE"
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
  "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
  "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
  "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
)
wros_feedback_routes <- c(
  "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
  "/joint_trajectory_action/status", "/robot_status"
)
wros_command_routes <- c(
  "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io", "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg",
  "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command", "/stop_motion", "/joint_trajectory_action/cancel",
  "/joint_trajectory_action/goal"
)
wros_rt_operations <- list(
)
.wros_make_set_env <- function(keys) { e <- new.env(hash = TRUE, parent = emptyenv()); for (k in keys) assign(k, TRUE, envir = e); e }
.wros_official_records_env <- .wros_make_set_env(wros_official_records)
.wros_routes_env <- .wros_make_set_env(wros_routes)
.wros_route_roles_env <- new.env(hash = TRUE, parent = emptyenv())
for (.k in wros_feedback_routes) assign(.k, 'feedback', envir = .wros_route_roles_env)
for (.k in wros_command_routes) assign(.k, 'command', envir = .wros_route_roles_env)
.wros_rt_op_env <- new.env(hash = TRUE, parent = emptyenv())
for (.nm in names(wros_rt_operations)) assign(.nm, wros_rt_operations[[.nm]], envir = .wros_rt_op_env)
.wros_key_ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
.wros_plat_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
.wros_plat_is_u64 <- function(v) .wros_plat_is_int(v) && v >= 0 && v <= 9007199254740991
.wros_plat_is_bytes <- function(b, min_len) { if (length(b) < min_len) return(FALSE); if (is.raw(b)) return(TRUE); is.numeric(b) && !is.logical(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255) }
wros_has_official_record <- function(name) if (.wros_key_ok(name)) exists(name, envir = .wros_official_records_env, inherits = FALSE) else FALSE
wros_has_route <- function(endpoint) if (.wros_key_ok(endpoint)) exists(endpoint, envir = .wros_routes_env, inherits = FALSE) else FALSE
wros_route_role <- function(endpoint) if (.wros_key_ok(endpoint)) get0(endpoint, envir = .wros_route_roles_env, inherits = FALSE, ifnotfound = NULL) else NULL
wros_agp_page_count <- function(total_len, page_cap) { if (!.wros_plat_is_u64(total_len) || total_len <= 0 || !.wros_plat_is_int(page_cap) || page_cap <= 0 || page_cap > 4294967295) return(0L); q <- trunc((as.numeric(total_len) - 1) / as.numeric(page_cap)) + 1; if (q <= 2147483647) as.integer(q) else q }
wros_rt_op_name <- function(type_id) { if (!.wros_plat_is_int(type_id)) return(NULL); get0(as.character(type_id), envir = .wros_rt_op_env, inherits = FALSE, ifnotfound = NULL) }
wros_agp_encode_page <- function(flags, total_len, page_offset, payload) {
  if (!.wros_plat_is_int(flags) || flags < 0 || flags > 4294967295 || !.wros_plat_is_u64(total_len) || !.wros_plat_is_int(page_offset) || page_offset < 0 || page_offset > 4294967295) return(NULL)
  if (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L)) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  if (as.numeric(page_offset) + as.numeric(plen) > as.numeric(total_len)) return(NULL)
  out <- integer(24L + plen)
  out[1] <- 65L; out[2] <- 71L; out[3] <- 80L; out[4] <- 1L
  v <- as.numeric(flags); for (i in 1:4) { out[4L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(total_len); for (i in 1:8) { out[8L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(page_offset); for (i in 1:4) { out[16L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(plen); for (i in 1:4) { out[20L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  if (plen > 0L) out[25L:(24L + plen)] <- as.integer(payload)
  out
}
wros_agp_decode_page <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 24L) || as.integer(frame[1]) != 65L || as.integer(frame[2]) != 71L || as.integer(frame[3]) != 80L || as.integer(frame[4]) != 1L) return(NULL)
  u32 <- function(idx) {
    s <- 0; m <- 1
    for (i in 0:3) { s <- s + as.numeric(frame[idx + i]) * m; m <- m * 256 }
    s
  }
  fl <- u32(5L); off <- u32(17L); pl <- u32(21L)
  tl <- 0; m <- 1; for (i in 0:7) { tl <- tl + as.numeric(frame[9L + i]) * m; m <- m * 256 }
  if ((24 + pl) != length(frame) || (off + pl) > tl) return(NULL)
  pay <- if (length(frame) > 24L) as.integer(frame[25L:length(frame)]) else integer(0)
  list(flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay)
}
wros_record_fields <- list(
  list(name = "force_x", num = 0L, idx = 0L, off = 5L, w = 4L, big = FALSE, sample = c(0L, 0L, 32L, 192L)),
  list(name = "force_z", num = 2L, idx = 0L, off = 13L, w = 4L, big = FALSE, sample = c(0L, 0L, 4L, 65L)),
  list(name = "moment_z", num = 5L, idx = 0L, off = 25L, w = 4L, big = FALSE, sample = c(0L, 0L, 0L, 190L)),
  list(name = "fs_type", num = 6L, idx = 0L, off = 29L, w = 4L, big = FALSE, sample = c(2L, 0L, 0L, 0L))
)

wros_sample_observation <- function() {
  rec <- list()
  for (f in wros_record_fields) rec[[f$name]] <- f$sample
  rec
}

wros_decode_observation <- function(data) {
  if (is.null(data)) return(NULL)
  n <- length(data)
  rec <- list()
  attr(rec, "wire") <- as.integer(data)
  for (f in wros_record_fields) {
    loc <- new.env(parent = emptyenv())
    v <- wros_project_bytes(data, n, 1L, f$num, f$idx, loc)
    if (is.null(v)) return(NULL)
    rec[[f$name]] <- v
    attr(rec, "positions")[[f$name]] <- as.list(loc)
  }
  rec
}

wros_encode_observation <- function(rec) {
  if (!is.list(rec)) return(NULL)
  out <- attr(rec, "wire"); if (is.null(out)) out <- as.integer(wros_sample_frame)
  for (f in wros_record_fields) {
    v <- rec[[f$name]]
    if (is.null(v) || length(v) != f$w) return(NULL)
    loc <- attr(rec, "positions")[[f$name]]; if (is.null(loc)) loc <- f
    for (k in seq_len(f$w)) {
      si <- if (loc$big) (f$w - k + 1L) else k
      out[loc$off + k - 1L] <- as.integer(v[si])
    }
  }
  out
}

wros_encode_command_envelope <- function(seq, payload) {
  if (!.wros_plat_is_u64(seq) || (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L))) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  out <- integer(8L + plen)
  s <- as.numeric(seq)
  for (i in 1:8) {
    out[i] <- as.integer(s %% 256)
    s <- floor(s / 256)
  }
  if (plen > 0L) out[9:(8L + plen)] <- as.integer(payload)
  out
}

wros_decode_feedback_envelope <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 8L)) return(NULL)
  seq <- 0
  mul <- 1
  for (i in 1:8) {
    seq <- seq + as.numeric(frame[i]) * mul
    mul <- mul * 256
  }
  payload <- if (length(frame) > 8L) as.integer(frame[9:length(frame)]) else integer(0)
  list(sequence = seq, payload = payload)
}

wros_robot_client <- function(memory_index = 0L, capability = 0, transport = NULL) {
  list(
    memory_index = memory_index,
    capability = capability,
    version = function() {
      if (!is.null(transport)) transport("fanuc.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("fanuc.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("fanuc.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("fanuc.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("fanuc.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("fanuc.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("fanuc.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("fanuc.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fanuc.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fanuc.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("fanuc.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 6L
wros_domain_control_hz <- 125L
wros_domain_enums <- list(
  FANUC_RMI_CONNECT = 1L, FANUC_RMI_INIT = 2L, FANUC_STREAM_START = 1L, FANUC_STREAM_STOP = 2L, FANUC_MOTION_JOINT = 0L, FANUC_MOTION_CARTESIAN = 1L, FANUC_DO_ON = 1L, FANUC_SAFETY_NORMAL = 0L
)
wros_write_i32_le <- function(v) {
  u <- as.numeric(v); if (u < 0) u <- u + 4294967296
  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))
}
wros_read_i32_le <- function(b, off) {
  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216
  if (u >= 2147483648) u <- u - 4294967296
  as.integer(u)
}
wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi
wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L
wros_fanuc_rmi_mode_cmd_sample <- function() list(rmi_op_code = 2L, stream_mode_bit = 1L, motion_group_idx = 1L, speed_override_pct = 60L, seq_sync_id = 100L)
wros_fanuc_rmi_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$rmi_op_code, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$stream_mode_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$motion_group_idx, 1L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$speed_override_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$seq_sync_id, 1L, 999999L)) return(FALSE)
  TRUE
}
wros_fanuc_rmi_mode_cmd_encode <- function(r) {
  if (!wros_fanuc_rmi_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994561), wros_write_i32_le(r$rmi_op_code), wros_write_i32_le(r$stream_mode_bit), wros_write_i32_le(r$motion_group_idx), wros_write_i32_le(r$speed_override_pct), wros_write_i32_le(r$seq_sync_id))
}
wros_fanuc_rmi_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994561L) return(NULL)
  r <- list(rmi_op_code = wros_read_i32_le(b, 5L), stream_mode_bit = wros_read_i32_le(b, 9L), motion_group_idx = wros_read_i32_le(b, 13L), speed_override_pct = wros_read_i32_le(b, 17L), seq_sync_id = wros_read_i32_le(b, 21L))
  if (wros_fanuc_rmi_mode_cmd_validate(r)) r else NULL
}
FanucRmiModeCmd <- list(sample = wros_fanuc_rmi_mode_cmd_sample, validate = wros_fanuc_rmi_mode_cmd_validate, encode = wros_fanuc_rmi_mode_cmd_encode, decode = wros_fanuc_rmi_mode_cmd_decode)
wros_fanuc_stream_joint_cmd_sample <- function() list(coord_select_code = 0L, axis_index = 1L, joint_cmd_mdeg = 25000L, io_type_code = 0L, last_packet_flag = 0L)
wros_fanuc_stream_joint_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$coord_select_code, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$axis_index, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$joint_cmd_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$io_type_code, 0L, 4L)) return(FALSE)
  if (!wros_is_int_in(r$last_packet_flag, 0L, 1L)) return(FALSE)
  TRUE
}
wros_fanuc_stream_joint_cmd_encode <- function(r) {
  if (!wros_fanuc_stream_joint_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994562), wros_write_i32_le(r$coord_select_code), wros_write_i32_le(r$axis_index), wros_write_i32_le(r$joint_cmd_mdeg), wros_write_i32_le(r$io_type_code), wros_write_i32_le(r$last_packet_flag))
}
wros_fanuc_stream_joint_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994562L) return(NULL)
  r <- list(coord_select_code = wros_read_i32_le(b, 5L), axis_index = wros_read_i32_le(b, 9L), joint_cmd_mdeg = wros_read_i32_le(b, 13L), io_type_code = wros_read_i32_le(b, 17L), last_packet_flag = wros_read_i32_le(b, 21L))
  if (wros_fanuc_stream_joint_cmd_validate(r)) r else NULL
}
FanucStreamJointCmd <- list(sample = wros_fanuc_stream_joint_cmd_sample, validate = wros_fanuc_stream_joint_cmd_validate, encode = wros_fanuc_stream_joint_cmd_encode, decode = wros_fanuc_stream_joint_cmd_decode)
wros_fanuc_tool_io_reg_cmd_sample <- function() list(reg_kind_code = 1L, port_index = 10L, reg_int_val = 250L, do_bit_val = 1L, group_mask = 1L)
wros_fanuc_tool_io_reg_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$reg_kind_code, 0L, 3L)) return(FALSE)
  if (!wros_is_int_in(r$port_index, 1L, 512L)) return(FALSE)
  if (!wros_is_int_in(r$reg_int_val, -100000L, 100000L)) return(FALSE)
  if (!wros_is_int_in(r$do_bit_val, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$group_mask, 1L, 15L)) return(FALSE)
  TRUE
}
wros_fanuc_tool_io_reg_cmd_encode <- function(r) {
  if (!wros_fanuc_tool_io_reg_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994563), wros_write_i32_le(r$reg_kind_code), wros_write_i32_le(r$port_index), wros_write_i32_le(r$reg_int_val), wros_write_i32_le(r$do_bit_val), wros_write_i32_le(r$group_mask))
}
wros_fanuc_tool_io_reg_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994563L) return(NULL)
  r <- list(reg_kind_code = wros_read_i32_le(b, 5L), port_index = wros_read_i32_le(b, 9L), reg_int_val = wros_read_i32_le(b, 13L), do_bit_val = wros_read_i32_le(b, 17L), group_mask = wros_read_i32_le(b, 21L))
  if (wros_fanuc_tool_io_reg_cmd_validate(r)) r else NULL
}
FanucToolIoRegCmd <- list(sample = wros_fanuc_tool_io_reg_cmd_sample, validate = wros_fanuc_tool_io_reg_cmd_validate, encode = wros_fanuc_tool_io_reg_cmd_encode, decode = wros_fanuc_tool_io_reg_cmd_decode)
wros_fanuc_stream_status_telemetry_sample <- function() list(stream_status_code = 1L, servo_ready_bit = 1L, meas_force_mn = 4200L, meas_joint_mdeg = 24980L, fault_code = 0L)
wros_fanuc_stream_status_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$stream_status_code, 0L, 8L)) return(FALSE)
  if (!wros_is_int_in(r$servo_ready_bit, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$meas_force_mn, -500000L, 500000L)) return(FALSE)
  if (!wros_is_int_in(r$meas_joint_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$fault_code, 0L, 99999L)) return(FALSE)
  TRUE
}
wros_fanuc_stream_status_telemetry_encode <- function(r) {
  if (!wros_fanuc_stream_status_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464994564), wros_write_i32_le(r$stream_status_code), wros_write_i32_le(r$servo_ready_bit), wros_write_i32_le(r$meas_force_mn), wros_write_i32_le(r$meas_joint_mdeg), wros_write_i32_le(r$fault_code))
}
wros_fanuc_stream_status_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464994564L) return(NULL)
  r <- list(stream_status_code = wros_read_i32_le(b, 5L), servo_ready_bit = wros_read_i32_le(b, 9L), meas_force_mn = wros_read_i32_le(b, 13L), meas_joint_mdeg = wros_read_i32_le(b, 17L), fault_code = wros_read_i32_le(b, 21L))
  if (wros_fanuc_stream_status_telemetry_validate(r)) r else NULL
}
FanucStreamStatusTelemetry <- list(sample = wros_fanuc_stream_status_telemetry_sample, validate = wros_fanuc_stream_status_telemetry_validate, encode = wros_fanuc_stream_status_telemetry_encode, decode = wros_fanuc_stream_status_telemetry_decode)
wros_new_fanuc_rmi_controller_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$initialize_rmi_and_start_stream <- function(cmd) {
    w <- wros_fanuc_rmi_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FanucRmiControllerClient <- wros_new_fanuc_rmi_controller_client
wros_new_fanuc_stream_motion_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_stream_joint_command <- function(cmd) {
    w <- wros_fanuc_stream_joint_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FanucStreamMotionClient <- wros_new_fanuc_stream_motion_client
wros_new_fanuc_tool_io_register_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$write_register_or_dout <- function(cmd) {
    w <- wros_fanuc_tool_io_reg_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
FanucToolIoRegisterClient <- wros_new_fanuc_tool_io_register_client
wros_new_fanuc_stream_status_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$read_force_and_stream_status <- function(cmd) {
    w <- wros_fanuc_stream_status_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
FanucStreamStatusClient <- wros_new_fanuc_stream_status_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 6L
wros_mujoco_nv <- 6L
wros_mujoco_nu <- 6L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,',
  ',rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,'
)
wros_native_group_chunks <- c(
  ',fanuc_stream,'
)
.wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
.wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
wros_has_native_method <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_method_env, inherits = FALSE)
}
wros_has_native_group <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_group_env, inherits = FALSE)
}
wros_mujoco_submit_template_288 <- c(
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  8L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 19L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 112L, 111L, 115L, 105L, 116L,
  105L, 111L, 110L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 36L, 174L, 149L, 136L, 66L,
  81L, 32L, 232L, 249L, 128L, 106L, 124L, 177L, 103L, 119L, 153L, 177L, 76L, 231L, 217L, 21L,
  232L, 47L, 195L, 59L, 126L, 246L, 177L, 105L, 126L, 188L, 196L, 25L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 114L, 97L,
  100L, 105L, 97L, 110L, 46L, 108L, 111L, 103L, 105L, 99L, 97L, 108L, 32L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 221L, 100L, 142L, 193L, 224L, 11L, 176L, 172L, 99L, 68L, 14L, 33L,
  34L, 201L, 227L, 220L, 155L, 233L, 230L, 53L, 255L, 59L, 178L, 247L, 124L, 138L, 69L, 58L,
  32L, 4L, 170L, 36L, 16L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 115L, 105L, 109L, 117L,
  108L, 97L, 116L, 105L, 111L, 110L, 46L, 106L, 111L, 105L, 110L, 116L, 4L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 108L, 101L, 54L, 52L, 8L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L
)
wros_write_u64_le_into <- function(out, off1, v) {
  cur <- as.numeric(v)
  for (i in 0:7) {
    b <- cur %% 256
    out[off1 + i] <- as.integer(b)
    cur <- floor((cur - b) / 256)
  }
  out
}
wros_read_u64_le <- function(b, off1) {
  r <- 0; p <- 1
  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }
  r
}
wros_mrad_f64_le_bytes <- function(angle_mrad) {
  a <- as.numeric(angle_mrad)
  if (a == 0) return(rep(0L, 8L))
  sign <- if (a < 0) 1 else 0
  n <- abs(a); d <- 1000; e <- 0
  while (n >= d * 2) { d <- d * 2; e <- e + 1 }
  while (n < d) { n <- n * 2; e <- e - 1 }
  n <- n - d
  hi20 <- 0; mid16 <- 0; lo16 <- 0
  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }
  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {
    lo16 <- lo16 + 1
    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }
  }
  hi20_hi4 <- floor(hi20 / 65536)
  b45 <- hi20 %% 65536
  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))
}
wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991
wros_is_bytes_min <- function(b, min_len) {
  if (length(b) < min_len) return(FALSE)
  if (is.raw(b)) return(TRUE)
  if (!is.numeric(b) || is.logical(b)) return(FALSE)
  xs <- b[seq_len(min_len)]
  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)
}
wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)
wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {
  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)
  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)
  q <- trunc(num / 1000)
  if (q > 1000) return(1000L)
  if (q < -1000) return(-1000L)
  as.integer(q)
}
wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {
  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)
  out <- wros_mujoco_submit_template_288
  out <- wros_write_u64_le_into(out, 1L, seq)
  out <- wros_write_u64_le_into(out, 9L, deadline_ns)
  out <- wros_write_u64_le_into(out, 33L, seq)
  fb <- wros_mrad_f64_le_bytes(angle_mrad)
  out[257L:264L] <- fb
  out <- wros_write_u64_le_into(out, 281L, deadline_ns)
  out
}
wros_mujoco_decode_driver_result <- function(frame) {
  if (!wros_is_bytes_min(frame, 24L)) return(NULL)
  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))
}
