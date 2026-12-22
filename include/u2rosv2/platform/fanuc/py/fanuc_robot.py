"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for fanuc."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import fanuc_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fanuc.v1"
DEFAULT_VERSION = 132352
DEFAULT_PROFILE_ID = 1130163310
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 28
WIRE_TYPE_COUNT = 151
OFFICIAL_RECORD_COUNT = 151
OFFICIAL_CONSTANT_COUNT = 102
ROUTE_COUNT = 1274
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 449
COMMAND_ROUTE_COUNT = 825
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 65
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 32, 192, 0, 0, 0, 0, 0, 0, 4, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 2, 0, 0, 0])

class Profiles:
    PROFILE_GROOVY_0_1_0 = 2064046720
    PROFILE_HUMBLE_1_0_0 = 2366703953
    PROFILE_HUMBLE_1_0_1 = 2349926334
    PROFILE_HUMBLE_1_0_2 = 2333148715
    PROFILE_HUMBLE_1_0_3 = 2316371096
    PROFILE_HUMBLE_1_0_4 = 2433814429
    PROFILE_HUMBLE_1_1_0 = 640984170
    PROFILE_HUMBLE_1_1_1 = 657761789
    PROFILE_HUMBLE_1_2_0 = 3793898267
    PROFILE_HUMBLE_1_2_1 = 3777120648
    PROFILE_HUMBLE_1_2_2 = 3827453505
    PROFILE_HUMBLE_1_2_3 = 3810675886
    PROFILE_HUMBLE_1_3_0 = 2068178484
    PROFILE_HUMBLE_1_4_0 = 1633839325
    PROFILE_HUMBLE_1_5_0 = 1508325206
    PROFILE_HUMBLE_1_6_0 = 3066256519
    PROFILE_HUMBLE_1_7_0 = 2956307872
    PROFILE_HYDRO_0_3_2 = 835905910
    PROFILE_INDIGO_0_5_0 = 159277864
    PROFILE_JAZZY_2_0_0 = 1436092777
    PROFILE_JAZZY_2_1_0 = 4005340290
    PROFILE_JAZZY_2_2_0 = 2878852563
    PROFILE_JAZZY_2_3_0 = 3290222252
    PROFILE_JAZZY_2_4_0 = 708451029
    PROFILE_JAZZY_2_5_0 = 1130163310
    PROFILE_KINETIC_0_5_1 = 2777073044
    PROFILE_MELODIC_0_5_1 = 2169937686
    PROFILE_NOETIC_0_6_0 = 1779330961

