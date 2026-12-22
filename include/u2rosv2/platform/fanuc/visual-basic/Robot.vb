Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(3) As Integer
    Public ForceX As Single
    Public ForceZ As Single
    Public MomentZ As Single
    Public FsType As UInteger
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.fanuc.v1"
    Public Const DefaultVersion As UInteger = 132352UI
    Public Const DefaultProfileId As UInteger = 1130163310UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 28
    Public Const WireTypeCount As Integer = 151
    Public Const OfficialRecordCount As Integer = 151
    Public Const OfficialConstantCount As Integer = 102
    Public Const RouteCount As Integer = 1274
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 449
    Public Const CommandRouteCount As Integer = 825
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 65
    Public Const PROFILE_GROOVY_0_1_0 As UInteger = 2064046720UI
    Public Const PROFILE_HUMBLE_1_0_0 As UInteger = 2366703953UI
    Public Const PROFILE_HUMBLE_1_0_1 As UInteger = 2349926334UI
    Public Const PROFILE_HUMBLE_1_0_2 As UInteger = 2333148715UI
    Public Const PROFILE_HUMBLE_1_0_3 As UInteger = 2316371096UI
    Public Const PROFILE_HUMBLE_1_0_4 As UInteger = 2433814429UI
    Public Const PROFILE_HUMBLE_1_1_0 As UInteger = 640984170UI
    Public Const PROFILE_HUMBLE_1_1_1 As UInteger = 657761789UI
    Public Const PROFILE_HUMBLE_1_2_0 As UInteger = 3793898267UI
    Public Const PROFILE_HUMBLE_1_2_1 As UInteger = 3777120648UI
    Public Const PROFILE_HUMBLE_1_2_2 As UInteger = 3827453505UI
    Public Const PROFILE_HUMBLE_1_2_3 As UInteger = 3810675886UI
    Public Const PROFILE_HUMBLE_1_3_0 As UInteger = 2068178484UI
    Public Const PROFILE_HUMBLE_1_4_0 As UInteger = 1633839325UI
    Public Const PROFILE_HUMBLE_1_5_0 As UInteger = 1508325206UI
    Public Const PROFILE_HUMBLE_1_6_0 As UInteger = 3066256519UI
    Public Const PROFILE_HUMBLE_1_7_0 As UInteger = 2956307872UI
    Public Const PROFILE_HYDRO_0_3_2 As UInteger = 835905910UI
    Public Const PROFILE_INDIGO_0_5_0 As UInteger = 159277864UI
    Public Const PROFILE_JAZZY_2_0_0 As UInteger = 1436092777UI
    Public Const PROFILE_JAZZY_2_1_0 As UInteger = 4005340290UI
    Public Const PROFILE_JAZZY_2_2_0 As UInteger = 2878852563UI
    Public Const PROFILE_JAZZY_2_3_0 As UInteger = 3290222252UI
    Public Const PROFILE_JAZZY_2_4_0 As UInteger = 708451029UI
    Public Const PROFILE_JAZZY_2_5_0 As UInteger = 1130163310UI
    Public Const PROFILE_KINETIC_0_5_1 As UInteger = 2777073044UI
    Public Const PROFILE_MELODIC_0_5_1 As UInteger = 2169937686UI
    Public Const PROFILE_NOETIC_0_6_0 As UInteger = 1779330961UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD As UInteger = 7549850UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET As UInteger = 4217298UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE As UInteger = 76365647UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE As UInteger = 91557056UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE As UInteger = 98146261UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS As UInteger = 120001644UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_INT32 As UInteger = 122833988UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST As UInteger = 128706345UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST As UInteger = 188206925UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT As UInteger = 190631043UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE As UInteger = 203924403UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET As UInteger = 309950424UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR As UInteger = 327343621UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET As UInteger = 360963097UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE As UInteger = 364947643UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE As UInteger = 444847766UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST As UInteger = 468073363UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST As UInteger = 510452556UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST As UInteger = 555678950UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST As UInteger = 597069742UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST As UInteger = 597920491UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE As UInteger = 610618826UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE As UInteger = 629255185UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE As UInteger = 629370855UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE As UInteger = 657640201UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE As UInteger = 674125851UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST As UInteger = 694009218UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT As UInteger = 726096617UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE As UInteger = 759866790UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE As UInteger = 828454894UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE As UInteger = 856739846UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS As UInteger = 874311890UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST As UInteger = 881556581UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE As UInteger = 950062172UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS As UInteger = 1010178396UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST As UInteger = 1059825103UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST As UInteger = 1082430533UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE As UInteger = 1127843338UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE As UInteger = 1146895861UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST As UInteger = 1218254545UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET As UInteger = 1218665202UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM As UInteger = 1258377254UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY As UInteger = 1303890382UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE As UInteger = 1385888647UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE As UInteger = 1393132770UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_IOCMD As UInteger = 1454616436UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE As UInteger = 1466235283UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY As UInteger = 1468727807UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST As UInteger = 1480773790UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST As UInteger = 1489170575UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE As UInteger = 1491160425UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST As UInteger = 1600041227UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE As UInteger = 1699882006UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_JOINT As UInteger = 1711735479UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE As UInteger = 1728292410UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_NUMREG As UInteger = 1748400066UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE As UInteger = 1772975811UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS As UInteger = 1776930149UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO As UInteger = 1798212948UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST As UInteger = 1819070637UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET As UInteger = 1831910208UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST As UInteger = 1904241964UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE As UInteger = 1970869057UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE As UInteger = 1992671492UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION As UInteger = 2007778622UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE As UInteger = 2054636750UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT As UInteger = 2062206021UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST As UInteger = 2066363106UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST As UInteger = 2076120976UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION As UInteger = 2076999440UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST As UInteger = 2078656193UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE As UInteger = 2148974604UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY As UInteger = 2170580265UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS As UInteger = 2192752418UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET As UInteger = 2193604909UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST As UInteger = 2215336735UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST As UInteger = 2216444508UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST As UInteger = 2220681192UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH As UInteger = 2294980202UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST As UInteger = 2320868730UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST As UInteger = 2372619850UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST As UInteger = 2419850257UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE As UInteger = 2427441892UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST As UInteger = 2478991880UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING As UInteger = 2498559081UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE As UInteger = 2561557520UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE As UInteger = 2623665687UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE As UInteger = 2662755642UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE As UInteger = 2692536560UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL As UInteger = 2709551861UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE As UInteger = 2726697022UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST As UInteger = 2738983420UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE As UInteger = 2750721497UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST As UInteger = 2790603592UI
    Public Const WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE As UInteger = 2793640100UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE As UInteger = 2796348693UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST As UInteger = 2802089958UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE As UInteger = 2818941008UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST As UInteger = 2821907503UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_COMMAND As UInteger = 2832082930UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED As UInteger = 2868157576UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE As UInteger = 2891020581UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN As UInteger = 2917943325UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET As UInteger = 2918260762UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE As UInteger = 2926392392UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE As UInteger = 2969017396UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST As UInteger = 2975255862UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE As UInteger = 2982272796UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE As UInteger = 3013927690UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO As UInteger = 3018025292UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE As UInteger = 3035031639UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT As UInteger = 3073711352UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET As UInteger = 3181249567UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE As UInteger = 3206014239UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE As UInteger = 3258959983UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_FRAME As UInteger = 3415778373UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE As UInteger = 3450461199UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET As UInteger = 3467115303UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET As UInteger = 3473914469UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE As UInteger = 3490289368UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST As UInteger = 3513960664UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST As UInteger = 3524519714UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION As UInteger = 3581477712UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE As UInteger = 3584878322UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO As UInteger = 3610239674UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE As UInteger = 3622615904UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE As UInteger = 3637406015UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST As UInteger = 3685928272UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY As UInteger = 3690838273UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT As UInteger = 3732943991UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST As UInteger = 3840958099UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS As UInteger = 3864657474UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST As UInteger = 3964687389UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG As UInteger = 3987074524UI
    Public Const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID As UInteger = 4013926049UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST As UInteger = 4022790034UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE As UInteger = 4033752129UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST As UInteger = 4063221494UI
    Public Const WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD As UInteger = 4066166876UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST As UInteger = 4077657142UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK As UInteger = 4103457345UI
    Public Const WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST As UInteger = 4130791273UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET As UInteger = 4133314337UI
    Public Const WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE As UInteger = 4226210830UI
    Public Const WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET As UInteger = 4271244445UI
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED As Integer = 6
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED As Integer = 1
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED As Integer = 5
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING As Integer = 3
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING As Integer = 2
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED As Integer = 4
    Public Const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED As Integer = 3
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE As Integer = 0
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED As Integer = 1
    Public Const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID As Integer = 2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED As Integer = -5
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL As Integer = -1
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS As Integer = -2
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP As Integer = -3
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED As Integer = -4
    Public Const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL As Integer = 0
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION As Integer = 5
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION As Integer = 4
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS As Integer = 1
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS As Integer = 2
    Public Const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS As Integer = 3
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_AI As String = "AI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_AO As String = "AO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_DI As String = "DI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_DO As String = "DO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_F As String = "F"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_GI As String = "GI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_GO As String = "GO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_M As String = "M"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_RI As String = "RI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_RO As String = "RO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_SI As String = "SI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_SO As String = "SO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_UI As String = "UI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_UO As String = "UO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_WI As String = "WI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_WO As String = "WO"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_WSI As String = "WSI"
    Public Const CONST_FANUC_MSGS_MSG_IOTYPE_WSO As String = "WSO"
    Public Const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL As Integer = 3
    Public Const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP As Integer = 4
    Public Const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE As Integer = 0
    Public Const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE As Integer = 1
    Public Const CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP As Integer = 2
    Public Const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START As Integer = 1
    Public Const CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP As Integer = 0
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_AR As String = "AR"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT As String = "FLOAT"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_INT As String = "INT"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER As String = "INT"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_P As String = "P"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_PR As String = "PR"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_R As String = "R"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_SR As String = "SR"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_STR As String = "String"
    Public Const CONST_RMI_MSGS_MSG_CALLPARAM_STRING As String = "String"
    Public Const CONST_RMI_MSGS_MSG_COMMAND_ABORT As String = "ABORT"
    Public Const CONST_RMI_MSGS_MSG_COMMAND_INIT As String = "INITIALIZE"
    Public Const CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE As String = "INITIALIZE"
    Public Const CONST_RMI_MSGS_MSG_COMMAND_PAUSE As String = "PAUSE"
    Public Const CONST_RMI_MSGS_MSG_COMMAND_RESUME As String = "RESUME"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN As String = "MSPIDN"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP As String = "MSPIUP"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN As String = "PSPIDN"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP As String = "PSPIUP"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN As String = "ZERODN"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP As String = "ZEROUP"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF As String = "OFF"
    Public Const CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON As String = "ON"
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB As String = "DB"
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA As String = "TA"
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB As String = "TB"
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO As Integer = 1
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT As Integer = 1
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO As Integer = 2
    Public Const CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT As Integer = 2
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_C As String = "C"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR As String = "C"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_J As String = "J"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT As String = "J"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_L As String = "L"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR As String = "L"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_S As String = "S"
    Public Const CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE As String = "S"
    Public Const CONST_RMI_MSGS_MSG_REPRESENTATION_C As String = "CARTESIAN"
    Public Const CONST_RMI_MSGS_MSG_REPRESENTATION_CART As String = "CARTESIAN"
    Public Const CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN As String = "CARTESIAN"
    Public Const CONST_RMI_MSGS_MSG_REPRESENTATION_J As String = "JOINT"
    Public Const CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT As String = "JOINT"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN As String = "InchMin"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC As String = "mmSec"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC As String = "mSec"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT As String = "Percent"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE As String = "Percent"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC As String = "Time"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS As String = "Time"
    Public Const CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME As String = "Time"
    Public Const CONST_RMI_MSGS_MSG_TERMTYPE_CD As String = "CD"
    Public Const CONST_RMI_MSGS_MSG_TERMTYPE_CNT As String = "CNT"
    Public Const CONST_RMI_MSGS_MSG_TERMTYPE_CR As String = "CR"
    Public Const CONST_RMI_MSGS_MSG_TERMTYPE_FINE As String = "FINE"

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,"
            Case 1: Return ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,"
            Case 2: Return ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
            Case Else: Return ""
        End Select
    End Function

    Public Function HasOfficialRecord(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 2
            If OfficialRecordChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function HasRoute(ByVal endpoint As String) As Boolean
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If RouteChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function

    Public Function RouteRole(ByVal endpoint As String) As String
        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return Nothing
        Dim needle As String = "," & endpoint & ","
        For i As Integer = 0 To 0
            If FeedbackRouteChunk(i).Contains(needle) Then Return "feedback"
        Next
        For i As Integer = 0 To 0
            If CommandRouteChunk(i).Contains(needle) Then Return "command"
        Next
        Return Nothing
    End Function

    Public Function AgpPageCount(ByVal totalLen As ULong, ByVal pageCap As UInteger) As ULong
        If totalLen = 0UL OrElse pageCap = 0UI Then Return 0UL
        Dim c As ULong = CULng(pageCap)
        Return (totalLen - 1UL) \ c + 1UL
    End Function

    Public Function RtOpName(ByVal typeId As UInteger) As String
        Return ""
    End Function

    Public Function EncodeAgpPage(ByVal flags As UInteger, ByVal totalLen As ULong, ByVal pageOffset As UInteger, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If CULng(pageOffset) + CULng(plen) > totalLen OrElse dst Is Nothing OrElse dst.Length < 24 + plen Then Return -1
        dst(0) = &H41 : dst(1) = &H47 : dst(2) = &H50 : dst(3) = &H01
        For i As Integer = 0 To 3 : dst(4 + i) = CByte((flags >> (i * 8)) And &HFFUI) : Next
        For i As Integer = 0 To 7 : dst(8 + i) = CByte((totalLen >> (i * 8)) And &HFFUL) : Next
        For i As Integer = 0 To 3 : dst(16 + i) = CByte((pageOffset >> (i * 8)) And &HFFUI) : Next
        Dim plU As UInteger = CUInt(plen)
        For i As Integer = 0 To 3 : dst(20 + i) = CByte((plU >> (i * 8)) And &HFFUI) : Next
        If plen > 0 Then Array.Copy(payload, 0, dst, 24, plen)
        Return 24 + plen
    End Function

    Public Function DecodeAgpPage(ByVal frame As Byte(), ByRef flagsOut As UInteger, ByRef totalLenOut As ULong, ByRef pageOffsetOut As UInteger, ByRef payloadOut As Byte()) As Boolean
        flagsOut = 0UI : totalLenOut = 0UL : pageOffsetOut = 0UI : payloadOut = Nothing
        If frame Is Nothing OrElse frame.Length < 24 OrElse frame(0) <> &H41 OrElse frame(1) <> &H47 OrElse frame(2) <> &H50 OrElse frame(3) <> &H01 Then Return False
        Dim fl As UInteger = 0UI, off As UInteger = 0UI, pl As UInteger = 0UI
        Dim tl As ULong = 0UL
        For i As Integer = 0 To 3 : fl = fl Or (CUInt(frame(4 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 7 : tl = tl Or (CULng(frame(8 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : off = off Or (CUInt(frame(16 + i)) << (i * 8)) : Next
        For i As Integer = 0 To 3 : pl = pl Or (CUInt(frame(20 + i)) << (i * 8)) : Next
        If 24UL + CULng(pl) <> CULng(frame.Length) OrElse CULng(off) + CULng(pl) > tl Then Return False
        If frame.Length = 24 Then
            payloadOut = New Byte() {}
        Else
            ReDim payloadOut(frame.Length - 25)
            Array.Copy(frame, 24, payloadOut, 0, frame.Length - 24)
        End If
        flagsOut = fl : totalLenOut = tl : pageOffsetOut = off
        Return True
    End Function

    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_fanuc_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.ForceX = CSng(-2.5)
        rec.ForceZ = CSng(8.25)
        rec.MomentZ = CSng(-0.125)
        rec.FsType = 2UI
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 0, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.ForceX = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.ForceZ = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 5, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.MomentZ = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 1, 6, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.FsType = BitConverter.ToUInt32(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 4, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.ForceX)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 12, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.ForceZ)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 24, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.MomentZ)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at2, 4)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 28, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.FsType)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 4)
        If baseFrame(1) = 0 Then Array.Reverse(dst, at3, 4)
        Return baseFrame.Length
    End Function

    Public Function EncodeCommandEnvelope(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte()) As Integer
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        If dst Is Nothing OrElse dst.Length < 8 + plen Then Return -1
        Dim sb As Byte() = BitConverter.GetBytes(seq)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        Array.Copy(sb, 0, dst, 0, 8)
        If plen > 0 Then Array.Copy(payload, 0, dst, 8, plen)
        Return 8 + plen
    End Function

    Public Function DecodeFeedbackEnvelope(ByVal frame As Byte(), ByRef seq As ULong, ByRef payload As Byte()) As Boolean
        seq = 0UL : payload = Nothing
        If frame Is Nothing OrElse frame.Length < 8 Then Return False
        Dim sb(7) As Byte
        Array.Copy(frame, 0, sb, 0, 8)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)
        seq = BitConverter.ToUInt64(sb, 0)
        If frame.Length = 8 Then
            payload = New Byte() {}
        Else
            ReDim payload(frame.Length - 9)
            Array.Copy(frame, 8, payload, 0, frame.Length - 8)
        End If
        Return True
    End Function

    Public Function PtrToU64(ByVal p As IntPtr) As ULong
        Return BitConverter.ToUInt64(BitConverter.GetBytes(p.ToInt64()), 0)
    End Function
    Public Const DomainDof As Integer = 6
    Public Const DomainControlHz As Integer = 125
    Public Const FANUC_RMI_CONNECT As Integer = 1
    Public Const FANUC_RMI_INIT As Integer = 2
    Public Const FANUC_STREAM_START As Integer = 1
    Public Const FANUC_STREAM_STOP As Integer = 2
    Public Const FANUC_MOTION_JOINT As Integer = 0
    Public Const FANUC_MOTION_CARTESIAN As Integer = 1
    Public Const FANUC_DO_ON As Integer = 1
    Public Const FANUC_SAFETY_NORMAL As Integer = 0
    Public Function ReadI32Le(ByVal b As Byte(), ByVal off As Integer) As Integer
        Dim u As UInteger = CUInt(b(off)) Or (CUInt(b(off + 1)) << 8) Or (CUInt(b(off + 2)) << 16) Or (CUInt(b(off + 3)) << 24)
        Return BitConverter.ToInt32(BitConverter.GetBytes(u), 0)
    End Function
    Public Sub WriteI32Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As Integer)
        Dim raw As Byte() = BitConverter.GetBytes(v)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(raw)
        Array.Copy(raw, 0, b, off, 4)
    End Sub
    Public Const MujocoSubmitBytes As Integer = 288
    Public Const MujocoResultBytes As Integer = 40
    Public Const MujocoStatusOutOfRange As ULong = 13UL
    Public Const MujocoNq As Integer = 6
    Public Const MujocoNv As Integer = 6
    Public Const MujocoNu As Integer = 6
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,action_msgs/srv/CancelGoal,control_msgs/action/FollowJointTrajectory_GetResult,control_msgs/action/FollowJointTrajectory_SendGoal,control_msgs/srv/QueryTrajectoryState,fanuc_msgs/srv/CfgForceSensor,fanuc_msgs/srv/GetAnalogIO,fanuc_msgs/srv/GetBoolIO,fanuc_msgs/srv/GetCartesianPosition,fanuc_msgs/srv/GetGroupIO,fanuc_msgs/srv/GetNumReg,fanuc_msgs/srv/GetPayloadComp,fanuc_msgs/srv/GetPayloadID,fanuc_msgs/srv/GetPayloadValue,fanuc_msgs/srv/GetPosReg,fanuc_msgs/srv/GetTCPSpeed,fanuc_msgs/srv/GetUFrameData,fanuc_msgs/srv/GetUFrameUTool,fanuc_msgs/srv/GetUToolData,fanuc_msgs/srv/ReadError,fanuc_msgs/srv/Reset,fanuc_msgs/srv/SetAnalogIO,fanuc_msgs/srv/SetBoolIO,fanuc_msgs/srv/SetGenOverride,fanuc_msgs/srv/SetGroupIO,fanuc_msgs/srv/SetNumReg,fanuc_msgs/srv/SetPayloadComp,fanuc_msgs/srv/SetPayloadID,fanuc_msgs/srv/SetPayloadValue,fanuc_msgs/srv/SetPosReg,fanuc_msgs/srv/SetUFrameData,fanuc_msgs/srv/SetUFrameUTool,fanuc_msgs/srv/SetUToolData,fanuc_msgs/srv/SwitchControlState,industrial_msgs/srv/CmdJointTrajectory,industrial_msgs/srv/GetRobotInfo,industrial_msgs/srv/SetDrivePower,industrial_msgs/srv/SetRemoteLoggerLevel,industrial_msgs/srv/StartMotion,industrial_msgs/srv/StopMotion,rmi_msgs/srv/AddCall,rmi_msgs/srv/AddMotionInstruction,rmi_msgs/srv/AddSetPayload,rmi_msgs/srv/AddSetUFrame,rmi_msgs/srv/AddSetUTool,rmi_msgs/srv/AddWaitDIN,"
            Case 1: Return ",rmi_msgs/srv/AddWaitTime,rmi_msgs/srv/CallCommand,fanuc_rmi::Connect,fanuc_rmi::Initialize,fanuc_rmi::ReadJointAngles,fanuc_rmi::SetSpeedOverride,fanuc_rmi::Abort,fanuc_rmi::Reset,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",fanuc_stream,"
            Case Else: Return ""
        End Select
    End Function
    Public Function HasNativeMethod(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 1
            If NativeMethodChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Public Function HasNativeGroup(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 0
            If NativeGroupChunk(i).Contains(needle) Then Return True
        Next
        Return False
    End Function
    Private ReadOnly MujocoTemplate288 As Byte() = New Byte() {
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
        1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
        115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
        105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
        81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
        232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
        0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
        100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
        0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
        34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
        32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
        108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
        0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    }
    Public Sub WriteU64Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As ULong)
        For i As Integer = 0 To 7
            b(off + i) = CByte((v >> (i * 8)) And &HFFUL)
        Next
    End Sub
    Public Function ReadU64Le(ByVal b As Byte(), ByVal off As Integer) As ULong
        Dim r As ULong = 0UL
        For i As Integer = 0 To 7
            r = r Or (CULng(b(off + i)) << (i * 8))
        Next
        Return r
    End Function
    Public Function MujocoAdmitTargetMrad(ByVal angleMrad As Integer) As Boolean
        Return angleMrad >= -1000 AndAlso angleMrad <= 1000
    End Function
    Public Function MujocoComputePdMilli(ByVal targetMrad As Integer, ByVal qposMrad As Integer, ByVal qvelMradS As Integer) As Integer
        Dim diff As Long = CLng(targetMrad) - CLng(qposMrad)
        Dim num As Long = 2000L * diff - 100L * CLng(qvelMradS)
        Dim q As Long = num \ 1000L
        If q > 1000L Then Return 1000
        If q < -1000L Then Return -1000
        Return CInt(q)
    End Function
    Public Function MujocoEncodeDriverSubmit(ByVal seq As ULong, ByVal deadlineNs As ULong, ByVal angleMrad As Integer, ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 288 OrElse Not MujocoAdmitTargetMrad(angleMrad) Then Return -1
        Array.Copy(MujocoTemplate288, 0, outBuf, 0, 288)
        WriteU64Le(outBuf, 0, seq)
        WriteU64Le(outBuf, 8, deadlineNs)
        WriteU64Le(outBuf, 32, seq)
        Dim fb As Byte() = BitConverter.GetBytes(CDbl(angleMrad) / 1000.0)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, outBuf, 256, 8)
        WriteU64Le(outBuf, 280, deadlineNs)
        Return 288
    End Function
    Public Function MujocoDecodeDriverResult(ByVal frame As Byte(), ByRef remoteStatus As ULong, ByRef bodyLen As ULong, ByRef echoedSeq As ULong) As Boolean
        remoteStatus = 0UL : bodyLen = 0UL : echoedSeq = 0UL
        If frame Is Nothing OrElse frame.Length < 24 Then Return False
        remoteStatus = ReadU64Le(frame, 0)
        bodyLen = ReadU64Le(frame, 8)
        echoedSeq = ReadU64Le(frame, 16)
        Return True
    End Function
End Module

Public Class VbRobotClient
    Public ReadOnly MemoryIndex As UInteger
    Public ReadOnly Capability As ULong

    Public Sub New(Optional ByVal memoryIndex As UInteger = 0UI, Optional ByVal capability As ULong = 0UL)
        Me.MemoryIndex = memoryIndex
        Me.Capability = capability
    End Sub

    Public Function Version() As UInteger
        Return UwRosV2VbRobot.RawVersion()
    End Function

    Public Function Profile() As UInteger
        Return UwRosV2VbRobot.RawProfile()
    End Function

    Private Delegate Function NativeCall(ByVal a0 As ULong, ByVal m As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger

    Private Function InvokeIo(ByVal a0 As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer, ByVal fn As NativeCall) As UInteger
        written = 0
        If Me.MemoryIndex <> 0UI Then Return 22UI
        Dim sLen As Integer = If(src Is Nothing, 0, src.Length)
        Dim dLen As Integer = If(dst Is Nothing, 0, dst.Length)
        Dim sPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, sLen))
        Dim dPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, dLen))
        Dim wPtr As IntPtr = Marshal.AllocHGlobal(8)
        Try
            If sLen > 0 Then Marshal.Copy(src, 0, sPtr, sLen)
            Marshal.WriteInt64(wPtr, 0L)
            Dim st As UInteger = fn(a0, Me.MemoryIndex, UwRosV2VbRobot.PtrToU64(sPtr), CULng(sLen), UwRosV2VbRobot.PtrToU64(dPtr), CULng(dLen), UwRosV2VbRobot.PtrToU64(wPtr))
            Dim got As Integer = CInt(Marshal.ReadInt64(wPtr))
            written = got
            If got > 0 AndAlso dst IsNot Nothing Then Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen))
            Return st
        Finally
            Marshal.FreeHGlobal(wPtr)
            Marshal.FreeHGlobal(dPtr)
            Marshal.FreeHGlobal(sPtr)
        End Try
    End Function

    Public Function EncodeWire(ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(bigEndian, UwRosV2VbRobot.BigEndianCdrFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawEncode)
    End Function

    Public Function DecodeWire(ByVal typeId As UInteger, ByVal rmwBuffer As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim sel As ULong = CULng(typeId) Or If(rmwBuffer, UwRosV2VbRobot.RmwBufferFlag, 0UL)
        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawDecode)
    End Function
    Public Function FeedbackSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackSubmit)
    End Function
    Public Function FeedbackTake(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawFeedbackTake)
    End Function
    Public Function CommandSubmit(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandSubmit)
    End Function
    Public Function CommandResult(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.RawCommandResult)
    End Function
    Public Function SubmitCommandSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return CommandSubmit(env, dst, written)
    End Function
    Public Function SubmitFeedbackSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger
        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)
        Dim env(7 + plen) As Byte
        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)
        Return FeedbackSubmit(env, dst, written)
    End Function
    Public Function EncodeObservationWire(ByVal rec As VbObservationRecord, ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If rec Is Nothing Then Return 22UI
        Dim raw(If(rec.Wire, UwRosV2VbObs.SampleFrame()).Length - 1) As Byte
        Dim n As Integer = UwRosV2VbRobot.EncodeObservation(rec, raw)
        If n <= 0 Then Return 22UI
        Return EncodeWire(typeId, bigEndian, raw, dst, written)
    End Function
End Class

Public Class FanucRmiModeCmd
    Public Const Magic As Integer = 1464994561
    Public RmiOpCode As Integer
    Public StreamModeBit As Integer
    Public MotionGroupIdx As Integer
    Public SpeedOverridePct As Integer
    Public SeqSyncId As Integer
    Public Shared Function Sample() As FanucRmiModeCmd
        Dim r As New FanucRmiModeCmd()
        r.RmiOpCode = 2
        r.StreamModeBit = 1
        r.MotionGroupIdx = 1
        r.SpeedOverridePct = 60
        r.SeqSyncId = 100
        Return r
    End Function
    Public Function Validate() As Boolean
        If RmiOpCode < 0 OrElse RmiOpCode > 5 Then Return False
        If StreamModeBit < 0 OrElse StreamModeBit > 1 Then Return False
        If MotionGroupIdx < 1 OrElse MotionGroupIdx > 4 Then Return False
        If SpeedOverridePct < 1 OrElse SpeedOverridePct > 100 Then Return False
        If SeqSyncId < 1 OrElse SeqSyncId > 999999 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RmiOpCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, StreamModeBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, MotionGroupIdx)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, SpeedOverridePct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, SeqSyncId)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FanucRmiModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FanucRmiModeCmd()
        r.RmiOpCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.StreamModeBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.MotionGroupIdx = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.SpeedOverridePct = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.SeqSyncId = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FanucStreamJointCmd
    Public Const Magic As Integer = 1464994562
    Public CoordSelectCode As Integer
    Public AxisIndex As Integer
    Public JointCmdMdeg As Integer
    Public IoTypeCode As Integer
    Public LastPacketFlag As Integer
    Public Shared Function Sample() As FanucStreamJointCmd
        Dim r As New FanucStreamJointCmd()
        r.CoordSelectCode = 0
        r.AxisIndex = 1
        r.JointCmdMdeg = 25000
        r.IoTypeCode = 0
        r.LastPacketFlag = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If CoordSelectCode < 0 OrElse CoordSelectCode > 1 Then Return False
        If AxisIndex < 0 OrElse AxisIndex > 5 Then Return False
        If JointCmdMdeg < -360000 OrElse JointCmdMdeg > 360000 Then Return False
        If IoTypeCode < 0 OrElse IoTypeCode > 4 Then Return False
        If LastPacketFlag < 0 OrElse LastPacketFlag > 1 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, CoordSelectCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, AxisIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, JointCmdMdeg)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, IoTypeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, LastPacketFlag)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FanucStreamJointCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FanucStreamJointCmd()
        r.CoordSelectCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.AxisIndex = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.JointCmdMdeg = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.IoTypeCode = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.LastPacketFlag = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FanucToolIoRegCmd
    Public Const Magic As Integer = 1464994563
    Public RegKindCode As Integer
    Public PortIndex As Integer
    Public RegIntVal As Integer
    Public DoBitVal As Integer
    Public GroupMask As Integer
    Public Shared Function Sample() As FanucToolIoRegCmd
        Dim r As New FanucToolIoRegCmd()
        r.RegKindCode = 1
        r.PortIndex = 10
        r.RegIntVal = 250
        r.DoBitVal = 1
        r.GroupMask = 1
        Return r
    End Function
    Public Function Validate() As Boolean
        If RegKindCode < 0 OrElse RegKindCode > 3 Then Return False
        If PortIndex < 1 OrElse PortIndex > 512 Then Return False
        If RegIntVal < -100000 OrElse RegIntVal > 100000 Then Return False
        If DoBitVal < 0 OrElse DoBitVal > 1 Then Return False
        If GroupMask < 1 OrElse GroupMask > 15 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RegKindCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, PortIndex)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, RegIntVal)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, DoBitVal)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, GroupMask)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FanucToolIoRegCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FanucToolIoRegCmd()
        r.RegKindCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.PortIndex = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.RegIntVal = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.DoBitVal = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.GroupMask = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FanucStreamStatusTelemetry
    Public Const Magic As Integer = 1464994564
    Public StreamStatusCode As Integer
    Public ServoReadyBit As Integer
    Public MeasForceMn As Integer
    Public MeasJointMdeg As Integer
    Public FaultCode As Integer
    Public Shared Function Sample() As FanucStreamStatusTelemetry
        Dim r As New FanucStreamStatusTelemetry()
        r.StreamStatusCode = 1
        r.ServoReadyBit = 1
        r.MeasForceMn = 4200
        r.MeasJointMdeg = 24980
        r.FaultCode = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If StreamStatusCode < 0 OrElse StreamStatusCode > 8 Then Return False
        If ServoReadyBit < 0 OrElse ServoReadyBit > 1 Then Return False
        If MeasForceMn < -500000 OrElse MeasForceMn > 500000 Then Return False
        If MeasJointMdeg < -360000 OrElse MeasJointMdeg > 360000 Then Return False
        If FaultCode < 0 OrElse FaultCode > 99999 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, StreamStatusCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, ServoReadyBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, MeasForceMn)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, MeasJointMdeg)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, FaultCode)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As FanucStreamStatusTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New FanucStreamStatusTelemetry()
        r.StreamStatusCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.ServoReadyBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.MeasForceMn = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.MeasJointMdeg = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.FaultCode = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class FanucRmiControllerClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function InitializeRmiAndStartStream(ByVal cmd As FanucRmiModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FanucStreamMotionClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SendStreamJointCommand(ByVal cmd As FanucStreamJointCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FanucToolIoRegisterClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function WriteRegisterOrDout(ByVal cmd As FanucToolIoRegCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class FanucStreamStatusClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function ReadForceAndStreamStatus(ByVal cmd As FanucStreamStatusTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitFeedbackSeq(seq, wire, dst, written)
    End Function
End Class

Public Class MujocoDriverResult
    Public RemoteStatus As ULong
    Public BodyLen As ULong
    Public EchoedSeq As ULong
End Class
