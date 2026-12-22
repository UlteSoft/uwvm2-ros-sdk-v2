Option Strict On
Imports System
Imports System.Runtime.InteropServices

Public Class VbObservationRecord
    Friend Wire As Byte()
    Friend Positions(4) As Integer
    Public Ax As Single
    Public Az As Single
    Public A0 As Short
    Public SingleTapCount As UInteger
    Public Timestamp As UInteger
End Class

Public Module UwRosV2VbRobot
    Public Const ExtensionModule As String = "uwvm_ros_v2.platform_extension.hello_robot.v1"
    Public Const DefaultVersion As UInteger = 512UI
    Public Const DefaultProfileId As UInteger = 2260725097UI
    Public Const HasProfile As Boolean = True
    Public Const HasRt As Boolean = False
    Public Const BigEndianCdrFlag As ULong = 1UL << 32
    Public Const RmwBufferFlag As ULong = 1UL << 33
    Public Const ProfileCount As Integer = 175
    Public Const WireTypeCount As Integer = 120
    Public Const OfficialRecordCount As Integer = 120
    Public Const OfficialConstantCount As Integer = 103
    Public Const RouteCount As Integer = 9280
    Public Const RouteSampleCount As Integer = 16
    Public Const FeedbackRouteCount As Integer = 416
    Public Const CommandRouteCount As Integer = 8864
    Public Const RtOpCount As Integer = 0
    Public Const NativeMethodCount As Integer = 1083
    Public Const PROFILE_AI_CLIENT_0_3_3 As UInteger = 2405034601UI
    Public Const PROFILE_BODY4_2026_10_21 As UInteger = 2835648073UI
    Public Const PROFILE_BODY4_2026_10_21_2 As UInteger = 3616106549UI
    Public Const PROFILE_BODY4_2026_11_2 As UInteger = 3286626025UI
    Public Const PROFILE_BODY4_2026_5_12 As UInteger = 3379923799UI
    Public Const PROFILE_BODY4_2026_5_14 As UInteger = 3346368561UI
    Public Const PROFILE_BODY4_2026_5_27 As UInteger = 3027740895UI
    Public Const PROFILE_BODY4_2026_6_25 As UInteger = 2380396578UI
    Public Const PROFILE_BODY4_2026_7_2 As UInteger = 1167398460UI
    Public Const PROFILE_BODY4_2026_7_3 As UInteger = 1184176079UI
    Public Const PROFILE_BODY4_2026_7_31 As UInteger = 448054490UI
    Public Const PROFILE_BODY4_2026_7_31_2 As UInteger = 3991481450UI
    Public Const PROFILE_BODY4_2026_7_6 As UInteger = 1100287984UI
    Public Const PROFILE_BODY4_2026_7_8 As UInteger = 1335174650UI
    Public Const PROFILE_BODY4_2026_8_21 As UInteger = 3828412948UI
    Public Const PROFILE_BODY4_2026_9_11 As UInteger = 1713631142UI
    Public Const PROFILE_BODY4_2026_9_4 As UInteger = 3448911468UI
    Public Const PROFILE_BODY_0_0_10 As UInteger = 1124504142UI
    Public Const PROFILE_BODY_0_0_11 As UInteger = 1141281761UI
    Public Const PROFILE_BODY_0_0_12 As UInteger = 1090948904UI
    Public Const PROFILE_BODY_0_0_13 As UInteger = 1107726523UI
    Public Const PROFILE_BODY_0_0_14 As UInteger = 1191614618UI
    Public Const PROFILE_BODY_0_0_15 As UInteger = 1208392237UI
    Public Const PROFILE_BODY_0_0_16 As UInteger = 1158059380UI
    Public Const PROFILE_BODY_0_0_17 As UInteger = 1174836999UI
    Public Const PROFILE_BODY_0_0_18 As UInteger = 990283190UI
    Public Const PROFILE_BODY_0_0_19 As UInteger = 1007060809UI
    Public Const PROFILE_BODY_0_0_20 As UInteger = 3171123397UI
    Public Const PROFILE_BODY_0_0_21 As UInteger = 3154345778UI
    Public Const PROFILE_BODY_0_0_22 As UInteger = 3137568159UI
    Public Const PROFILE_BODY_0_0_23 As UInteger = 3120790540UI
    Public Const PROFILE_BODY_0_0_24 As UInteger = 3104012921UI
    Public Const PROFILE_BODY_0_0_25 As UInteger = 3087235302UI
    Public Const PROFILE_BODY_0_0_26 As UInteger = 3070457683UI
    Public Const PROFILE_BODY_0_0_4 As UInteger = 2657044561UI
    Public Const PROFILE_BODY_0_0_5 As UInteger = 2640266942UI
    Public Const PROFILE_BODY_0_0_7 As UInteger = 2606711704UI
    Public Const PROFILE_BODY_0_0_8 As UInteger = 2589934085UI
    Public Const PROFILE_BODY_0_0_9 As UInteger = 2573156466UI
    Public Const PROFILE_BODY_0_1_0 As UInteger = 2598640918UI
    Public Const PROFILE_BODY_0_1_1 As UInteger = 2615418537UI
    Public Const PROFILE_BODY_0_1_10 As UInteger = 18623195UI
    Public Const PROFILE_BODY_0_1_11 As UInteger = 1845576UI
    Public Const PROFILE_BODY_0_1_11_DEV0 As UInteger = 1017200027UI
    Public Const PROFILE_BODY_0_1_12 As UInteger = 52178433UI
    Public Const PROFILE_BODY_0_1_12_DEV0 As UInteger = 357549532UI
    Public Const PROFILE_BODY_0_1_12_DEV1 As UInteger = 374327151UI
    Public Const PROFILE_BODY_0_1_12_DEV2 As UInteger = 391104770UI
    Public Const PROFILE_BODY_0_1_12_DEV3 As UInteger = 407882389UI
    Public Const PROFILE_BODY_0_1_12_DEV4 As UInteger = 290439056UI
    Public Const PROFILE_BODY_0_1_12_DEV5 As UInteger = 307216675UI
    Public Const PROFILE_BODY_0_1_12_DEV6 As UInteger = 323994294UI
    Public Const PROFILE_BODY_0_1_13 As UInteger = 35400814UI
    Public Const PROFILE_BODY_0_1_13_DEV0 As UInteger = 2147842357UI
    Public Const PROFILE_BODY_0_1_14 As UInteger = 85733671UI
    Public Const PROFILE_BODY_0_1_15 As UInteger = 68956052UI
    Public Const PROFILE_BODY_0_1_16 As UInteger = 119288909UI
    Public Const PROFILE_BODY_0_1_17 As UInteger = 102511290UI
    Public Const PROFILE_BODY_0_1_18 As UInteger = 4179369539UI
    Public Const PROFILE_BODY_0_1_19 As UInteger = 4162591920UI
    Public Const PROFILE_BODY_0_1_2 As UInteger = 2565085680UI
    Public Const PROFILE_BODY_0_1_20 As UInteger = 1863616832UI
    Public Const PROFILE_BODY_0_1_21 As UInteger = 1880394451UI
    Public Const PROFILE_BODY_0_1_22 As UInteger = 1897172070UI
    Public Const PROFILE_BODY_0_1_3 As UInteger = 2581863299UI
    Public Const PROFILE_BODY_0_1_4 As UInteger = 2665751394UI
    Public Const PROFILE_BODY_0_1_4_DEV0 As UInteger = 2864685761UI
    Public Const PROFILE_BODY_0_1_5_DEV0 As UInteger = 1204040616UI
    Public Const PROFILE_BODY_0_1_5_DEV1 As UInteger = 1220818235UI
    Public Const PROFILE_BODY_0_1_6 As UInteger = 2632196156UI
    Public Const PROFILE_BODY_0_1_7 As UInteger = 2648973775UI
    Public Const PROFILE_BODY_0_1_8 As UInteger = 2732861870UI
    Public Const PROFILE_BODY_0_1_9 As UInteger = 2749639489UI
    Public Const PROFILE_BODY_0_2_0 As UInteger = 4156572231UI
    Public Const PROFILE_BODY_0_2_1 As UInteger = 4139794612UI
    Public Const PROFILE_BODY_0_2_2 As UInteger = 4190127469UI
    Public Const PROFILE_BODY_0_3_0 As UInteger = 4046623584UI
    Public Const PROFILE_BODY_0_3_1 As UInteger = 4063401203UI
    Public Const PROFILE_BODY_0_3_2 As UInteger = 4080178822UI
    Public Const PROFILE_BODY_0_3_3 As UInteger = 4096956441UI
    Public Const PROFILE_BODY_0_3_4 As UInteger = 4113734060UI
    Public Const PROFILE_BODY_0_3_5_DEV0 As UInteger = 2129521270UI
    Public Const PROFILE_BODY_0_3_5_DEV1 As UInteger = 2146298889UI
    Public Const PROFILE_BODY_0_3_5_DEV2 As UInteger = 2095966032UI
    Public Const PROFILE_BODY_0_4_0_DEV0 As UInteger = 3325210828UI
    Public Const PROFILE_BODY_0_4_1_DEV0 As UInteger = 3591179813UI
    Public Const PROFILE_BODY_0_4_10 As UInteger = 451711434UI
    Public Const PROFILE_BODY_0_4_11 As UInteger = 468489053UI
    Public Const PROFILE_BODY_0_4_12 As UInteger = 418156196UI
    Public Const PROFILE_BODY_0_4_13 As UInteger = 434933815UI
    Public Const PROFILE_BODY_0_4_14 As UInteger = 384600958UI
    Public Const PROFILE_BODY_0_4_15 As UInteger = 401378577UI
    Public Const PROFILE_BODY_0_4_16 As UInteger = 351045720UI
    Public Const PROFILE_BODY_0_4_17 As UInteger = 367823339UI
    Public Const PROFILE_BODY_0_4_18 As UInteger = 317490482UI
    Public Const PROFILE_BODY_0_4_19 As UInteger = 334268101UI
    Public Const PROFILE_BODY_0_4_2_DEV0 As UInteger = 3842198554UI
    Public Const PROFILE_BODY_0_4_20 As UInteger = 350898625UI
    Public Const PROFILE_BODY_0_4_21 As UInteger = 334121006UI
    Public Const PROFILE_BODY_0_4_22 As UInteger = 317343387UI
    Public Const PROFILE_BODY_0_4_23 As UInteger = 300565768UI
    Public Const PROFILE_BODY_0_4_24 As UInteger = 418009101UI
    Public Const PROFILE_BODY_0_4_25 As UInteger = 401231482UI
    Public Const PROFILE_BODY_0_4_26 As UInteger = 384453863UI
    Public Const PROFILE_BODY_0_4_27 As UInteger = 367676244UI
    Public Const PROFILE_BODY_0_4_28 As UInteger = 216677673UI
    Public Const PROFILE_BODY_0_4_29 As UInteger = 199900054UI
    Public Const PROFILE_BODY_0_4_3_DEV0 As UInteger = 4230998091UI
    Public Const PROFILE_BODY_0_4_30 As UInteger = 250085816UI
    Public Const PROFILE_BODY_0_4_31 As UInteger = 266863435UI
    Public Const PROFILE_BODY_0_4_32 As UInteger = 283641054UI
    Public Const PROFILE_BODY_0_4_33 As UInteger = 300418673UI
    Public Const PROFILE_BODY_0_4_4_DEV0 As UInteger = 3353352464UI
    Public Const PROFILE_BODY_0_4_5_DEV0 As UInteger = 3112599145UI
    Public Const PROFILE_BODY_0_4_6_DEV0 As UInteger = 2921933998UI
    Public Const PROFILE_BODY_0_4_7_DEV0 As UInteger = 3576216207UI
    Public Const PROFILE_BODY_0_4_8 As UInteger = 3322798713UI
    Public Const PROFILE_BODY_0_4_9 As UInteger = 3306021094UI
    Public Const PROFILE_BODY_0_5_0_DEV0 As UInteger = 1120732105UI
    Public Const PROFILE_BODY_0_5_1 As UInteger = 1748077501UI
    Public Const PROFILE_BODY_0_5_1_DEV0 As UInteger = 2766586864UI
    Public Const PROFILE_BODY_0_5_2 As UInteger = 1697744644UI
    Public Const PROFILE_BODY_0_5_3 As UInteger = 1714522263UI
    Public Const PROFILE_BODY_0_5_4 As UInteger = 1664189406UI
    Public Const PROFILE_BODY_0_5_5 As UInteger = 1680967025UI
    Public Const PROFILE_BODY_0_5_6 As UInteger = 1630634168UI
    Public Const PROFILE_BODY_0_5_7 As UInteger = 1647411787UI
    Public Const PROFILE_BODY_0_6_0 As UInteger = 589246683UI
    Public Const PROFILE_BODY_0_6_1 As UInteger = 572469064UI
    Public Const PROFILE_BODY_0_6_2 As UInteger = 622801921UI
    Public Const PROFILE_BODY_0_6_3 As UInteger = 606024302UI
    Public Const PROFILE_BODY_0_6_4 As UInteger = 656357159UI
    Public Const PROFILE_BODY_0_6_5 As UInteger = 639579540UI
    Public Const PROFILE_BODY_0_6_6 As UInteger = 689912397UI
    Public Const PROFILE_BODY_0_6_7 As UInteger = 673134778UI
    Public Const PROFILE_BODY_0_6_8 As UInteger = 455025731UI
    Public Const PROFILE_BODY_0_7_0 As UInteger = 3158494196UI
    Public Const PROFILE_BODY_0_7_1 As UInteger = 3175271815UI
    Public Const PROFILE_BODY_0_7_10 As UInteger = 2804537109UI
    Public Const PROFILE_BODY_0_7_11 As UInteger = 2787759490UI
    Public Const PROFILE_BODY_0_7_12 As UInteger = 2770981871UI
    Public Const PROFILE_BODY_0_7_13 As UInteger = 2754204252UI
    Public Const PROFILE_BODY_0_7_14 As UInteger = 2737426633UI
    Public Const PROFILE_BODY_0_7_15 As UInteger = 2720649014UI
    Public Const PROFILE_BODY_0_7_16 As UInteger = 2703871395UI
    Public Const PROFILE_BODY_0_7_17 As UInteger = 2687093776UI
    Public Const PROFILE_BODY_0_7_18 As UInteger = 2938758061UI
    Public Const PROFILE_BODY_0_7_19 As UInteger = 2921980442UI
    Public Const PROFILE_BODY_0_7_2 As UInteger = 3192049434UI
    Public Const PROFILE_BODY_0_7_20 As UInteger = 2905349918UI
    Public Const PROFILE_BODY_0_7_21 As UInteger = 2922127537UI
    Public Const PROFILE_BODY_0_7_22 As UInteger = 2871794680UI
    Public Const PROFILE_BODY_0_7_23 As UInteger = 2888572299UI
    Public Const PROFILE_BODY_0_7_24 As UInteger = 2972460394UI
    Public Const PROFILE_BODY_0_7_25 As UInteger = 2989238013UI
    Public Const PROFILE_BODY_0_7_26 As UInteger = 2938905156UI
    Public Const PROFILE_BODY_0_7_27 As UInteger = 2955682775UI
    Public Const PROFILE_BODY_0_7_28 As UInteger = 2771128966UI
    Public Const PROFILE_BODY_0_7_29 As UInteger = 2787906585UI
    Public Const PROFILE_BODY_0_7_3 As UInteger = 3208827053UI
    Public Const PROFILE_BODY_0_7_30 As UInteger = 3006162727UI
    Public Const PROFILE_BODY_0_7_31 As UInteger = 2989385108UI
    Public Const PROFILE_BODY_0_7_4 As UInteger = 3091383720UI
    Public Const PROFILE_BODY_0_7_6 As UInteger = 3124938958UI
    Public Const PROFILE_BODY_0_7_8 As UInteger = 3024273244UI
    Public Const PROFILE_BODY_0_7_9 As UInteger = 3041050863UI
    Public Const PROFILE_GALACTIC_0_2_0 As UInteger = 505087531UI
    Public Const PROFILE_HUMBLE_0_2_0 As UInteger = 1301925768UI
    Public Const PROFILE_JAZZY_0_2_0 As UInteger = 1300537497UI
    Public Const PROFILE_MELODIC_0_2_0 As UInteger = 3307980152UI
    Public Const PROFILE_MUJOCO4_2026_5_7 As UInteger = 2662064110UI
    Public Const PROFILE_MUJOCO_0_5_0 As UInteger = 974232077UI
    Public Const PROFILE_NOETIC_0_2_0 As UInteger = 1046466333UI
    Public Const PROFILE_ROS1_MASTER_0_2_0 As UInteger = 555792169UI
    Public Const PROFILE_STRETCH4_JAZZY_0_2_0 As UInteger = 2260725097UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED As UInteger = 27731427UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE As UInteger = 92045115UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS As UInteger = 120001644UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT As UInteger = 190631043UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE As UInteger = 209019002UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST As UInteger = 216336934UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE As UInteger = 232456162UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE As UInteger = 261969784UI
    Public Const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY As UInteger = 265191608UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 As UInteger = 330273489UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED As UInteger = 379056723UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED As UInteger = 400168000UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST As UInteger = 410791881UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT As UInteger = 452671656UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE As UInteger = 497220313UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT As UInteger = 513572668UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK As UInteger = 578427945UI
    Public Const WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME As UInteger = 602331535UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE As UInteger = 674125851UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE As UInteger = 856739846UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST As UInteger = 876846328UI
    Public Const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER As UInteger = 1039484123UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_HEADER As UInteger = 1051438685UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST As UInteger = 1082430533UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE As UInteger = 1127843338UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL As UInteger = 1176471202UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_STRING As UInteger = 1195749121UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE As UInteger = 1208276023UI
    Public Const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS As UInteger = 1229241973UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST As UInteger = 1229721565UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO As UInteger = 1264000006UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY As UInteger = 1303890382UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK As UInteger = 1364176134UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE As UInteger = 1385888647UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE As UInteger = 1398552394UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE As UInteger = 1403995258UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT As UInteger = 1460987083UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY As UInteger = 1468727807UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK As UInteger = 1500781242UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 As UInteger = 1505041768UI
    Public Const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY As UInteger = 1509570000UI
    Public Const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE As UInteger = 1526209352UI
    Public Const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE As UInteger = 1529606835UI
    Public Const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST As UInteger = 1542098331UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST As UInteger = 1546736695UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED As UInteger = 1549077947UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT As UInteger = 1571244019UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 As UInteger = 1666071670UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_IMU As UInteger = 1719955074UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE As UInteger = 1731710282UI
    Public Const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG As UInteger = 1735752628UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL As UInteger = 1756420151UI
    Public Const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE As UInteger = 1872740098UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST As UInteger = 1884041620UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY As UInteger = 1939916691UI
    Public Const WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE As UInteger = 1958916600UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST As UInteger = 1969367320UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE As UInteger = 1998823941UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION As UInteger = 2007778622UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST As UInteger = 2017688258UI
    Public Const WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK As UInteger = 2032789587UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT As UInteger = 2062206021UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION As UInteger = 2076999440UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST As UInteger = 2078656193UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL As UInteger = 2126304205UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE As UInteger = 2162908813UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY As UInteger = 2170580265UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE As UInteger = 2224074000UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE As UInteger = 2242827201UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST As UInteger = 2356305858UI
    Public Const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE As UInteger = 2382950438UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST As UInteger = 2385052046UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE As UInteger = 2430634955UI
    Public Const WIRE_TYPE_NAV_MSGS_MSG_PATH As UInteger = 2465935183UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST As UInteger = 2503681276UI
    Public Const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE As UInteger = 2519221657UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE As UInteger = 2644063790UI
    Public Const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY As UInteger = 2649450038UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK As UInteger = 2704869635UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL As UInteger = 2709551861UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST As UInteger = 2728878210UI
    Public Const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME As UInteger = 2749373673UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE As UInteger = 2818941008UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED As UInteger = 2848275800UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE As UInteger = 2849356969UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD As UInteger = 2879021989UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_BOOL As UInteger = 2889004680UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE As UInteger = 2973667971UI
    Public Const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST As UInteger = 2975255862UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_COLORRGBA As UInteger = 3005912773UI
    Public Const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER As UInteger = 3050940005UI
    Public Const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT As UInteger = 3073711352UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE As UInteger = 3082561106UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_JOY As UInteger = 3130898549UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN As UInteger = 3257335253UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST As UInteger = 3284668379UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE As UInteger = 3386635648UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT As UInteger = 3461040661UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL As UInteger = 3482099582UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE As UInteger = 3490289368UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE As UInteger = 3505427558UI
    Public Const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD As UInteger = 3512663715UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON As UInteger = 3525738587UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION As UInteger = 3542516987UI
    Public Const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D As UInteger = 3577842101UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO As UInteger = 3610239674UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE As UInteger = 3617021779UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM As UInteger = 3634546013UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE As UInteger = 3637406015UI
    Public Const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY As UInteger = 3690838273UI
    Public Const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE As UInteger = 3724410228UI
    Public Const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT As UInteger = 3732943991UI
    Public Const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS As UInteger = 3740891698UI
    Public Const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED As UInteger = 3741478445UI
    Public Const WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D As UInteger = 3945943615UI
    Public Const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID As UInteger = 4013926049UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT As UInteger = 4056475851UI
    Public Const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE As UInteger = 4084602068UI
    Public Const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK As UInteger = 4103457345UI
    Public Const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST As UInteger = 4123542794UI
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
    Public Const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR As Integer = 2
    Public Const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK As Integer = 0
    Public Const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE As Integer = 3
    Public Const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN As Integer = 1
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED As Integer = 206
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP As Integer = 204
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER As Integer = 201
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE As Integer = 0
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH As Integer = 208
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED As Integer = 205
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP As Integer = 203
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR As Integer = 202
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT As Integer = 207
    Public Const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN As Integer = 200
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING As Integer = 3
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION As Integer = 2
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE As Integer = 1
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE As Integer = 0
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY As Integer = 5
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE As Integer = 4
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB As Integer = 901
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID As Integer = 902
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE As Integer = 906
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL As Integer = 905
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK As Integer = 904
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE As Integer = 903
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE As Integer = 0
    Public Const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN As Integer = 999
    Public Const CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE As Integer = 0
    Public Const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID As Integer = 902
    Public Const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL As Integer = 905
    Public Const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE As Integer = 0
    Public Const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN As Integer = 999
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD As Integer = 6
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD As Integer = 3
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT As Integer = 2
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE As Integer = 4
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE As Integer = 8
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN As Integer = 0
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE As Integer = 5
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE As Integer = 7
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING As Integer = 2
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL As Integer = 4
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING As Integer = 3
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN As Integer = 0
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE As Integer = 4
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN As Integer = 6
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION As Integer = 2
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO As Integer = 3
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD As Integer = 5
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY As Integer = 7
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN As Integer = 0
    Public Const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA As Integer = 8
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 As Integer = 7
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 As Integer = 8
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 As Integer = 3
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 As Integer = 5
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 As Integer = 1
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 As Integer = 4
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 As Integer = 6
    Public Const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 As Integer = 2
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD As Integer = 0
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW As Integer = 0
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP As Integer = 12
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE As Integer = 1
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST As Integer = 6
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER As Integer = 3
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE As Integer = 2
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL As Integer = 3
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST As Integer = 5
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP As Integer = 4
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE As Integer = 10
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY As Integer = 0
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS As Integer = 8
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE As Integer = 2
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST As Integer = 7
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING As Integer = 9
    Public Const CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST As Integer = 11

    Private Function OfficialRecordChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,"
            Case 1: Return ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,"
            Case 2: Return ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,"
            Case Else: Return ""
        End Select
    End Function

    Private Function RouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,"
            Case Else: Return ""
        End Select
    End Function

    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,"
            Case Else: Return ""
        End Select
    End Function

    Private Function CommandRouteChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,"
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

    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_version")>
    Public Function RawVersion() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_profile")>
    Public Function RawProfile() As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_wire_decode")>
    Public Function RawDecode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_wire_encode")>
    Public Function RawEncode(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_feedback_submit")>
    Public Function RawFeedbackSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_feedback_take")>
    Public Function RawFeedbackTake(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_command_submit")>
    Public Function RawCommandSubmit(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function
    <DllImport("wros_platform", EntryPoint:="wros_plat_hello_robot_command_result")>
    Public Function RawCommandResult(ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger
    End Function

    Public Function SampleObservation() As VbObservationRecord
        Dim rec As New VbObservationRecord()
        rec.Ax = CSng(0.5)
        rec.Az = CSng(9.5)
        rec.A0 = CShort(-120)
        rec.SingleTapCount = 513UI
        rec.Timestamp = 305419896UI
        Return rec
    End Function

    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord
        If data Is Nothing Then Return Nothing
        Dim rec As New VbObservationRecord()
        data = DirectCast(data.Clone(), Byte())
        rec.Wire = data
        Dim bits As ULong = 0UL
        Dim raw As Byte()
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 0, 0, bits, rec.Positions(0)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Ax = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 2, 0, bits, rec.Positions(1)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Az = BitConverter.ToSingle(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 3, 0, bits, rec.Positions(2)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.A0 = BitConverter.ToInt16(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 8, 0, bits, rec.Positions(3)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.SingleTapCount = BitConverter.ToUInt32(raw, 0)
        If Not UwRosV2VbObs.ProjectAt(data, data.Length, 0, 10, 0, bits, rec.Positions(4)) Then Return Nothing
        raw = BitConverter.GetBytes(bits)
        rec.Timestamp = BitConverter.ToUInt32(raw, 0)
        Return rec
    End Function

    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer
        If rec Is Nothing Then Return -1
        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())
        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1
        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
        Dim fb As Byte()
        Dim at0 As Integer = If(rec.Wire Is Nothing, 0, rec.Positions(0))
        fb = BitConverter.GetBytes(rec.Ax)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at0, 4)
        Dim at1 As Integer = If(rec.Wire Is Nothing, 8, rec.Positions(1))
        fb = BitConverter.GetBytes(rec.Az)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at1, 4)
        Dim at2 As Integer = If(rec.Wire Is Nothing, 12, rec.Positions(2))
        fb = BitConverter.GetBytes(rec.A0)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at2, 2)
        Dim at3 As Integer = If(rec.Wire Is Nothing, 18, rec.Positions(3))
        fb = BitConverter.GetBytes(rec.SingleTapCount)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at3, 4)
        Dim at4 As Integer = If(rec.Wire Is Nothing, 26, rec.Positions(4))
        fb = BitConverter.GetBytes(rec.Timestamp)
        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)
        Array.Copy(fb, 0, dst, at4, 4)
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
    Public Const DomainDof As Integer = 5
    Public Const DomainControlHz As Integer = 100
    Public Const STRETCH_RUNSTOP_OFF As Integer = 0
    Public Const STRETCH_RUNSTOP_ON As Integer = 1
    Public Const STRETCH_MODE_POSITION As Integer = 1
    Public Const STRETCH_MODE_NAVIGATION As Integer = 2
    Public Const STRETCH_MODE_TRAJECTORY As Integer = 3
    Public Const STRETCH_HOMED_TRUE As Integer = 1
    Public Const STRETCH_GRIPPER_CLOSE As Integer = 0
    Public Const STRETCH_GRIPPER_OPEN As Integer = 1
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
    Public Const MujocoNq As Integer = 31
    Public Const MujocoNv As Integer = 29
    Public Const MujocoNu As Integer = 8
    Public Const MujocoDirectSteps As Integer = 128
    Private Function NativeMethodChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,"
            Case 1: Return ",Base.rotation_pseudo_N_to_motor_current,Base.rotation_to_translation,Base.rotation_torque_to_motor_current,Base.set_rotational_velocity,Base.set_translate_velocity,Base.set_velocity,Base.startup,Base.step_sentry,Base.stop,Base.stop_trajectory,Base.translate_by,Base.translate_to_motor_rad,Base.translation_effort_pct_to_motor_current,Base.translation_force_to_motor_current,Base.translation_pseudo_N_to_motor_current,Base.translation_to_rotation,Base.update_trajectory,Base.wait_for_contact,Base.wait_until_at_setpoint,Base.wait_while_is_moving,BaseController.base_vel_to_motor_vel,BaseController.compute_motor_acceleration,BaseController.compute_wheel_acceleration,BaseController.get_base_pose,BaseController.handle_move_by,BaseController.motor_vel_to_base_vel,BaseController.push_command,BaseController.update,BaseSubsystem.rotate_by,BaseSubsystem.set_velocity,BaseSubsystem.translate_by,BaseTunning.get_gains,BaseTunning.init,BaseTunning.menu,BaseTunning.plot,BaseTunning.reset,BaseTunning.set_gains,BaseTunning.set_traj,BaseTunning.update,BaseZmqServer.get_control_mode,BaseZmqServer.get_full_observation_message,BaseZmqServer.get_servo_message,BaseZmqServer.get_state_message,BaseZmqServer.handle_action,BaseZmqServer.is_running,BaseZmqServer.spin_recv,BaseZmqServer.spin_send,BaseZmqServer.spin_send_servo,BaseZmqServer.spin_send_state,BaseZmqServer.start,CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse,CalibrateIntrinsicsThreeHeadCameras.do_calibration,CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable,CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending,CalibrateIntrinsicsThreeHeadCameras.log_instructions,CalibrateIntrinsicsThreeHeadCameras.log_message,CalibrateIntrinsicsThreeHeadCameras.print_calibration_results,"
            Case 2: Return ",CalibrateIntrinsicsThreeHeadCameras.process_image_frame,CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame,CalibrateIntrinsicsThreeHeadCameras.request_capture,CalibrateIntrinsicsThreeHeadCameras.reset_stability,CalibrateIntrinsicsThreeHeadCameras.save_calibration,CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame,CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows,CollisionArmCamera.lift_in_danger_zone,CollisionArmCamera.lift_near_danger_zone,CollisionArmCamera.pan_in_danger_zone,CollisionArmCamera.prevent_lift_raise_into_camera,CollisionArmCamera.prevent_pan_camera_into_arm,CollisionArmCamera.prevent_tilt_camera_into_arm,CollisionArmCamera.step,CollisionArmCamera.tilt_in_danger_zone,CollisionStretchGripper.dist_fingertips_forward_of_base,CollisionStretchGripper.dist_fingertips_forward_of_yaw,CollisionStretchGripper.dist_fingertips_side_of_base,CollisionStretchGripper.dist_fingertips_side_of_yaw,CollisionStretchGripper.dist_palm_past_base,CollisionStretchGripper.dist_puller_forward_of_yaw,CollisionStretchGripper.dist_puller_past_base,CollisionStretchGripper.dist_yaw_forward_of_base,CollisionStretchGripper.dist_yaw_side_of_base,CollisionStretchGripper.prevent_fingertips_lower_into_base,CollisionStretchGripper.prevent_fingtips_yaw_into_base,CollisionStretchGripper.prevent_palm_lower_into_base,CollisionStretchGripper.prevent_palm_retract_into_base,CollisionStretchGripper.prevent_puller_lower_into_base,CollisionStretchGripper.prevent_puller_retract_into_base,CollisionStretchGripper.step,CommandArm.command_button_to_motion,CommandArm.command_stick_to_motion,CommandArm.stop_motion,CommandBase.command_button_to_linear_motion,CommandBase.command_button_to_rotation_motion,CommandBase.command_stick_to_motion,CommandBase.is_fastbase_safe,"
            Case 3: Return ",CommandBase.stop_motion,CommandGripperPosition.close_gripper,CommandGripperPosition.open_gripper,CommandGripperPosition.stop_gripper,CommandLift.command_button_to_motion,CommandLift.command_stick_to_motion,CommandLift.stop_motion,CommandParallelGripperPosition.close_gripper,CommandParallelGripperPosition.open_gripper,CommandParallelGripperPosition.stop_gripper,CommandStretchGripperPosition.close_gripper,CommandStretchGripperPosition.open_gripper,CommandStretchGripperPosition.stop_gripper,DXLEndOfArmStatusThread.run,DXLEndOfArmStatusThread.step,DXLHeadStatusThread.run,DXLHeadStatusThread.step,EndOfArm.cancel_homing,EndOfArm.change_handedness,EndOfArm.disable_torque,EndOfArm.enable_torque,EndOfArm.get_joint,EndOfArm.get_joint_configuration,EndOfArm.hold_position,EndOfArm.home,EndOfArm.home_joint,EndOfArm.is_homed,EndOfArm.is_tool_present,EndOfArm.move_by,EndOfArm.move_by_mm,EndOfArm.move_to,EndOfArm.move_to_mm,EndOfArm.pause_sentry,EndOfArm.pose,EndOfArm.pre_stow,EndOfArm.pull_status,EndOfArm.quick_stop,EndOfArm.set_velocity,EndOfArm.startup,EndOfArm.step_collision_avoidance,EndOfArm.stow,EndOfArm.unpause_sentry,EndOfArmClient.TODOwait_on_motion_finish,EndOfArmClient.TODOwait_on_motion_start,EndOfArmClient.change_handedness,EndOfArmClient.disable_torque,EndOfArmClient.do_ping,EndOfArmClient.enable_torque,EndOfArmClient.hold_position,EndOfArmClient.home,EndOfArmClient.is_homed,EndOfArmClient.is_moving,EndOfArmClient.is_tool_present,EndOfArmClient.move_by,EndOfArmClient.move_by_mm,EndOfArmClient.move_to,EndOfArmClient.move_to_mm,EndOfArmClient.pause_sentry,EndOfArmClient.pose,EndOfArmClient.quick_stop,EndOfArmClient.set_velocity,EndOfArmClient.stop,EndOfArmClient.stow,EndOfArmClient.unpause_sentry,EndOfArmClient.wait_on_motion_finish,EndOfArmClient.wait_on_motion_start,"
            Case 4: Return ",EndOfArmForwardKinematics.tool_fk,EndOfArmLoop.enable_rate_logging,EndOfArmLoop.get_rate_log,EndOfArmLoop.is_homed,EndOfArmLoop.pull_status,EndOfArmLoop.push_command,EndOfArmLoop.startup,EndOfArmLoop.step_collision_avoidance,EndOfArmLoop.step_sentry,EndOfArmLoop.stop,EndOfArmStatusThread.run,EndOfArmStatusThread.step,GripperCameraLuxonis.focus_roi,GripperCameraLuxonis.get_frames,GripperCameraLuxonis.get_gripper_intrinsics,GripperCameraLuxonis.is_open,GripperCameraLuxonis.set_auto_exposure,GripperCameraLuxonis.set_auto_white_balance,GripperCameraLuxonis.set_manual_exposure,GripperCameraLuxonis.set_manual_white_balance,GripperCameraLuxonis.stop,GripperConversion.aperture_angle_degrees_to_servo_angle_degrees,GripperConversion.aperture_m_to_aperture_angle_degrees,GripperConversion.aperture_m_to_servo_angle_degrees,GripperConversion.aperture_to_finger_rad,GripperConversion.aperture_to_robotis,GripperConversion.aperture_to_servo,GripperConversion.finger_rad_to_aperture,GripperConversion.finger_to_robotis,GripperConversion.finger_to_servo,GripperConversion.get_status,GripperConversion.robotis_to_aperture,GripperConversion.robotis_to_finger,GripperConversion.servo_angle_degrees_to_aperture_angle_degrees,GripperConversion.servo_angle_degrees_to_aperture_m,GripperConversion.servo_to_aperture,GripperConversion.servo_to_finger,GripperConversion.status_to_all,GripperHandedness.get_joint_targets,GripperHandedness.get_name,GripperHandedness.move_to,GripperHandedness.opposite,GripperHandedness.play_sound_file,GripperSlider.close,GripperSlider.connect,GripperSlider.get_value,Head.get_joint,Head.home,Head.move_by,Head.move_to,Head.pose,Head.set_velocity,Head.startup,HeadAtlas.pixel,HeadAtlas.row_slice,HeadAtlas.uv,HomeRobotZmqClient.arm_to,HomeRobotZmqClient.at_goal,"
            Case 5: Return ",HomeRobotZmqClient.blocking_spin,HomeRobotZmqClient.blocking_spin_rerun,HomeRobotZmqClient.blocking_spin_servo,HomeRobotZmqClient.blocking_spin_state,HomeRobotZmqClient.close_gripper,HomeRobotZmqClient.execute_trajectory,HomeRobotZmqClient.get_base_pose,HomeRobotZmqClient.get_camera_K,HomeRobotZmqClient.get_ee_pose,HomeRobotZmqClient.get_ee_rgbd,HomeRobotZmqClient.get_frame_pose,HomeRobotZmqClient.get_gripper_position,HomeRobotZmqClient.get_head_pose,HomeRobotZmqClient.get_head_rgbd,HomeRobotZmqClient.get_images,HomeRobotZmqClient.get_joint_efforts,HomeRobotZmqClient.get_joint_positions,HomeRobotZmqClient.get_joint_state,HomeRobotZmqClient.get_joint_velocities,HomeRobotZmqClient.get_observation,HomeRobotZmqClient.get_pan_tilt,HomeRobotZmqClient.get_pose_graph,HomeRobotZmqClient.get_robot_model,HomeRobotZmqClient.get_servo_observation,HomeRobotZmqClient.get_six_joints,HomeRobotZmqClient.get_zmq_context,HomeRobotZmqClient.gripper_to,HomeRobotZmqClient.head_to,HomeRobotZmqClient.in_manipulation_mode,HomeRobotZmqClient.in_navigation_mode,HomeRobotZmqClient.is_running,HomeRobotZmqClient.is_up_to_date,HomeRobotZmqClient.last_motion_failed,HomeRobotZmqClient.look_at_ee,HomeRobotZmqClient.look_front,HomeRobotZmqClient.move_base_to,HomeRobotZmqClient.move_to_manip_posture,HomeRobotZmqClient.move_to_nav_posture,HomeRobotZmqClient.open_gripper,HomeRobotZmqClient.out_of_date,HomeRobotZmqClient.reset,HomeRobotZmqClient.robot_to,HomeRobotZmqClient.say,HomeRobotZmqClient.say_sync,HomeRobotZmqClient.send_action,HomeRobotZmqClient.send_message,HomeRobotZmqClient.set_base_velocity,HomeRobotZmqClient.set_velocity,HomeRobotZmqClient.solve_ik,HomeRobotZmqClient.start,HomeRobotZmqClient.stop,HomeRobotZmqClient.switch_to_manipulation_mode,HomeRobotZmqClient.switch_to_navigation_mode,"
            Case 6: Return ",HomeRobotZmqClient.update_servo,HomeRobotZmqClient.wait_for_waypoint,IKSolverBase.compute_fk,IKSolverBase.compute_ik,IKSolverBase.get_dof,IKSolverBase.get_frame_pose,IKSolverBase.get_num_controllable_joints,IMUBase.calculate_tilt_angle,IMUBase.get_quaternion,IMUBase.get_status,IMUBase.pretty_print,IMUBase.quat_to_ypr,IMUBase.unpack_status,Lift.follow_trajectory,Lift.get_soft_motion_limits,Lift.get_trajectory_time_remaining,Lift.get_trajectory_ts,Lift.home,Lift.is_trajectory_active,Lift.motor_current_to_translate_force,Lift.motor_rad_to_translate_m,Lift.move_by,Lift.move_to,Lift.pretty_print,Lift.pull_status,Lift.push_command,Lift.set_i_feedforward_payload,Lift.set_soft_motion_limit_max,Lift.set_soft_motion_limit_min,Lift.set_soft_motion_limits,Lift.set_velocity,Lift.startup,Lift.step_sentry,Lift.stop,Lift.stop_trajectory,Lift.translate_force_to_motor_current,Lift.translate_m_to_motor_rad,Lift.translate_to_motor_rad,Lift.update_trajectory,MobileBaseImuCalibrator.calculate_error,MobileBaseImuCalibrator.calculate_normalization,MobileBaseImuCalibrator.get_calibration_options,MobileBaseImuCalibrator.get_names_of_parameters_to_fit,MobileBaseImuCalibrator.initial_parameters,MobileBaseImuCalibrator.load_data,MobileBaseImuCalibrator.pack_parameters,MobileBaseImuCalibrator.parameter_error_term,MobileBaseImuCalibrator.post_fit_processing,MobileBaseImuCalibrator.print_data,MobileBaseImuCalibrator.qc_draw_geometries,MobileBaseImuCalibrator.set_soft_constraints,MobileBaseImuCalibrator.unpack_parameters,MobileBaseImuCalibrator.visualize_data,MobileBaseImuCalibrator.visualize_fit,OmniBase.base_vel_to_motor_vel,OmniBase.compute_motor_acceleration,OmniBase.compute_wheel_acceleration,OmniBase.disable_guarded_mode,OmniBase.enable_freewheel_mode,OmniBase.enable_guarded_mode,"
            Case 7: Return ",OmniBase.enable_hold_mode,OmniBase.enable_pos_incr_mode,OmniBase.enable_rate_logging,OmniBase.get_odom,OmniBase.get_rate_log,OmniBase.hard_stop,OmniBase.is_homed,OmniBase.is_sync_required,OmniBase.load_rpc_results,OmniBase.motor_vel_to_base_vel,OmniBase.move_by,OmniBase.pause_transport,OmniBase.pretty_print,OmniBase.pull_status,OmniBase.push_command,OmniBase.rotate_by,OmniBase.set_curr_max_accel_w_r,OmniBase.set_curr_max_accel_xy_m,OmniBase.set_curr_max_vel_w_r,OmniBase.set_curr_max_vel_xy_m,OmniBase.set_guarded_contact_sensitivity,OmniBase.set_velocity,OmniBase.startup,OmniBase.step_sentry,OmniBase.stop,OmniBase.translate_by,OmniBase.unpause_transport,OmniBase.wait_until_at_setpoint,OmniBase.wait_while_is_moving,OmniBase.wheel_move_by,OmniBase.wheel_move_to,OmniBaseClient.enable_freewheel_mode,OmniBaseClient.enable_hold_mode,OmniBaseClient.get_guarded_contact_modes,OmniBaseClient.hard_stop,OmniBaseClient.is_moving,OmniBaseClient.rotate_by,OmniBaseClient.set_guarded_contact_sensitivity,OmniBaseClient.set_velocity,OmniBaseClient.stop,OmniBaseClient.translate_by,OmniBaseClient.wheel_move_by,OmniBaseClient.wheel_move_to,ParallelGripper.home,ParallelGripper.mm_to_servo_rad,ParallelGripper.move_by,ParallelGripper.move_by_mm,ParallelGripper.move_to,ParallelGripper.move_to_mm,ParallelGripper.pose,ParallelGripper.pretty_print,ParallelGripper.pull_status,ParallelGripper.servo_rad_to_mm,ParallelGripper.set_velocity,ParallelGripper.startup,ParallelGripper.step_sentry,ParallelGripperClient.move_by_mm,ParallelGripperClient.move_to_mm,ParallelGripperMetadata.actuator_to_aperture,ParallelGripperMetadata.actuator_to_command,ParallelGripperMetadata.aperture_to_actuator,ParallelGripperMetadata.client_class,ParallelGripperMetadata.command_to_actuator,"
            Case 8: Return ",ParallelGripperMetadata.command_to_urdf,ParallelGripperMetadata.status_to_metadata,ParallelGripperMetadata.urdf_to_command,Pimu.board_reset,Pimu.cliff_event_reset,Pimu.get_cpu_temp,Pimu.get_current,Pimu.get_temp,Pimu.get_voltage,Pimu.imu_reset,Pimu.pack_config,Pimu.pack_trigger,Pimu.pretty_print,Pimu.pull_status,Pimu.push_command,Pimu.rpc_board_info_reply,Pimu.rpc_config_reply,Pimu.rpc_motor_sync_reply,Pimu.rpc_status_reply,Pimu.rpc_trigger_reply,Pimu.runstop_event_reset,Pimu.runstop_event_trigger,Pimu.set_buzzer_off,Pimu.set_buzzer_on,Pimu.set_fan_off,Pimu.set_fan_on,Pimu.startup,Pimu.step_sentry,Pimu.stop,Pimu.trigger_beep,Pimu.trigger_motor_sync,Pimu.unpack_board_info,Pimu.unpack_status,PimuBase.board_reset,PimuBase.cliff_event_reset,PimuBase.disable_firmware_trace,PimuBase.enable_firmware_trace,PimuBase.get_cpu_temp,PimuBase.get_current,PimuBase.get_current_charge,PimuBase.get_current_efuse,PimuBase.get_current_shunt,PimuBase.get_temp,PimuBase.get_tilt_type,PimuBase.get_voltage,PimuBase.imu_reset,PimuBase.is_ready_for_sync,PimuBase.pack_config,PimuBase.pack_trigger,PimuBase.pretty_print,PimuBase.pull_load_test,PimuBase.pull_status,PimuBase.pull_status_async,PimuBase.pull_status_aux,PimuBase.push_command,PimuBase.push_command_async,PimuBase.push_load_test,PimuBase.read_firmware_trace,PimuBase.rpc_board_info_reply,PimuBase.rpc_config_reply,PimuBase.rpc_motor_sync_reply,PimuBase.rpc_read_firmware_trace_reply,PimuBase.rpc_status_reply,PimuBase.rpc_trigger_reply,PimuBase.runstop_event_reset,PimuBase.runstop_event_trigger,PimuBase.set_buzzer_off,PimuBase.set_buzzer_on,PimuBase.set_config,PimuBase.set_fan_off,PimuBase.set_fan_on,PimuBase.startup,PimuBase.step_sentry,PimuBase.stop,PimuBase.trigger_beep,PimuBase.trigger_lightbar_test,PimuBase.trigger_motor_sync,"
            Case 9: Return ",PimuBase.unpack_board_info,PimuBase.unpack_status,Pimu_Protocol_P0.unpack_status,Pimu_Protocol_P1.disable_firmware_trace,Pimu_Protocol_P1.enable_firmware_trace,Pimu_Protocol_P1.read_firmware_trace,Pimu_Protocol_P1.rpc_read_firmware_trace_reply,Pimu_Protocol_P1.unpack_status,Pimu_Protocol_P2.disable_firmware_trace,Pimu_Protocol_P2.enable_firmware_trace,Pimu_Protocol_P2.read_firmware_trace,Pimu_Protocol_P2.rpc_read_firmware_trace_reply,Pimu_Protocol_P2.unpack_debug_trace,Pimu_Protocol_P2.unpack_print_trace,Pimu_Protocol_P2.unpack_status,Pimu_Protocol_P3.is_ready_for_sync,Pimu_Protocol_P3.pull_load_test,Pimu_Protocol_P3.pull_status_aux,Pimu_Protocol_P3.push_load_test,Pimu_Protocol_P3.rpc_load_test_pull_reply,Pimu_Protocol_P3.rpc_load_test_push_reply,Pimu_Protocol_P3.rpc_motor_sync_reply,Pimu_Protocol_P3.rpc_status_aux_reply,Pimu_Protocol_P3.trigger_motor_sync,Pimu_Protocol_P3.unpack_motor_sync_reply,Pimu_Protocol_P3.unpack_status_aux,Pimu_Protocol_P4.unpack_status,Pimu_Protocol_P5.unpack_status,Pimu_Protocol_P6.unpack_status,PowerPeriphBase.board_reset,PowerPeriphBase.enable_rate_logging,PowerPeriphBase.get_periph_power_state,PowerPeriphBase.get_rate_log,PowerPeriphBase.get_runstop_cause,PowerPeriphBase.load_rpc_results,PowerPeriphBase.pause_transport,PowerPeriphBase.pretty_print,PowerPeriphBase.pull_status,PowerPeriphBase.push_command,PowerPeriphBase.startup,PowerPeriphBase.step_sentry,PowerPeriphBase.stop,PowerPeriphBase.trigger_motor_sync,PowerPeriphBase.unpause_transport,Robot.custom_excepthook,Robot.disable_collision_mgmt,Robot.enable_collision_mgmt,Robot.follow_trajectory,Robot.get_status,Robot.get_stow_pos,Robot.home,Robot.is_calibrated,Robot.is_homed,Robot.is_trajectory_active,Robot.pretty_print,Robot.push_command,Robot.push_command_coro,"
            Case 10: Return ",Robot.set_guarded_contact_sensitivity,Robot.start_event_loop,Robot.startup,Robot.stop,Robot.stop_event_loop,Robot.stop_trajectory,Robot.stow,Robot.wait_command,RobotClient.clear_runstop,RobotClient.get_guarded_contact_modes,RobotClient.home,RobotClient.is_homed,RobotClient.is_moving,RobotClient.is_runstopped,RobotClient.pause_sentry,RobotClient.run,RobotClient.set_guarded_contact_sensitivity,RobotClient.stow,RobotClient.trigger_motor_sync,RobotClient.trigger_runstop,RobotClient.unpause_sentry,RobotClient.wait_command,RobotClient.wait_on_motion_finish,RobotClient.wait_on_motion_start,RobotClientLineSensorLoop.apply_tare,RobotClientLineSensorLoop.calibrated_sensors,RobotClientLineSensorLoop.is_sensor_updated,RobotClientLineSensorLoop.pull_status,RobotClientLineSensorLoop.stop,RobotClientLineSensorLoop.uncalibrated_sensors,RobotClientLineSensorLoop.wait_on_sensor_updated,RobotCollision.disable_model,RobotCollision.enable_model,RobotCollision.startup,RobotCollision.step,RobotCollisionCompute.alert,RobotCollisionCompute.is_link_in_collsion,RobotCollisionCompute.pretty_print,RobotCollisionCompute.startup,RobotCollisionCompute.step,RobotCollisionCompute.was_link_in_collsion,RobotCollisionMgmt.alert,RobotCollisionMgmt.check_pts_in_cube,RobotCollisionMgmt.disable,RobotCollisionMgmt.enable,RobotCollisionMgmt.get_joint_configuration,RobotCollisionMgmt.get_joint_motor,RobotCollisionMgmt.is_link_in_collsion,RobotCollisionMgmt.pretty_print,RobotCollisionMgmt.startup,RobotCollisionMgmt.step,RobotCollisionMgmt.stop,RobotCollisionMgmt.was_link_in_collsion,RobotCollisionModel.limit,RobotCollisionModel.step,RobotCore.clear_runstop,RobotCore.get_rate_log,RobotCore.get_status,RobotCore.get_status_aux,RobotCore.get_subsystem,RobotCore.home,RobotCore.is_homed,RobotCore.is_runstopped,"
            Case 11: Return ",RobotCore.is_stowed,RobotCore.load_rpc_results,RobotCore.pause_transport,RobotCore.pretty_print,RobotCore.pull_status,RobotCore.pull_status_aux,RobotCore.push_command,RobotCore.startup,RobotCore.stop,RobotCore.stow,RobotCore.trigger_motor_sync,RobotCore.trigger_runstop,RobotCore.unpause_transport,RobotCore.wait_command,RobotDynamixelThread.run,RobotJoints.actuator_to_aperture,RobotJoints.actuator_to_command,RobotJoints.actuator_to_command_velocity,RobotJoints.actuator_to_normalized,RobotJoints.actuator_to_urdf,RobotJoints.actuator_to_urdf_velocity,RobotJoints.aperture_to_actuator,RobotJoints.aperture_to_normalized,RobotJoints.aperture_to_urdf,RobotJoints.command_to_actuator,RobotJoints.command_to_actuator_velocity,RobotJoints.command_to_urdf,RobotJoints.command_to_urdf_velocity,RobotJoints.conversion_gain,RobotJoints.convert_delta,RobotJoints.get_base_params,RobotJoints.get_gripper,RobotJoints.get_gripper_model,RobotJoints.get_joint_params,RobotJoints.gripper_name,RobotJoints.normalized_to_actuator,RobotJoints.normalized_to_aperture,RobotJoints.normalized_to_urdf,RobotJoints.position_independent_velocity_limit,RobotJoints.raise_joint_specific_warning,RobotJoints.to_subsystem_units,RobotJoints.urdf_to_actuator,RobotJoints.urdf_to_actuator_velocity,RobotJoints.urdf_to_aperture,RobotJoints.urdf_to_command,RobotJoints.urdf_to_command_velocity,RobotJoints.urdf_to_normalized,RobotJoints.velocity_limit,RobotModel.get_config,RobotModel.get_dof,RobotModel.get_footprint,RobotModel.set_camera_to_head,RobotModel.set_config,RobotModel.set_head_config,RobotMonitor.monitor_base_bump_event,RobotMonitor.monitor_base_cliff_event,RobotMonitor.monitor_current,RobotMonitor.monitor_dynamixel_flags,RobotMonitor.monitor_guarded_contact,RobotMonitor.monitor_over_tilt_alert,"
            Case 12: Return ",RobotMonitor.monitor_runstop,RobotMonitor.monitor_voltage,RobotMonitor.monitor_wrist_single_tap,RobotMonitor.startup,RobotMonitor.step,RobotMovementController.start_movement,RobotMovementController.stop,RobotPose.to_dict,RobotSentry.startup,RobotSentry.step,RobotServer.cb_routine_update_controller,RobotServer.is_homed,RobotServer.pause_sentry,RobotServer.publish_status_msg,RobotServer.run_controller,RobotServer.startup,RobotServer.stop,RobotServer.unpause_sentry,RobotServer.update_cpu_status,RobotThread.run,RobotTrace.add_trace_callback,RobotTrace.cleanup,RobotTrace.default_trace,RobotTrace.get_trace,RobotTrace.step,RoutineEndOfArmHome.cancel,RoutineRobotHome.cancel,RoutineRobotStow.run,SentryOmniBaseGuardedContact.step,Stepper.board_reset,Stepper.current_to_effort,Stepper.current_to_torque,Stepper.disable_guarded_mode,Stepper.disable_runstop,Stepper.disable_sync_mode,Stepper.effort_to_current,Stepper.enable_current,Stepper.enable_freewheel,Stepper.enable_guarded_mode,Stepper.enable_hold,Stepper.enable_pos_pid,Stepper.enable_pos_traj,Stepper.enable_pos_traj_incr,Stepper.enable_runstop,Stepper.enable_safety,Stepper.enable_sync_mode,Stepper.enable_vel_pid,Stepper.enable_vel_traj,Stepper.expand_protocol_methods,Stepper.get_chip_id,Stepper.mark_position,Stepper.menu_transaction,Stepper.pack_command,Stepper.pack_gains,Stepper.pack_motion_limits,Stepper.pack_trigger,Stepper.pretty_print,Stepper.print_menu,Stepper.pull_status,Stepper.push_command,Stepper.read_encoder_calibration_from_YAML,Stepper.read_encoder_calibration_from_flash,Stepper.read_gains_from_flash,Stepper.reset_motion_gen,Stepper.reset_pos_calibrated,Stepper.rpc_board_info_reply,Stepper.rpc_command_reply,Stepper.rpc_enc_calib_reply,Stepper.rpc_gains_reply,Stepper.rpc_load_test_reply,Stepper.rpc_menu_on_reply,"
            Case 13: Return ",Stepper.rpc_motion_limits_reply,Stepper.rpc_read_gains_from_flash_reply,Stepper.rpc_status_reply,Stepper.rpc_trigger_reply,Stepper.set_command,Stepper.set_gains,Stepper.set_load_test,Stepper.set_motion_limits,Stepper.set_pos_calibrated,Stepper.startup,Stepper.step_sentry,Stepper.stop,Stepper.torque_to_current,Stepper.turn_menu_interface_on,Stepper.turn_rpc_interface_on,Stepper.unpack_board_info,Stepper.unpack_gains,Stepper.unpack_status,Stepper.wait_until_at_setpoint,Stepper.write_encoder_calibration_to_YAML,Stepper.write_encoder_calibration_to_flash,Stepper.write_gains_to_YAML,Stepper.write_gains_to_flash,StepperAux.pull_load_test,StepperAux.pull_status_aux,StepperAux.push_load_test,StepperBase.board_reset,StepperBase.check_nan_value,StepperBase.current_to_effort,StepperBase.current_to_effort_pct,StepperBase.current_to_effort_ticks,StepperBase.current_to_torque,StepperBase.disable_firmware_trace,StepperBase.disable_guarded_mode,StepperBase.disable_runstop,StepperBase.disable_sync_mode,StepperBase.effort_pct_to_current,StepperBase.effort_ticks_to_current,StepperBase.effort_to_current,StepperBase.enable_current,StepperBase.enable_firmware_trace,StepperBase.enable_freewheel,StepperBase.enable_guarded_mode,StepperBase.enable_hold,StepperBase.enable_pos_pid,StepperBase.enable_pos_traj,StepperBase.enable_pos_traj_incr,StepperBase.enable_pos_traj_waypoint,StepperBase.enable_rate_logging,StepperBase.enable_runstop,StepperBase.enable_safety,StepperBase.enable_sync_mode,StepperBase.enable_vel_pid,StepperBase.enable_vel_traj,StepperBase.get_chip_id,StepperBase.get_rate_log,StepperBase.get_stepper_type,StepperBase.is_sync_required,StepperBase.load_rpc_results,StepperBase.mark_position,StepperBase.mark_position_on_contact,StepperBase.menu_transaction,StepperBase.pack_command,"
            Case 14: Return ",StepperBase.pack_gains,StepperBase.pack_motion_limits,StepperBase.pack_trajectory_segment,StepperBase.pack_trigger,StepperBase.pause_transport,StepperBase.pretty_print,StepperBase.print_menu,StepperBase.pull_load_test,StepperBase.pull_status,StepperBase.pull_status_async,StepperBase.pull_status_aux,StepperBase.push_command,StepperBase.push_command_async,StepperBase.push_load_test,StepperBase.read_encoder_calibration_from_YAML,StepperBase.read_encoder_calibration_from_flash,StepperBase.read_gains_from_flash,StepperBase.read_stepper_type_from_flash,StepperBase.reset_mark_position_on_contact,StepperBase.reset_motion_gen,StepperBase.reset_pos_calibrated,StepperBase.rpc_board_info_reply,StepperBase.rpc_command_reply,StepperBase.rpc_enc_calib_reply,StepperBase.rpc_gains_reply,StepperBase.rpc_load_test_reply,StepperBase.rpc_menu_on_reply,StepperBase.rpc_motion_limits_reply,StepperBase.rpc_read_firmware_trace_reply,StepperBase.rpc_read_gains_from_flash_reply,StepperBase.rpc_reset_traj_reply,StepperBase.rpc_set_next_traj_seg_reply,StepperBase.rpc_start_new_traj_reply,StepperBase.rpc_status_reply,StepperBase.rpc_trigger_reply,StepperBase.set_command,StepperBase.set_gains,StepperBase.set_load_test,StepperBase.set_motion_limits,StepperBase.set_next_trajectory_segment,StepperBase.set_pos_calibrated,StepperBase.start_waypoint_trajectory,StepperBase.startup,StepperBase.step_sentry,StepperBase.stop,StepperBase.stop_waypoint_trajectory,StepperBase.torque_to_current,StepperBase.turn_menu_interface_on,StepperBase.turn_rpc_interface_on,StepperBase.unpack_board_info,StepperBase.unpack_gains,StepperBase.unpack_status,StepperBase.unpause_transport,StepperBase.wait_until_at_setpoint,StepperBase.wait_while_is_moving,StepperBase.write_encoder_calibration_to_YAML,"
            Case 15: Return ",StepperBase.write_encoder_calibration_to_flash,StepperBase.write_gains_to_YAML,StepperBase.write_gains_to_flash,StepperBase.write_stepper_type_to_flash,StepperCalibration.get_chip_id,StepperCalibration.menu_transaction,StepperCalibration.print_menu,StepperCalibration.read_encoder_calibration_from_YAML,StepperCalibration.read_encoder_calibration_from_flash,StepperCalibration.turn_menu_interface_on,StepperCalibration.turn_rpc_interface_on,StepperCalibration.write_encoder_calibration_to_YAML,StepperCalibration.write_encoder_calibration_to_flash,StepperHelpers.check_nan_value,StepperHelpers.current_to_effort_pct,StepperHelpers.current_to_effort_ticks,StepperHelpers.effort_pct_to_current,StepperHelpers.effort_ticks_to_current,StepperHelpers.get_decay_mode,StepperHelpers.get_stepper_type,StepperHelpers.get_temperature,StepperHelpers.get_toff_time,StepperHelpers.get_voltage,StepperHelpers.read_stepper_type_from_flash,StepperHelpers.write_stepper_type_to_flash,StepperMotion.disable_guarded_mode,StepperMotion.disable_runstop,StepperMotion.disable_sync_mode,StepperMotion.enable_current,StepperMotion.enable_freewheel,StepperMotion.enable_guarded_mode,StepperMotion.enable_hold,StepperMotion.enable_pos_pid,StepperMotion.enable_pos_traj,StepperMotion.enable_pos_traj_incr,StepperMotion.enable_runstop,StepperMotion.enable_safety,StepperMotion.enable_sync_mode,StepperMotion.enable_vel_pid,StepperMotion.enable_vel_traj,StepperMotion.is_sync_required,StepperMotion.set_command,StepperMotion.set_guarded_contact_sensitivity,StepperMotion.set_motion_limits,StepperMotion.step_sentry,StepperMotion.wait_until_at_setpoint,StepperMotion.wait_while_is_moving,StepperTrace.disable_firmware_trace,StepperTrace.enable_firmware_trace,StepperTrace.read_firmware_trace,Stepper_Protocol_P0.pretty_print,"
            Case 16: Return ",Stepper_Protocol_P0.unpack_status,Stepper_Protocol_P1.disable_firmware_trace,Stepper_Protocol_P1.enable_firmware_trace,Stepper_Protocol_P1.enable_pos_traj_waypoint,Stepper_Protocol_P1.pack_trajectory_segment,Stepper_Protocol_P1.pretty_print,Stepper_Protocol_P1.read_firmware_trace,Stepper_Protocol_P1.rpc_read_firmware_trace_reply,Stepper_Protocol_P1.rpc_reset_traj_reply,Stepper_Protocol_P1.rpc_set_next_traj_seg_reply,Stepper_Protocol_P1.rpc_start_new_traj_reply,Stepper_Protocol_P1.set_next_trajectory_segment,Stepper_Protocol_P1.start_waypoint_trajectory,Stepper_Protocol_P1.stop_waypoint_trajectory,Stepper_Protocol_P1.unpack_debug_trace,Stepper_Protocol_P1.unpack_status,Stepper_Protocol_P2.disable_firmware_trace,Stepper_Protocol_P2.enable_firmware_trace,Stepper_Protocol_P2.read_firmware_trace,Stepper_Protocol_P2.rpc_read_firmware_trace_reply,Stepper_Protocol_P2.unpack_debug_trace,Stepper_Protocol_P2.unpack_print_trace,Stepper_Protocol_P2.unpack_status,Stepper_Protocol_P3.pull_load_test,Stepper_Protocol_P3.pull_status_aux,Stepper_Protocol_P3.push_load_test,Stepper_Protocol_P3.rpc_command_reply,Stepper_Protocol_P3.rpc_load_test_pull_reply,Stepper_Protocol_P3.rpc_load_test_push_reply,Stepper_Protocol_P3.rpc_set_next_traj_seg_reply,Stepper_Protocol_P3.rpc_start_new_traj_reply,Stepper_Protocol_P3.rpc_status_aux_reply,Stepper_Protocol_P3.unpack_command_reply,Stepper_Protocol_P3.unpack_status_aux,Stepper_Protocol_P4.get_voltage,Stepper_Protocol_P4.pack_gains,Stepper_Protocol_P4.unpack_gains,Stepper_Protocol_P4.unpack_status,Stepper_Protocol_P5.read_stepper_type_from_flash,Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply,Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply,Stepper_Protocol_P5.write_stepper_type_to_flash,Stepper_Protocol_P7.foo,"
            Case 17: Return ",Stepper_Protocol_P8.set_command,StretchGripper.home,StretchGripper.move_by,StretchGripper.move_to,StretchGripper.pct_to_world_rad,StretchGripper.pose,StretchGripper.pretty_print,StretchGripper.pull_status,StretchGripper.set_velocity,StretchGripper.startup,StretchGripper.step_sentry,StretchGripper.world_rad_to_pct,StretchGripper3Pro.home,StretchGripper3Pro.pull_status,StretchGripper3Pro.step_sentry,StretchGripperMetadata.actuator_to_aperture,StretchGripperMetadata.actuator_to_command,StretchGripperMetadata.aperture_to_actuator,StretchGripperMetadata.client_class,StretchGripperMetadata.command_to_actuator,StretchGripperMetadata.command_to_urdf,StretchGripperMetadata.status_to_metadata,StretchGripperMetadata.urdf_to_command,ToolStretchGripper.get_joint_configuration,ToolStretchGripper.stow,Wacc.board_reset,Wacc.pack_command,Wacc.pack_config,Wacc.pretty_print,Wacc.pull_status,Wacc.push_command,Wacc.rpc_board_info_reply,Wacc.rpc_command_reply,Wacc.rpc_config_reply,Wacc.rpc_status_reply,Wacc.set_D2,Wacc.set_D3,Wacc.startup,Wacc.stop,Wacc.unpack_board_info,Wacc.unpack_status,WaccBase.board_reset,WaccBase.disable_firmware_trace,WaccBase.enable_firmware_trace,WaccBase.pack_command,WaccBase.pack_config,WaccBase.pretty_print,WaccBase.pull_load_test,WaccBase.pull_status,WaccBase.pull_status_async,WaccBase.push_command,WaccBase.push_command_async,WaccBase.push_load_test,WaccBase.read_firmware_trace,WaccBase.rpc_board_info_reply,WaccBase.rpc_command_reply,WaccBase.rpc_config_reply,WaccBase.rpc_enable_transport_v1_reply,WaccBase.rpc_read_firmware_trace_reply,WaccBase.rpc_status_reply,WaccBase.set_D2,WaccBase.set_D3,WaccBase.startup,WaccBase.stop,WaccBase.unpack_board_info,WaccBase.unpack_status,Wacc_Protocol_P0.unpack_status,Wacc_Protocol_P1.disable_firmware_trace,"
            Case 18: Return ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply,"
            Case Else: Return ""
        End Select
    End Function
    Private Function NativeGroupChunk(ByVal idx As Integer) As String
        Select Case idx
            Case 0: Return ",vendor_native,"
            Case Else: Return ""
        End Select
    End Function
    Public Function HasNativeMethod(ByVal name As String) As Boolean
        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False
        Dim needle As String = "," & name & ","
        For i As Integer = 0 To 18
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

