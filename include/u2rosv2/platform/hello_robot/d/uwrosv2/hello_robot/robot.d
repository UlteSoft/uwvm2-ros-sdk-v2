module uwrosv2.hello_robot.robot;
public import uwrosv2.hello_robot.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1";
enum uint DEFAULT_VERSION = 512u;
enum uint DEFAULT_PROFILE_ID = 2260725097u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 120;
enum size_t PROFILE_COUNT = 175;
enum size_t OFFICIAL_RECORD_COUNT = 120;
enum size_t OFFICIAL_CONSTANT_COUNT = 103;
enum size_t ROUTE_COUNT = 9280;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 416;
enum size_t COMMAND_ROUTE_COUNT = 8864;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 1083;
enum uint PROFILE_AI_CLIENT_0_3_3 = 2405034601u;
enum uint PROFILE_BODY4_2026_10_21 = 2835648073u;
enum uint PROFILE_BODY4_2026_10_21_2 = 3616106549u;
enum uint PROFILE_BODY4_2026_11_2 = 3286626025u;
enum uint PROFILE_BODY4_2026_5_12 = 3379923799u;
enum uint PROFILE_BODY4_2026_5_14 = 3346368561u;
enum uint PROFILE_BODY4_2026_5_27 = 3027740895u;
enum uint PROFILE_BODY4_2026_6_25 = 2380396578u;
enum uint PROFILE_BODY4_2026_7_2 = 1167398460u;
enum uint PROFILE_BODY4_2026_7_3 = 1184176079u;
enum uint PROFILE_BODY4_2026_7_31 = 448054490u;
enum uint PROFILE_BODY4_2026_7_31_2 = 3991481450u;
enum uint PROFILE_BODY4_2026_7_6 = 1100287984u;
enum uint PROFILE_BODY4_2026_7_8 = 1335174650u;
enum uint PROFILE_BODY4_2026_8_21 = 3828412948u;
enum uint PROFILE_BODY4_2026_9_11 = 1713631142u;
enum uint PROFILE_BODY4_2026_9_4 = 3448911468u;
enum uint PROFILE_BODY_0_0_10 = 1124504142u;
enum uint PROFILE_BODY_0_0_11 = 1141281761u;
enum uint PROFILE_BODY_0_0_12 = 1090948904u;
enum uint PROFILE_BODY_0_0_13 = 1107726523u;
enum uint PROFILE_BODY_0_0_14 = 1191614618u;
enum uint PROFILE_BODY_0_0_15 = 1208392237u;
enum uint PROFILE_BODY_0_0_16 = 1158059380u;
enum uint PROFILE_BODY_0_0_17 = 1174836999u;
enum uint PROFILE_BODY_0_0_18 = 990283190u;
enum uint PROFILE_BODY_0_0_19 = 1007060809u;
enum uint PROFILE_BODY_0_0_20 = 3171123397u;
enum uint PROFILE_BODY_0_0_21 = 3154345778u;
enum uint PROFILE_BODY_0_0_22 = 3137568159u;
enum uint PROFILE_BODY_0_0_23 = 3120790540u;
enum uint PROFILE_BODY_0_0_24 = 3104012921u;
enum uint PROFILE_BODY_0_0_25 = 3087235302u;
enum uint PROFILE_BODY_0_0_26 = 3070457683u;
enum uint PROFILE_BODY_0_0_4 = 2657044561u;
enum uint PROFILE_BODY_0_0_5 = 2640266942u;
enum uint PROFILE_BODY_0_0_7 = 2606711704u;
enum uint PROFILE_BODY_0_0_8 = 2589934085u;
enum uint PROFILE_BODY_0_0_9 = 2573156466u;
enum uint PROFILE_BODY_0_1_0 = 2598640918u;
enum uint PROFILE_BODY_0_1_1 = 2615418537u;
enum uint PROFILE_BODY_0_1_10 = 18623195u;
enum uint PROFILE_BODY_0_1_11 = 1845576u;
enum uint PROFILE_BODY_0_1_11_DEV0 = 1017200027u;
enum uint PROFILE_BODY_0_1_12 = 52178433u;
enum uint PROFILE_BODY_0_1_12_DEV0 = 357549532u;
enum uint PROFILE_BODY_0_1_12_DEV1 = 374327151u;
enum uint PROFILE_BODY_0_1_12_DEV2 = 391104770u;
enum uint PROFILE_BODY_0_1_12_DEV3 = 407882389u;
enum uint PROFILE_BODY_0_1_12_DEV4 = 290439056u;
enum uint PROFILE_BODY_0_1_12_DEV5 = 307216675u;
enum uint PROFILE_BODY_0_1_12_DEV6 = 323994294u;
enum uint PROFILE_BODY_0_1_13 = 35400814u;
enum uint PROFILE_BODY_0_1_13_DEV0 = 2147842357u;
enum uint PROFILE_BODY_0_1_14 = 85733671u;
enum uint PROFILE_BODY_0_1_15 = 68956052u;
enum uint PROFILE_BODY_0_1_16 = 119288909u;
enum uint PROFILE_BODY_0_1_17 = 102511290u;
enum uint PROFILE_BODY_0_1_18 = 4179369539u;
enum uint PROFILE_BODY_0_1_19 = 4162591920u;
enum uint PROFILE_BODY_0_1_2 = 2565085680u;
enum uint PROFILE_BODY_0_1_20 = 1863616832u;
enum uint PROFILE_BODY_0_1_21 = 1880394451u;
enum uint PROFILE_BODY_0_1_22 = 1897172070u;
enum uint PROFILE_BODY_0_1_3 = 2581863299u;
enum uint PROFILE_BODY_0_1_4 = 2665751394u;
enum uint PROFILE_BODY_0_1_4_DEV0 = 2864685761u;
enum uint PROFILE_BODY_0_1_5_DEV0 = 1204040616u;
enum uint PROFILE_BODY_0_1_5_DEV1 = 1220818235u;
enum uint PROFILE_BODY_0_1_6 = 2632196156u;
enum uint PROFILE_BODY_0_1_7 = 2648973775u;
enum uint PROFILE_BODY_0_1_8 = 2732861870u;
enum uint PROFILE_BODY_0_1_9 = 2749639489u;
enum uint PROFILE_BODY_0_2_0 = 4156572231u;
enum uint PROFILE_BODY_0_2_1 = 4139794612u;
enum uint PROFILE_BODY_0_2_2 = 4190127469u;
enum uint PROFILE_BODY_0_3_0 = 4046623584u;
enum uint PROFILE_BODY_0_3_1 = 4063401203u;
enum uint PROFILE_BODY_0_3_2 = 4080178822u;
enum uint PROFILE_BODY_0_3_3 = 4096956441u;
enum uint PROFILE_BODY_0_3_4 = 4113734060u;
enum uint PROFILE_BODY_0_3_5_DEV0 = 2129521270u;
enum uint PROFILE_BODY_0_3_5_DEV1 = 2146298889u;
enum uint PROFILE_BODY_0_3_5_DEV2 = 2095966032u;
enum uint PROFILE_BODY_0_4_0_DEV0 = 3325210828u;
enum uint PROFILE_BODY_0_4_1_DEV0 = 3591179813u;
enum uint PROFILE_BODY_0_4_10 = 451711434u;
enum uint PROFILE_BODY_0_4_11 = 468489053u;
enum uint PROFILE_BODY_0_4_12 = 418156196u;
enum uint PROFILE_BODY_0_4_13 = 434933815u;
enum uint PROFILE_BODY_0_4_14 = 384600958u;
enum uint PROFILE_BODY_0_4_15 = 401378577u;
enum uint PROFILE_BODY_0_4_16 = 351045720u;
enum uint PROFILE_BODY_0_4_17 = 367823339u;
enum uint PROFILE_BODY_0_4_18 = 317490482u;
enum uint PROFILE_BODY_0_4_19 = 334268101u;
enum uint PROFILE_BODY_0_4_2_DEV0 = 3842198554u;
enum uint PROFILE_BODY_0_4_20 = 350898625u;
enum uint PROFILE_BODY_0_4_21 = 334121006u;
enum uint PROFILE_BODY_0_4_22 = 317343387u;
enum uint PROFILE_BODY_0_4_23 = 300565768u;
enum uint PROFILE_BODY_0_4_24 = 418009101u;
enum uint PROFILE_BODY_0_4_25 = 401231482u;
enum uint PROFILE_BODY_0_4_26 = 384453863u;
enum uint PROFILE_BODY_0_4_27 = 367676244u;
enum uint PROFILE_BODY_0_4_28 = 216677673u;
enum uint PROFILE_BODY_0_4_29 = 199900054u;
enum uint PROFILE_BODY_0_4_3_DEV0 = 4230998091u;
enum uint PROFILE_BODY_0_4_30 = 250085816u;
enum uint PROFILE_BODY_0_4_31 = 266863435u;
enum uint PROFILE_BODY_0_4_32 = 283641054u;
enum uint PROFILE_BODY_0_4_33 = 300418673u;
enum uint PROFILE_BODY_0_4_4_DEV0 = 3353352464u;
enum uint PROFILE_BODY_0_4_5_DEV0 = 3112599145u;
enum uint PROFILE_BODY_0_4_6_DEV0 = 2921933998u;
enum uint PROFILE_BODY_0_4_7_DEV0 = 3576216207u;
enum uint PROFILE_BODY_0_4_8 = 3322798713u;
enum uint PROFILE_BODY_0_4_9 = 3306021094u;
enum uint PROFILE_BODY_0_5_0_DEV0 = 1120732105u;
enum uint PROFILE_BODY_0_5_1 = 1748077501u;
enum uint PROFILE_BODY_0_5_1_DEV0 = 2766586864u;
enum uint PROFILE_BODY_0_5_2 = 1697744644u;
enum uint PROFILE_BODY_0_5_3 = 1714522263u;
enum uint PROFILE_BODY_0_5_4 = 1664189406u;
enum uint PROFILE_BODY_0_5_5 = 1680967025u;
enum uint PROFILE_BODY_0_5_6 = 1630634168u;
enum uint PROFILE_BODY_0_5_7 = 1647411787u;
enum uint PROFILE_BODY_0_6_0 = 589246683u;
enum uint PROFILE_BODY_0_6_1 = 572469064u;
enum uint PROFILE_BODY_0_6_2 = 622801921u;
enum uint PROFILE_BODY_0_6_3 = 606024302u;
enum uint PROFILE_BODY_0_6_4 = 656357159u;
enum uint PROFILE_BODY_0_6_5 = 639579540u;
enum uint PROFILE_BODY_0_6_6 = 689912397u;
enum uint PROFILE_BODY_0_6_7 = 673134778u;
enum uint PROFILE_BODY_0_6_8 = 455025731u;
enum uint PROFILE_BODY_0_7_0 = 3158494196u;
enum uint PROFILE_BODY_0_7_1 = 3175271815u;
enum uint PROFILE_BODY_0_7_10 = 2804537109u;
enum uint PROFILE_BODY_0_7_11 = 2787759490u;
enum uint PROFILE_BODY_0_7_12 = 2770981871u;
enum uint PROFILE_BODY_0_7_13 = 2754204252u;
enum uint PROFILE_BODY_0_7_14 = 2737426633u;
enum uint PROFILE_BODY_0_7_15 = 2720649014u;
enum uint PROFILE_BODY_0_7_16 = 2703871395u;
enum uint PROFILE_BODY_0_7_17 = 2687093776u;
enum uint PROFILE_BODY_0_7_18 = 2938758061u;
enum uint PROFILE_BODY_0_7_19 = 2921980442u;
enum uint PROFILE_BODY_0_7_2 = 3192049434u;
enum uint PROFILE_BODY_0_7_20 = 2905349918u;
enum uint PROFILE_BODY_0_7_21 = 2922127537u;
enum uint PROFILE_BODY_0_7_22 = 2871794680u;
enum uint PROFILE_BODY_0_7_23 = 2888572299u;
enum uint PROFILE_BODY_0_7_24 = 2972460394u;
enum uint PROFILE_BODY_0_7_25 = 2989238013u;
enum uint PROFILE_BODY_0_7_26 = 2938905156u;
enum uint PROFILE_BODY_0_7_27 = 2955682775u;
enum uint PROFILE_BODY_0_7_28 = 2771128966u;
enum uint PROFILE_BODY_0_7_29 = 2787906585u;
enum uint PROFILE_BODY_0_7_3 = 3208827053u;
enum uint PROFILE_BODY_0_7_30 = 3006162727u;
enum uint PROFILE_BODY_0_7_31 = 2989385108u;
enum uint PROFILE_BODY_0_7_4 = 3091383720u;
enum uint PROFILE_BODY_0_7_6 = 3124938958u;
enum uint PROFILE_BODY_0_7_8 = 3024273244u;
enum uint PROFILE_BODY_0_7_9 = 3041050863u;
enum uint PROFILE_GALACTIC_0_2_0 = 505087531u;
enum uint PROFILE_HUMBLE_0_2_0 = 1301925768u;
enum uint PROFILE_JAZZY_0_2_0 = 1300537497u;
enum uint PROFILE_MELODIC_0_2_0 = 3307980152u;
enum uint PROFILE_MUJOCO4_2026_5_7 = 2662064110u;
enum uint PROFILE_MUJOCO_0_5_0 = 974232077u;
enum uint PROFILE_NOETIC_0_2_0 = 1046466333u;
enum uint PROFILE_ROS1_MASTER_0_2_0 = 555792169u;
enum uint PROFILE_STRETCH4_JAZZY_0_2_0 = 2260725097u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED = 27731427u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE = 209019002u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST = 216336934u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE = 261969784u;
enum uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY = 265191608u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED = 379056723u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST = 410791881u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT = 452671656u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE = 497220313u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT = 513572668u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK = 578427945u;
enum uint WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME = 602331535u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST = 876846328u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL = 1176471202u;
enum uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE = 1208276023u;
enum uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS = 1229241973u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST = 1229721565u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006u;
enum uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK = 1364176134u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE = 1398552394u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK = 1500781242u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY = 1509570000u;
enum uint WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE = 1526209352u;
enum uint WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE = 1529606835u;
enum uint WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST = 1542098331u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST = 1546736695u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED = 1549077947u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG = 1735752628u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL = 1756420151u;
enum uint WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST = 1884041620u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE = 1998823941u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST = 2017688258u;
enum uint WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK = 2032789587u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL = 2126304205u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE = 2162908813u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE = 2242827201u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858u;
enum uint WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438u;
enum uint WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST = 2385052046u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955u;
enum uint WIRE_TYPE_NAV_MSGS_MSG_PATH = 2465935183u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276u;
enum uint WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE = 2519221657u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE = 2644063790u;
enum uint WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY = 2649450038u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK = 2704869635u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD = 2879021989u;
enum uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE = 2973667971u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
enum uint WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE = 3082561106u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOY = 3130898549u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN = 3257335253u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST = 3284668379u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE = 3386635648u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT = 3461040661u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL = 3482099582u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D = 3577842101u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS = 3740891698u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445u;
enum uint WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D = 3945943615u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT = 4056475851u;
enum uint WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE = 4084602068u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR = 2;
enum int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK = 0;
enum int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE = 3;
enum int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN = 1;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED = 206;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP = 204;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER = 201;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE = 0;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH = 208;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED = 205;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP = 203;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR = 202;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT = 207;
enum int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN = 200;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING = 3;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION = 2;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE = 1;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE = 0;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY = 5;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE = 4;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB = 901;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE = 906;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK = 904;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE = 903;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE = 0;
enum int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN = 999;
enum int CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE = 0;
enum int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
enum int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
enum int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE = 0;
enum int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN = 999;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0;
enum int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
enum int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP = 12;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9;
enum int CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[3] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,",
        ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,",
        ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,"
    ];
    static immutable string[1] cmd = [
        ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_hello_robot_version();
    uint uwrosv2_d_plat_hello_robot_profile();
    uint uwrosv2_d_plat_hello_robot_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_hello_robot_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_hello_robot_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_hello_robot_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_hello_robot_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_hello_robot_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[34] wire;
    private size_t[5] positions;
    private size_t wireSize;
    float ax;
    float az;
    short a0;
    uint single_tap_count;
    uint timestamp;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.ax = 0.5f;
        rec.az = 9.5f;
        rec.a0 = -120;
        rec.single_tap_count = 513;
        rec.timestamp = 305419896;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_ax(data, rec.ax, &rec.positions[0])) return false;
        if (!read_az(data, rec.az, &rec.positions[1])) return false;
        if (!read_a0(data, rec.a0, &rec.positions[2])) return false;
        if (!read_single_tap_count(data, rec.single_tap_count, &rec.positions[3])) return false;
        if (!read_timestamp(data, rec.timestamp, &rec.positions[4])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 0;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = ax; ulong rawB = cv.u;
            outBuf[at0 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at0 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at0 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at0 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at1 = wireSize ? positions[1] : 8;
        {
            union U32F { float f; uint u; } U32F cv; cv.f = az; ulong rawB = cv.u;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at1 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at1 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 12;
        {
            ulong rawB = cast(ulong)a0;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
        }
        size_t at3 = wireSize ? positions[3] : 18;
        {
            ulong rawB = cast(ulong)single_tap_count;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        size_t at4 = wireSize ? positions[4] : 26;
        {
            ulong rawB = cast(ulong)timestamp;
            outBuf[at4 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at4 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at4 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at4 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_hello_robot_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_hello_robot_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_hello_robot_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[34] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 5;
enum uint DOMAIN_CONTROL_HZ = 100u;
enum int STRETCH_RUNSTOP_OFF = 0;
enum int STRETCH_RUNSTOP_ON = 1;
enum int STRETCH_MODE_POSITION = 1;
enum int STRETCH_MODE_NAVIGATION = 2;
enum int STRETCH_MODE_TRAJECTORY = 3;
enum int STRETCH_HOMED_TRUE = 1;
enum int STRETCH_GRIPPER_CLOSE = 0;
enum int STRETCH_GRIPPER_OPEN = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct StretchRunstopModeCmd {
    enum int MAGIC = 1464995585;
    int ctrlModeCode;
    int runstopEngageBit;
    int homeLiftArmBit;
    int waccSafetyFlag;
    int watchdogMs;
    @nogc nothrow static StretchRunstopModeCmd sample() {
        StretchRunstopModeCmd r;
        r.ctrlModeCode = 1;
        r.runstopEngageBit = 0;
        r.homeLiftArmBit = 1;
        r.waccSafetyFlag = 1;
        r.watchdogMs = 200;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (ctrlModeCode < 0 || ctrlModeCode > 4) return false;
        if (runstopEngageBit < 0 || runstopEngageBit > 1) return false;
        if (homeLiftArmBit < 0 || homeLiftArmBit > 1) return false;
        if (waccSafetyFlag < 0 || waccSafetyFlag > 1) return false;
        if (watchdogMs < 20 || watchdogMs > 5000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, ctrlModeCode);
        wrosWriteI32Le(outBuf, 8, runstopEngageBit);
        wrosWriteI32Le(outBuf, 12, homeLiftArmBit);
        wrosWriteI32Le(outBuf, 16, waccSafetyFlag);
        wrosWriteI32Le(outBuf, 20, watchdogMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out StretchRunstopModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.ctrlModeCode = wrosReadI32Le(data, 4);
        outRec.runstopEngageBit = wrosReadI32Le(data, 8);
        outRec.homeLiftArmBit = wrosReadI32Le(data, 12);
        outRec.waccSafetyFlag = wrosReadI32Le(data, 16);
        outRec.watchdogMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct StretchMobileArmCmd {
    enum int MAGIC = 1464995586;
    int axisGroupCode;
    int baseVxMmS;
    int liftPosMm;
    int armExtMm;
    int baseWzMradS;
    @nogc nothrow static StretchMobileArmCmd sample() {
        StretchMobileArmCmd r;
        r.axisGroupCode = 1;
        r.baseVxMmS = 220;
        r.liftPosMm = 620;
        r.armExtMm = 280;
        r.baseWzMradS = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (axisGroupCode < 0 || axisGroupCode > 3) return false;
        if (baseVxMmS < -600 || baseVxMmS > 600) return false;
        if (liftPosMm < 0 || liftPosMm > 1100) return false;
        if (armExtMm < 0 || armExtMm > 520) return false;
        if (baseWzMradS < -1500 || baseWzMradS > 1500) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, axisGroupCode);
        wrosWriteI32Le(outBuf, 8, baseVxMmS);
        wrosWriteI32Le(outBuf, 12, liftPosMm);
        wrosWriteI32Le(outBuf, 16, armExtMm);
        wrosWriteI32Le(outBuf, 20, baseWzMradS);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out StretchMobileArmCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.axisGroupCode = wrosReadI32Le(data, 4);
        outRec.baseVxMmS = wrosReadI32Le(data, 8);
        outRec.liftPosMm = wrosReadI32Le(data, 12);
        outRec.armExtMm = wrosReadI32Le(data, 16);
        outRec.baseWzMradS = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct StretchDexWristGripperCmd {
    enum int MAGIC = 1464995587;
    int wristYawMrad;
    int wristPitchMrad;
    int gripperPct;
    int headPanMrad;
    int headTiltMrad;
    @nogc nothrow static StretchDexWristGripperCmd sample() {
        StretchDexWristGripperCmd r;
        r.wristYawMrad = 120;
        r.wristPitchMrad = -250;
        r.gripperPct = 50;
        r.headPanMrad = 0;
        r.headTiltMrad = -400;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (wristYawMrad < -1750 || wristYawMrad > 3900) return false;
        if (wristPitchMrad < -1570 || wristPitchMrad > 560) return false;
        if (gripperPct < -100 || gripperPct > 100) return false;
        if (headPanMrad < -3800 || headPanMrad > 1600) return false;
        if (headTiltMrad < -1600 || headTiltMrad > 450) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, wristYawMrad);
        wrosWriteI32Le(outBuf, 8, wristPitchMrad);
        wrosWriteI32Le(outBuf, 12, gripperPct);
        wrosWriteI32Le(outBuf, 16, headPanMrad);
        wrosWriteI32Le(outBuf, 20, headTiltMrad);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out StretchDexWristGripperCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.wristYawMrad = wrosReadI32Le(data, 4);
        outRec.wristPitchMrad = wrosReadI32Le(data, 8);
        outRec.gripperPct = wrosReadI32Le(data, 12);
        outRec.headPanMrad = wrosReadI32Le(data, 16);
        outRec.headTiltMrad = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct StretchRobotTelemetry {
    enum int MAGIC = 1464995588;
    int runstopActiveBit;
    int homedReadyBit;
    int packVoltageMv;
    int liftMeasMm;
    int armMeasMm;
    @nogc nothrow static StretchRobotTelemetry sample() {
        StretchRobotTelemetry r;
        r.runstopActiveBit = 0;
        r.homedReadyBit = 1;
        r.packVoltageMv = 12800;
        r.liftMeasMm = 618;
        r.armMeasMm = 279;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (runstopActiveBit < 0 || runstopActiveBit > 1) return false;
        if (homedReadyBit < 0 || homedReadyBit > 1) return false;
        if (packVoltageMv < 10500 || packVoltageMv > 14600) return false;
        if (liftMeasMm < 0 || liftMeasMm > 1100) return false;
        if (armMeasMm < 0 || armMeasMm > 520) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, runstopActiveBit);
        wrosWriteI32Le(outBuf, 8, homedReadyBit);
        wrosWriteI32Le(outBuf, 12, packVoltageMv);
        wrosWriteI32Le(outBuf, 16, liftMeasMm);
        wrosWriteI32Le(outBuf, 20, armMeasMm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out StretchRobotTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.runstopActiveBit = wrosReadI32Le(data, 4);
        outRec.homedReadyBit = wrosReadI32Le(data, 8);
        outRec.packVoltageMv = wrosReadI32Le(data, 12);
        outRec.liftMeasMm = wrosReadI32Le(data, 16);
        outRec.armMeasMm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct StretchHomingModeClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint homeAndSetRunstop(ref const StretchRunstopModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct StretchBaseLiftArmClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint moveBaseLiftAndArm(ref const StretchMobileArmCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct StretchWristGripperHeadClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setDexWristAndGripper(ref const StretchDexWristGripperCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct StretchTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint unpackWaccStatus(ref const StretchRobotTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "joint_head_pan";
enum string MUJOCO_ACTUATOR = "head_pan";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 31;
enum size_t MUJOCO_NV = 29;
enum size_t MUJOCO_NU = 8;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[19] chunks = [
        ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,",
        ",Base.rotation_pseudo_N_to_motor_current,Base.rotation_to_translation,Base.rotation_torque_to_motor_current,Base.set_rotational_velocity,Base.set_translate_velocity,Base.set_velocity,Base.startup,Base.step_sentry,Base.stop,Base.stop_trajectory,Base.translate_by,Base.translate_to_motor_rad,Base.translation_effort_pct_to_motor_current,Base.translation_force_to_motor_current,Base.translation_pseudo_N_to_motor_current,Base.translation_to_rotation,Base.update_trajectory,Base.wait_for_contact,Base.wait_until_at_setpoint,Base.wait_while_is_moving,BaseController.base_vel_to_motor_vel,BaseController.compute_motor_acceleration,BaseController.compute_wheel_acceleration,BaseController.get_base_pose,BaseController.handle_move_by,BaseController.motor_vel_to_base_vel,BaseController.push_command,BaseController.update,BaseSubsystem.rotate_by,BaseSubsystem.set_velocity,BaseSubsystem.translate_by,BaseTunning.get_gains,BaseTunning.init,BaseTunning.menu,BaseTunning.plot,BaseTunning.reset,BaseTunning.set_gains,BaseTunning.set_traj,BaseTunning.update,BaseZmqServer.get_control_mode,BaseZmqServer.get_full_observation_message,BaseZmqServer.get_servo_message,BaseZmqServer.get_state_message,BaseZmqServer.handle_action,BaseZmqServer.is_running,BaseZmqServer.spin_recv,BaseZmqServer.spin_send,BaseZmqServer.spin_send_servo,BaseZmqServer.spin_send_state,BaseZmqServer.start,CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse,CalibrateIntrinsicsThreeHeadCameras.do_calibration,CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable,CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending,CalibrateIntrinsicsThreeHeadCameras.log_instructions,CalibrateIntrinsicsThreeHeadCameras.log_message,CalibrateIntrinsicsThreeHeadCameras.print_calibration_results,",
        ",CalibrateIntrinsicsThreeHeadCameras.process_image_frame,CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame,CalibrateIntrinsicsThreeHeadCameras.request_capture,CalibrateIntrinsicsThreeHeadCameras.reset_stability,CalibrateIntrinsicsThreeHeadCameras.save_calibration,CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame,CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows,CollisionArmCamera.lift_in_danger_zone,CollisionArmCamera.lift_near_danger_zone,CollisionArmCamera.pan_in_danger_zone,CollisionArmCamera.prevent_lift_raise_into_camera,CollisionArmCamera.prevent_pan_camera_into_arm,CollisionArmCamera.prevent_tilt_camera_into_arm,CollisionArmCamera.step,CollisionArmCamera.tilt_in_danger_zone,CollisionStretchGripper.dist_fingertips_forward_of_base,CollisionStretchGripper.dist_fingertips_forward_of_yaw,CollisionStretchGripper.dist_fingertips_side_of_base,CollisionStretchGripper.dist_fingertips_side_of_yaw,CollisionStretchGripper.dist_palm_past_base,CollisionStretchGripper.dist_puller_forward_of_yaw,CollisionStretchGripper.dist_puller_past_base,CollisionStretchGripper.dist_yaw_forward_of_base,CollisionStretchGripper.dist_yaw_side_of_base,CollisionStretchGripper.prevent_fingertips_lower_into_base,CollisionStretchGripper.prevent_fingtips_yaw_into_base,CollisionStretchGripper.prevent_palm_lower_into_base,CollisionStretchGripper.prevent_palm_retract_into_base,CollisionStretchGripper.prevent_puller_lower_into_base,CollisionStretchGripper.prevent_puller_retract_into_base,CollisionStretchGripper.step,CommandArm.command_button_to_motion,CommandArm.command_stick_to_motion,CommandArm.stop_motion,CommandBase.command_button_to_linear_motion,CommandBase.command_button_to_rotation_motion,CommandBase.command_stick_to_motion,CommandBase.is_fastbase_safe,",
        ",CommandBase.stop_motion,CommandGripperPosition.close_gripper,CommandGripperPosition.open_gripper,CommandGripperPosition.stop_gripper,CommandLift.command_button_to_motion,CommandLift.command_stick_to_motion,CommandLift.stop_motion,CommandParallelGripperPosition.close_gripper,CommandParallelGripperPosition.open_gripper,CommandParallelGripperPosition.stop_gripper,CommandStretchGripperPosition.close_gripper,CommandStretchGripperPosition.open_gripper,CommandStretchGripperPosition.stop_gripper,DXLEndOfArmStatusThread.run,DXLEndOfArmStatusThread.step,DXLHeadStatusThread.run,DXLHeadStatusThread.step,EndOfArm.cancel_homing,EndOfArm.change_handedness,EndOfArm.disable_torque,EndOfArm.enable_torque,EndOfArm.get_joint,EndOfArm.get_joint_configuration,EndOfArm.hold_position,EndOfArm.home,EndOfArm.home_joint,EndOfArm.is_homed,EndOfArm.is_tool_present,EndOfArm.move_by,EndOfArm.move_by_mm,EndOfArm.move_to,EndOfArm.move_to_mm,EndOfArm.pause_sentry,EndOfArm.pose,EndOfArm.pre_stow,EndOfArm.pull_status,EndOfArm.quick_stop,EndOfArm.set_velocity,EndOfArm.startup,EndOfArm.step_collision_avoidance,EndOfArm.stow,EndOfArm.unpause_sentry,EndOfArmClient.TODOwait_on_motion_finish,EndOfArmClient.TODOwait_on_motion_start,EndOfArmClient.change_handedness,EndOfArmClient.disable_torque,EndOfArmClient.do_ping,EndOfArmClient.enable_torque,EndOfArmClient.hold_position,EndOfArmClient.home,EndOfArmClient.is_homed,EndOfArmClient.is_moving,EndOfArmClient.is_tool_present,EndOfArmClient.move_by,EndOfArmClient.move_by_mm,EndOfArmClient.move_to,EndOfArmClient.move_to_mm,EndOfArmClient.pause_sentry,EndOfArmClient.pose,EndOfArmClient.quick_stop,EndOfArmClient.set_velocity,EndOfArmClient.stop,EndOfArmClient.stow,EndOfArmClient.unpause_sentry,EndOfArmClient.wait_on_motion_finish,EndOfArmClient.wait_on_motion_start,",
        ",EndOfArmForwardKinematics.tool_fk,EndOfArmLoop.enable_rate_logging,EndOfArmLoop.get_rate_log,EndOfArmLoop.is_homed,EndOfArmLoop.pull_status,EndOfArmLoop.push_command,EndOfArmLoop.startup,EndOfArmLoop.step_collision_avoidance,EndOfArmLoop.step_sentry,EndOfArmLoop.stop,EndOfArmStatusThread.run,EndOfArmStatusThread.step,GripperCameraLuxonis.focus_roi,GripperCameraLuxonis.get_frames,GripperCameraLuxonis.get_gripper_intrinsics,GripperCameraLuxonis.is_open,GripperCameraLuxonis.set_auto_exposure,GripperCameraLuxonis.set_auto_white_balance,GripperCameraLuxonis.set_manual_exposure,GripperCameraLuxonis.set_manual_white_balance,GripperCameraLuxonis.stop,GripperConversion.aperture_angle_degrees_to_servo_angle_degrees,GripperConversion.aperture_m_to_aperture_angle_degrees,GripperConversion.aperture_m_to_servo_angle_degrees,GripperConversion.aperture_to_finger_rad,GripperConversion.aperture_to_robotis,GripperConversion.aperture_to_servo,GripperConversion.finger_rad_to_aperture,GripperConversion.finger_to_robotis,GripperConversion.finger_to_servo,GripperConversion.get_status,GripperConversion.robotis_to_aperture,GripperConversion.robotis_to_finger,GripperConversion.servo_angle_degrees_to_aperture_angle_degrees,GripperConversion.servo_angle_degrees_to_aperture_m,GripperConversion.servo_to_aperture,GripperConversion.servo_to_finger,GripperConversion.status_to_all,GripperHandedness.get_joint_targets,GripperHandedness.get_name,GripperHandedness.move_to,GripperHandedness.opposite,GripperHandedness.play_sound_file,GripperSlider.close,GripperSlider.connect,GripperSlider.get_value,Head.get_joint,Head.home,Head.move_by,Head.move_to,Head.pose,Head.set_velocity,Head.startup,HeadAtlas.pixel,HeadAtlas.row_slice,HeadAtlas.uv,HomeRobotZmqClient.arm_to,HomeRobotZmqClient.at_goal,",
        ",HomeRobotZmqClient.blocking_spin,HomeRobotZmqClient.blocking_spin_rerun,HomeRobotZmqClient.blocking_spin_servo,HomeRobotZmqClient.blocking_spin_state,HomeRobotZmqClient.close_gripper,HomeRobotZmqClient.execute_trajectory,HomeRobotZmqClient.get_base_pose,HomeRobotZmqClient.get_camera_K,HomeRobotZmqClient.get_ee_pose,HomeRobotZmqClient.get_ee_rgbd,HomeRobotZmqClient.get_frame_pose,HomeRobotZmqClient.get_gripper_position,HomeRobotZmqClient.get_head_pose,HomeRobotZmqClient.get_head_rgbd,HomeRobotZmqClient.get_images,HomeRobotZmqClient.get_joint_efforts,HomeRobotZmqClient.get_joint_positions,HomeRobotZmqClient.get_joint_state,HomeRobotZmqClient.get_joint_velocities,HomeRobotZmqClient.get_observation,HomeRobotZmqClient.get_pan_tilt,HomeRobotZmqClient.get_pose_graph,HomeRobotZmqClient.get_robot_model,HomeRobotZmqClient.get_servo_observation,HomeRobotZmqClient.get_six_joints,HomeRobotZmqClient.get_zmq_context,HomeRobotZmqClient.gripper_to,HomeRobotZmqClient.head_to,HomeRobotZmqClient.in_manipulation_mode,HomeRobotZmqClient.in_navigation_mode,HomeRobotZmqClient.is_running,HomeRobotZmqClient.is_up_to_date,HomeRobotZmqClient.last_motion_failed,HomeRobotZmqClient.look_at_ee,HomeRobotZmqClient.look_front,HomeRobotZmqClient.move_base_to,HomeRobotZmqClient.move_to_manip_posture,HomeRobotZmqClient.move_to_nav_posture,HomeRobotZmqClient.open_gripper,HomeRobotZmqClient.out_of_date,HomeRobotZmqClient.reset,HomeRobotZmqClient.robot_to,HomeRobotZmqClient.say,HomeRobotZmqClient.say_sync,HomeRobotZmqClient.send_action,HomeRobotZmqClient.send_message,HomeRobotZmqClient.set_base_velocity,HomeRobotZmqClient.set_velocity,HomeRobotZmqClient.solve_ik,HomeRobotZmqClient.start,HomeRobotZmqClient.stop,HomeRobotZmqClient.switch_to_manipulation_mode,HomeRobotZmqClient.switch_to_navigation_mode,",
        ",HomeRobotZmqClient.update_servo,HomeRobotZmqClient.wait_for_waypoint,IKSolverBase.compute_fk,IKSolverBase.compute_ik,IKSolverBase.get_dof,IKSolverBase.get_frame_pose,IKSolverBase.get_num_controllable_joints,IMUBase.calculate_tilt_angle,IMUBase.get_quaternion,IMUBase.get_status,IMUBase.pretty_print,IMUBase.quat_to_ypr,IMUBase.unpack_status,Lift.follow_trajectory,Lift.get_soft_motion_limits,Lift.get_trajectory_time_remaining,Lift.get_trajectory_ts,Lift.home,Lift.is_trajectory_active,Lift.motor_current_to_translate_force,Lift.motor_rad_to_translate_m,Lift.move_by,Lift.move_to,Lift.pretty_print,Lift.pull_status,Lift.push_command,Lift.set_i_feedforward_payload,Lift.set_soft_motion_limit_max,Lift.set_soft_motion_limit_min,Lift.set_soft_motion_limits,Lift.set_velocity,Lift.startup,Lift.step_sentry,Lift.stop,Lift.stop_trajectory,Lift.translate_force_to_motor_current,Lift.translate_m_to_motor_rad,Lift.translate_to_motor_rad,Lift.update_trajectory,MobileBaseImuCalibrator.calculate_error,MobileBaseImuCalibrator.calculate_normalization,MobileBaseImuCalibrator.get_calibration_options,MobileBaseImuCalibrator.get_names_of_parameters_to_fit,MobileBaseImuCalibrator.initial_parameters,MobileBaseImuCalibrator.load_data,MobileBaseImuCalibrator.pack_parameters,MobileBaseImuCalibrator.parameter_error_term,MobileBaseImuCalibrator.post_fit_processing,MobileBaseImuCalibrator.print_data,MobileBaseImuCalibrator.qc_draw_geometries,MobileBaseImuCalibrator.set_soft_constraints,MobileBaseImuCalibrator.unpack_parameters,MobileBaseImuCalibrator.visualize_data,MobileBaseImuCalibrator.visualize_fit,OmniBase.base_vel_to_motor_vel,OmniBase.compute_motor_acceleration,OmniBase.compute_wheel_acceleration,OmniBase.disable_guarded_mode,OmniBase.enable_freewheel_mode,OmniBase.enable_guarded_mode,",
        ",OmniBase.enable_hold_mode,OmniBase.enable_pos_incr_mode,OmniBase.enable_rate_logging,OmniBase.get_odom,OmniBase.get_rate_log,OmniBase.hard_stop,OmniBase.is_homed,OmniBase.is_sync_required,OmniBase.load_rpc_results,OmniBase.motor_vel_to_base_vel,OmniBase.move_by,OmniBase.pause_transport,OmniBase.pretty_print,OmniBase.pull_status,OmniBase.push_command,OmniBase.rotate_by,OmniBase.set_curr_max_accel_w_r,OmniBase.set_curr_max_accel_xy_m,OmniBase.set_curr_max_vel_w_r,OmniBase.set_curr_max_vel_xy_m,OmniBase.set_guarded_contact_sensitivity,OmniBase.set_velocity,OmniBase.startup,OmniBase.step_sentry,OmniBase.stop,OmniBase.translate_by,OmniBase.unpause_transport,OmniBase.wait_until_at_setpoint,OmniBase.wait_while_is_moving,OmniBase.wheel_move_by,OmniBase.wheel_move_to,OmniBaseClient.enable_freewheel_mode,OmniBaseClient.enable_hold_mode,OmniBaseClient.get_guarded_contact_modes,OmniBaseClient.hard_stop,OmniBaseClient.is_moving,OmniBaseClient.rotate_by,OmniBaseClient.set_guarded_contact_sensitivity,OmniBaseClient.set_velocity,OmniBaseClient.stop,OmniBaseClient.translate_by,OmniBaseClient.wheel_move_by,OmniBaseClient.wheel_move_to,ParallelGripper.home,ParallelGripper.mm_to_servo_rad,ParallelGripper.move_by,ParallelGripper.move_by_mm,ParallelGripper.move_to,ParallelGripper.move_to_mm,ParallelGripper.pose,ParallelGripper.pretty_print,ParallelGripper.pull_status,ParallelGripper.servo_rad_to_mm,ParallelGripper.set_velocity,ParallelGripper.startup,ParallelGripper.step_sentry,ParallelGripperClient.move_by_mm,ParallelGripperClient.move_to_mm,ParallelGripperMetadata.actuator_to_aperture,ParallelGripperMetadata.actuator_to_command,ParallelGripperMetadata.aperture_to_actuator,ParallelGripperMetadata.client_class,ParallelGripperMetadata.command_to_actuator,",
        ",ParallelGripperMetadata.command_to_urdf,ParallelGripperMetadata.status_to_metadata,ParallelGripperMetadata.urdf_to_command,Pimu.board_reset,Pimu.cliff_event_reset,Pimu.get_cpu_temp,Pimu.get_current,Pimu.get_temp,Pimu.get_voltage,Pimu.imu_reset,Pimu.pack_config,Pimu.pack_trigger,Pimu.pretty_print,Pimu.pull_status,Pimu.push_command,Pimu.rpc_board_info_reply,Pimu.rpc_config_reply,Pimu.rpc_motor_sync_reply,Pimu.rpc_status_reply,Pimu.rpc_trigger_reply,Pimu.runstop_event_reset,Pimu.runstop_event_trigger,Pimu.set_buzzer_off,Pimu.set_buzzer_on,Pimu.set_fan_off,Pimu.set_fan_on,Pimu.startup,Pimu.step_sentry,Pimu.stop,Pimu.trigger_beep,Pimu.trigger_motor_sync,Pimu.unpack_board_info,Pimu.unpack_status,PimuBase.board_reset,PimuBase.cliff_event_reset,PimuBase.disable_firmware_trace,PimuBase.enable_firmware_trace,PimuBase.get_cpu_temp,PimuBase.get_current,PimuBase.get_current_charge,PimuBase.get_current_efuse,PimuBase.get_current_shunt,PimuBase.get_temp,PimuBase.get_tilt_type,PimuBase.get_voltage,PimuBase.imu_reset,PimuBase.is_ready_for_sync,PimuBase.pack_config,PimuBase.pack_trigger,PimuBase.pretty_print,PimuBase.pull_load_test,PimuBase.pull_status,PimuBase.pull_status_async,PimuBase.pull_status_aux,PimuBase.push_command,PimuBase.push_command_async,PimuBase.push_load_test,PimuBase.read_firmware_trace,PimuBase.rpc_board_info_reply,PimuBase.rpc_config_reply,PimuBase.rpc_motor_sync_reply,PimuBase.rpc_read_firmware_trace_reply,PimuBase.rpc_status_reply,PimuBase.rpc_trigger_reply,PimuBase.runstop_event_reset,PimuBase.runstop_event_trigger,PimuBase.set_buzzer_off,PimuBase.set_buzzer_on,PimuBase.set_config,PimuBase.set_fan_off,PimuBase.set_fan_on,PimuBase.startup,PimuBase.step_sentry,PimuBase.stop,PimuBase.trigger_beep,PimuBase.trigger_lightbar_test,PimuBase.trigger_motor_sync,",
        ",PimuBase.unpack_board_info,PimuBase.unpack_status,Pimu_Protocol_P0.unpack_status,Pimu_Protocol_P1.disable_firmware_trace,Pimu_Protocol_P1.enable_firmware_trace,Pimu_Protocol_P1.read_firmware_trace,Pimu_Protocol_P1.rpc_read_firmware_trace_reply,Pimu_Protocol_P1.unpack_status,Pimu_Protocol_P2.disable_firmware_trace,Pimu_Protocol_P2.enable_firmware_trace,Pimu_Protocol_P2.read_firmware_trace,Pimu_Protocol_P2.rpc_read_firmware_trace_reply,Pimu_Protocol_P2.unpack_debug_trace,Pimu_Protocol_P2.unpack_print_trace,Pimu_Protocol_P2.unpack_status,Pimu_Protocol_P3.is_ready_for_sync,Pimu_Protocol_P3.pull_load_test,Pimu_Protocol_P3.pull_status_aux,Pimu_Protocol_P3.push_load_test,Pimu_Protocol_P3.rpc_load_test_pull_reply,Pimu_Protocol_P3.rpc_load_test_push_reply,Pimu_Protocol_P3.rpc_motor_sync_reply,Pimu_Protocol_P3.rpc_status_aux_reply,Pimu_Protocol_P3.trigger_motor_sync,Pimu_Protocol_P3.unpack_motor_sync_reply,Pimu_Protocol_P3.unpack_status_aux,Pimu_Protocol_P4.unpack_status,Pimu_Protocol_P5.unpack_status,Pimu_Protocol_P6.unpack_status,PowerPeriphBase.board_reset,PowerPeriphBase.enable_rate_logging,PowerPeriphBase.get_periph_power_state,PowerPeriphBase.get_rate_log,PowerPeriphBase.get_runstop_cause,PowerPeriphBase.load_rpc_results,PowerPeriphBase.pause_transport,PowerPeriphBase.pretty_print,PowerPeriphBase.pull_status,PowerPeriphBase.push_command,PowerPeriphBase.startup,PowerPeriphBase.step_sentry,PowerPeriphBase.stop,PowerPeriphBase.trigger_motor_sync,PowerPeriphBase.unpause_transport,Robot.custom_excepthook,Robot.disable_collision_mgmt,Robot.enable_collision_mgmt,Robot.follow_trajectory,Robot.get_status,Robot.get_stow_pos,Robot.home,Robot.is_calibrated,Robot.is_homed,Robot.is_trajectory_active,Robot.pretty_print,Robot.push_command,Robot.push_command_coro,",
        ",Robot.set_guarded_contact_sensitivity,Robot.start_event_loop,Robot.startup,Robot.stop,Robot.stop_event_loop,Robot.stop_trajectory,Robot.stow,Robot.wait_command,RobotClient.clear_runstop,RobotClient.get_guarded_contact_modes,RobotClient.home,RobotClient.is_homed,RobotClient.is_moving,RobotClient.is_runstopped,RobotClient.pause_sentry,RobotClient.run,RobotClient.set_guarded_contact_sensitivity,RobotClient.stow,RobotClient.trigger_motor_sync,RobotClient.trigger_runstop,RobotClient.unpause_sentry,RobotClient.wait_command,RobotClient.wait_on_motion_finish,RobotClient.wait_on_motion_start,RobotClientLineSensorLoop.apply_tare,RobotClientLineSensorLoop.calibrated_sensors,RobotClientLineSensorLoop.is_sensor_updated,RobotClientLineSensorLoop.pull_status,RobotClientLineSensorLoop.stop,RobotClientLineSensorLoop.uncalibrated_sensors,RobotClientLineSensorLoop.wait_on_sensor_updated,RobotCollision.disable_model,RobotCollision.enable_model,RobotCollision.startup,RobotCollision.step,RobotCollisionCompute.alert,RobotCollisionCompute.is_link_in_collsion,RobotCollisionCompute.pretty_print,RobotCollisionCompute.startup,RobotCollisionCompute.step,RobotCollisionCompute.was_link_in_collsion,RobotCollisionMgmt.alert,RobotCollisionMgmt.check_pts_in_cube,RobotCollisionMgmt.disable,RobotCollisionMgmt.enable,RobotCollisionMgmt.get_joint_configuration,RobotCollisionMgmt.get_joint_motor,RobotCollisionMgmt.is_link_in_collsion,RobotCollisionMgmt.pretty_print,RobotCollisionMgmt.startup,RobotCollisionMgmt.step,RobotCollisionMgmt.stop,RobotCollisionMgmt.was_link_in_collsion,RobotCollisionModel.limit,RobotCollisionModel.step,RobotCore.clear_runstop,RobotCore.get_rate_log,RobotCore.get_status,RobotCore.get_status_aux,RobotCore.get_subsystem,RobotCore.home,RobotCore.is_homed,RobotCore.is_runstopped,",
        ",RobotCore.is_stowed,RobotCore.load_rpc_results,RobotCore.pause_transport,RobotCore.pretty_print,RobotCore.pull_status,RobotCore.pull_status_aux,RobotCore.push_command,RobotCore.startup,RobotCore.stop,RobotCore.stow,RobotCore.trigger_motor_sync,RobotCore.trigger_runstop,RobotCore.unpause_transport,RobotCore.wait_command,RobotDynamixelThread.run,RobotJoints.actuator_to_aperture,RobotJoints.actuator_to_command,RobotJoints.actuator_to_command_velocity,RobotJoints.actuator_to_normalized,RobotJoints.actuator_to_urdf,RobotJoints.actuator_to_urdf_velocity,RobotJoints.aperture_to_actuator,RobotJoints.aperture_to_normalized,RobotJoints.aperture_to_urdf,RobotJoints.command_to_actuator,RobotJoints.command_to_actuator_velocity,RobotJoints.command_to_urdf,RobotJoints.command_to_urdf_velocity,RobotJoints.conversion_gain,RobotJoints.convert_delta,RobotJoints.get_base_params,RobotJoints.get_gripper,RobotJoints.get_gripper_model,RobotJoints.get_joint_params,RobotJoints.gripper_name,RobotJoints.normalized_to_actuator,RobotJoints.normalized_to_aperture,RobotJoints.normalized_to_urdf,RobotJoints.position_independent_velocity_limit,RobotJoints.raise_joint_specific_warning,RobotJoints.to_subsystem_units,RobotJoints.urdf_to_actuator,RobotJoints.urdf_to_actuator_velocity,RobotJoints.urdf_to_aperture,RobotJoints.urdf_to_command,RobotJoints.urdf_to_command_velocity,RobotJoints.urdf_to_normalized,RobotJoints.velocity_limit,RobotModel.get_config,RobotModel.get_dof,RobotModel.get_footprint,RobotModel.set_camera_to_head,RobotModel.set_config,RobotModel.set_head_config,RobotMonitor.monitor_base_bump_event,RobotMonitor.monitor_base_cliff_event,RobotMonitor.monitor_current,RobotMonitor.monitor_dynamixel_flags,RobotMonitor.monitor_guarded_contact,RobotMonitor.monitor_over_tilt_alert,",
        ",RobotMonitor.monitor_runstop,RobotMonitor.monitor_voltage,RobotMonitor.monitor_wrist_single_tap,RobotMonitor.startup,RobotMonitor.step,RobotMovementController.start_movement,RobotMovementController.stop,RobotPose.to_dict,RobotSentry.startup,RobotSentry.step,RobotServer.cb_routine_update_controller,RobotServer.is_homed,RobotServer.pause_sentry,RobotServer.publish_status_msg,RobotServer.run_controller,RobotServer.startup,RobotServer.stop,RobotServer.unpause_sentry,RobotServer.update_cpu_status,RobotThread.run,RobotTrace.add_trace_callback,RobotTrace.cleanup,RobotTrace.default_trace,RobotTrace.get_trace,RobotTrace.step,RoutineEndOfArmHome.cancel,RoutineRobotHome.cancel,RoutineRobotStow.run,SentryOmniBaseGuardedContact.step,Stepper.board_reset,Stepper.current_to_effort,Stepper.current_to_torque,Stepper.disable_guarded_mode,Stepper.disable_runstop,Stepper.disable_sync_mode,Stepper.effort_to_current,Stepper.enable_current,Stepper.enable_freewheel,Stepper.enable_guarded_mode,Stepper.enable_hold,Stepper.enable_pos_pid,Stepper.enable_pos_traj,Stepper.enable_pos_traj_incr,Stepper.enable_runstop,Stepper.enable_safety,Stepper.enable_sync_mode,Stepper.enable_vel_pid,Stepper.enable_vel_traj,Stepper.expand_protocol_methods,Stepper.get_chip_id,Stepper.mark_position,Stepper.menu_transaction,Stepper.pack_command,Stepper.pack_gains,Stepper.pack_motion_limits,Stepper.pack_trigger,Stepper.pretty_print,Stepper.print_menu,Stepper.pull_status,Stepper.push_command,Stepper.read_encoder_calibration_from_YAML,Stepper.read_encoder_calibration_from_flash,Stepper.read_gains_from_flash,Stepper.reset_motion_gen,Stepper.reset_pos_calibrated,Stepper.rpc_board_info_reply,Stepper.rpc_command_reply,Stepper.rpc_enc_calib_reply,Stepper.rpc_gains_reply,Stepper.rpc_load_test_reply,Stepper.rpc_menu_on_reply,",
        ",Stepper.rpc_motion_limits_reply,Stepper.rpc_read_gains_from_flash_reply,Stepper.rpc_status_reply,Stepper.rpc_trigger_reply,Stepper.set_command,Stepper.set_gains,Stepper.set_load_test,Stepper.set_motion_limits,Stepper.set_pos_calibrated,Stepper.startup,Stepper.step_sentry,Stepper.stop,Stepper.torque_to_current,Stepper.turn_menu_interface_on,Stepper.turn_rpc_interface_on,Stepper.unpack_board_info,Stepper.unpack_gains,Stepper.unpack_status,Stepper.wait_until_at_setpoint,Stepper.write_encoder_calibration_to_YAML,Stepper.write_encoder_calibration_to_flash,Stepper.write_gains_to_YAML,Stepper.write_gains_to_flash,StepperAux.pull_load_test,StepperAux.pull_status_aux,StepperAux.push_load_test,StepperBase.board_reset,StepperBase.check_nan_value,StepperBase.current_to_effort,StepperBase.current_to_effort_pct,StepperBase.current_to_effort_ticks,StepperBase.current_to_torque,StepperBase.disable_firmware_trace,StepperBase.disable_guarded_mode,StepperBase.disable_runstop,StepperBase.disable_sync_mode,StepperBase.effort_pct_to_current,StepperBase.effort_ticks_to_current,StepperBase.effort_to_current,StepperBase.enable_current,StepperBase.enable_firmware_trace,StepperBase.enable_freewheel,StepperBase.enable_guarded_mode,StepperBase.enable_hold,StepperBase.enable_pos_pid,StepperBase.enable_pos_traj,StepperBase.enable_pos_traj_incr,StepperBase.enable_pos_traj_waypoint,StepperBase.enable_rate_logging,StepperBase.enable_runstop,StepperBase.enable_safety,StepperBase.enable_sync_mode,StepperBase.enable_vel_pid,StepperBase.enable_vel_traj,StepperBase.get_chip_id,StepperBase.get_rate_log,StepperBase.get_stepper_type,StepperBase.is_sync_required,StepperBase.load_rpc_results,StepperBase.mark_position,StepperBase.mark_position_on_contact,StepperBase.menu_transaction,StepperBase.pack_command,",
        ",StepperBase.pack_gains,StepperBase.pack_motion_limits,StepperBase.pack_trajectory_segment,StepperBase.pack_trigger,StepperBase.pause_transport,StepperBase.pretty_print,StepperBase.print_menu,StepperBase.pull_load_test,StepperBase.pull_status,StepperBase.pull_status_async,StepperBase.pull_status_aux,StepperBase.push_command,StepperBase.push_command_async,StepperBase.push_load_test,StepperBase.read_encoder_calibration_from_YAML,StepperBase.read_encoder_calibration_from_flash,StepperBase.read_gains_from_flash,StepperBase.read_stepper_type_from_flash,StepperBase.reset_mark_position_on_contact,StepperBase.reset_motion_gen,StepperBase.reset_pos_calibrated,StepperBase.rpc_board_info_reply,StepperBase.rpc_command_reply,StepperBase.rpc_enc_calib_reply,StepperBase.rpc_gains_reply,StepperBase.rpc_load_test_reply,StepperBase.rpc_menu_on_reply,StepperBase.rpc_motion_limits_reply,StepperBase.rpc_read_firmware_trace_reply,StepperBase.rpc_read_gains_from_flash_reply,StepperBase.rpc_reset_traj_reply,StepperBase.rpc_set_next_traj_seg_reply,StepperBase.rpc_start_new_traj_reply,StepperBase.rpc_status_reply,StepperBase.rpc_trigger_reply,StepperBase.set_command,StepperBase.set_gains,StepperBase.set_load_test,StepperBase.set_motion_limits,StepperBase.set_next_trajectory_segment,StepperBase.set_pos_calibrated,StepperBase.start_waypoint_trajectory,StepperBase.startup,StepperBase.step_sentry,StepperBase.stop,StepperBase.stop_waypoint_trajectory,StepperBase.torque_to_current,StepperBase.turn_menu_interface_on,StepperBase.turn_rpc_interface_on,StepperBase.unpack_board_info,StepperBase.unpack_gains,StepperBase.unpack_status,StepperBase.unpause_transport,StepperBase.wait_until_at_setpoint,StepperBase.wait_while_is_moving,StepperBase.write_encoder_calibration_to_YAML,",
        ",StepperBase.write_encoder_calibration_to_flash,StepperBase.write_gains_to_YAML,StepperBase.write_gains_to_flash,StepperBase.write_stepper_type_to_flash,StepperCalibration.get_chip_id,StepperCalibration.menu_transaction,StepperCalibration.print_menu,StepperCalibration.read_encoder_calibration_from_YAML,StepperCalibration.read_encoder_calibration_from_flash,StepperCalibration.turn_menu_interface_on,StepperCalibration.turn_rpc_interface_on,StepperCalibration.write_encoder_calibration_to_YAML,StepperCalibration.write_encoder_calibration_to_flash,StepperHelpers.check_nan_value,StepperHelpers.current_to_effort_pct,StepperHelpers.current_to_effort_ticks,StepperHelpers.effort_pct_to_current,StepperHelpers.effort_ticks_to_current,StepperHelpers.get_decay_mode,StepperHelpers.get_stepper_type,StepperHelpers.get_temperature,StepperHelpers.get_toff_time,StepperHelpers.get_voltage,StepperHelpers.read_stepper_type_from_flash,StepperHelpers.write_stepper_type_to_flash,StepperMotion.disable_guarded_mode,StepperMotion.disable_runstop,StepperMotion.disable_sync_mode,StepperMotion.enable_current,StepperMotion.enable_freewheel,StepperMotion.enable_guarded_mode,StepperMotion.enable_hold,StepperMotion.enable_pos_pid,StepperMotion.enable_pos_traj,StepperMotion.enable_pos_traj_incr,StepperMotion.enable_runstop,StepperMotion.enable_safety,StepperMotion.enable_sync_mode,StepperMotion.enable_vel_pid,StepperMotion.enable_vel_traj,StepperMotion.is_sync_required,StepperMotion.set_command,StepperMotion.set_guarded_contact_sensitivity,StepperMotion.set_motion_limits,StepperMotion.step_sentry,StepperMotion.wait_until_at_setpoint,StepperMotion.wait_while_is_moving,StepperTrace.disable_firmware_trace,StepperTrace.enable_firmware_trace,StepperTrace.read_firmware_trace,Stepper_Protocol_P0.pretty_print,",
        ",Stepper_Protocol_P0.unpack_status,Stepper_Protocol_P1.disable_firmware_trace,Stepper_Protocol_P1.enable_firmware_trace,Stepper_Protocol_P1.enable_pos_traj_waypoint,Stepper_Protocol_P1.pack_trajectory_segment,Stepper_Protocol_P1.pretty_print,Stepper_Protocol_P1.read_firmware_trace,Stepper_Protocol_P1.rpc_read_firmware_trace_reply,Stepper_Protocol_P1.rpc_reset_traj_reply,Stepper_Protocol_P1.rpc_set_next_traj_seg_reply,Stepper_Protocol_P1.rpc_start_new_traj_reply,Stepper_Protocol_P1.set_next_trajectory_segment,Stepper_Protocol_P1.start_waypoint_trajectory,Stepper_Protocol_P1.stop_waypoint_trajectory,Stepper_Protocol_P1.unpack_debug_trace,Stepper_Protocol_P1.unpack_status,Stepper_Protocol_P2.disable_firmware_trace,Stepper_Protocol_P2.enable_firmware_trace,Stepper_Protocol_P2.read_firmware_trace,Stepper_Protocol_P2.rpc_read_firmware_trace_reply,Stepper_Protocol_P2.unpack_debug_trace,Stepper_Protocol_P2.unpack_print_trace,Stepper_Protocol_P2.unpack_status,Stepper_Protocol_P3.pull_load_test,Stepper_Protocol_P3.pull_status_aux,Stepper_Protocol_P3.push_load_test,Stepper_Protocol_P3.rpc_command_reply,Stepper_Protocol_P3.rpc_load_test_pull_reply,Stepper_Protocol_P3.rpc_load_test_push_reply,Stepper_Protocol_P3.rpc_set_next_traj_seg_reply,Stepper_Protocol_P3.rpc_start_new_traj_reply,Stepper_Protocol_P3.rpc_status_aux_reply,Stepper_Protocol_P3.unpack_command_reply,Stepper_Protocol_P3.unpack_status_aux,Stepper_Protocol_P4.get_voltage,Stepper_Protocol_P4.pack_gains,Stepper_Protocol_P4.unpack_gains,Stepper_Protocol_P4.unpack_status,Stepper_Protocol_P5.read_stepper_type_from_flash,Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply,Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply,Stepper_Protocol_P5.write_stepper_type_to_flash,Stepper_Protocol_P7.foo,",
        ",Stepper_Protocol_P8.set_command,StretchGripper.home,StretchGripper.move_by,StretchGripper.move_to,StretchGripper.pct_to_world_rad,StretchGripper.pose,StretchGripper.pretty_print,StretchGripper.pull_status,StretchGripper.set_velocity,StretchGripper.startup,StretchGripper.step_sentry,StretchGripper.world_rad_to_pct,StretchGripper3Pro.home,StretchGripper3Pro.pull_status,StretchGripper3Pro.step_sentry,StretchGripperMetadata.actuator_to_aperture,StretchGripperMetadata.actuator_to_command,StretchGripperMetadata.aperture_to_actuator,StretchGripperMetadata.client_class,StretchGripperMetadata.command_to_actuator,StretchGripperMetadata.command_to_urdf,StretchGripperMetadata.status_to_metadata,StretchGripperMetadata.urdf_to_command,ToolStretchGripper.get_joint_configuration,ToolStretchGripper.stow,Wacc.board_reset,Wacc.pack_command,Wacc.pack_config,Wacc.pretty_print,Wacc.pull_status,Wacc.push_command,Wacc.rpc_board_info_reply,Wacc.rpc_command_reply,Wacc.rpc_config_reply,Wacc.rpc_status_reply,Wacc.set_D2,Wacc.set_D3,Wacc.startup,Wacc.stop,Wacc.unpack_board_info,Wacc.unpack_status,WaccBase.board_reset,WaccBase.disable_firmware_trace,WaccBase.enable_firmware_trace,WaccBase.pack_command,WaccBase.pack_config,WaccBase.pretty_print,WaccBase.pull_load_test,WaccBase.pull_status,WaccBase.pull_status_async,WaccBase.push_command,WaccBase.push_command_async,WaccBase.push_load_test,WaccBase.read_firmware_trace,WaccBase.rpc_board_info_reply,WaccBase.rpc_command_reply,WaccBase.rpc_config_reply,WaccBase.rpc_enable_transport_v1_reply,WaccBase.rpc_read_firmware_trace_reply,WaccBase.rpc_status_reply,WaccBase.set_D2,WaccBase.set_D3,WaccBase.startup,WaccBase.stop,WaccBase.unpack_board_info,WaccBase.unpack_status,Wacc_Protocol_P0.unpack_status,Wacc_Protocol_P1.disable_firmware_trace,",
        ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",vendor_native,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
