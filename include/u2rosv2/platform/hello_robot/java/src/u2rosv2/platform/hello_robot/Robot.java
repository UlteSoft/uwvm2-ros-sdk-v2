package u2rosv2.platform.hello_robot;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for hello_robot. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1";
    public static final int DEFAULT_VERSION = (int)(512L);
    public static final int DEFAULT_PROFILE_ID = (int)(2260725097L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 175;
    public static final int WIRE_TYPE_COUNT = 120;
    public static final int OFFICIAL_RECORD_COUNT = 120;
    public static final int OFFICIAL_CONSTANT_COUNT = 103;
    public static final int ROUTE_COUNT = 9280;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 416;
    public static final int COMMAND_ROUTE_COUNT = 8864;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 1083;
    public static final int PROFILE_AI_CLIENT_0_3_3 = (int)(2405034601L);
    public static final int PROFILE_BODY4_2026_10_21 = (int)(2835648073L);
    public static final int PROFILE_BODY4_2026_10_21_2 = (int)(3616106549L);
    public static final int PROFILE_BODY4_2026_11_2 = (int)(3286626025L);
    public static final int PROFILE_BODY4_2026_5_12 = (int)(3379923799L);
    public static final int PROFILE_BODY4_2026_5_14 = (int)(3346368561L);
    public static final int PROFILE_BODY4_2026_5_27 = (int)(3027740895L);
    public static final int PROFILE_BODY4_2026_6_25 = (int)(2380396578L);
    public static final int PROFILE_BODY4_2026_7_2 = (int)(1167398460L);
    public static final int PROFILE_BODY4_2026_7_3 = (int)(1184176079L);
    public static final int PROFILE_BODY4_2026_7_31 = (int)(448054490L);
    public static final int PROFILE_BODY4_2026_7_31_2 = (int)(3991481450L);
    public static final int PROFILE_BODY4_2026_7_6 = (int)(1100287984L);
    public static final int PROFILE_BODY4_2026_7_8 = (int)(1335174650L);
    public static final int PROFILE_BODY4_2026_8_21 = (int)(3828412948L);
    public static final int PROFILE_BODY4_2026_9_11 = (int)(1713631142L);
    public static final int PROFILE_BODY4_2026_9_4 = (int)(3448911468L);
    public static final int PROFILE_BODY_0_0_10 = (int)(1124504142L);
    public static final int PROFILE_BODY_0_0_11 = (int)(1141281761L);
    public static final int PROFILE_BODY_0_0_12 = (int)(1090948904L);
    public static final int PROFILE_BODY_0_0_13 = (int)(1107726523L);
    public static final int PROFILE_BODY_0_0_14 = (int)(1191614618L);
    public static final int PROFILE_BODY_0_0_15 = (int)(1208392237L);
    public static final int PROFILE_BODY_0_0_16 = (int)(1158059380L);
    public static final int PROFILE_BODY_0_0_17 = (int)(1174836999L);
    public static final int PROFILE_BODY_0_0_18 = (int)(990283190L);
    public static final int PROFILE_BODY_0_0_19 = (int)(1007060809L);
    public static final int PROFILE_BODY_0_0_20 = (int)(3171123397L);
    public static final int PROFILE_BODY_0_0_21 = (int)(3154345778L);
    public static final int PROFILE_BODY_0_0_22 = (int)(3137568159L);
    public static final int PROFILE_BODY_0_0_23 = (int)(3120790540L);
    public static final int PROFILE_BODY_0_0_24 = (int)(3104012921L);
    public static final int PROFILE_BODY_0_0_25 = (int)(3087235302L);
    public static final int PROFILE_BODY_0_0_26 = (int)(3070457683L);
    public static final int PROFILE_BODY_0_0_4 = (int)(2657044561L);
    public static final int PROFILE_BODY_0_0_5 = (int)(2640266942L);
    public static final int PROFILE_BODY_0_0_7 = (int)(2606711704L);
    public static final int PROFILE_BODY_0_0_8 = (int)(2589934085L);
    public static final int PROFILE_BODY_0_0_9 = (int)(2573156466L);
    public static final int PROFILE_BODY_0_1_0 = (int)(2598640918L);
    public static final int PROFILE_BODY_0_1_1 = (int)(2615418537L);
    public static final int PROFILE_BODY_0_1_10 = (int)(18623195L);
    public static final int PROFILE_BODY_0_1_11 = (int)(1845576L);
    public static final int PROFILE_BODY_0_1_11_DEV0 = (int)(1017200027L);
    public static final int PROFILE_BODY_0_1_12 = (int)(52178433L);
    public static final int PROFILE_BODY_0_1_12_DEV0 = (int)(357549532L);
    public static final int PROFILE_BODY_0_1_12_DEV1 = (int)(374327151L);
    public static final int PROFILE_BODY_0_1_12_DEV2 = (int)(391104770L);
    public static final int PROFILE_BODY_0_1_12_DEV3 = (int)(407882389L);
    public static final int PROFILE_BODY_0_1_12_DEV4 = (int)(290439056L);
    public static final int PROFILE_BODY_0_1_12_DEV5 = (int)(307216675L);
    public static final int PROFILE_BODY_0_1_12_DEV6 = (int)(323994294L);
    public static final int PROFILE_BODY_0_1_13 = (int)(35400814L);
    public static final int PROFILE_BODY_0_1_13_DEV0 = (int)(2147842357L);
    public static final int PROFILE_BODY_0_1_14 = (int)(85733671L);
    public static final int PROFILE_BODY_0_1_15 = (int)(68956052L);
    public static final int PROFILE_BODY_0_1_16 = (int)(119288909L);
    public static final int PROFILE_BODY_0_1_17 = (int)(102511290L);
    public static final int PROFILE_BODY_0_1_18 = (int)(4179369539L);
    public static final int PROFILE_BODY_0_1_19 = (int)(4162591920L);
    public static final int PROFILE_BODY_0_1_2 = (int)(2565085680L);
    public static final int PROFILE_BODY_0_1_20 = (int)(1863616832L);
    public static final int PROFILE_BODY_0_1_21 = (int)(1880394451L);
    public static final int PROFILE_BODY_0_1_22 = (int)(1897172070L);
    public static final int PROFILE_BODY_0_1_3 = (int)(2581863299L);
    public static final int PROFILE_BODY_0_1_4 = (int)(2665751394L);
    public static final int PROFILE_BODY_0_1_4_DEV0 = (int)(2864685761L);
    public static final int PROFILE_BODY_0_1_5_DEV0 = (int)(1204040616L);
    public static final int PROFILE_BODY_0_1_5_DEV1 = (int)(1220818235L);
    public static final int PROFILE_BODY_0_1_6 = (int)(2632196156L);
    public static final int PROFILE_BODY_0_1_7 = (int)(2648973775L);
    public static final int PROFILE_BODY_0_1_8 = (int)(2732861870L);
    public static final int PROFILE_BODY_0_1_9 = (int)(2749639489L);
    public static final int PROFILE_BODY_0_2_0 = (int)(4156572231L);
    public static final int PROFILE_BODY_0_2_1 = (int)(4139794612L);
    public static final int PROFILE_BODY_0_2_2 = (int)(4190127469L);
    public static final int PROFILE_BODY_0_3_0 = (int)(4046623584L);
    public static final int PROFILE_BODY_0_3_1 = (int)(4063401203L);
    public static final int PROFILE_BODY_0_3_2 = (int)(4080178822L);
    public static final int PROFILE_BODY_0_3_3 = (int)(4096956441L);
    public static final int PROFILE_BODY_0_3_4 = (int)(4113734060L);
    public static final int PROFILE_BODY_0_3_5_DEV0 = (int)(2129521270L);
    public static final int PROFILE_BODY_0_3_5_DEV1 = (int)(2146298889L);
    public static final int PROFILE_BODY_0_3_5_DEV2 = (int)(2095966032L);
    public static final int PROFILE_BODY_0_4_0_DEV0 = (int)(3325210828L);
    public static final int PROFILE_BODY_0_4_1_DEV0 = (int)(3591179813L);
    public static final int PROFILE_BODY_0_4_10 = (int)(451711434L);
    public static final int PROFILE_BODY_0_4_11 = (int)(468489053L);
    public static final int PROFILE_BODY_0_4_12 = (int)(418156196L);
    public static final int PROFILE_BODY_0_4_13 = (int)(434933815L);
    public static final int PROFILE_BODY_0_4_14 = (int)(384600958L);
    public static final int PROFILE_BODY_0_4_15 = (int)(401378577L);
    public static final int PROFILE_BODY_0_4_16 = (int)(351045720L);
    public static final int PROFILE_BODY_0_4_17 = (int)(367823339L);
    public static final int PROFILE_BODY_0_4_18 = (int)(317490482L);
    public static final int PROFILE_BODY_0_4_19 = (int)(334268101L);
    public static final int PROFILE_BODY_0_4_2_DEV0 = (int)(3842198554L);
    public static final int PROFILE_BODY_0_4_20 = (int)(350898625L);
    public static final int PROFILE_BODY_0_4_21 = (int)(334121006L);
    public static final int PROFILE_BODY_0_4_22 = (int)(317343387L);
    public static final int PROFILE_BODY_0_4_23 = (int)(300565768L);
    public static final int PROFILE_BODY_0_4_24 = (int)(418009101L);
    public static final int PROFILE_BODY_0_4_25 = (int)(401231482L);
    public static final int PROFILE_BODY_0_4_26 = (int)(384453863L);
    public static final int PROFILE_BODY_0_4_27 = (int)(367676244L);
    public static final int PROFILE_BODY_0_4_28 = (int)(216677673L);
    public static final int PROFILE_BODY_0_4_29 = (int)(199900054L);
    public static final int PROFILE_BODY_0_4_3_DEV0 = (int)(4230998091L);
    public static final int PROFILE_BODY_0_4_30 = (int)(250085816L);
    public static final int PROFILE_BODY_0_4_31 = (int)(266863435L);
    public static final int PROFILE_BODY_0_4_32 = (int)(283641054L);
    public static final int PROFILE_BODY_0_4_33 = (int)(300418673L);
    public static final int PROFILE_BODY_0_4_4_DEV0 = (int)(3353352464L);
    public static final int PROFILE_BODY_0_4_5_DEV0 = (int)(3112599145L);
    public static final int PROFILE_BODY_0_4_6_DEV0 = (int)(2921933998L);
    public static final int PROFILE_BODY_0_4_7_DEV0 = (int)(3576216207L);
    public static final int PROFILE_BODY_0_4_8 = (int)(3322798713L);
    public static final int PROFILE_BODY_0_4_9 = (int)(3306021094L);
    public static final int PROFILE_BODY_0_5_0_DEV0 = (int)(1120732105L);
    public static final int PROFILE_BODY_0_5_1 = (int)(1748077501L);
    public static final int PROFILE_BODY_0_5_1_DEV0 = (int)(2766586864L);
    public static final int PROFILE_BODY_0_5_2 = (int)(1697744644L);
    public static final int PROFILE_BODY_0_5_3 = (int)(1714522263L);
    public static final int PROFILE_BODY_0_5_4 = (int)(1664189406L);
    public static final int PROFILE_BODY_0_5_5 = (int)(1680967025L);
    public static final int PROFILE_BODY_0_5_6 = (int)(1630634168L);
    public static final int PROFILE_BODY_0_5_7 = (int)(1647411787L);
    public static final int PROFILE_BODY_0_6_0 = (int)(589246683L);
    public static final int PROFILE_BODY_0_6_1 = (int)(572469064L);
    public static final int PROFILE_BODY_0_6_2 = (int)(622801921L);
    public static final int PROFILE_BODY_0_6_3 = (int)(606024302L);
    public static final int PROFILE_BODY_0_6_4 = (int)(656357159L);
    public static final int PROFILE_BODY_0_6_5 = (int)(639579540L);
    public static final int PROFILE_BODY_0_6_6 = (int)(689912397L);
    public static final int PROFILE_BODY_0_6_7 = (int)(673134778L);
    public static final int PROFILE_BODY_0_6_8 = (int)(455025731L);
    public static final int PROFILE_BODY_0_7_0 = (int)(3158494196L);
    public static final int PROFILE_BODY_0_7_1 = (int)(3175271815L);
    public static final int PROFILE_BODY_0_7_10 = (int)(2804537109L);
    public static final int PROFILE_BODY_0_7_11 = (int)(2787759490L);
    public static final int PROFILE_BODY_0_7_12 = (int)(2770981871L);
    public static final int PROFILE_BODY_0_7_13 = (int)(2754204252L);
    public static final int PROFILE_BODY_0_7_14 = (int)(2737426633L);
    public static final int PROFILE_BODY_0_7_15 = (int)(2720649014L);
    public static final int PROFILE_BODY_0_7_16 = (int)(2703871395L);
    public static final int PROFILE_BODY_0_7_17 = (int)(2687093776L);
    public static final int PROFILE_BODY_0_7_18 = (int)(2938758061L);
    public static final int PROFILE_BODY_0_7_19 = (int)(2921980442L);
    public static final int PROFILE_BODY_0_7_2 = (int)(3192049434L);
    public static final int PROFILE_BODY_0_7_20 = (int)(2905349918L);
    public static final int PROFILE_BODY_0_7_21 = (int)(2922127537L);
    public static final int PROFILE_BODY_0_7_22 = (int)(2871794680L);
    public static final int PROFILE_BODY_0_7_23 = (int)(2888572299L);
    public static final int PROFILE_BODY_0_7_24 = (int)(2972460394L);
    public static final int PROFILE_BODY_0_7_25 = (int)(2989238013L);
    public static final int PROFILE_BODY_0_7_26 = (int)(2938905156L);
    public static final int PROFILE_BODY_0_7_27 = (int)(2955682775L);
    public static final int PROFILE_BODY_0_7_28 = (int)(2771128966L);
    public static final int PROFILE_BODY_0_7_29 = (int)(2787906585L);
    public static final int PROFILE_BODY_0_7_3 = (int)(3208827053L);
    public static final int PROFILE_BODY_0_7_30 = (int)(3006162727L);
    public static final int PROFILE_BODY_0_7_31 = (int)(2989385108L);
    public static final int PROFILE_BODY_0_7_4 = (int)(3091383720L);
    public static final int PROFILE_BODY_0_7_6 = (int)(3124938958L);
    public static final int PROFILE_BODY_0_7_8 = (int)(3024273244L);
    public static final int PROFILE_BODY_0_7_9 = (int)(3041050863L);
    public static final int PROFILE_GALACTIC_0_2_0 = (int)(505087531L);
    public static final int PROFILE_HUMBLE_0_2_0 = (int)(1301925768L);
    public static final int PROFILE_JAZZY_0_2_0 = (int)(1300537497L);
    public static final int PROFILE_MELODIC_0_2_0 = (int)(3307980152L);
    public static final int PROFILE_MUJOCO4_2026_5_7 = (int)(2662064110L);
    public static final int PROFILE_MUJOCO_0_5_0 = (int)(974232077L);
    public static final int PROFILE_NOETIC_0_2_0 = (int)(1046466333L);
    public static final int PROFILE_ROS1_MASTER_0_2_0 = (int)(555792169L);
    public static final int PROFILE_STRETCH4_JAZZY_0_2_0 = (int)(2260725097L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED = (int)(27731427L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = (int)(92045115L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE = (int)(209019002L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST = (int)(216336934L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = (int)(232456162L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE = (int)(261969784L);
    public static final int WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY = (int)(265191608L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED = (int)(379056723L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = (int)(400168000L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST = (int)(410791881L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT = (int)(452671656L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE = (int)(497220313L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT = (int)(513572668L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK = (int)(578427945L);
    public static final int WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME = (int)(602331535L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST = (int)(876846328L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = (int)(1039484123L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL = (int)(1176471202L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_STRING = (int)(1195749121L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE = (int)(1208276023L);
    public static final int WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS = (int)(1229241973L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST = (int)(1229721565L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = (int)(1264000006L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = (int)(1303890382L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK = (int)(1364176134L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE = (int)(1398552394L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = (int)(1460987083L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK = (int)(1500781242L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = (int)(1505041768L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY = (int)(1509570000L);
    public static final int WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE = (int)(1526209352L);
    public static final int WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE = (int)(1529606835L);
    public static final int WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST = (int)(1542098331L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST = (int)(1546736695L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED = (int)(1549077947L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = (int)(1666071670L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_IMU = (int)(1719955074L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = (int)(1731710282L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG = (int)(1735752628L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL = (int)(1756420151L);
    public static final int WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = (int)(1872740098L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST = (int)(1884041620L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = (int)(1939916691L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = (int)(1958916600L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = (int)(1969367320L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE = (int)(1998823941L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = (int)(2007778622L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST = (int)(2017688258L);
    public static final int WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK = (int)(2032789587L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL = (int)(2126304205L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE = (int)(2162908813L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = (int)(2224074000L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE = (int)(2242827201L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = (int)(2356305858L);
    public static final int WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = (int)(2382950438L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST = (int)(2385052046L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = (int)(2430634955L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_PATH = (int)(2465935183L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = (int)(2503681276L);
    public static final int WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE = (int)(2519221657L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE = (int)(2644063790L);
    public static final int WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY = (int)(2649450038L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK = (int)(2704869635L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = (int)(2848275800L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = (int)(2849356969L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD = (int)(2879021989L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_BOOL = (int)(2889004680L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE = (int)(2973667971L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = (int)(3005912773L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = (int)(3050940005L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = (int)(3073711352L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE = (int)(3082561106L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOY = (int)(3130898549L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN = (int)(3257335253L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST = (int)(3284668379L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE = (int)(3386635648L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT = (int)(3461040661L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL = (int)(3482099582L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = (int)(3505427558L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = (int)(3512663715L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = (int)(3525738587L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D = (int)(3577842101L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = (int)(3617021779L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = (int)(3724410228L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS = (int)(3740891698L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = (int)(3741478445L);
    public static final int WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D = (int)(3945943615L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT = (int)(4056475851L);
    public static final int WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE = (int)(4084602068L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = (int)(4123542794L);
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
    public static final int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR = 2;
    public static final int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK = 0;
    public static final int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE = 3;
    public static final int CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN = 1;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED = 206;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP = 204;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER = 201;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE = 0;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH = 208;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED = 205;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP = 203;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR = 202;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT = 207;
    public static final int CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN = 200;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING = 3;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION = 2;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE = 1;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE = 0;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY = 5;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE = 4;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB = 901;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE = 906;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK = 904;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE = 903;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE = 0;
    public static final int CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN = 999;
    public static final int CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE = 0;
    public static final int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID = 902;
    public static final int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL = 905;
    public static final int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE = 0;
    public static final int CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN = 999;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6;
    public static final int CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP = 12;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9;
    public static final int CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,";
            case 1: return ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,";
            case 2: return ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 3; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_hello_robot_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_hello_robot_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_hello_robot_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_hello_robot_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_hello_robot_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_hello_robot_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_hello_robot_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_hello_robot_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x18, (byte)0x41, (byte)0x88, (byte)0xff, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x78, (byte)0x56, (byte)0x34, (byte)0x12, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public float ax;
        public float az;
        public int a0;
        public long single_tap_count;
        public long timestamp;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.ax = 0.5f;
            rec.az = 9.5f;
            rec.a0 = -120;
            rec.single_tap_count = 513L;
            rec.timestamp = 305419896L;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 2, 0, 3, 0, 8, 0, 10, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[5];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 0, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.ax = Float.intBitsToFloat((int)(bits[0] & 0xffffffffL));
            rec.az = Float.intBitsToFloat((int)(bits[1] & 0xffffffffL));
            rec.a0 = (int)(short)(bits[2] & 0xffffL);
            rec.single_tap_count = (bits[3] & 0xffffffffL);
            rec.timestamp = (bits[4] & 0xffffffffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 0 : positions[0];
            { long bw = (Float.floatToRawIntBits(this.ax) & 0xffffffffL);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at1 = wire == null ? 8 : positions[1];
            { long bw = (Float.floatToRawIntBits(this.az) & 0xffffffffL);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at2 = wire == null ? 12 : positions[2];
            { long bw = ((long)this.a0);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
            }
            int at3 = wire == null ? 18 : positions[3];
            { long bw = ((long)this.single_tap_count);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            int at4 = wire == null ? 26 : positions[4];
            { long bw = ((long)this.timestamp);
              out[at4 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at4 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at4 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at4 + 3] = (byte)((bw >>> 24) & 0xffL);
            }
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 5;
    public static final int DOMAIN_CONTROL_HZ = 100;
    public static final int STRETCH_RUNSTOP_OFF = 0;
    public static final int STRETCH_RUNSTOP_ON = 1;
    public static final int STRETCH_MODE_POSITION = 1;
    public static final int STRETCH_MODE_NAVIGATION = 2;
    public static final int STRETCH_MODE_TRAJECTORY = 3;
    public static final int STRETCH_HOMED_TRUE = 1;
    public static final int STRETCH_GRIPPER_CLOSE = 0;
    public static final int STRETCH_GRIPPER_OPEN = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class StretchRunstopModeCmd {
        public static final int MAGIC = 1464995585;
        public int ctrlModeCode;
        public int runstopEngageBit;
        public int homeLiftArmBit;
        public int waccSafetyFlag;
        public int watchdogMs;
        public StretchRunstopModeCmd() {
            this.ctrlModeCode = 1;
            this.runstopEngageBit = 0;
            this.homeLiftArmBit = 1;
            this.waccSafetyFlag = 1;
            this.watchdogMs = 200;
        }
        public static StretchRunstopModeCmd sample() { return new StretchRunstopModeCmd(); }
        public boolean validate() {
            if (this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
            if (this.runstopEngageBit < 0 || this.runstopEngageBit > 1) return false;
            if (this.homeLiftArmBit < 0 || this.homeLiftArmBit > 1) return false;
            if (this.waccSafetyFlag < 0 || this.waccSafetyFlag > 1) return false;
            if (this.watchdogMs < 20 || this.watchdogMs > 5000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.ctrlModeCode);
            writeI32Le(out, 8, this.runstopEngageBit);
            writeI32Le(out, 12, this.homeLiftArmBit);
            writeI32Le(out, 16, this.waccSafetyFlag);
            writeI32Le(out, 20, this.watchdogMs);
            return 24;
        }
        public static StretchRunstopModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            StretchRunstopModeCmd r = new StretchRunstopModeCmd();
            r.ctrlModeCode = readI32Le(data, 4);
            r.runstopEngageBit = readI32Le(data, 8);
            r.homeLiftArmBit = readI32Le(data, 12);
            r.waccSafetyFlag = readI32Le(data, 16);
            r.watchdogMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class StretchMobileArmCmd {
        public static final int MAGIC = 1464995586;
        public int axisGroupCode;
        public int baseVxMmS;
        public int liftPosMm;
        public int armExtMm;
        public int baseWzMradS;
        public StretchMobileArmCmd() {
            this.axisGroupCode = 1;
            this.baseVxMmS = 220;
            this.liftPosMm = 620;
            this.armExtMm = 280;
            this.baseWzMradS = 0;
        }
        public static StretchMobileArmCmd sample() { return new StretchMobileArmCmd(); }
        public boolean validate() {
            if (this.axisGroupCode < 0 || this.axisGroupCode > 3) return false;
            if (this.baseVxMmS < -600 || this.baseVxMmS > 600) return false;
            if (this.liftPosMm < 0 || this.liftPosMm > 1100) return false;
            if (this.armExtMm < 0 || this.armExtMm > 520) return false;
            if (this.baseWzMradS < -1500 || this.baseWzMradS > 1500) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.axisGroupCode);
            writeI32Le(out, 8, this.baseVxMmS);
            writeI32Le(out, 12, this.liftPosMm);
            writeI32Le(out, 16, this.armExtMm);
            writeI32Le(out, 20, this.baseWzMradS);
            return 24;
        }
        public static StretchMobileArmCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            StretchMobileArmCmd r = new StretchMobileArmCmd();
            r.axisGroupCode = readI32Le(data, 4);
            r.baseVxMmS = readI32Le(data, 8);
            r.liftPosMm = readI32Le(data, 12);
            r.armExtMm = readI32Le(data, 16);
            r.baseWzMradS = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class StretchDexWristGripperCmd {
        public static final int MAGIC = 1464995587;
        public int wristYawMrad;
        public int wristPitchMrad;
        public int gripperPct;
        public int headPanMrad;
        public int headTiltMrad;
        public StretchDexWristGripperCmd() {
            this.wristYawMrad = 120;
            this.wristPitchMrad = -250;
            this.gripperPct = 50;
            this.headPanMrad = 0;
            this.headTiltMrad = -400;
        }
        public static StretchDexWristGripperCmd sample() { return new StretchDexWristGripperCmd(); }
        public boolean validate() {
            if (this.wristYawMrad < -1750 || this.wristYawMrad > 3900) return false;
            if (this.wristPitchMrad < -1570 || this.wristPitchMrad > 560) return false;
            if (this.gripperPct < -100 || this.gripperPct > 100) return false;
            if (this.headPanMrad < -3800 || this.headPanMrad > 1600) return false;
            if (this.headTiltMrad < -1600 || this.headTiltMrad > 450) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.wristYawMrad);
            writeI32Le(out, 8, this.wristPitchMrad);
            writeI32Le(out, 12, this.gripperPct);
            writeI32Le(out, 16, this.headPanMrad);
            writeI32Le(out, 20, this.headTiltMrad);
            return 24;
        }
        public static StretchDexWristGripperCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            StretchDexWristGripperCmd r = new StretchDexWristGripperCmd();
            r.wristYawMrad = readI32Le(data, 4);
            r.wristPitchMrad = readI32Le(data, 8);
            r.gripperPct = readI32Le(data, 12);
            r.headPanMrad = readI32Le(data, 16);
            r.headTiltMrad = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class StretchRobotTelemetry {
        public static final int MAGIC = 1464995588;
        public int runstopActiveBit;
        public int homedReadyBit;
        public int packVoltageMv;
        public int liftMeasMm;
        public int armMeasMm;
        public StretchRobotTelemetry() {
            this.runstopActiveBit = 0;
            this.homedReadyBit = 1;
            this.packVoltageMv = 12800;
            this.liftMeasMm = 618;
            this.armMeasMm = 279;
        }
        public static StretchRobotTelemetry sample() { return new StretchRobotTelemetry(); }
        public boolean validate() {
            if (this.runstopActiveBit < 0 || this.runstopActiveBit > 1) return false;
            if (this.homedReadyBit < 0 || this.homedReadyBit > 1) return false;
            if (this.packVoltageMv < 10500 || this.packVoltageMv > 14600) return false;
            if (this.liftMeasMm < 0 || this.liftMeasMm > 1100) return false;
            if (this.armMeasMm < 0 || this.armMeasMm > 520) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.runstopActiveBit);
            writeI32Le(out, 8, this.homedReadyBit);
            writeI32Le(out, 12, this.packVoltageMv);
            writeI32Le(out, 16, this.liftMeasMm);
            writeI32Le(out, 20, this.armMeasMm);
            return 24;
        }
        public static StretchRobotTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            StretchRobotTelemetry r = new StretchRobotTelemetry();
            r.runstopActiveBit = readI32Le(data, 4);
            r.homedReadyBit = readI32Le(data, 8);
            r.packVoltageMv = readI32Le(data, 12);
            r.liftMeasMm = readI32Le(data, 16);
            r.armMeasMm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class StretchHomingModeClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public StretchHomingModeClient(RobotClient client) { this.client = client; }
        public IoResult homeAndSetRunstopIo(StretchRunstopModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int homeAndSetRunstop(StretchRunstopModeCmd cmd, byte[] dst) {
            IoResult r = homeAndSetRunstopIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class StretchBaseLiftArmClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public StretchBaseLiftArmClient(RobotClient client) { this.client = client; }
        public IoResult moveBaseLiftAndArmIo(StretchMobileArmCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int moveBaseLiftAndArm(StretchMobileArmCmd cmd, byte[] dst) {
            IoResult r = moveBaseLiftAndArmIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class StretchWristGripperHeadClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public StretchWristGripperHeadClient(RobotClient client) { this.client = client; }
        public IoResult setDexWristAndGripperIo(StretchDexWristGripperCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setDexWristAndGripper(StretchDexWristGripperCmd cmd, byte[] dst) {
            IoResult r = setDexWristAndGripperIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class StretchTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public StretchTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult unpackWaccStatusIo(StretchRobotTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int unpackWaccStatus(StretchRobotTelemetry cmd, byte[] dst) {
            IoResult r = unpackWaccStatusIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 31;
    public static final int MUJOCO_NV = 29;
    public static final int MUJOCO_NU = 8;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,";
            case 1: return ",Base.rotation_pseudo_N_to_motor_current,Base.rotation_to_translation,Base.rotation_torque_to_motor_current,Base.set_rotational_velocity,Base.set_translate_velocity,Base.set_velocity,Base.startup,Base.step_sentry,Base.stop,Base.stop_trajectory,Base.translate_by,Base.translate_to_motor_rad,Base.translation_effort_pct_to_motor_current,Base.translation_force_to_motor_current,Base.translation_pseudo_N_to_motor_current,Base.translation_to_rotation,Base.update_trajectory,Base.wait_for_contact,Base.wait_until_at_setpoint,Base.wait_while_is_moving,BaseController.base_vel_to_motor_vel,BaseController.compute_motor_acceleration,BaseController.compute_wheel_acceleration,BaseController.get_base_pose,BaseController.handle_move_by,BaseController.motor_vel_to_base_vel,BaseController.push_command,BaseController.update,BaseSubsystem.rotate_by,BaseSubsystem.set_velocity,BaseSubsystem.translate_by,BaseTunning.get_gains,BaseTunning.init,BaseTunning.menu,BaseTunning.plot,BaseTunning.reset,BaseTunning.set_gains,BaseTunning.set_traj,BaseTunning.update,BaseZmqServer.get_control_mode,BaseZmqServer.get_full_observation_message,BaseZmqServer.get_servo_message,BaseZmqServer.get_state_message,BaseZmqServer.handle_action,BaseZmqServer.is_running,BaseZmqServer.spin_recv,BaseZmqServer.spin_send,BaseZmqServer.spin_send_servo,BaseZmqServer.spin_send_state,BaseZmqServer.start,CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse,CalibrateIntrinsicsThreeHeadCameras.do_calibration,CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable,CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending,CalibrateIntrinsicsThreeHeadCameras.log_instructions,CalibrateIntrinsicsThreeHeadCameras.log_message,CalibrateIntrinsicsThreeHeadCameras.print_calibration_results,";
            case 2: return ",CalibrateIntrinsicsThreeHeadCameras.process_image_frame,CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame,CalibrateIntrinsicsThreeHeadCameras.request_capture,CalibrateIntrinsicsThreeHeadCameras.reset_stability,CalibrateIntrinsicsThreeHeadCameras.save_calibration,CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame,CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows,CollisionArmCamera.lift_in_danger_zone,CollisionArmCamera.lift_near_danger_zone,CollisionArmCamera.pan_in_danger_zone,CollisionArmCamera.prevent_lift_raise_into_camera,CollisionArmCamera.prevent_pan_camera_into_arm,CollisionArmCamera.prevent_tilt_camera_into_arm,CollisionArmCamera.step,CollisionArmCamera.tilt_in_danger_zone,CollisionStretchGripper.dist_fingertips_forward_of_base,CollisionStretchGripper.dist_fingertips_forward_of_yaw,CollisionStretchGripper.dist_fingertips_side_of_base,CollisionStretchGripper.dist_fingertips_side_of_yaw,CollisionStretchGripper.dist_palm_past_base,CollisionStretchGripper.dist_puller_forward_of_yaw,CollisionStretchGripper.dist_puller_past_base,CollisionStretchGripper.dist_yaw_forward_of_base,CollisionStretchGripper.dist_yaw_side_of_base,CollisionStretchGripper.prevent_fingertips_lower_into_base,CollisionStretchGripper.prevent_fingtips_yaw_into_base,CollisionStretchGripper.prevent_palm_lower_into_base,CollisionStretchGripper.prevent_palm_retract_into_base,CollisionStretchGripper.prevent_puller_lower_into_base,CollisionStretchGripper.prevent_puller_retract_into_base,CollisionStretchGripper.step,CommandArm.command_button_to_motion,CommandArm.command_stick_to_motion,CommandArm.stop_motion,CommandBase.command_button_to_linear_motion,CommandBase.command_button_to_rotation_motion,CommandBase.command_stick_to_motion,CommandBase.is_fastbase_safe,";
            case 3: return ",CommandBase.stop_motion,CommandGripperPosition.close_gripper,CommandGripperPosition.open_gripper,CommandGripperPosition.stop_gripper,CommandLift.command_button_to_motion,CommandLift.command_stick_to_motion,CommandLift.stop_motion,CommandParallelGripperPosition.close_gripper,CommandParallelGripperPosition.open_gripper,CommandParallelGripperPosition.stop_gripper,CommandStretchGripperPosition.close_gripper,CommandStretchGripperPosition.open_gripper,CommandStretchGripperPosition.stop_gripper,DXLEndOfArmStatusThread.run,DXLEndOfArmStatusThread.step,DXLHeadStatusThread.run,DXLHeadStatusThread.step,EndOfArm.cancel_homing,EndOfArm.change_handedness,EndOfArm.disable_torque,EndOfArm.enable_torque,EndOfArm.get_joint,EndOfArm.get_joint_configuration,EndOfArm.hold_position,EndOfArm.home,EndOfArm.home_joint,EndOfArm.is_homed,EndOfArm.is_tool_present,EndOfArm.move_by,EndOfArm.move_by_mm,EndOfArm.move_to,EndOfArm.move_to_mm,EndOfArm.pause_sentry,EndOfArm.pose,EndOfArm.pre_stow,EndOfArm.pull_status,EndOfArm.quick_stop,EndOfArm.set_velocity,EndOfArm.startup,EndOfArm.step_collision_avoidance,EndOfArm.stow,EndOfArm.unpause_sentry,EndOfArmClient.TODOwait_on_motion_finish,EndOfArmClient.TODOwait_on_motion_start,EndOfArmClient.change_handedness,EndOfArmClient.disable_torque,EndOfArmClient.do_ping,EndOfArmClient.enable_torque,EndOfArmClient.hold_position,EndOfArmClient.home,EndOfArmClient.is_homed,EndOfArmClient.is_moving,EndOfArmClient.is_tool_present,EndOfArmClient.move_by,EndOfArmClient.move_by_mm,EndOfArmClient.move_to,EndOfArmClient.move_to_mm,EndOfArmClient.pause_sentry,EndOfArmClient.pose,EndOfArmClient.quick_stop,EndOfArmClient.set_velocity,EndOfArmClient.stop,EndOfArmClient.stow,EndOfArmClient.unpause_sentry,EndOfArmClient.wait_on_motion_finish,EndOfArmClient.wait_on_motion_start,";
            case 4: return ",EndOfArmForwardKinematics.tool_fk,EndOfArmLoop.enable_rate_logging,EndOfArmLoop.get_rate_log,EndOfArmLoop.is_homed,EndOfArmLoop.pull_status,EndOfArmLoop.push_command,EndOfArmLoop.startup,EndOfArmLoop.step_collision_avoidance,EndOfArmLoop.step_sentry,EndOfArmLoop.stop,EndOfArmStatusThread.run,EndOfArmStatusThread.step,GripperCameraLuxonis.focus_roi,GripperCameraLuxonis.get_frames,GripperCameraLuxonis.get_gripper_intrinsics,GripperCameraLuxonis.is_open,GripperCameraLuxonis.set_auto_exposure,GripperCameraLuxonis.set_auto_white_balance,GripperCameraLuxonis.set_manual_exposure,GripperCameraLuxonis.set_manual_white_balance,GripperCameraLuxonis.stop,GripperConversion.aperture_angle_degrees_to_servo_angle_degrees,GripperConversion.aperture_m_to_aperture_angle_degrees,GripperConversion.aperture_m_to_servo_angle_degrees,GripperConversion.aperture_to_finger_rad,GripperConversion.aperture_to_robotis,GripperConversion.aperture_to_servo,GripperConversion.finger_rad_to_aperture,GripperConversion.finger_to_robotis,GripperConversion.finger_to_servo,GripperConversion.get_status,GripperConversion.robotis_to_aperture,GripperConversion.robotis_to_finger,GripperConversion.servo_angle_degrees_to_aperture_angle_degrees,GripperConversion.servo_angle_degrees_to_aperture_m,GripperConversion.servo_to_aperture,GripperConversion.servo_to_finger,GripperConversion.status_to_all,GripperHandedness.get_joint_targets,GripperHandedness.get_name,GripperHandedness.move_to,GripperHandedness.opposite,GripperHandedness.play_sound_file,GripperSlider.close,GripperSlider.connect,GripperSlider.get_value,Head.get_joint,Head.home,Head.move_by,Head.move_to,Head.pose,Head.set_velocity,Head.startup,HeadAtlas.pixel,HeadAtlas.row_slice,HeadAtlas.uv,HomeRobotZmqClient.arm_to,HomeRobotZmqClient.at_goal,";
            case 5: return ",HomeRobotZmqClient.blocking_spin,HomeRobotZmqClient.blocking_spin_rerun,HomeRobotZmqClient.blocking_spin_servo,HomeRobotZmqClient.blocking_spin_state,HomeRobotZmqClient.close_gripper,HomeRobotZmqClient.execute_trajectory,HomeRobotZmqClient.get_base_pose,HomeRobotZmqClient.get_camera_K,HomeRobotZmqClient.get_ee_pose,HomeRobotZmqClient.get_ee_rgbd,HomeRobotZmqClient.get_frame_pose,HomeRobotZmqClient.get_gripper_position,HomeRobotZmqClient.get_head_pose,HomeRobotZmqClient.get_head_rgbd,HomeRobotZmqClient.get_images,HomeRobotZmqClient.get_joint_efforts,HomeRobotZmqClient.get_joint_positions,HomeRobotZmqClient.get_joint_state,HomeRobotZmqClient.get_joint_velocities,HomeRobotZmqClient.get_observation,HomeRobotZmqClient.get_pan_tilt,HomeRobotZmqClient.get_pose_graph,HomeRobotZmqClient.get_robot_model,HomeRobotZmqClient.get_servo_observation,HomeRobotZmqClient.get_six_joints,HomeRobotZmqClient.get_zmq_context,HomeRobotZmqClient.gripper_to,HomeRobotZmqClient.head_to,HomeRobotZmqClient.in_manipulation_mode,HomeRobotZmqClient.in_navigation_mode,HomeRobotZmqClient.is_running,HomeRobotZmqClient.is_up_to_date,HomeRobotZmqClient.last_motion_failed,HomeRobotZmqClient.look_at_ee,HomeRobotZmqClient.look_front,HomeRobotZmqClient.move_base_to,HomeRobotZmqClient.move_to_manip_posture,HomeRobotZmqClient.move_to_nav_posture,HomeRobotZmqClient.open_gripper,HomeRobotZmqClient.out_of_date,HomeRobotZmqClient.reset,HomeRobotZmqClient.robot_to,HomeRobotZmqClient.say,HomeRobotZmqClient.say_sync,HomeRobotZmqClient.send_action,HomeRobotZmqClient.send_message,HomeRobotZmqClient.set_base_velocity,HomeRobotZmqClient.set_velocity,HomeRobotZmqClient.solve_ik,HomeRobotZmqClient.start,HomeRobotZmqClient.stop,HomeRobotZmqClient.switch_to_manipulation_mode,HomeRobotZmqClient.switch_to_navigation_mode,";
            case 6: return ",HomeRobotZmqClient.update_servo,HomeRobotZmqClient.wait_for_waypoint,IKSolverBase.compute_fk,IKSolverBase.compute_ik,IKSolverBase.get_dof,IKSolverBase.get_frame_pose,IKSolverBase.get_num_controllable_joints,IMUBase.calculate_tilt_angle,IMUBase.get_quaternion,IMUBase.get_status,IMUBase.pretty_print,IMUBase.quat_to_ypr,IMUBase.unpack_status,Lift.follow_trajectory,Lift.get_soft_motion_limits,Lift.get_trajectory_time_remaining,Lift.get_trajectory_ts,Lift.home,Lift.is_trajectory_active,Lift.motor_current_to_translate_force,Lift.motor_rad_to_translate_m,Lift.move_by,Lift.move_to,Lift.pretty_print,Lift.pull_status,Lift.push_command,Lift.set_i_feedforward_payload,Lift.set_soft_motion_limit_max,Lift.set_soft_motion_limit_min,Lift.set_soft_motion_limits,Lift.set_velocity,Lift.startup,Lift.step_sentry,Lift.stop,Lift.stop_trajectory,Lift.translate_force_to_motor_current,Lift.translate_m_to_motor_rad,Lift.translate_to_motor_rad,Lift.update_trajectory,MobileBaseImuCalibrator.calculate_error,MobileBaseImuCalibrator.calculate_normalization,MobileBaseImuCalibrator.get_calibration_options,MobileBaseImuCalibrator.get_names_of_parameters_to_fit,MobileBaseImuCalibrator.initial_parameters,MobileBaseImuCalibrator.load_data,MobileBaseImuCalibrator.pack_parameters,MobileBaseImuCalibrator.parameter_error_term,MobileBaseImuCalibrator.post_fit_processing,MobileBaseImuCalibrator.print_data,MobileBaseImuCalibrator.qc_draw_geometries,MobileBaseImuCalibrator.set_soft_constraints,MobileBaseImuCalibrator.unpack_parameters,MobileBaseImuCalibrator.visualize_data,MobileBaseImuCalibrator.visualize_fit,OmniBase.base_vel_to_motor_vel,OmniBase.compute_motor_acceleration,OmniBase.compute_wheel_acceleration,OmniBase.disable_guarded_mode,OmniBase.enable_freewheel_mode,OmniBase.enable_guarded_mode,";
            case 7: return ",OmniBase.enable_hold_mode,OmniBase.enable_pos_incr_mode,OmniBase.enable_rate_logging,OmniBase.get_odom,OmniBase.get_rate_log,OmniBase.hard_stop,OmniBase.is_homed,OmniBase.is_sync_required,OmniBase.load_rpc_results,OmniBase.motor_vel_to_base_vel,OmniBase.move_by,OmniBase.pause_transport,OmniBase.pretty_print,OmniBase.pull_status,OmniBase.push_command,OmniBase.rotate_by,OmniBase.set_curr_max_accel_w_r,OmniBase.set_curr_max_accel_xy_m,OmniBase.set_curr_max_vel_w_r,OmniBase.set_curr_max_vel_xy_m,OmniBase.set_guarded_contact_sensitivity,OmniBase.set_velocity,OmniBase.startup,OmniBase.step_sentry,OmniBase.stop,OmniBase.translate_by,OmniBase.unpause_transport,OmniBase.wait_until_at_setpoint,OmniBase.wait_while_is_moving,OmniBase.wheel_move_by,OmniBase.wheel_move_to,OmniBaseClient.enable_freewheel_mode,OmniBaseClient.enable_hold_mode,OmniBaseClient.get_guarded_contact_modes,OmniBaseClient.hard_stop,OmniBaseClient.is_moving,OmniBaseClient.rotate_by,OmniBaseClient.set_guarded_contact_sensitivity,OmniBaseClient.set_velocity,OmniBaseClient.stop,OmniBaseClient.translate_by,OmniBaseClient.wheel_move_by,OmniBaseClient.wheel_move_to,ParallelGripper.home,ParallelGripper.mm_to_servo_rad,ParallelGripper.move_by,ParallelGripper.move_by_mm,ParallelGripper.move_to,ParallelGripper.move_to_mm,ParallelGripper.pose,ParallelGripper.pretty_print,ParallelGripper.pull_status,ParallelGripper.servo_rad_to_mm,ParallelGripper.set_velocity,ParallelGripper.startup,ParallelGripper.step_sentry,ParallelGripperClient.move_by_mm,ParallelGripperClient.move_to_mm,ParallelGripperMetadata.actuator_to_aperture,ParallelGripperMetadata.actuator_to_command,ParallelGripperMetadata.aperture_to_actuator,ParallelGripperMetadata.client_class,ParallelGripperMetadata.command_to_actuator,";
            case 8: return ",ParallelGripperMetadata.command_to_urdf,ParallelGripperMetadata.status_to_metadata,ParallelGripperMetadata.urdf_to_command,Pimu.board_reset,Pimu.cliff_event_reset,Pimu.get_cpu_temp,Pimu.get_current,Pimu.get_temp,Pimu.get_voltage,Pimu.imu_reset,Pimu.pack_config,Pimu.pack_trigger,Pimu.pretty_print,Pimu.pull_status,Pimu.push_command,Pimu.rpc_board_info_reply,Pimu.rpc_config_reply,Pimu.rpc_motor_sync_reply,Pimu.rpc_status_reply,Pimu.rpc_trigger_reply,Pimu.runstop_event_reset,Pimu.runstop_event_trigger,Pimu.set_buzzer_off,Pimu.set_buzzer_on,Pimu.set_fan_off,Pimu.set_fan_on,Pimu.startup,Pimu.step_sentry,Pimu.stop,Pimu.trigger_beep,Pimu.trigger_motor_sync,Pimu.unpack_board_info,Pimu.unpack_status,PimuBase.board_reset,PimuBase.cliff_event_reset,PimuBase.disable_firmware_trace,PimuBase.enable_firmware_trace,PimuBase.get_cpu_temp,PimuBase.get_current,PimuBase.get_current_charge,PimuBase.get_current_efuse,PimuBase.get_current_shunt,PimuBase.get_temp,PimuBase.get_tilt_type,PimuBase.get_voltage,PimuBase.imu_reset,PimuBase.is_ready_for_sync,PimuBase.pack_config,PimuBase.pack_trigger,PimuBase.pretty_print,PimuBase.pull_load_test,PimuBase.pull_status,PimuBase.pull_status_async,PimuBase.pull_status_aux,PimuBase.push_command,PimuBase.push_command_async,PimuBase.push_load_test,PimuBase.read_firmware_trace,PimuBase.rpc_board_info_reply,PimuBase.rpc_config_reply,PimuBase.rpc_motor_sync_reply,PimuBase.rpc_read_firmware_trace_reply,PimuBase.rpc_status_reply,PimuBase.rpc_trigger_reply,PimuBase.runstop_event_reset,PimuBase.runstop_event_trigger,PimuBase.set_buzzer_off,PimuBase.set_buzzer_on,PimuBase.set_config,PimuBase.set_fan_off,PimuBase.set_fan_on,PimuBase.startup,PimuBase.step_sentry,PimuBase.stop,PimuBase.trigger_beep,PimuBase.trigger_lightbar_test,PimuBase.trigger_motor_sync,";
            case 9: return ",PimuBase.unpack_board_info,PimuBase.unpack_status,Pimu_Protocol_P0.unpack_status,Pimu_Protocol_P1.disable_firmware_trace,Pimu_Protocol_P1.enable_firmware_trace,Pimu_Protocol_P1.read_firmware_trace,Pimu_Protocol_P1.rpc_read_firmware_trace_reply,Pimu_Protocol_P1.unpack_status,Pimu_Protocol_P2.disable_firmware_trace,Pimu_Protocol_P2.enable_firmware_trace,Pimu_Protocol_P2.read_firmware_trace,Pimu_Protocol_P2.rpc_read_firmware_trace_reply,Pimu_Protocol_P2.unpack_debug_trace,Pimu_Protocol_P2.unpack_print_trace,Pimu_Protocol_P2.unpack_status,Pimu_Protocol_P3.is_ready_for_sync,Pimu_Protocol_P3.pull_load_test,Pimu_Protocol_P3.pull_status_aux,Pimu_Protocol_P3.push_load_test,Pimu_Protocol_P3.rpc_load_test_pull_reply,Pimu_Protocol_P3.rpc_load_test_push_reply,Pimu_Protocol_P3.rpc_motor_sync_reply,Pimu_Protocol_P3.rpc_status_aux_reply,Pimu_Protocol_P3.trigger_motor_sync,Pimu_Protocol_P3.unpack_motor_sync_reply,Pimu_Protocol_P3.unpack_status_aux,Pimu_Protocol_P4.unpack_status,Pimu_Protocol_P5.unpack_status,Pimu_Protocol_P6.unpack_status,PowerPeriphBase.board_reset,PowerPeriphBase.enable_rate_logging,PowerPeriphBase.get_periph_power_state,PowerPeriphBase.get_rate_log,PowerPeriphBase.get_runstop_cause,PowerPeriphBase.load_rpc_results,PowerPeriphBase.pause_transport,PowerPeriphBase.pretty_print,PowerPeriphBase.pull_status,PowerPeriphBase.push_command,PowerPeriphBase.startup,PowerPeriphBase.step_sentry,PowerPeriphBase.stop,PowerPeriphBase.trigger_motor_sync,PowerPeriphBase.unpause_transport,Robot.custom_excepthook,Robot.disable_collision_mgmt,Robot.enable_collision_mgmt,Robot.follow_trajectory,Robot.get_status,Robot.get_stow_pos,Robot.home,Robot.is_calibrated,Robot.is_homed,Robot.is_trajectory_active,Robot.pretty_print,Robot.push_command,Robot.push_command_coro,";
            case 10: return ",Robot.set_guarded_contact_sensitivity,Robot.start_event_loop,Robot.startup,Robot.stop,Robot.stop_event_loop,Robot.stop_trajectory,Robot.stow,Robot.wait_command,RobotClient.clear_runstop,RobotClient.get_guarded_contact_modes,RobotClient.home,RobotClient.is_homed,RobotClient.is_moving,RobotClient.is_runstopped,RobotClient.pause_sentry,RobotClient.run,RobotClient.set_guarded_contact_sensitivity,RobotClient.stow,RobotClient.trigger_motor_sync,RobotClient.trigger_runstop,RobotClient.unpause_sentry,RobotClient.wait_command,RobotClient.wait_on_motion_finish,RobotClient.wait_on_motion_start,RobotClientLineSensorLoop.apply_tare,RobotClientLineSensorLoop.calibrated_sensors,RobotClientLineSensorLoop.is_sensor_updated,RobotClientLineSensorLoop.pull_status,RobotClientLineSensorLoop.stop,RobotClientLineSensorLoop.uncalibrated_sensors,RobotClientLineSensorLoop.wait_on_sensor_updated,RobotCollision.disable_model,RobotCollision.enable_model,RobotCollision.startup,RobotCollision.step,RobotCollisionCompute.alert,RobotCollisionCompute.is_link_in_collsion,RobotCollisionCompute.pretty_print,RobotCollisionCompute.startup,RobotCollisionCompute.step,RobotCollisionCompute.was_link_in_collsion,RobotCollisionMgmt.alert,RobotCollisionMgmt.check_pts_in_cube,RobotCollisionMgmt.disable,RobotCollisionMgmt.enable,RobotCollisionMgmt.get_joint_configuration,RobotCollisionMgmt.get_joint_motor,RobotCollisionMgmt.is_link_in_collsion,RobotCollisionMgmt.pretty_print,RobotCollisionMgmt.startup,RobotCollisionMgmt.step,RobotCollisionMgmt.stop,RobotCollisionMgmt.was_link_in_collsion,RobotCollisionModel.limit,RobotCollisionModel.step,RobotCore.clear_runstop,RobotCore.get_rate_log,RobotCore.get_status,RobotCore.get_status_aux,RobotCore.get_subsystem,RobotCore.home,RobotCore.is_homed,RobotCore.is_runstopped,";
            case 11: return ",RobotCore.is_stowed,RobotCore.load_rpc_results,RobotCore.pause_transport,RobotCore.pretty_print,RobotCore.pull_status,RobotCore.pull_status_aux,RobotCore.push_command,RobotCore.startup,RobotCore.stop,RobotCore.stow,RobotCore.trigger_motor_sync,RobotCore.trigger_runstop,RobotCore.unpause_transport,RobotCore.wait_command,RobotDynamixelThread.run,RobotJoints.actuator_to_aperture,RobotJoints.actuator_to_command,RobotJoints.actuator_to_command_velocity,RobotJoints.actuator_to_normalized,RobotJoints.actuator_to_urdf,RobotJoints.actuator_to_urdf_velocity,RobotJoints.aperture_to_actuator,RobotJoints.aperture_to_normalized,RobotJoints.aperture_to_urdf,RobotJoints.command_to_actuator,RobotJoints.command_to_actuator_velocity,RobotJoints.command_to_urdf,RobotJoints.command_to_urdf_velocity,RobotJoints.conversion_gain,RobotJoints.convert_delta,RobotJoints.get_base_params,RobotJoints.get_gripper,RobotJoints.get_gripper_model,RobotJoints.get_joint_params,RobotJoints.gripper_name,RobotJoints.normalized_to_actuator,RobotJoints.normalized_to_aperture,RobotJoints.normalized_to_urdf,RobotJoints.position_independent_velocity_limit,RobotJoints.raise_joint_specific_warning,RobotJoints.to_subsystem_units,RobotJoints.urdf_to_actuator,RobotJoints.urdf_to_actuator_velocity,RobotJoints.urdf_to_aperture,RobotJoints.urdf_to_command,RobotJoints.urdf_to_command_velocity,RobotJoints.urdf_to_normalized,RobotJoints.velocity_limit,RobotModel.get_config,RobotModel.get_dof,RobotModel.get_footprint,RobotModel.set_camera_to_head,RobotModel.set_config,RobotModel.set_head_config,RobotMonitor.monitor_base_bump_event,RobotMonitor.monitor_base_cliff_event,RobotMonitor.monitor_current,RobotMonitor.monitor_dynamixel_flags,RobotMonitor.monitor_guarded_contact,RobotMonitor.monitor_over_tilt_alert,";
            case 12: return ",RobotMonitor.monitor_runstop,RobotMonitor.monitor_voltage,RobotMonitor.monitor_wrist_single_tap,RobotMonitor.startup,RobotMonitor.step,RobotMovementController.start_movement,RobotMovementController.stop,RobotPose.to_dict,RobotSentry.startup,RobotSentry.step,RobotServer.cb_routine_update_controller,RobotServer.is_homed,RobotServer.pause_sentry,RobotServer.publish_status_msg,RobotServer.run_controller,RobotServer.startup,RobotServer.stop,RobotServer.unpause_sentry,RobotServer.update_cpu_status,RobotThread.run,RobotTrace.add_trace_callback,RobotTrace.cleanup,RobotTrace.default_trace,RobotTrace.get_trace,RobotTrace.step,RoutineEndOfArmHome.cancel,RoutineRobotHome.cancel,RoutineRobotStow.run,SentryOmniBaseGuardedContact.step,Stepper.board_reset,Stepper.current_to_effort,Stepper.current_to_torque,Stepper.disable_guarded_mode,Stepper.disable_runstop,Stepper.disable_sync_mode,Stepper.effort_to_current,Stepper.enable_current,Stepper.enable_freewheel,Stepper.enable_guarded_mode,Stepper.enable_hold,Stepper.enable_pos_pid,Stepper.enable_pos_traj,Stepper.enable_pos_traj_incr,Stepper.enable_runstop,Stepper.enable_safety,Stepper.enable_sync_mode,Stepper.enable_vel_pid,Stepper.enable_vel_traj,Stepper.expand_protocol_methods,Stepper.get_chip_id,Stepper.mark_position,Stepper.menu_transaction,Stepper.pack_command,Stepper.pack_gains,Stepper.pack_motion_limits,Stepper.pack_trigger,Stepper.pretty_print,Stepper.print_menu,Stepper.pull_status,Stepper.push_command,Stepper.read_encoder_calibration_from_YAML,Stepper.read_encoder_calibration_from_flash,Stepper.read_gains_from_flash,Stepper.reset_motion_gen,Stepper.reset_pos_calibrated,Stepper.rpc_board_info_reply,Stepper.rpc_command_reply,Stepper.rpc_enc_calib_reply,Stepper.rpc_gains_reply,Stepper.rpc_load_test_reply,Stepper.rpc_menu_on_reply,";
            case 13: return ",Stepper.rpc_motion_limits_reply,Stepper.rpc_read_gains_from_flash_reply,Stepper.rpc_status_reply,Stepper.rpc_trigger_reply,Stepper.set_command,Stepper.set_gains,Stepper.set_load_test,Stepper.set_motion_limits,Stepper.set_pos_calibrated,Stepper.startup,Stepper.step_sentry,Stepper.stop,Stepper.torque_to_current,Stepper.turn_menu_interface_on,Stepper.turn_rpc_interface_on,Stepper.unpack_board_info,Stepper.unpack_gains,Stepper.unpack_status,Stepper.wait_until_at_setpoint,Stepper.write_encoder_calibration_to_YAML,Stepper.write_encoder_calibration_to_flash,Stepper.write_gains_to_YAML,Stepper.write_gains_to_flash,StepperAux.pull_load_test,StepperAux.pull_status_aux,StepperAux.push_load_test,StepperBase.board_reset,StepperBase.check_nan_value,StepperBase.current_to_effort,StepperBase.current_to_effort_pct,StepperBase.current_to_effort_ticks,StepperBase.current_to_torque,StepperBase.disable_firmware_trace,StepperBase.disable_guarded_mode,StepperBase.disable_runstop,StepperBase.disable_sync_mode,StepperBase.effort_pct_to_current,StepperBase.effort_ticks_to_current,StepperBase.effort_to_current,StepperBase.enable_current,StepperBase.enable_firmware_trace,StepperBase.enable_freewheel,StepperBase.enable_guarded_mode,StepperBase.enable_hold,StepperBase.enable_pos_pid,StepperBase.enable_pos_traj,StepperBase.enable_pos_traj_incr,StepperBase.enable_pos_traj_waypoint,StepperBase.enable_rate_logging,StepperBase.enable_runstop,StepperBase.enable_safety,StepperBase.enable_sync_mode,StepperBase.enable_vel_pid,StepperBase.enable_vel_traj,StepperBase.get_chip_id,StepperBase.get_rate_log,StepperBase.get_stepper_type,StepperBase.is_sync_required,StepperBase.load_rpc_results,StepperBase.mark_position,StepperBase.mark_position_on_contact,StepperBase.menu_transaction,StepperBase.pack_command,";
            case 14: return ",StepperBase.pack_gains,StepperBase.pack_motion_limits,StepperBase.pack_trajectory_segment,StepperBase.pack_trigger,StepperBase.pause_transport,StepperBase.pretty_print,StepperBase.print_menu,StepperBase.pull_load_test,StepperBase.pull_status,StepperBase.pull_status_async,StepperBase.pull_status_aux,StepperBase.push_command,StepperBase.push_command_async,StepperBase.push_load_test,StepperBase.read_encoder_calibration_from_YAML,StepperBase.read_encoder_calibration_from_flash,StepperBase.read_gains_from_flash,StepperBase.read_stepper_type_from_flash,StepperBase.reset_mark_position_on_contact,StepperBase.reset_motion_gen,StepperBase.reset_pos_calibrated,StepperBase.rpc_board_info_reply,StepperBase.rpc_command_reply,StepperBase.rpc_enc_calib_reply,StepperBase.rpc_gains_reply,StepperBase.rpc_load_test_reply,StepperBase.rpc_menu_on_reply,StepperBase.rpc_motion_limits_reply,StepperBase.rpc_read_firmware_trace_reply,StepperBase.rpc_read_gains_from_flash_reply,StepperBase.rpc_reset_traj_reply,StepperBase.rpc_set_next_traj_seg_reply,StepperBase.rpc_start_new_traj_reply,StepperBase.rpc_status_reply,StepperBase.rpc_trigger_reply,StepperBase.set_command,StepperBase.set_gains,StepperBase.set_load_test,StepperBase.set_motion_limits,StepperBase.set_next_trajectory_segment,StepperBase.set_pos_calibrated,StepperBase.start_waypoint_trajectory,StepperBase.startup,StepperBase.step_sentry,StepperBase.stop,StepperBase.stop_waypoint_trajectory,StepperBase.torque_to_current,StepperBase.turn_menu_interface_on,StepperBase.turn_rpc_interface_on,StepperBase.unpack_board_info,StepperBase.unpack_gains,StepperBase.unpack_status,StepperBase.unpause_transport,StepperBase.wait_until_at_setpoint,StepperBase.wait_while_is_moving,StepperBase.write_encoder_calibration_to_YAML,";
            case 15: return ",StepperBase.write_encoder_calibration_to_flash,StepperBase.write_gains_to_YAML,StepperBase.write_gains_to_flash,StepperBase.write_stepper_type_to_flash,StepperCalibration.get_chip_id,StepperCalibration.menu_transaction,StepperCalibration.print_menu,StepperCalibration.read_encoder_calibration_from_YAML,StepperCalibration.read_encoder_calibration_from_flash,StepperCalibration.turn_menu_interface_on,StepperCalibration.turn_rpc_interface_on,StepperCalibration.write_encoder_calibration_to_YAML,StepperCalibration.write_encoder_calibration_to_flash,StepperHelpers.check_nan_value,StepperHelpers.current_to_effort_pct,StepperHelpers.current_to_effort_ticks,StepperHelpers.effort_pct_to_current,StepperHelpers.effort_ticks_to_current,StepperHelpers.get_decay_mode,StepperHelpers.get_stepper_type,StepperHelpers.get_temperature,StepperHelpers.get_toff_time,StepperHelpers.get_voltage,StepperHelpers.read_stepper_type_from_flash,StepperHelpers.write_stepper_type_to_flash,StepperMotion.disable_guarded_mode,StepperMotion.disable_runstop,StepperMotion.disable_sync_mode,StepperMotion.enable_current,StepperMotion.enable_freewheel,StepperMotion.enable_guarded_mode,StepperMotion.enable_hold,StepperMotion.enable_pos_pid,StepperMotion.enable_pos_traj,StepperMotion.enable_pos_traj_incr,StepperMotion.enable_runstop,StepperMotion.enable_safety,StepperMotion.enable_sync_mode,StepperMotion.enable_vel_pid,StepperMotion.enable_vel_traj,StepperMotion.is_sync_required,StepperMotion.set_command,StepperMotion.set_guarded_contact_sensitivity,StepperMotion.set_motion_limits,StepperMotion.step_sentry,StepperMotion.wait_until_at_setpoint,StepperMotion.wait_while_is_moving,StepperTrace.disable_firmware_trace,StepperTrace.enable_firmware_trace,StepperTrace.read_firmware_trace,Stepper_Protocol_P0.pretty_print,";
            case 16: return ",Stepper_Protocol_P0.unpack_status,Stepper_Protocol_P1.disable_firmware_trace,Stepper_Protocol_P1.enable_firmware_trace,Stepper_Protocol_P1.enable_pos_traj_waypoint,Stepper_Protocol_P1.pack_trajectory_segment,Stepper_Protocol_P1.pretty_print,Stepper_Protocol_P1.read_firmware_trace,Stepper_Protocol_P1.rpc_read_firmware_trace_reply,Stepper_Protocol_P1.rpc_reset_traj_reply,Stepper_Protocol_P1.rpc_set_next_traj_seg_reply,Stepper_Protocol_P1.rpc_start_new_traj_reply,Stepper_Protocol_P1.set_next_trajectory_segment,Stepper_Protocol_P1.start_waypoint_trajectory,Stepper_Protocol_P1.stop_waypoint_trajectory,Stepper_Protocol_P1.unpack_debug_trace,Stepper_Protocol_P1.unpack_status,Stepper_Protocol_P2.disable_firmware_trace,Stepper_Protocol_P2.enable_firmware_trace,Stepper_Protocol_P2.read_firmware_trace,Stepper_Protocol_P2.rpc_read_firmware_trace_reply,Stepper_Protocol_P2.unpack_debug_trace,Stepper_Protocol_P2.unpack_print_trace,Stepper_Protocol_P2.unpack_status,Stepper_Protocol_P3.pull_load_test,Stepper_Protocol_P3.pull_status_aux,Stepper_Protocol_P3.push_load_test,Stepper_Protocol_P3.rpc_command_reply,Stepper_Protocol_P3.rpc_load_test_pull_reply,Stepper_Protocol_P3.rpc_load_test_push_reply,Stepper_Protocol_P3.rpc_set_next_traj_seg_reply,Stepper_Protocol_P3.rpc_start_new_traj_reply,Stepper_Protocol_P3.rpc_status_aux_reply,Stepper_Protocol_P3.unpack_command_reply,Stepper_Protocol_P3.unpack_status_aux,Stepper_Protocol_P4.get_voltage,Stepper_Protocol_P4.pack_gains,Stepper_Protocol_P4.unpack_gains,Stepper_Protocol_P4.unpack_status,Stepper_Protocol_P5.read_stepper_type_from_flash,Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply,Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply,Stepper_Protocol_P5.write_stepper_type_to_flash,Stepper_Protocol_P7.foo,";
            case 17: return ",Stepper_Protocol_P8.set_command,StretchGripper.home,StretchGripper.move_by,StretchGripper.move_to,StretchGripper.pct_to_world_rad,StretchGripper.pose,StretchGripper.pretty_print,StretchGripper.pull_status,StretchGripper.set_velocity,StretchGripper.startup,StretchGripper.step_sentry,StretchGripper.world_rad_to_pct,StretchGripper3Pro.home,StretchGripper3Pro.pull_status,StretchGripper3Pro.step_sentry,StretchGripperMetadata.actuator_to_aperture,StretchGripperMetadata.actuator_to_command,StretchGripperMetadata.aperture_to_actuator,StretchGripperMetadata.client_class,StretchGripperMetadata.command_to_actuator,StretchGripperMetadata.command_to_urdf,StretchGripperMetadata.status_to_metadata,StretchGripperMetadata.urdf_to_command,ToolStretchGripper.get_joint_configuration,ToolStretchGripper.stow,Wacc.board_reset,Wacc.pack_command,Wacc.pack_config,Wacc.pretty_print,Wacc.pull_status,Wacc.push_command,Wacc.rpc_board_info_reply,Wacc.rpc_command_reply,Wacc.rpc_config_reply,Wacc.rpc_status_reply,Wacc.set_D2,Wacc.set_D3,Wacc.startup,Wacc.stop,Wacc.unpack_board_info,Wacc.unpack_status,WaccBase.board_reset,WaccBase.disable_firmware_trace,WaccBase.enable_firmware_trace,WaccBase.pack_command,WaccBase.pack_config,WaccBase.pretty_print,WaccBase.pull_load_test,WaccBase.pull_status,WaccBase.pull_status_async,WaccBase.push_command,WaccBase.push_command_async,WaccBase.push_load_test,WaccBase.read_firmware_trace,WaccBase.rpc_board_info_reply,WaccBase.rpc_command_reply,WaccBase.rpc_config_reply,WaccBase.rpc_enable_transport_v1_reply,WaccBase.rpc_read_firmware_trace_reply,WaccBase.rpc_status_reply,WaccBase.set_D2,WaccBase.set_D3,WaccBase.startup,WaccBase.stop,WaccBase.unpack_board_info,WaccBase.unpack_status,Wacc_Protocol_P0.unpack_status,Wacc_Protocol_P1.disable_firmware_trace,";
            case 18: return ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",vendor_native,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 19; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