Public Class StretchRunstopModeCmd
    Public Const Magic As Integer = 1464995585
    Public CtrlModeCode As Integer
    Public RunstopEngageBit As Integer
    Public HomeLiftArmBit As Integer
    Public WaccSafetyFlag As Integer
    Public WatchdogMs As Integer
    Public Shared Function Sample() As StretchRunstopModeCmd
        Dim r As New StretchRunstopModeCmd()
        r.CtrlModeCode = 1
        r.RunstopEngageBit = 0
        r.HomeLiftArmBit = 1
        r.WaccSafetyFlag = 1
        r.WatchdogMs = 200
        Return r
    End Function
    Public Function Validate() As Boolean
        If CtrlModeCode < 0 OrElse CtrlModeCode > 4 Then Return False
        If RunstopEngageBit < 0 OrElse RunstopEngageBit > 1 Then Return False
        If HomeLiftArmBit < 0 OrElse HomeLiftArmBit > 1 Then Return False
        If WaccSafetyFlag < 0 OrElse WaccSafetyFlag > 1 Then Return False
        If WatchdogMs < 20 OrElse WatchdogMs > 5000 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, CtrlModeCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, RunstopEngageBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, HomeLiftArmBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, WaccSafetyFlag)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, WatchdogMs)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As StretchRunstopModeCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New StretchRunstopModeCmd()
        r.CtrlModeCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.RunstopEngageBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.HomeLiftArmBit = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.WaccSafetyFlag = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.WatchdogMs = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class StretchMobileArmCmd
    Public Const Magic As Integer = 1464995586
    Public AxisGroupCode As Integer
    Public BaseVxMmS As Integer
    Public LiftPosMm As Integer
    Public ArmExtMm As Integer
    Public BaseWzMradS As Integer
    Public Shared Function Sample() As StretchMobileArmCmd
        Dim r As New StretchMobileArmCmd()
        r.AxisGroupCode = 1
        r.BaseVxMmS = 220
        r.LiftPosMm = 620
        r.ArmExtMm = 280
        r.BaseWzMradS = 0
        Return r
    End Function
    Public Function Validate() As Boolean
        If AxisGroupCode < 0 OrElse AxisGroupCode > 3 Then Return False
        If BaseVxMmS < -600 OrElse BaseVxMmS > 600 Then Return False
        If LiftPosMm < 0 OrElse LiftPosMm > 1100 Then Return False
        If ArmExtMm < 0 OrElse ArmExtMm > 520 Then Return False
        If BaseWzMradS < -1500 OrElse BaseWzMradS > 1500 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, AxisGroupCode)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, BaseVxMmS)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, LiftPosMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, ArmExtMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, BaseWzMradS)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As StretchMobileArmCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New StretchMobileArmCmd()
        r.AxisGroupCode = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.BaseVxMmS = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.LiftPosMm = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.ArmExtMm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.BaseWzMradS = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class StretchDexWristGripperCmd
    Public Const Magic As Integer = 1464995587
    Public WristYawMrad As Integer
    Public WristPitchMrad As Integer
    Public GripperPct As Integer
    Public HeadPanMrad As Integer
    Public HeadTiltMrad As Integer
    Public Shared Function Sample() As StretchDexWristGripperCmd
        Dim r As New StretchDexWristGripperCmd()
        r.WristYawMrad = 120
        r.WristPitchMrad = -250
        r.GripperPct = 50
        r.HeadPanMrad = 0
        r.HeadTiltMrad = -400
        Return r
    End Function
    Public Function Validate() As Boolean
        If WristYawMrad < -1750 OrElse WristYawMrad > 3900 Then Return False
        If WristPitchMrad < -1570 OrElse WristPitchMrad > 560 Then Return False
        If GripperPct < -100 OrElse GripperPct > 100 Then Return False
        If HeadPanMrad < -3800 OrElse HeadPanMrad > 1600 Then Return False
        If HeadTiltMrad < -1600 OrElse HeadTiltMrad > 450 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, WristYawMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, WristPitchMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, GripperPct)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, HeadPanMrad)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, HeadTiltMrad)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As StretchDexWristGripperCmd
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New StretchDexWristGripperCmd()
        r.WristYawMrad = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.WristPitchMrad = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.GripperPct = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.HeadPanMrad = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.HeadTiltMrad = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class StretchRobotTelemetry
    Public Const Magic As Integer = 1464995588
    Public RunstopActiveBit As Integer
    Public HomedReadyBit As Integer
    Public PackVoltageMv As Integer
    Public LiftMeasMm As Integer
    Public ArmMeasMm As Integer
    Public Shared Function Sample() As StretchRobotTelemetry
        Dim r As New StretchRobotTelemetry()
        r.RunstopActiveBit = 0
        r.HomedReadyBit = 1
        r.PackVoltageMv = 12800
        r.LiftMeasMm = 618
        r.ArmMeasMm = 279
        Return r
    End Function
    Public Function Validate() As Boolean
        If RunstopActiveBit < 0 OrElse RunstopActiveBit > 1 Then Return False
        If HomedReadyBit < 0 OrElse HomedReadyBit > 1 Then Return False
        If PackVoltageMv < 10500 OrElse PackVoltageMv > 14600 Then Return False
        If LiftMeasMm < 0 OrElse LiftMeasMm > 1100 Then Return False
        If ArmMeasMm < 0 OrElse ArmMeasMm > 520 Then Return False
        Return True
    End Function
    Public Function Encode(ByVal outBuf As Byte()) As Integer
        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1
        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)
        UwRosV2VbRobot.WriteI32Le(outBuf, 4, RunstopActiveBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 8, HomedReadyBit)
        UwRosV2VbRobot.WriteI32Le(outBuf, 12, PackVoltageMv)
        UwRosV2VbRobot.WriteI32Le(outBuf, 16, LiftMeasMm)
        UwRosV2VbRobot.WriteI32Le(outBuf, 20, ArmMeasMm)
        Return 24
    End Function
    Public Shared Function Decode(ByVal data As Byte()) As StretchRobotTelemetry
        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing
        Dim r As New StretchRobotTelemetry()
        r.RunstopActiveBit = UwRosV2VbRobot.ReadI32Le(data, 4)
        r.HomedReadyBit = UwRosV2VbRobot.ReadI32Le(data, 8)
        r.PackVoltageMv = UwRosV2VbRobot.ReadI32Le(data, 12)
        r.LiftMeasMm = UwRosV2VbRobot.ReadI32Le(data, 16)
        r.ArmMeasMm = UwRosV2VbRobot.ReadI32Le(data, 20)
        Return If(r.Validate(), r, Nothing)
    End Function
End Class

Public Class StretchHomingModeClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function HomeAndSetRunstop(ByVal cmd As StretchRunstopModeCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class StretchBaseLiftArmClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function MoveBaseLiftAndArm(ByVal cmd As StretchMobileArmCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class StretchWristGripperHeadClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function SetDexWristAndGripper(ByVal cmd As StretchDexWristGripperCmd, ByVal dst As Byte(), ByRef written As Integer) As UInteger
        written = 0
        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI
        Dim wire(23) As Byte
        If cmd.Encode(wire) <> 24 Then Return 22UI
        Dim seq As ULong = NextSeq
        NextSeq += 1UL
        Return Client.SubmitCommandSeq(seq, wire, dst, written)
    End Function
End Class

Public Class StretchTelemetryClient
    Public ReadOnly Client As VbRobotClient
    Public NextSeq As ULong = 1UL
    Public Sub New(ByVal client As VbRobotClient)
        Me.Client = client
    End Sub
    Public Function UnpackWaccStatus(ByVal cmd As StretchRobotTelemetry, ByVal dst As Byte(), ByRef written As Integer) As UInteger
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
