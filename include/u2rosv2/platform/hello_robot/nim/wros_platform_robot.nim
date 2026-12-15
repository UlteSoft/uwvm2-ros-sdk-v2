# Complete hello_robot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.hello_robot.v1"
const DefaultVersion* = 512'u32
const DefaultProfileId* = 2260725097'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 120
const ProfileCount* = 175
const OfficialRecordCount* = 120
const OfficialConstantCount* = 103
const RouteCount* = 9280
const RouteSampleCount* = 16
const FeedbackRouteCount* = 416
const CommandRouteCount* = 8864
const RtOpCount* = 0
const NativeMethodCount* = 168

const PROFILE_AI_CLIENT_0_3_3* = 2405034601'u32
const PROFILE_BODY4_2026_10_21* = 2835648073'u32
const PROFILE_BODY4_2026_10_21_2* = 3616106549'u32
const PROFILE_BODY4_2026_11_2* = 3286626025'u32
const PROFILE_BODY4_2026_5_12* = 3379923799'u32
const PROFILE_BODY4_2026_5_14* = 3346368561'u32
const PROFILE_BODY4_2026_5_27* = 3027740895'u32
const PROFILE_BODY4_2026_6_25* = 2380396578'u32
const PROFILE_BODY4_2026_7_2* = 1167398460'u32
const PROFILE_BODY4_2026_7_3* = 1184176079'u32
const PROFILE_BODY4_2026_7_31* = 448054490'u32
const PROFILE_BODY4_2026_7_31_2* = 3991481450'u32
const PROFILE_BODY4_2026_7_6* = 1100287984'u32
const PROFILE_BODY4_2026_7_8* = 1335174650'u32
const PROFILE_BODY4_2026_8_21* = 3828412948'u32
const PROFILE_BODY4_2026_9_11* = 1713631142'u32
const PROFILE_BODY4_2026_9_4* = 3448911468'u32
const PROFILE_BODY_0_0_10* = 1124504142'u32
const PROFILE_BODY_0_0_11* = 1141281761'u32
const PROFILE_BODY_0_0_12* = 1090948904'u32
const PROFILE_BODY_0_0_13* = 1107726523'u32
const PROFILE_BODY_0_0_14* = 1191614618'u32
const PROFILE_BODY_0_0_15* = 1208392237'u32
const PROFILE_BODY_0_0_16* = 1158059380'u32
const PROFILE_BODY_0_0_17* = 1174836999'u32
const PROFILE_BODY_0_0_18* = 990283190'u32
const PROFILE_BODY_0_0_19* = 1007060809'u32
const PROFILE_BODY_0_0_20* = 3171123397'u32
const PROFILE_BODY_0_0_21* = 3154345778'u32
const PROFILE_BODY_0_0_22* = 3137568159'u32
const PROFILE_BODY_0_0_23* = 3120790540'u32
const PROFILE_BODY_0_0_24* = 3104012921'u32
const PROFILE_BODY_0_0_25* = 3087235302'u32
const PROFILE_BODY_0_0_26* = 3070457683'u32
const PROFILE_BODY_0_0_4* = 2657044561'u32
const PROFILE_BODY_0_0_5* = 2640266942'u32
const PROFILE_BODY_0_0_7* = 2606711704'u32
const PROFILE_BODY_0_0_8* = 2589934085'u32
const PROFILE_BODY_0_0_9* = 2573156466'u32
const PROFILE_BODY_0_1_0* = 2598640918'u32
const PROFILE_BODY_0_1_1* = 2615418537'u32
const PROFILE_BODY_0_1_10* = 18623195'u32
const PROFILE_BODY_0_1_11* = 1845576'u32
const PROFILE_BODY_0_1_11_DEV0* = 1017200027'u32
const PROFILE_BODY_0_1_12* = 52178433'u32
const PROFILE_BODY_0_1_12_DEV0* = 357549532'u32
const PROFILE_BODY_0_1_12_DEV1* = 374327151'u32
const PROFILE_BODY_0_1_12_DEV2* = 391104770'u32
const PROFILE_BODY_0_1_12_DEV3* = 407882389'u32
const PROFILE_BODY_0_1_12_DEV4* = 290439056'u32
const PROFILE_BODY_0_1_12_DEV5* = 307216675'u32
const PROFILE_BODY_0_1_12_DEV6* = 323994294'u32
const PROFILE_BODY_0_1_13* = 35400814'u32
const PROFILE_BODY_0_1_13_DEV0* = 2147842357'u32
const PROFILE_BODY_0_1_14* = 85733671'u32
const PROFILE_BODY_0_1_15* = 68956052'u32
const PROFILE_BODY_0_1_16* = 119288909'u32
const PROFILE_BODY_0_1_17* = 102511290'u32
const PROFILE_BODY_0_1_18* = 4179369539'u32
const PROFILE_BODY_0_1_19* = 4162591920'u32
const PROFILE_BODY_0_1_2* = 2565085680'u32
const PROFILE_BODY_0_1_20* = 1863616832'u32
const PROFILE_BODY_0_1_21* = 1880394451'u32
const PROFILE_BODY_0_1_22* = 1897172070'u32
const PROFILE_BODY_0_1_3* = 2581863299'u32
const PROFILE_BODY_0_1_4* = 2665751394'u32
const PROFILE_BODY_0_1_4_DEV0* = 2864685761'u32
const PROFILE_BODY_0_1_5_DEV0* = 1204040616'u32
const PROFILE_BODY_0_1_5_DEV1* = 1220818235'u32
const PROFILE_BODY_0_1_6* = 2632196156'u32
const PROFILE_BODY_0_1_7* = 2648973775'u32
const PROFILE_BODY_0_1_8* = 2732861870'u32
const PROFILE_BODY_0_1_9* = 2749639489'u32
const PROFILE_BODY_0_2_0* = 4156572231'u32
const PROFILE_BODY_0_2_1* = 4139794612'u32
const PROFILE_BODY_0_2_2* = 4190127469'u32
const PROFILE_BODY_0_3_0* = 4046623584'u32
const PROFILE_BODY_0_3_1* = 4063401203'u32
const PROFILE_BODY_0_3_2* = 4080178822'u32
const PROFILE_BODY_0_3_3* = 4096956441'u32
const PROFILE_BODY_0_3_4* = 4113734060'u32
const PROFILE_BODY_0_3_5_DEV0* = 2129521270'u32
const PROFILE_BODY_0_3_5_DEV1* = 2146298889'u32
const PROFILE_BODY_0_3_5_DEV2* = 2095966032'u32
const PROFILE_BODY_0_4_0_DEV0* = 3325210828'u32
const PROFILE_BODY_0_4_1_DEV0* = 3591179813'u32
const PROFILE_BODY_0_4_10* = 451711434'u32
const PROFILE_BODY_0_4_11* = 468489053'u32
const PROFILE_BODY_0_4_12* = 418156196'u32
const PROFILE_BODY_0_4_13* = 434933815'u32
const PROFILE_BODY_0_4_14* = 384600958'u32
const PROFILE_BODY_0_4_15* = 401378577'u32
const PROFILE_BODY_0_4_16* = 351045720'u32
const PROFILE_BODY_0_4_17* = 367823339'u32
const PROFILE_BODY_0_4_18* = 317490482'u32
const PROFILE_BODY_0_4_19* = 334268101'u32
const PROFILE_BODY_0_4_2_DEV0* = 3842198554'u32
const PROFILE_BODY_0_4_20* = 350898625'u32
const PROFILE_BODY_0_4_21* = 334121006'u32
const PROFILE_BODY_0_4_22* = 317343387'u32
const PROFILE_BODY_0_4_23* = 300565768'u32
const PROFILE_BODY_0_4_24* = 418009101'u32
const PROFILE_BODY_0_4_25* = 401231482'u32
const PROFILE_BODY_0_4_26* = 384453863'u32
const PROFILE_BODY_0_4_27* = 367676244'u32
const PROFILE_BODY_0_4_28* = 216677673'u32
const PROFILE_BODY_0_4_29* = 199900054'u32
const PROFILE_BODY_0_4_3_DEV0* = 4230998091'u32
const PROFILE_BODY_0_4_30* = 250085816'u32
const PROFILE_BODY_0_4_31* = 266863435'u32
const PROFILE_BODY_0_4_32* = 283641054'u32
const PROFILE_BODY_0_4_33* = 300418673'u32
const PROFILE_BODY_0_4_4_DEV0* = 3353352464'u32
const PROFILE_BODY_0_4_5_DEV0* = 3112599145'u32
const PROFILE_BODY_0_4_6_DEV0* = 2921933998'u32
const PROFILE_BODY_0_4_7_DEV0* = 3576216207'u32
const PROFILE_BODY_0_4_8* = 3322798713'u32
const PROFILE_BODY_0_4_9* = 3306021094'u32
const PROFILE_BODY_0_5_0_DEV0* = 1120732105'u32
const PROFILE_BODY_0_5_1* = 1748077501'u32
const PROFILE_BODY_0_5_1_DEV0* = 2766586864'u32
const PROFILE_BODY_0_5_2* = 1697744644'u32
const PROFILE_BODY_0_5_3* = 1714522263'u32
const PROFILE_BODY_0_5_4* = 1664189406'u32
const PROFILE_BODY_0_5_5* = 1680967025'u32
const PROFILE_BODY_0_5_6* = 1630634168'u32
const PROFILE_BODY_0_5_7* = 1647411787'u32
const PROFILE_BODY_0_6_0* = 589246683'u32
const PROFILE_BODY_0_6_1* = 572469064'u32
const PROFILE_BODY_0_6_2* = 622801921'u32
const PROFILE_BODY_0_6_3* = 606024302'u32
const PROFILE_BODY_0_6_4* = 656357159'u32
const PROFILE_BODY_0_6_5* = 639579540'u32
const PROFILE_BODY_0_6_6* = 689912397'u32
const PROFILE_BODY_0_6_7* = 673134778'u32
const PROFILE_BODY_0_6_8* = 455025731'u32
const PROFILE_BODY_0_7_0* = 3158494196'u32
const PROFILE_BODY_0_7_1* = 3175271815'u32
const PROFILE_BODY_0_7_10* = 2804537109'u32
const PROFILE_BODY_0_7_11* = 2787759490'u32
const PROFILE_BODY_0_7_12* = 2770981871'u32
const PROFILE_BODY_0_7_13* = 2754204252'u32
const PROFILE_BODY_0_7_14* = 2737426633'u32
const PROFILE_BODY_0_7_15* = 2720649014'u32
const PROFILE_BODY_0_7_16* = 2703871395'u32
const PROFILE_BODY_0_7_17* = 2687093776'u32
const PROFILE_BODY_0_7_18* = 2938758061'u32
const PROFILE_BODY_0_7_19* = 2921980442'u32
const PROFILE_BODY_0_7_2* = 3192049434'u32
const PROFILE_BODY_0_7_20* = 2905349918'u32
const PROFILE_BODY_0_7_21* = 2922127537'u32
const PROFILE_BODY_0_7_22* = 2871794680'u32
const PROFILE_BODY_0_7_23* = 2888572299'u32
const PROFILE_BODY_0_7_24* = 2972460394'u32
const PROFILE_BODY_0_7_25* = 2989238013'u32
const PROFILE_BODY_0_7_26* = 2938905156'u32
const PROFILE_BODY_0_7_27* = 2955682775'u32
const PROFILE_BODY_0_7_28* = 2771128966'u32
const PROFILE_BODY_0_7_29* = 2787906585'u32
const PROFILE_BODY_0_7_3* = 3208827053'u32
const PROFILE_BODY_0_7_30* = 3006162727'u32
const PROFILE_BODY_0_7_31* = 2989385108'u32
const PROFILE_BODY_0_7_4* = 3091383720'u32
const PROFILE_BODY_0_7_6* = 3124938958'u32
const PROFILE_BODY_0_7_8* = 3024273244'u32
const PROFILE_BODY_0_7_9* = 3041050863'u32
const PROFILE_GALACTIC_0_2_0* = 505087531'u32
const PROFILE_HUMBLE_0_2_0* = 1301925768'u32
const PROFILE_JAZZY_0_2_0* = 1300537497'u32
const PROFILE_MELODIC_0_2_0* = 3307980152'u32
const PROFILE_MUJOCO4_2026_5_7* = 2662064110'u32
const PROFILE_MUJOCO_0_5_0* = 974232077'u32
const PROFILE_NOETIC_0_2_0* = 1046466333'u32
const PROFILE_ROS1_MASTER_0_2_0* = 555792169'u32
const PROFILE_STRETCH4_JAZZY_0_2_0* = 2260725097'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED* = 27731427'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE* = 92045115'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE* = 209019002'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST* = 216336934'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE* = 232456162'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE* = 261969784'u32
const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY* = 265191608'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED* = 379056723'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED* = 400168000'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST* = 410791881'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT* = 452671656'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE* = 497220313'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT* = 513572668'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK* = 578427945'u32
const WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME* = 602331535'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST* = 876846328'u32
const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER* = 1039484123'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL* = 1176471202'u32
const WIRE_TYPE_STD_MSGS_MSG_STRING* = 1195749121'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE* = 1208276023'u32
const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS* = 1229241973'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST* = 1229721565'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO* = 1264000006'u32
const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY* = 1303890382'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK* = 1364176134'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE* = 1398552394'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT* = 1460987083'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK* = 1500781242'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2* = 1505041768'u32
const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY* = 1509570000'u32
const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE* = 1526209352'u32
const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE* = 1529606835'u32
const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST* = 1542098331'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST* = 1546736695'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED* = 1549077947'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32* = 1666071670'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_IMU* = 1719955074'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE* = 1731710282'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG* = 1735752628'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL* = 1756420151'u32
const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE* = 1872740098'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST* = 1884041620'u32
const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY* = 1939916691'u32
const WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE* = 1958916600'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST* = 1969367320'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE* = 1998823941'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION* = 2007778622'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST* = 2017688258'u32
const WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK* = 2032789587'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL* = 2126304205'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE* = 2162908813'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE* = 2224074000'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE* = 2242827201'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST* = 2356305858'u32
const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE* = 2382950438'u32
const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST* = 2385052046'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE* = 2430634955'u32
const WIRE_TYPE_NAV_MSGS_MSG_PATH* = 2465935183'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST* = 2503681276'u32
const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE* = 2519221657'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE* = 2644063790'u32
const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY* = 2649450038'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK* = 2704869635'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED* = 2848275800'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE* = 2849356969'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD* = 2879021989'u32
const WIRE_TYPE_STD_MSGS_MSG_BOOL* = 2889004680'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE* = 2973667971'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_STD_MSGS_MSG_COLORRGBA* = 3005912773'u32
const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER* = 3050940005'u32
const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT* = 3073711352'u32
const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE* = 3082561106'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOY* = 3130898549'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN* = 3257335253'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST* = 3284668379'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE* = 3386635648'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT* = 3461040661'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL* = 3482099582'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE* = 3505427558'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD* = 3512663715'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON* = 3525738587'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D* = 3577842101'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE* = 3617021779'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE* = 3724410228'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS* = 3740891698'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED* = 3741478445'u32
const WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D* = 3945943615'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT* = 4056475851'u32
const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE* = 4084602068'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST* = 4123542794'u32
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
const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR* = 2'i32
const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK* = 0'i32
const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE* = 3'i32
const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN* = 1'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED* = 206'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP* = 204'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER* = 201'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE* = 0'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH* = 208'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED* = 205'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP* = 203'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR* = 202'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT* = 207'i32
const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN* = 200'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING* = 3'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION* = 2'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE* = 1'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE* = 0'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY* = 5'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE* = 4'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB* = 901'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID* = 902'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE* = 906'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL* = 905'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK* = 904'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE* = 903'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE* = 0'i32
const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN* = 999'i32
const CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE* = 0'i32
const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID* = 902'i32
const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL* = 905'i32
const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE* = 0'i32
const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN* = 999'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD* = 6'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE* = 8'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE* = 5'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE* = 7'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE* = 4'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN* = 6'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION* = 2'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO* = 3'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD* = 5'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH* = 1'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY* = 7'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN* = 0'i32
const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA* = 8'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32* = 7'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64* = 8'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16* = 3'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32* = 5'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8* = 1'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16* = 4'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32* = 6'i32
const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8* = 2'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD* = 0'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW* = 0'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP* = 12'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE* = 1'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST* = 6'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER* = 3'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE* = 2'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL* = 3'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST* = 5'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP* = 4'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE* = 10'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY* = 0'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS* = 8'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE* = 2'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST* = 7'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING* = 9'i32
const CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST* = 11'i32