class WireTypes:
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD = 7549850
    WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET = 4217298
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE = 76365647
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE = 91557056
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE = 98146261
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644
    WIRE_TYPE_STD_MSGS_MSG_INT32 = 122833988
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST = 128706345
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST = 188206925
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE = 203924403
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET = 309950424
    WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR = 327343621
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET = 360963097
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE = 364947643
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST = 468073363
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST = 510452556
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST = 555678950
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST = 597069742
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST = 597920491
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE = 610618826
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE = 629255185
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE = 629370855
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE = 657640201
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST = 694009218
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT = 726096617
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE = 759866790
    WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE = 828454894
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846
    WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS = 874311890
    WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST = 881556581
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE = 950062172
    WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS = 1010178396
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST = 1059825103
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE = 1146895861
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST = 1218254545
    WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET = 1218665202
    WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM = 1258377254
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE = 1393132770
    WIRE_TYPE_FANUC_MSGS_MSG_IOCMD = 1454616436
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE = 1466235283
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST = 1480773790
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST = 1489170575
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE = 1491160425
    WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST = 1600041227
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE = 1699882006
    WIRE_TYPE_RMI_MSGS_MSG_JOINT = 1711735479
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE = 1728292410
    WIRE_TYPE_FANUC_MSGS_MSG_NUMREG = 1748400066
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE = 1772975811
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS = 1776930149
    WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO = 1798212948
    WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST = 1819070637
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET = 1831910208
    WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST = 1904241964
    WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE = 1970869057
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE = 1992671492
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE = 2054636750
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST = 2066363106
    WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST = 2076120976
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193
    WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE = 2148974604
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265
    WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS = 2192752418
    WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET = 2193604909
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST = 2215336735
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST = 2216444508
    WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST = 2220681192
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202
    WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST = 2320868730
    WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST = 2372619850
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST = 2419850257
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE = 2427441892
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880
    WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING = 2498559081
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE = 2561557520
    WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE = 2623665687
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE = 2662755642
    WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE = 2692536560
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE = 2726697022
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST = 2738983420
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE = 2750721497
    WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST = 2790603592
    WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE = 2796348693
    WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST = 2802089958
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST = 2821907503
    WIRE_TYPE_RMI_MSGS_MSG_COMMAND = 2832082930
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576
    WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE = 2891020581
    WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN = 2917943325
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET = 2918260762
    WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE = 2926392392
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE = 2969017396
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE = 2982272796
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE = 3013927690
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO = 3018025292
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE = 3035031639
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352
    WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET = 3181249567
    WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE = 3206014239
    WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE = 3258959983
    WIRE_TYPE_FANUC_MSGS_MSG_FRAME = 3415778373
    WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE = 3450461199
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET = 3467115303
    WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET = 3473914469
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368
    WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST = 3513960664
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST = 3524519714
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION = 3581477712
    WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE = 3584878322
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674
    WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE = 3622615904
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015
    WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST = 3685928272
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST = 3840958099
    WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS = 3864657474
    WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST = 3964687389
    WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG = 3987074524
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049
    WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST = 4022790034
    WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE = 4033752129
    WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST = 4063221494
    WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD = 4066166876
    WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST = 4077657142
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
    WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST = 4130791273
    WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET = 4133314337
    WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE = 4226210830
    WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET = 4271244445

class OfficialConstants:
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
    CONST_FANUC_MSGS_MSG_IOTYPE_AI = "AI"
    CONST_FANUC_MSGS_MSG_IOTYPE_AO = "AO"
    CONST_FANUC_MSGS_MSG_IOTYPE_DI = "DI"
    CONST_FANUC_MSGS_MSG_IOTYPE_DO = "DO"
    CONST_FANUC_MSGS_MSG_IOTYPE_F = "F"
    CONST_FANUC_MSGS_MSG_IOTYPE_GI = "GI"
    CONST_FANUC_MSGS_MSG_IOTYPE_GO = "GO"
    CONST_FANUC_MSGS_MSG_IOTYPE_M = "M"
    CONST_FANUC_MSGS_MSG_IOTYPE_RI = "RI"
    CONST_FANUC_MSGS_MSG_IOTYPE_RO = "RO"
    CONST_FANUC_MSGS_MSG_IOTYPE_SI = "SI"
    CONST_FANUC_MSGS_MSG_IOTYPE_SO = "SO"
    CONST_FANUC_MSGS_MSG_IOTYPE_UI = "UI"
    CONST_FANUC_MSGS_MSG_IOTYPE_UO = "UO"
    CONST_FANUC_MSGS_MSG_IOTYPE_WI = "WI"
    CONST_FANUC_MSGS_MSG_IOTYPE_WO = "WO"
    CONST_FANUC_MSGS_MSG_IOTYPE_WSI = "WSI"
    CONST_FANUC_MSGS_MSG_IOTYPE_WSO = "WSO"
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL = 3
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP = 4
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE = 0
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE = 1
    CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP = 2
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START = 1
    CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP = 0
    CONST_RMI_MSGS_MSG_CALLPARAM_AR = "AR"
    CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT = "FLOAT"
    CONST_RMI_MSGS_MSG_CALLPARAM_INT = "INT"
    CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER = "INT"
    CONST_RMI_MSGS_MSG_CALLPARAM_P = "P"
    CONST_RMI_MSGS_MSG_CALLPARAM_PR = "PR"
    CONST_RMI_MSGS_MSG_CALLPARAM_R = "R"
    CONST_RMI_MSGS_MSG_CALLPARAM_SR = "SR"
    CONST_RMI_MSGS_MSG_CALLPARAM_STR = "String"
    CONST_RMI_MSGS_MSG_CALLPARAM_STRING = "String"
    CONST_RMI_MSGS_MSG_COMMAND_ABORT = "ABORT"
    CONST_RMI_MSGS_MSG_COMMAND_INIT = "INITIALIZE"
    CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE = "INITIALIZE"
    CONST_RMI_MSGS_MSG_COMMAND_PAUSE = "PAUSE"
    CONST_RMI_MSGS_MSG_COMMAND_RESUME = "RESUME"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN = "MSPIDN"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP = "MSPIUP"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN = "PSPIDN"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP = "PSPIUP"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN = "ZERODN"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP = "ZEROUP"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF = "OFF"
    CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON = "ON"
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB = "DB"
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA = "TA"
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB = "TB"
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO = 1
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT = 1
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO = 2
    CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT = 2
    CONST_RMI_MSGS_MSG_MOTIONTYPE_C = "C"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR = "C"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_J = "J"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT = "J"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_L = "L"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR = "L"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_S = "S"
    CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE = "S"
    CONST_RMI_MSGS_MSG_REPRESENTATION_C = "CARTESIAN"
    CONST_RMI_MSGS_MSG_REPRESENTATION_CART = "CARTESIAN"
    CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN = "CARTESIAN"
    CONST_RMI_MSGS_MSG_REPRESENTATION_J = "JOINT"
    CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT = "JOINT"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN = "InchMin"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC = "mmSec"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC = "mSec"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT = "Percent"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE = "Percent"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC = "Time"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS = "Time"
    CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME = "Time"
    CONST_RMI_MSGS_MSG_TERMTYPE_CD = "CD"
    CONST_RMI_MSGS_MSG_TERMTYPE_CNT = "CNT"
    CONST_RMI_MSGS_MSG_TERMTYPE_CR = "CR"
    CONST_RMI_MSGS_MSG_TERMTYPE_FINE = "FINE"