const OfficialRecordChunks = [
  ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,",
  ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,",
  ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,",
]
const RouteChunks = [
  ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
]
const FeedbackRouteChunks = [
  ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,",
]
const CommandRouteChunks = [
  ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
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
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_hello_robot_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_hello_robot_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_hello_robot_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_hello_robot_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_hello_robot_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_hello_robot_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_hello_robot_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.hello_robot.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_hello_robot_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_hello_robot_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[34, byte]
    positions: array[5, int]
    wireSize: int
    ax*: float32
    az*: float32
    a0*: int16
    single_tap_count*: uint32
    timestamp*: uint32
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.ax = 0.5'f32
  result.az = 9.5'f32
  result.a0 = int16(-120)
  result.single_tap_count = uint32(513)
  result.timestamp = uint32(305419896)

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_ax: float32
  if not read_ax(data, v_ax, addr recOut.positions[0]): return false
  recOut.ax = v_ax
  var v_az: float32
  if not read_az(data, v_az, addr recOut.positions[1]): return false
  recOut.az = v_az
  var v_a0: int16
  if not read_a0(data, v_a0, addr recOut.positions[2]): return false
  recOut.a0 = v_a0
  var v_single_tap_count: uint32
  if not read_single_tap_count(data, v_single_tap_count, addr recOut.positions[3]): return false
  recOut.single_tap_count = v_single_tap_count
  var v_timestamp: uint32
  if not read_timestamp(data, v_timestamp, addr recOut.positions[4]): return false
  recOut.timestamp = v_timestamp
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 0 else: rec.positions[0]
  let u_ax = uint64(cast[uint32](rec.ax))
  outBuf[at0 + 0] = uint8((u_ax shr 0) and 0xff'u64)
  outBuf[at0 + 1] = uint8((u_ax shr 8) and 0xff'u64)
  outBuf[at0 + 2] = uint8((u_ax shr 16) and 0xff'u64)
  outBuf[at0 + 3] = uint8((u_ax shr 24) and 0xff'u64)
  let at1 = if rec.wireSize == 0: 8 else: rec.positions[1]
  let u_az = uint64(cast[uint32](rec.az))
  outBuf[at1 + 0] = uint8((u_az shr 0) and 0xff'u64)
  outBuf[at1 + 1] = uint8((u_az shr 8) and 0xff'u64)
  outBuf[at1 + 2] = uint8((u_az shr 16) and 0xff'u64)
  outBuf[at1 + 3] = uint8((u_az shr 24) and 0xff'u64)
  let at2 = if rec.wireSize == 0: 12 else: rec.positions[2]
  let u_a0 = uint64(cast[uint16](rec.a0))
  outBuf[at2 + 0] = uint8((u_a0 shr 0) and 0xff'u64)
  outBuf[at2 + 1] = uint8((u_a0 shr 8) and 0xff'u64)
  let at3 = if rec.wireSize == 0: 18 else: rec.positions[3]
  let u_single_tap_count = uint64(rec.single_tap_count)
  outBuf[at3 + 0] = uint8((u_single_tap_count shr 0) and 0xff'u64)
  outBuf[at3 + 1] = uint8((u_single_tap_count shr 8) and 0xff'u64)
  outBuf[at3 + 2] = uint8((u_single_tap_count shr 16) and 0xff'u64)
  outBuf[at3 + 3] = uint8((u_single_tap_count shr 24) and 0xff'u64)
  let at4 = if rec.wireSize == 0: 26 else: rec.positions[4]
  let u_timestamp = uint64(rec.timestamp)
  outBuf[at4 + 0] = uint8((u_timestamp shr 0) and 0xff'u64)
  outBuf[at4 + 1] = uint8((u_timestamp shr 8) and 0xff'u64)
  outBuf[at4 + 2] = uint8((u_timestamp shr 16) and 0xff'u64)
  outBuf[at4 + 3] = uint8((u_timestamp shr 24) and 0xff'u64)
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
  var raw: array[34, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 5
const DomainControlHz* = 100'u32
const STRETCH_RUNSTOP_OFF* = 0'i32
const STRETCH_RUNSTOP_ON* = 1'i32
const STRETCH_MODE_POSITION* = 1'i32
const STRETCH_MODE_NAVIGATION* = 2'i32
const STRETCH_MODE_TRAJECTORY* = 3'i32
const STRETCH_HOMED_TRUE* = 1'i32
const STRETCH_GRIPPER_CLOSE* = 0'i32
const STRETCH_GRIPPER_OPEN* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  StretchRunstopModeCmd* = object
    ctrlModeCode*: int32
    runstopEngageBit*: int32
    homeLiftArmBit*: int32
    waccSafetyFlag*: int32
    watchdogMs*: int32
  StretchMobileArmCmd* = object
    axisGroupCode*: int32
    baseVxMmS*: int32
    liftPosMm*: int32
    armExtMm*: int32
    baseWzMradS*: int32
  StretchDexWristGripperCmd* = object
    wristYawMrad*: int32
    wristPitchMrad*: int32
    gripperPct*: int32
    headPanMrad*: int32
    headTiltMrad*: int32
  StretchRobotTelemetry* = object
    runstopActiveBit*: int32
    homedReadyBit*: int32
    packVoltageMv*: int32
    liftMeasMm*: int32
    armMeasMm*: int32
  StretchHomingModeClient* = object
    client*: RobotClient
    nextSeq*: uint64
  StretchBaseLiftArmClient* = object
    client*: RobotClient
    nextSeq*: uint64
  StretchWristGripperHeadClient* = object
    client*: RobotClient
    nextSeq*: uint64
  StretchTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleStretchRunstopModeCmd*(): StretchRunstopModeCmd =
  result.ctrlModeCode = 1'i32
  result.runstopEngageBit = 0'i32
  result.homeLiftArmBit = 1'i32
  result.waccSafetyFlag = 1'i32
  result.watchdogMs = 200'i32

proc validate*(r: StretchRunstopModeCmd): bool =
  if r.ctrlModeCode < 0'i32 or r.ctrlModeCode > 4'i32: return false
  if r.runstopEngageBit < 0'i32 or r.runstopEngageBit > 1'i32: return false
  if r.homeLiftArmBit < 0'i32 or r.homeLiftArmBit > 1'i32: return false
  if r.waccSafetyFlag < 0'i32 or r.waccSafetyFlag > 1'i32: return false
  if r.watchdogMs < 20'i32 or r.watchdogMs > 5000'i32: return false
  true

proc encode*(r: StretchRunstopModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995585'i32)
  wrosWriteI32Le(outBuf, 4, r.ctrlModeCode)
  wrosWriteI32Le(outBuf, 8, r.runstopEngageBit)
  wrosWriteI32Le(outBuf, 12, r.homeLiftArmBit)
  wrosWriteI32Le(outBuf, 16, r.waccSafetyFlag)
  wrosWriteI32Le(outBuf, 20, r.watchdogMs)
  24

proc decodeStretchRunstopModeCmd*(data: openArray[byte], recOut: var StretchRunstopModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995585'i32: return false
  recOut.ctrlModeCode = wrosReadI32Le(data, 4)
  recOut.runstopEngageBit = wrosReadI32Le(data, 8)
  recOut.homeLiftArmBit = wrosReadI32Le(data, 12)
  recOut.waccSafetyFlag = wrosReadI32Le(data, 16)
  recOut.watchdogMs = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleStretchMobileArmCmd*(): StretchMobileArmCmd =
  result.axisGroupCode = 1'i32
  result.baseVxMmS = 220'i32
  result.liftPosMm = 620'i32
  result.armExtMm = 280'i32
  result.baseWzMradS = 0'i32

proc validate*(r: StretchMobileArmCmd): bool =
  if r.axisGroupCode < 0'i32 or r.axisGroupCode > 3'i32: return false
  if r.baseVxMmS < -600'i32 or r.baseVxMmS > 600'i32: return false
  if r.liftPosMm < 0'i32 or r.liftPosMm > 1100'i32: return false
  if r.armExtMm < 0'i32 or r.armExtMm > 520'i32: return false
  if r.baseWzMradS < -1500'i32 or r.baseWzMradS > 1500'i32: return false
  true

proc encode*(r: StretchMobileArmCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995586'i32)
  wrosWriteI32Le(outBuf, 4, r.axisGroupCode)
  wrosWriteI32Le(outBuf, 8, r.baseVxMmS)
  wrosWriteI32Le(outBuf, 12, r.liftPosMm)
  wrosWriteI32Le(outBuf, 16, r.armExtMm)
  wrosWriteI32Le(outBuf, 20, r.baseWzMradS)
  24

proc decodeStretchMobileArmCmd*(data: openArray[byte], recOut: var StretchMobileArmCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995586'i32: return false
  recOut.axisGroupCode = wrosReadI32Le(data, 4)
  recOut.baseVxMmS = wrosReadI32Le(data, 8)
  recOut.liftPosMm = wrosReadI32Le(data, 12)
  recOut.armExtMm = wrosReadI32Le(data, 16)
  recOut.baseWzMradS = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleStretchDexWristGripperCmd*(): StretchDexWristGripperCmd =
  result.wristYawMrad = 120'i32
  result.wristPitchMrad = -250'i32
  result.gripperPct = 50'i32
  result.headPanMrad = 0'i32
  result.headTiltMrad = -400'i32

proc validate*(r: StretchDexWristGripperCmd): bool =
  if r.wristYawMrad < -1750'i32 or r.wristYawMrad > 3900'i32: return false
  if r.wristPitchMrad < -1570'i32 or r.wristPitchMrad > 560'i32: return false
  if r.gripperPct < -100'i32 or r.gripperPct > 100'i32: return false
  if r.headPanMrad < -3800'i32 or r.headPanMrad > 1600'i32: return false
  if r.headTiltMrad < -1600'i32 or r.headTiltMrad > 450'i32: return false
  true

proc encode*(r: StretchDexWristGripperCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995587'i32)
  wrosWriteI32Le(outBuf, 4, r.wristYawMrad)
  wrosWriteI32Le(outBuf, 8, r.wristPitchMrad)
  wrosWriteI32Le(outBuf, 12, r.gripperPct)
  wrosWriteI32Le(outBuf, 16, r.headPanMrad)
  wrosWriteI32Le(outBuf, 20, r.headTiltMrad)
  24

proc decodeStretchDexWristGripperCmd*(data: openArray[byte], recOut: var StretchDexWristGripperCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995587'i32: return false
  recOut.wristYawMrad = wrosReadI32Le(data, 4)
  recOut.wristPitchMrad = wrosReadI32Le(data, 8)
  recOut.gripperPct = wrosReadI32Le(data, 12)
  recOut.headPanMrad = wrosReadI32Le(data, 16)
  recOut.headTiltMrad = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleStretchRobotTelemetry*(): StretchRobotTelemetry =
  result.runstopActiveBit = 0'i32
  result.homedReadyBit = 1'i32
  result.packVoltageMv = 12800'i32
  result.liftMeasMm = 618'i32
  result.armMeasMm = 279'i32

proc validate*(r: StretchRobotTelemetry): bool =
  if r.runstopActiveBit < 0'i32 or r.runstopActiveBit > 1'i32: return false
  if r.homedReadyBit < 0'i32 or r.homedReadyBit > 1'i32: return false
  if r.packVoltageMv < 10500'i32 or r.packVoltageMv > 14600'i32: return false
  if r.liftMeasMm < 0'i32 or r.liftMeasMm > 1100'i32: return false
  if r.armMeasMm < 0'i32 or r.armMeasMm > 520'i32: return false
  true

proc encode*(r: StretchRobotTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464995588'i32)
  wrosWriteI32Le(outBuf, 4, r.runstopActiveBit)
  wrosWriteI32Le(outBuf, 8, r.homedReadyBit)
  wrosWriteI32Le(outBuf, 12, r.packVoltageMv)
  wrosWriteI32Le(outBuf, 16, r.liftMeasMm)
  wrosWriteI32Le(outBuf, 20, r.armMeasMm)
  24

proc decodeStretchRobotTelemetry*(data: openArray[byte], recOut: var StretchRobotTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464995588'i32: return false
  recOut.runstopActiveBit = wrosReadI32Le(data, 4)
  recOut.homedReadyBit = wrosReadI32Le(data, 8)
  recOut.packVoltageMv = wrosReadI32Le(data, 12)
  recOut.liftMeasMm = wrosReadI32Le(data, 16)
  recOut.armMeasMm = wrosReadI32Le(data, 20)
  recOut.validate()

proc initStretchHomingModeClient*(client: RobotClient): StretchHomingModeClient =
  StretchHomingModeClient(client: client, nextSeq: 1'u64)

proc homeAndSetRunstop*(s: var StretchHomingModeClient, cmd: StretchRunstopModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initStretchBaseLiftArmClient*(client: RobotClient): StretchBaseLiftArmClient =
  StretchBaseLiftArmClient(client: client, nextSeq: 1'u64)

proc moveBaseLiftAndArm*(s: var StretchBaseLiftArmClient, cmd: StretchMobileArmCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initStretchWristGripperHeadClient*(client: RobotClient): StretchWristGripperHeadClient =
  StretchWristGripperHeadClient(client: client, nextSeq: 1'u64)

proc setDexWristAndGripper*(s: var StretchWristGripperHeadClient, cmd: StretchDexWristGripperCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initStretchTelemetryClient*(client: RobotClient): StretchTelemetryClient =
  StretchTelemetryClient(client: client, nextSeq: 1'u64)

proc unpackWaccStatus*(s: var StretchTelemetryClient, cmd: StretchRobotTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,",
]
const NativeGroupChunks = [
  ",vendor_native,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 31
const MujocoNv* = 29
const MujocoNu* = 8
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