OFFICIAL_RECORDS = (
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
ROUTES = (
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status", "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io",
    "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg", "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command",
    "/stop_motion", "/joint_path_command", "/joint_trajectory_action/cancel", "/joint_trajectory_action/goal"
)
FEEDBACK_ROUTES = (
    "/feedback_states", "/joint_states", "/joint_trajectory_action/feedback", "/joint_trajectory_action/result",
    "/joint_trajectory_action/status", "/robot_status"
)
COMMAND_ROUTES = (
    "/fanuc_gpio_controller/get_analog_io", "/fanuc_gpio_controller/get_bool_io", "/fanuc_gpio_controller/get_group_io", "/fanuc_gpio_controller/get_num_reg",
    "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result", "/joint_path_command", "/stop_motion", "/joint_trajectory_action/cancel",
    "/joint_trajectory_action/goal"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((0, 0, _obs._S_force_x_LE, _obs._S_force_x_BE, False), (2, 0, _obs._S_force_z_LE, _obs._S_force_z_BE, False), (5, 0, _obs._S_moment_z_LE, _obs._S_moment_z_BE, False), (6, 0, _obs._S_fs_type_LE, _obs._S_fs_type_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<f')
_ENC_ST_3 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, force_x=-2.5, force_z=8.25, moment_z=-0.125, fs_type=2):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.force_x = force_x
        self.force_z = force_z
        self.moment_z = moment_z
        self.fs_type = fs_type

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.force_x = vals[0]
        rec.force_z = vals[1]
        rec.moment_z = vals[2]
        rec.fs_type = vals[3]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (4, False)
        _ENC_ST_0.pack_into(buf, pos, self.force_x)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (12, False)
        _ENC_ST_1.pack_into(buf, pos, self.force_z)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (24, False)
        _ENC_ST_2.pack_into(buf, pos, self.moment_z)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[3] if self._positions else (28, False)
        _ENC_ST_3.pack_into(buf, pos, self.fs_type)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('fanuc.wire.encode', 'fanuc.wire.decode', 'fanuc.feedback.submit', 'fanuc.feedback.take', 'fanuc.command.submit', 'fanuc.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("fanuc.version")
    def profile(self): return _raw("fanuc.profile")

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("fanuc.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("fanuc.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("fanuc.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("fanuc.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("fanuc.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("fanuc.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 6
DOMAIN_CONTROL_HZ = 125
class DomainEnums:
    FANUC_RMI_CONNECT = 1
    FANUC_RMI_INIT = 2
    FANUC_STREAM_START = 1
    FANUC_STREAM_STOP = 2
    FANUC_MOTION_JOINT = 0
    FANUC_MOTION_CARTESIAN = 1
    FANUC_DO_ON = 1
    FANUC_SAFETY_NORMAL = 0

class FanucRmiModeCmd:
    MAGIC = 1464994561
    WIRE_BYTES = 24
    def __init__(self, rmi_op_code=2, stream_mode_bit=1, motion_group_idx=1, speed_override_pct=60, seq_sync_id=100):
        self.rmi_op_code = rmi_op_code
        self.stream_mode_bit = stream_mode_bit
        self.motion_group_idx = motion_group_idx
        self.speed_override_pct = speed_override_pct
        self.seq_sync_id = seq_sync_id
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.rmi_op_code, int) and not isinstance(self.rmi_op_code, bool) and 0 <= self.rmi_op_code <= 5 and isinstance(self.stream_mode_bit, int) and not isinstance(self.stream_mode_bit, bool) and 0 <= self.stream_mode_bit <= 1 and isinstance(self.motion_group_idx, int) and not isinstance(self.motion_group_idx, bool) and 1 <= self.motion_group_idx <= 4 and isinstance(self.speed_override_pct, int) and not isinstance(self.speed_override_pct, bool) and 1 <= self.speed_override_pct <= 100 and isinstance(self.seq_sync_id, int) and not isinstance(self.seq_sync_id, bool) and 1 <= self.seq_sync_id <= 999999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.rmi_op_code, self.stream_mode_bit, self.motion_group_idx, self.speed_override_pct, self.seq_sync_id)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(rmi_op_code=v0, stream_mode_bit=v1, motion_group_idx=v2, speed_override_pct=v3, seq_sync_id=v4)
        return r if r.validate() else None

class FanucStreamJointCmd:
    MAGIC = 1464994562
    WIRE_BYTES = 24
    def __init__(self, coord_select_code=0, axis_index=1, joint_cmd_mdeg=25000, io_type_code=0, last_packet_flag=0):
        self.coord_select_code = coord_select_code
        self.axis_index = axis_index
        self.joint_cmd_mdeg = joint_cmd_mdeg
        self.io_type_code = io_type_code
        self.last_packet_flag = last_packet_flag
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.coord_select_code, int) and not isinstance(self.coord_select_code, bool) and 0 <= self.coord_select_code <= 1 and isinstance(self.axis_index, int) and not isinstance(self.axis_index, bool) and 0 <= self.axis_index <= 5 and isinstance(self.joint_cmd_mdeg, int) and not isinstance(self.joint_cmd_mdeg, bool) and -360000 <= self.joint_cmd_mdeg <= 360000 and isinstance(self.io_type_code, int) and not isinstance(self.io_type_code, bool) and 0 <= self.io_type_code <= 4 and isinstance(self.last_packet_flag, int) and not isinstance(self.last_packet_flag, bool) and 0 <= self.last_packet_flag <= 1)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.coord_select_code, self.axis_index, self.joint_cmd_mdeg, self.io_type_code, self.last_packet_flag)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(coord_select_code=v0, axis_index=v1, joint_cmd_mdeg=v2, io_type_code=v3, last_packet_flag=v4)
        return r if r.validate() else None

class FanucToolIoRegCmd:
    MAGIC = 1464994563
    WIRE_BYTES = 24
    def __init__(self, reg_kind_code=1, port_index=10, reg_int_val=250, do_bit_val=1, group_mask=1):
        self.reg_kind_code = reg_kind_code
        self.port_index = port_index
        self.reg_int_val = reg_int_val
        self.do_bit_val = do_bit_val
        self.group_mask = group_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.reg_kind_code, int) and not isinstance(self.reg_kind_code, bool) and 0 <= self.reg_kind_code <= 3 and isinstance(self.port_index, int) and not isinstance(self.port_index, bool) and 1 <= self.port_index <= 512 and isinstance(self.reg_int_val, int) and not isinstance(self.reg_int_val, bool) and -100000 <= self.reg_int_val <= 100000 and isinstance(self.do_bit_val, int) and not isinstance(self.do_bit_val, bool) and 0 <= self.do_bit_val <= 1 and isinstance(self.group_mask, int) and not isinstance(self.group_mask, bool) and 1 <= self.group_mask <= 15)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.reg_kind_code, self.port_index, self.reg_int_val, self.do_bit_val, self.group_mask)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(reg_kind_code=v0, port_index=v1, reg_int_val=v2, do_bit_val=v3, group_mask=v4)
        return r if r.validate() else None

class FanucStreamStatusTelemetry:
    MAGIC = 1464994564
    WIRE_BYTES = 24
    def __init__(self, stream_status_code=1, servo_ready_bit=1, meas_force_mn=4200, meas_joint_mdeg=24980, fault_code=0):
        self.stream_status_code = stream_status_code
        self.servo_ready_bit = servo_ready_bit
        self.meas_force_mn = meas_force_mn
        self.meas_joint_mdeg = meas_joint_mdeg
        self.fault_code = fault_code
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.stream_status_code, int) and not isinstance(self.stream_status_code, bool) and 0 <= self.stream_status_code <= 8 and isinstance(self.servo_ready_bit, int) and not isinstance(self.servo_ready_bit, bool) and 0 <= self.servo_ready_bit <= 1 and isinstance(self.meas_force_mn, int) and not isinstance(self.meas_force_mn, bool) and -500000 <= self.meas_force_mn <= 500000 and isinstance(self.meas_joint_mdeg, int) and not isinstance(self.meas_joint_mdeg, bool) and -360000 <= self.meas_joint_mdeg <= 360000 and isinstance(self.fault_code, int) and not isinstance(self.fault_code, bool) and 0 <= self.fault_code <= 99999)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.stream_status_code, self.servo_ready_bit, self.meas_force_mn, self.meas_joint_mdeg, self.fault_code)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(stream_status_code=v0, servo_ready_bit=v1, meas_force_mn=v2, meas_joint_mdeg=v3, fault_code=v4)
        return r if r.validate() else None

class FanucRmiControllerClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def initialize_rmi_and_start_stream(self, cmd, *, capacity=256):
        if not isinstance(cmd, FanucRmiModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FanucStreamMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_stream_joint_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, FanucStreamJointCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FanucToolIoRegisterClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def write_register_or_dout(self, cmd, *, capacity=256):
        if not isinstance(cmd, FanucToolIoRegCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FanucStreamStatusClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def read_force_and_stream_status(self, cmd, *, capacity=256):
        if not isinstance(cmd, FanucStreamStatusTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 6
MUJOCO_NV = 6
MUJOCO_NU = 6
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,",
    ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,",
]
_NATIVE_GROUP_CHUNKS = [
    ",fanuc_stream,",
]
_NATIVE_METHOD_SET = frozenset(k for ch in _NATIVE_METHOD_CHUNKS for k in ch.split(',') if k)
def has_native_method(name):
    return isinstance(name, str) and name in _NATIVE_METHOD_SET
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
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
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
