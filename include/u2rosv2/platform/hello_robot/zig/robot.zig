//! Complete hello_robot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const extension_module = "uwvm_ros_v2.platform_extension.hello_robot.v1";
pub const default_version: u32 = 512;
pub const default_profile_id: u32 = 2260725097;
pub const has_profile: bool = true;
pub const has_rt: bool = false;
pub const big_endian_cdr_flag: u64 = 1 << 32;
pub const rmw_buffer_flag: u64 = 1 << 33;
pub const wire_type_count: usize = 120;
pub const profile_count: usize = 175;
pub const official_record_count: usize = 120;
pub const official_constant_count: usize = 103;
pub const route_count: usize = 9280;
pub const route_sample_count: usize = 16;
pub const feedback_route_count: usize = 416;
pub const command_route_count: usize = 8864;
pub const rt_op_count: usize = 0;
pub const native_method_count: usize = 1083;

pub const profiles = struct {
    pub const PROFILE_AI_CLIENT_0_3_3: u32 = 2405034601;
    pub const PROFILE_BODY4_2026_10_21: u32 = 2835648073;
    pub const PROFILE_BODY4_2026_10_21_2: u32 = 3616106549;
    pub const PROFILE_BODY4_2026_11_2: u32 = 3286626025;
    pub const PROFILE_BODY4_2026_5_12: u32 = 3379923799;
    pub const PROFILE_BODY4_2026_5_14: u32 = 3346368561;
    pub const PROFILE_BODY4_2026_5_27: u32 = 3027740895;
    pub const PROFILE_BODY4_2026_6_25: u32 = 2380396578;
    pub const PROFILE_BODY4_2026_7_2: u32 = 1167398460;
    pub const PROFILE_BODY4_2026_7_3: u32 = 1184176079;
    pub const PROFILE_BODY4_2026_7_31: u32 = 448054490;
    pub const PROFILE_BODY4_2026_7_31_2: u32 = 3991481450;
    pub const PROFILE_BODY4_2026_7_6: u32 = 1100287984;
    pub const PROFILE_BODY4_2026_7_8: u32 = 1335174650;
    pub const PROFILE_BODY4_2026_8_21: u32 = 3828412948;
    pub const PROFILE_BODY4_2026_9_11: u32 = 1713631142;
    pub const PROFILE_BODY4_2026_9_4: u32 = 3448911468;
    pub const PROFILE_BODY_0_0_10: u32 = 1124504142;
    pub const PROFILE_BODY_0_0_11: u32 = 1141281761;
    pub const PROFILE_BODY_0_0_12: u32 = 1090948904;
    pub const PROFILE_BODY_0_0_13: u32 = 1107726523;
    pub const PROFILE_BODY_0_0_14: u32 = 1191614618;
    pub const PROFILE_BODY_0_0_15: u32 = 1208392237;
    pub const PROFILE_BODY_0_0_16: u32 = 1158059380;
    pub const PROFILE_BODY_0_0_17: u32 = 1174836999;
    pub const PROFILE_BODY_0_0_18: u32 = 990283190;
    pub const PROFILE_BODY_0_0_19: u32 = 1007060809;
    pub const PROFILE_BODY_0_0_20: u32 = 3171123397;
    pub const PROFILE_BODY_0_0_21: u32 = 3154345778;
    pub const PROFILE_BODY_0_0_22: u32 = 3137568159;
    pub const PROFILE_BODY_0_0_23: u32 = 3120790540;
    pub const PROFILE_BODY_0_0_24: u32 = 3104012921;
    pub const PROFILE_BODY_0_0_25: u32 = 3087235302;
    pub const PROFILE_BODY_0_0_26: u32 = 3070457683;
    pub const PROFILE_BODY_0_0_4: u32 = 2657044561;
    pub const PROFILE_BODY_0_0_5: u32 = 2640266942;
    pub const PROFILE_BODY_0_0_7: u32 = 2606711704;
    pub const PROFILE_BODY_0_0_8: u32 = 2589934085;
    pub const PROFILE_BODY_0_0_9: u32 = 2573156466;
    pub const PROFILE_BODY_0_1_0: u32 = 2598640918;
    pub const PROFILE_BODY_0_1_1: u32 = 2615418537;
    pub const PROFILE_BODY_0_1_10: u32 = 18623195;
    pub const PROFILE_BODY_0_1_11: u32 = 1845576;
    pub const PROFILE_BODY_0_1_11_DEV0: u32 = 1017200027;
    pub const PROFILE_BODY_0_1_12: u32 = 52178433;
    pub const PROFILE_BODY_0_1_12_DEV0: u32 = 357549532;
    pub const PROFILE_BODY_0_1_12_DEV1: u32 = 374327151;
    pub const PROFILE_BODY_0_1_12_DEV2: u32 = 391104770;
    pub const PROFILE_BODY_0_1_12_DEV3: u32 = 407882389;
    pub const PROFILE_BODY_0_1_12_DEV4: u32 = 290439056;
    pub const PROFILE_BODY_0_1_12_DEV5: u32 = 307216675;
    pub const PROFILE_BODY_0_1_12_DEV6: u32 = 323994294;
    pub const PROFILE_BODY_0_1_13: u32 = 35400814;
    pub const PROFILE_BODY_0_1_13_DEV0: u32 = 2147842357;
    pub const PROFILE_BODY_0_1_14: u32 = 85733671;
    pub const PROFILE_BODY_0_1_15: u32 = 68956052;
    pub const PROFILE_BODY_0_1_16: u32 = 119288909;
    pub const PROFILE_BODY_0_1_17: u32 = 102511290;
    pub const PROFILE_BODY_0_1_18: u32 = 4179369539;
    pub const PROFILE_BODY_0_1_19: u32 = 4162591920;
    pub const PROFILE_BODY_0_1_2: u32 = 2565085680;
    pub const PROFILE_BODY_0_1_20: u32 = 1863616832;
    pub const PROFILE_BODY_0_1_21: u32 = 1880394451;
    pub const PROFILE_BODY_0_1_22: u32 = 1897172070;
    pub const PROFILE_BODY_0_1_3: u32 = 2581863299;
    pub const PROFILE_BODY_0_1_4: u32 = 2665751394;
    pub const PROFILE_BODY_0_1_4_DEV0: u32 = 2864685761;
    pub const PROFILE_BODY_0_1_5_DEV0: u32 = 1204040616;
    pub const PROFILE_BODY_0_1_5_DEV1: u32 = 1220818235;
    pub const PROFILE_BODY_0_1_6: u32 = 2632196156;
    pub const PROFILE_BODY_0_1_7: u32 = 2648973775;
    pub const PROFILE_BODY_0_1_8: u32 = 2732861870;
    pub const PROFILE_BODY_0_1_9: u32 = 2749639489;
    pub const PROFILE_BODY_0_2_0: u32 = 4156572231;
    pub const PROFILE_BODY_0_2_1: u32 = 4139794612;
    pub const PROFILE_BODY_0_2_2: u32 = 4190127469;
    pub const PROFILE_BODY_0_3_0: u32 = 4046623584;
    pub const PROFILE_BODY_0_3_1: u32 = 4063401203;
    pub const PROFILE_BODY_0_3_2: u32 = 4080178822;
    pub const PROFILE_BODY_0_3_3: u32 = 4096956441;
    pub const PROFILE_BODY_0_3_4: u32 = 4113734060;
    pub const PROFILE_BODY_0_3_5_DEV0: u32 = 2129521270;
    pub const PROFILE_BODY_0_3_5_DEV1: u32 = 2146298889;
    pub const PROFILE_BODY_0_3_5_DEV2: u32 = 2095966032;
    pub const PROFILE_BODY_0_4_0_DEV0: u32 = 3325210828;
    pub const PROFILE_BODY_0_4_1_DEV0: u32 = 3591179813;
    pub const PROFILE_BODY_0_4_10: u32 = 451711434;
    pub const PROFILE_BODY_0_4_11: u32 = 468489053;
    pub const PROFILE_BODY_0_4_12: u32 = 418156196;
    pub const PROFILE_BODY_0_4_13: u32 = 434933815;
    pub const PROFILE_BODY_0_4_14: u32 = 384600958;
    pub const PROFILE_BODY_0_4_15: u32 = 401378577;
    pub const PROFILE_BODY_0_4_16: u32 = 351045720;
    pub const PROFILE_BODY_0_4_17: u32 = 367823339;
    pub const PROFILE_BODY_0_4_18: u32 = 317490482;
    pub const PROFILE_BODY_0_4_19: u32 = 334268101;
    pub const PROFILE_BODY_0_4_2_DEV0: u32 = 3842198554;
    pub const PROFILE_BODY_0_4_20: u32 = 350898625;
    pub const PROFILE_BODY_0_4_21: u32 = 334121006;
    pub const PROFILE_BODY_0_4_22: u32 = 317343387;
    pub const PROFILE_BODY_0_4_23: u32 = 300565768;
    pub const PROFILE_BODY_0_4_24: u32 = 418009101;
    pub const PROFILE_BODY_0_4_25: u32 = 401231482;
    pub const PROFILE_BODY_0_4_26: u32 = 384453863;
    pub const PROFILE_BODY_0_4_27: u32 = 367676244;
    pub const PROFILE_BODY_0_4_28: u32 = 216677673;
    pub const PROFILE_BODY_0_4_29: u32 = 199900054;
    pub const PROFILE_BODY_0_4_3_DEV0: u32 = 4230998091;
    pub const PROFILE_BODY_0_4_30: u32 = 250085816;
    pub const PROFILE_BODY_0_4_31: u32 = 266863435;
    pub const PROFILE_BODY_0_4_32: u32 = 283641054;
    pub const PROFILE_BODY_0_4_33: u32 = 300418673;
    pub const PROFILE_BODY_0_4_4_DEV0: u32 = 3353352464;
    pub const PROFILE_BODY_0_4_5_DEV0: u32 = 3112599145;
    pub const PROFILE_BODY_0_4_6_DEV0: u32 = 2921933998;
    pub const PROFILE_BODY_0_4_7_DEV0: u32 = 3576216207;
    pub const PROFILE_BODY_0_4_8: u32 = 3322798713;
    pub const PROFILE_BODY_0_4_9: u32 = 3306021094;
    pub const PROFILE_BODY_0_5_0_DEV0: u32 = 1120732105;
    pub const PROFILE_BODY_0_5_1: u32 = 1748077501;
    pub const PROFILE_BODY_0_5_1_DEV0: u32 = 2766586864;
    pub const PROFILE_BODY_0_5_2: u32 = 1697744644;
    pub const PROFILE_BODY_0_5_3: u32 = 1714522263;
    pub const PROFILE_BODY_0_5_4: u32 = 1664189406;
    pub const PROFILE_BODY_0_5_5: u32 = 1680967025;
    pub const PROFILE_BODY_0_5_6: u32 = 1630634168;
    pub const PROFILE_BODY_0_5_7: u32 = 1647411787;
    pub const PROFILE_BODY_0_6_0: u32 = 589246683;
    pub const PROFILE_BODY_0_6_1: u32 = 572469064;
    pub const PROFILE_BODY_0_6_2: u32 = 622801921;
    pub const PROFILE_BODY_0_6_3: u32 = 606024302;
    pub const PROFILE_BODY_0_6_4: u32 = 656357159;
    pub const PROFILE_BODY_0_6_5: u32 = 639579540;
    pub const PROFILE_BODY_0_6_6: u32 = 689912397;
    pub const PROFILE_BODY_0_6_7: u32 = 673134778;
    pub const PROFILE_BODY_0_6_8: u32 = 455025731;
    pub const PROFILE_BODY_0_7_0: u32 = 3158494196;
    pub const PROFILE_BODY_0_7_1: u32 = 3175271815;
    pub const PROFILE_BODY_0_7_10: u32 = 2804537109;
    pub const PROFILE_BODY_0_7_11: u32 = 2787759490;
    pub const PROFILE_BODY_0_7_12: u32 = 2770981871;
    pub const PROFILE_BODY_0_7_13: u32 = 2754204252;
    pub const PROFILE_BODY_0_7_14: u32 = 2737426633;
    pub const PROFILE_BODY_0_7_15: u32 = 2720649014;
    pub const PROFILE_BODY_0_7_16: u32 = 2703871395;
    pub const PROFILE_BODY_0_7_17: u32 = 2687093776;
    pub const PROFILE_BODY_0_7_18: u32 = 2938758061;
    pub const PROFILE_BODY_0_7_19: u32 = 2921980442;
    pub const PROFILE_BODY_0_7_2: u32 = 3192049434;
    pub const PROFILE_BODY_0_7_20: u32 = 2905349918;
    pub const PROFILE_BODY_0_7_21: u32 = 2922127537;
    pub const PROFILE_BODY_0_7_22: u32 = 2871794680;
    pub const PROFILE_BODY_0_7_23: u32 = 2888572299;
    pub const PROFILE_BODY_0_7_24: u32 = 2972460394;
    pub const PROFILE_BODY_0_7_25: u32 = 2989238013;
    pub const PROFILE_BODY_0_7_26: u32 = 2938905156;
    pub const PROFILE_BODY_0_7_27: u32 = 2955682775;
    pub const PROFILE_BODY_0_7_28: u32 = 2771128966;
    pub const PROFILE_BODY_0_7_29: u32 = 2787906585;
    pub const PROFILE_BODY_0_7_3: u32 = 3208827053;
    pub const PROFILE_BODY_0_7_30: u32 = 3006162727;
    pub const PROFILE_BODY_0_7_31: u32 = 2989385108;
    pub const PROFILE_BODY_0_7_4: u32 = 3091383720;
    pub const PROFILE_BODY_0_7_6: u32 = 3124938958;
    pub const PROFILE_BODY_0_7_8: u32 = 3024273244;
    pub const PROFILE_BODY_0_7_9: u32 = 3041050863;
    pub const PROFILE_GALACTIC_0_2_0: u32 = 505087531;
    pub const PROFILE_HUMBLE_0_2_0: u32 = 1301925768;
    pub const PROFILE_JAZZY_0_2_0: u32 = 1300537497;
    pub const PROFILE_MELODIC_0_2_0: u32 = 3307980152;
    pub const PROFILE_MUJOCO4_2026_5_7: u32 = 2662064110;
    pub const PROFILE_MUJOCO_0_5_0: u32 = 974232077;
    pub const PROFILE_NOETIC_0_2_0: u32 = 1046466333;
    pub const PROFILE_ROS1_MASTER_0_2_0: u32 = 555792169;
    pub const PROFILE_STRETCH4_JAZZY_0_2_0: u32 = 2260725097;
};

pub const wire_types = struct {
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED: u32 = 27731427;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: u32 = 92045115;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE: u32 = 209019002;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST: u32 = 216336934;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE: u32 = 261969784;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY: u32 = 265191608;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED: u32 = 379056723;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST: u32 = 410791881;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT: u32 = 452671656;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE: u32 = 497220313;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT: u32 = 513572668;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK: u32 = 578427945;
    pub const WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME: u32 = 602331535;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST: u32 = 876846328;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER: u32 = 1039484123;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL: u32 = 1176471202;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE: u32 = 1208276023;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS: u32 = 1229241973;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST: u32 = 1229721565;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK: u32 = 1364176134;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE: u32 = 1398552394;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK: u32 = 1500781242;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY: u32 = 1509570000;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE: u32 = 1526209352;
    pub const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE: u32 = 1529606835;
    pub const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST: u32 = 1542098331;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST: u32 = 1546736695;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED: u32 = 1549077947;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG: u32 = 1735752628;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL: u32 = 1756420151;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST: u32 = 1884041620;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE: u32 = 1958916600;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST: u32 = 1969367320;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE: u32 = 1998823941;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST: u32 = 2017688258;
    pub const WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK: u32 = 2032789587;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL: u32 = 2126304205;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE: u32 = 2162908813;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE: u32 = 2242827201;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE: u32 = 2382950438;
    pub const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST: u32 = 2385052046;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
    pub const WIRE_TYPE_NAV_MSGS_MSG_PATH: u32 = 2465935183;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276;
    pub const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE: u32 = 2519221657;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE: u32 = 2644063790;
    pub const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY: u32 = 2649450038;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK: u32 = 2704869635;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD: u32 = 2879021989;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE: u32 = 2973667971;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
    pub const WIRE_TYPE_STD_MSGS_MSG_COLORRGBA: u32 = 3005912773;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
    pub const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE: u32 = 3082561106;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOY: u32 = 3130898549;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN: u32 = 3257335253;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST: u32 = 3284668379;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE: u32 = 3386635648;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT: u32 = 3461040661;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL: u32 = 3482099582;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
    pub const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D: u32 = 3577842101;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE: u32 = 3724410228;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
    pub const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS: u32 = 3740891698;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
    pub const WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D: u32 = 3945943615;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT: u32 = 4056475851;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE: u32 = 4084602068;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794;
};

pub const official_constants = struct {
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR: i32 = 2;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK: i32 = 0;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE: i32 = 3;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN: i32 = 1;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED: i32 = 206;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP: i32 = 204;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER: i32 = 201;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE: i32 = 0;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH: i32 = 208;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED: i32 = 205;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP: i32 = 203;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR: i32 = 202;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT: i32 = 207;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN: i32 = 200;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING: i32 = 3;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION: i32 = 2;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE: i32 = 1;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE: i32 = 0;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY: i32 = 5;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE: i32 = 4;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB: i32 = 901;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE: i32 = 906;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK: i32 = 904;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE: i32 = 903;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE: i32 = 0;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN: i32 = 999;
    pub const CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE: i32 = 0;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE: i32 = 0;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN: i32 = 999;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: i32 = 2;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: i32 = 0;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD: i32 = 0;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW: i32 = 0;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP: i32 = 12;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE: i32 = 1;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST: i32 = 6;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER: i32 = 3;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE: i32 = 2;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL: i32 = 3;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST: i32 = 5;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP: i32 = 4;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE: i32 = 10;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY: i32 = 0;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS: i32 = 8;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE: i32 = 2;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST: i32 = 7;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING: i32 = 9;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST: i32 = 11;
};

const official_record_chunks = [_][]const u8{
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,",
    ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,",
    ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,",
};
const route_chunks = [_][]const u8{
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
};
const feedback_route_chunks = [_][]const u8{
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,",
};
const command_route_chunks = [_][]const u8{
    ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
};

fn chunkContains(chunks: []const []const u8, name: []const u8) bool {
    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;
    for (chunks) |ch| {
        if (ch.len < name.len + 2) continue;
        const limit = ch.len - name.len - 1;
        var pos: usize = 0;
        while (pos < limit) {
            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;
            const idx = pos + rel;
            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;
            pos = idx + 1;
        }
    }
    return false;
}

pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }
pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }
pub fn routeRole(endpoint: []const u8) ?[]const u8 {
    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";
    if (chunkContains(&command_route_chunks, endpoint)) return "command";
    return null;
}
pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {
    if (total_len == 0 or page_cap == 0) return 0;
    const cap: u64 = @intCast(page_cap);
    return (total_len - 1) / cap + 1;
}

pub fn rtOpName(type_id: u32) ?[]const u8 {
    _ = type_id; return null;
}

pub const AgpPage = struct {
    pub const header_len: usize = 24;
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []const u8,

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {
        if (@as(u64, payload.len) > 0xffffffff) return null;
        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;
        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;
        const need: usize = 24 + payload.len;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        std.mem.writeInt(u32, out[4..8], flags, .little);
        std.mem.writeInt(u64, out[8..16], total_len, .little);
        std.mem.writeInt(u32, out[16..20], page_offset, .little);
        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);
        if (payload.len > 0) @memcpy(out[24..need], payload);
        return need;
    }

    pub fn decode(frame: []const u8) ?AgpPage {
        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;
        const flags = std.mem.readInt(u32, frame[4..8], .little);
        const total_len = std.mem.readInt(u64, frame[8..16], .little);
        const off = std.mem.readInt(u32, frame[16..20], .little);
        const plen = std.mem.readInt(u32, frame[20..24], .little);
        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;
        if (@as(u64, off) + @as(u64, plen) > total_len) return null;
        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };
    }
};

pub const ext = struct {
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn version() u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn profile() u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const decode = @"wire.decode";
    pub const encode = @"wire.encode";
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub extern "uwvm_ros_v2.platform_extension.hello_robot.v1" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;
    pub const feedbackSubmit = @"feedback.submit";
    pub const feedbackTake = @"feedback.take";
    pub const commandSubmit = @"command.submit";
    pub const commandResult = @"command.result";
};

const Field = struct { w: u8, r: i16, k: u8 };
const layout = [_]Field{ .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 2, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 1, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 }, .{ .w = 4, .r = 1, .k = 0 } };
pub const sample_frame = [_]u8{ 0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41, 0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00 };

fn word(b: []const u8, w: usize, big_e: bool) u64 {
    const end: std.builtin.Endian = if (big_e) .big else .little;
    return switch (w) {
        1 => b[0],
        2 => std.mem.readInt(u16, b[0..2], end),
        4 => std.mem.readInt(u32, b[0..4], end),
        8 => std.mem.readInt(u64, b[0..8], end),
        else => blk: {
            var res: u64 = 0;
            var i: usize = 0;
            while (i < w) : (i += 1) {
                const byte = b[if (big_e) w - 1 - i else i];
                res |= (@as(u64, byte) << @intCast(8 * i));
            }
            break :blk res;
        },
    };
}

fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {
    var i: usize = 0;
    while (i + 8 <= s.len) {
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; 
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }
    while (i < s.len) {
        const b = s[i];
        if (b < 0x80) {
            if (forbid_nul and b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 and b <= 0xdf) {
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 and b <= 0xef) {
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 and b <= 0xf4) {
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {
    if (results.len < reqs.len) return false;
    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);
    var big_e = (fmt == 2);
    var prefix: usize = 0;
    var tail: usize = 0;
    if (cdr) {
        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;
        big_e = (data[1] == 0);
        prefix = 4;
        tail = data[3];
    } else if (fmt == 2) {
        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const body = data[prefix..];
    var off: usize = 0;
    var saved: usize = 0;
    var found_total: usize = 0;
    for (layout, 0..) |f, j| {
        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;
        var count: usize = 0;
        if (f.r > 0) { count = @intCast(f.r); }
        else if (f.r == 0) {
            const pad = if (cdr) (0 -% off) & 3 else 0;
            if (pad > body.len - off) return false;
            off += pad;
            if (4 > body.len - off) return false;
            const cu = word(body[off..off+4], 4, big_e);
            if (cu > 0x7fffffff) return false;
            count = @intCast(cu);
            off += 4;
        } else if (f.r == -1) { count = saved; }
        else {
            if (f.w == 0 or f.r == -32768) return false;
            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;
            if (stride == 0 or (body.len - off) % stride != 0) return false;
            count = (body.len - off) / f.w;
        }
        if (f.w == 0) {
            var s: usize = 0;
            while (s < count) : (s += 1) {
                const pad = if (cdr) (0 -% off) & 3 else 0;
                if (pad > body.len - off) return false;
                off += pad;
                if (4 > body.len - off) return false;
                const slen_u = word(body[off..off+4], 4, big_e);
                off += 4;
                if (slen_u > body.len - off) return false;
                const slen: usize = @intCast(slen_u);
                if (cdr) {
                    if (slen == 0 or body[off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;
        if (pad > body.len - off) return false;
        off += pad;
        if (count > (body.len - off) / f.w) return false;
        const elems = body[off .. off + count * f.w];
        off += count * f.w;
        if (f.k == 2) {
            if (f.w != 4) return false;
            const c = word(elems[0..4], 4, big_e);
            if (c > 0x7fffffff) return false;
            saved = @intCast(c);
        } else if (f.k == 1) {
            for (elems) |eb| { if (eb > 1) return false; }
        }
        for (reqs, 0..) |req, q| {
            if (req[0] == j and req[1] < count) {
                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);
                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;
                found_total += 1;
            }
        }
    }
    const left = body.len - off;
    const exp_tail = (0 -% off) & 3;
    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;
    return true;
}

fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {
    var res = [_]u64{0};
    const reqs = [_][2]usize{.{ wanted, index }};
    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;
    return res[0];
}

pub const ObservationRecord = struct {
    wire: [34]u8 = @splat(0),
    positions: [5]usize = @splat(0),
    wire_len: usize = 0,
    ax: f32,
    az: f32,
    a0: i16,
    single_tap_count: u32,
    timestamp: u32,

    pub fn sample() ObservationRecord {
        return .{
            .ax = 0.5,
            .az = 9.5,
            .a0 = -120,
            .single_tap_count = 513,
            .timestamp = 305419896,
        };
    }

    pub fn decode(data: []const u8) ?ObservationRecord {
        const reqs = [_][2]usize{ .{ 0, 0 }, .{ 2, 0 }, .{ 3, 0 }, .{ 8, 0 }, .{ 10, 0 } };
        var bits: [5]u64 = undefined;
        var positions: [5]usize = undefined;
        var wire: [34]u8 = @splat(0);
        if (data.len > wire.len) return null;
        @memcpy(wire[0..data.len], data);
        if (!projectBatch(data, 0, &reqs, &bits, &positions)) return null;
        return .{
            .wire = wire, .positions = positions, .wire_len = data.len,
            .ax = @as(f32, @bitCast(@as(u32, @truncate(bits[0])))),
            .az = @as(f32, @bitCast(@as(u32, @truncate(bits[1])))),
            .a0 = @as(i16, @bitCast(@as(u16, @truncate(bits[2])))),
            .single_tap_count = @as(u32, @truncate(bits[3])),
            .timestamp = @as(u32, @truncate(bits[4])),
        };
    }

    pub fn encode(self: ObservationRecord, out: []u8) ?usize {
        if (self.wire_len > self.wire.len) return null;
        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];
        if (out.len < frame.len) return null;
        @memcpy(out[0..frame.len], frame);
        const at0: usize = if (self.wire_len == 0) 0 else self.positions[0];
        if (at0 > frame.len or 4 > frame.len - at0) return null;
        std.mem.writeInt(u32, out[at0..][0..4], @bitCast(self.ax), .little);
        const at1: usize = if (self.wire_len == 0) 8 else self.positions[1];
        if (at1 > frame.len or 4 > frame.len - at1) return null;
        std.mem.writeInt(u32, out[at1..][0..4], @bitCast(self.az), .little);
        const at2: usize = if (self.wire_len == 0) 12 else self.positions[2];
        if (at2 > frame.len or 2 > frame.len - at2) return null;
        std.mem.writeInt(i16, out[at2..][0..2], self.a0, .little);
        const at3: usize = if (self.wire_len == 0) 18 else self.positions[3];
        if (at3 > frame.len or 4 > frame.len - at3) return null;
        std.mem.writeInt(u32, out[at3..][0..4], self.single_tap_count, .little);
        const at4: usize = if (self.wire_len == 0) 26 else self.positions[4];
        if (at4 > frame.len or 4 > frame.len - at4) return null;
        std.mem.writeInt(u32, out[at4..][0..4], self.timestamp, .little);
        return frame.len;
    }
};

const std = @import("std");

pub const DriverEnvelope = struct {
    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {
        if (out.len < 8 or payload.len > out.len - 8) return null;
        std.mem.writeInt(u64, out[0..8], sequence, .little);
        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);
        return 8 + payload.len;
    }

    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {
        if (frame.len < 8) return null;
        const seq = std.mem.readInt(u64, frame[0..8], .little);
        return .{ .seq = seq, .payload = frame[8..] };
    }
};

pub const IoResult = struct {
    status: u32,
    written: usize,
};

pub const RobotClient = struct {
    memory_index: u32 = 0,
    capability: u64 = 0,

    pub fn init(memory_index: u32, capability: u64) RobotClient {
        return .{ .memory_index = memory_index, .capability = capability };
    }

    pub fn version(_: RobotClient) u32 {
        return ext.version();
    }

    pub fn profile(_: RobotClient) u32 {
        return ext.profile();
    }

    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);
        if (self.memory_index != 0) return error.HostError;
        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));
        if (st != 0) return error.HostError;
        return @intCast(written);
    }

    pub fn feedbackSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn feedbackTakeIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.feedbackTake(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn feedbackTake(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.feedbackTakeIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandSubmitIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandSubmit(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandSubmit(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandSubmitIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn commandResultIo(self: RobotClient, req: []const u8, dst: []u8) IoResult {
        var dummy = [_]u8{0};
        var written: u64 = 0;
        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);
        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);
        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };
        const st = ext.commandResult(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));
        return .{ .status = st, .written = @intCast(written) };
    }

    pub fn commandResult(self: RobotClient, req: []const u8, dst: []u8) !usize {
        const r = self.commandResultIo(req, dst);
        if (r.status != 0) return error.HostError;
        return r.written;
    }

    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.commandSubmitIo(env[0..n], dst);
    }

    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };
        return self.feedbackSubmitIo(env[0..n], dst);
    }

    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.commandSubmit(env[0..n], dst);
    }

    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {
        var env: [520]u8 = undefined;
        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;
        return self.feedbackSubmit(env[0..n], dst);
    }

    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {
        var raw: [34]u8 = undefined;
        const n = rec.encode(&raw) orelse return error.InvalidInput;
        return self.encodeWire(type_id, big_endian, raw[0..n], dst);
    }

    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {
        return ObservationRecord.decode(data);
    }

    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {
        return rec.encode(out);
    }
};

pub const domain_dof: usize = 5;
pub const domain_control_hz: u32 = 100;
pub const domain_enums = struct {
    pub const STRETCH_RUNSTOP_OFF: i32 = 0;
    pub const STRETCH_RUNSTOP_ON: i32 = 1;
    pub const STRETCH_MODE_POSITION: i32 = 1;
    pub const STRETCH_MODE_NAVIGATION: i32 = 2;
    pub const STRETCH_MODE_TRAJECTORY: i32 = 3;
    pub const STRETCH_HOMED_TRUE: i32 = 1;
    pub const STRETCH_GRIPPER_CLOSE: i32 = 0;
    pub const STRETCH_GRIPPER_OPEN: i32 = 1;
};

fn readI32Le(b: []const u8, off: usize) i32 {
    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);
    return @bitCast(u);
}
fn writeI32Le(b: []u8, off: usize, v: i32) void {
    const u: u32 = @bitCast(v);
    b[off] = @truncate(u);
    b[off + 1] = @truncate(u >> 8);
    b[off + 2] = @truncate(u >> 16);
    b[off + 3] = @truncate(u >> 24);
}

pub const StretchRunstopModeCmd = struct {
    pub const magic: i32 = 1464995585;
    pub const wire_bytes: usize = 24;
    ctrl_mode_code: i32,
    runstop_engage_bit: i32,
    home_lift_arm_bit: i32,
    wacc_safety_flag: i32,
    watchdog_ms: i32,

    pub fn sample() StretchRunstopModeCmd {
        return .{
            .ctrl_mode_code = 1,
            .runstop_engage_bit = 0,
            .home_lift_arm_bit = 1,
            .wacc_safety_flag = 1,
            .watchdog_ms = 200,
        };
    }
    pub fn invalidSample() StretchRunstopModeCmd {
        return .{
            .ctrl_mode_code = 32,
            .runstop_engage_bit = 0,
            .home_lift_arm_bit = 1,
            .wacc_safety_flag = 1,
            .watchdog_ms = 200,
        };
    }
    pub fn validate(self: StretchRunstopModeCmd) bool {
        if (self.ctrl_mode_code < 0 or self.ctrl_mode_code > 4) return false;
        if (self.runstop_engage_bit < 0 or self.runstop_engage_bit > 1) return false;
        if (self.home_lift_arm_bit < 0 or self.home_lift_arm_bit > 1) return false;
        if (self.wacc_safety_flag < 0 or self.wacc_safety_flag > 1) return false;
        if (self.watchdog_ms < 20 or self.watchdog_ms > 5000) return false;
        return true;
    }
    pub fn encode(self: StretchRunstopModeCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.ctrl_mode_code);
        writeI32Le(out, 8, self.runstop_engage_bit);
        writeI32Le(out, 12, self.home_lift_arm_bit);
        writeI32Le(out, 16, self.wacc_safety_flag);
        writeI32Le(out, 20, self.watchdog_ms);
        return 24;
    }
    pub fn decode(data: []const u8) ?StretchRunstopModeCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = StretchRunstopModeCmd{
            .ctrl_mode_code = readI32Le(data, 4),
            .runstop_engage_bit = readI32Le(data, 8),
            .home_lift_arm_bit = readI32Le(data, 12),
            .wacc_safety_flag = readI32Le(data, 16),
            .watchdog_ms = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const StretchMobileArmCmd = struct {
    pub const magic: i32 = 1464995586;
    pub const wire_bytes: usize = 24;
    axis_group_code: i32,
    base_vx_mm_s: i32,
    lift_pos_mm: i32,
    arm_ext_mm: i32,
    base_wz_mrad_s: i32,

    pub fn sample() StretchMobileArmCmd {
        return .{
            .axis_group_code = 1,
            .base_vx_mm_s = 220,
            .lift_pos_mm = 620,
            .arm_ext_mm = 280,
            .base_wz_mrad_s = 0,
        };
    }
    pub fn invalidSample() StretchMobileArmCmd {
        return .{
            .axis_group_code = 15,
            .base_vx_mm_s = 220,
            .lift_pos_mm = 620,
            .arm_ext_mm = 280,
            .base_wz_mrad_s = 0,
        };
    }
    pub fn validate(self: StretchMobileArmCmd) bool {
        if (self.axis_group_code < 0 or self.axis_group_code > 3) return false;
        if (self.base_vx_mm_s < -600 or self.base_vx_mm_s > 600) return false;
        if (self.lift_pos_mm < 0 or self.lift_pos_mm > 1100) return false;
        if (self.arm_ext_mm < 0 or self.arm_ext_mm > 520) return false;
        if (self.base_wz_mrad_s < -1500 or self.base_wz_mrad_s > 1500) return false;
        return true;
    }
    pub fn encode(self: StretchMobileArmCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.axis_group_code);
        writeI32Le(out, 8, self.base_vx_mm_s);
        writeI32Le(out, 12, self.lift_pos_mm);
        writeI32Le(out, 16, self.arm_ext_mm);
        writeI32Le(out, 20, self.base_wz_mrad_s);
        return 24;
    }
    pub fn decode(data: []const u8) ?StretchMobileArmCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = StretchMobileArmCmd{
            .axis_group_code = readI32Le(data, 4),
            .base_vx_mm_s = readI32Le(data, 8),
            .lift_pos_mm = readI32Le(data, 12),
            .arm_ext_mm = readI32Le(data, 16),
            .base_wz_mrad_s = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const StretchDexWristGripperCmd = struct {
    pub const magic: i32 = 1464995587;
    pub const wire_bytes: usize = 24;
    wrist_yaw_mrad: i32,
    wrist_pitch_mrad: i32,
    gripper_pct: i32,
    head_pan_mrad: i32,
    head_tilt_mrad: i32,

    pub fn sample() StretchDexWristGripperCmd {
        return .{
            .wrist_yaw_mrad = 120,
            .wrist_pitch_mrad = -250,
            .gripper_pct = 50,
            .head_pan_mrad = 0,
            .head_tilt_mrad = -400,
        };
    }
    pub fn invalidSample() StretchDexWristGripperCmd {
        return .{
            .wrist_yaw_mrad = 9000,
            .wrist_pitch_mrad = -250,
            .gripper_pct = 50,
            .head_pan_mrad = 0,
            .head_tilt_mrad = -400,
        };
    }
    pub fn validate(self: StretchDexWristGripperCmd) bool {
        if (self.wrist_yaw_mrad < -1750 or self.wrist_yaw_mrad > 3900) return false;
        if (self.wrist_pitch_mrad < -1570 or self.wrist_pitch_mrad > 560) return false;
        if (self.gripper_pct < -100 or self.gripper_pct > 100) return false;
        if (self.head_pan_mrad < -3800 or self.head_pan_mrad > 1600) return false;
        if (self.head_tilt_mrad < -1600 or self.head_tilt_mrad > 450) return false;
        return true;
    }
    pub fn encode(self: StretchDexWristGripperCmd, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.wrist_yaw_mrad);
        writeI32Le(out, 8, self.wrist_pitch_mrad);
        writeI32Le(out, 12, self.gripper_pct);
        writeI32Le(out, 16, self.head_pan_mrad);
        writeI32Le(out, 20, self.head_tilt_mrad);
        return 24;
    }
    pub fn decode(data: []const u8) ?StretchDexWristGripperCmd {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = StretchDexWristGripperCmd{
            .wrist_yaw_mrad = readI32Le(data, 4),
            .wrist_pitch_mrad = readI32Le(data, 8),
            .gripper_pct = readI32Le(data, 12),
            .head_pan_mrad = readI32Le(data, 16),
            .head_tilt_mrad = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const StretchRobotTelemetry = struct {
    pub const magic: i32 = 1464995588;
    pub const wire_bytes: usize = 24;
    runstop_active_bit: i32,
    homed_ready_bit: i32,
    pack_voltage_mv: i32,
    lift_meas_mm: i32,
    arm_meas_mm: i32,

    pub fn sample() StretchRobotTelemetry {
        return .{
            .runstop_active_bit = 0,
            .homed_ready_bit = 1,
            .pack_voltage_mv = 12800,
            .lift_meas_mm = 618,
            .arm_meas_mm = 279,
        };
    }
    pub fn invalidSample() StretchRobotTelemetry {
        return .{
            .runstop_active_bit = 8,
            .homed_ready_bit = 1,
            .pack_voltage_mv = 12800,
            .lift_meas_mm = 618,
            .arm_meas_mm = 279,
        };
    }
    pub fn validate(self: StretchRobotTelemetry) bool {
        if (self.runstop_active_bit < 0 or self.runstop_active_bit > 1) return false;
        if (self.homed_ready_bit < 0 or self.homed_ready_bit > 1) return false;
        if (self.pack_voltage_mv < 10500 or self.pack_voltage_mv > 14600) return false;
        if (self.lift_meas_mm < 0 or self.lift_meas_mm > 1100) return false;
        if (self.arm_meas_mm < 0 or self.arm_meas_mm > 520) return false;
        return true;
    }
    pub fn encode(self: StretchRobotTelemetry, out: []u8) ?usize {
        if (out.len < 24 or !self.validate()) return null;
        writeI32Le(out, 0, magic);
        writeI32Le(out, 4, self.runstop_active_bit);
        writeI32Le(out, 8, self.homed_ready_bit);
        writeI32Le(out, 12, self.pack_voltage_mv);
        writeI32Le(out, 16, self.lift_meas_mm);
        writeI32Le(out, 20, self.arm_meas_mm);
        return 24;
    }
    pub fn decode(data: []const u8) ?StretchRobotTelemetry {
        if (data.len != 24 or readI32Le(data, 0) != magic) return null;
        const rec = StretchRobotTelemetry{
            .runstop_active_bit = readI32Le(data, 4),
            .homed_ready_bit = readI32Le(data, 8),
            .pack_voltage_mv = readI32Le(data, 12),
            .lift_meas_mm = readI32Le(data, 16),
            .arm_meas_mm = readI32Le(data, 20),
        };
        if (!rec.validate()) return null;
        return rec;
    }
};

pub const StretchHomingModeClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) StretchHomingModeClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn homeAndSetRunstopIo(self: *StretchHomingModeClient, cmd: StretchRunstopModeCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn homeAndSetRunstop(self: *StretchHomingModeClient, cmd: StretchRunstopModeCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const StretchBaseLiftArmClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) StretchBaseLiftArmClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn moveBaseLiftAndArmIo(self: *StretchBaseLiftArmClient, cmd: StretchMobileArmCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn moveBaseLiftAndArm(self: *StretchBaseLiftArmClient, cmd: StretchMobileArmCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const StretchWristGripperHeadClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) StretchWristGripperHeadClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn setDexWristAndGripperIo(self: *StretchWristGripperHeadClient, cmd: StretchDexWristGripperCmd, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeqIo(seq, &wire, dst);
    }
    pub fn setDexWristAndGripper(self: *StretchWristGripperHeadClient, cmd: StretchDexWristGripperCmd, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitCommandSeq(seq, &wire, dst);
    }
};

pub const StretchTelemetryClient = struct {
    client: RobotClient,
    next_seq: u64 = 1,

    pub fn init(client: RobotClient) StretchTelemetryClient {
        return .{ .client = client, .next_seq = 1 };
    }
    pub fn unpackWaccStatusIo(self: *StretchTelemetryClient, cmd: StretchRobotTelemetry, dst: []u8) IoResult {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeqIo(seq, &wire, dst);
    }
    pub fn unpackWaccStatus(self: *StretchTelemetryClient, cmd: StretchRobotTelemetry, dst: []u8) !usize {
        var wire: [24]u8 = undefined;
        _ = cmd.encode(&wire) orelse return error.InvalidInput;
        const seq = self.next_seq;
        self.next_seq += 1;
        return self.client.submitFeedbackSeq(seq, &wire, dst);
    }
};

const native_method_chunks = [_][]const u8{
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
    ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply,",
};
const native_group_chunks = [_][]const u8{
    ",vendor_native,",
};
pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }
pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }
pub const native_group_count: usize = 1;
pub const mujoco_submit_bytes: usize = 288;
pub const mujoco_result_bytes: usize = 40;
pub const mujoco_status_out_of_range: u64 = 13;
pub const mujoco_model: []const u8 = "scene.xml";
pub const mujoco_joint: []const u8 = "joint_head_pan";
pub const mujoco_actuator: []const u8 = "head_pan";
pub const mujoco_actuation: []const u8 = "actuator";
pub const mujoco_nq: usize = 31;
pub const mujoco_nv: usize = 29;
pub const mujoco_nu: usize = 8;
pub const mujoco_direct_steps: u32 = 128;
pub const mujoco_direct_pos_urad: i64 = -7162;

const mujoco_submit_template_288 = [288]u8{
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
};

pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {
    return angle_mrad >= -1000 and angle_mrad <= 1000;
}

pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {
    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);
    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);
    const q: i64 = @divTrunc(num, 1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return @intCast(q);
}

pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {
    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;
    @memcpy(out[0..288], &mujoco_submit_template_288);
    std.mem.writeInt(u64, out[0..8], seq, .little);
    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);
    std.mem.writeInt(u64, out[32..40], seq, .little);
    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);
    std.mem.writeInt(u64, out[256..264], abits, .little);
    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);
    return 288;
}

pub const MujocoDriverResult = struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
};

pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {
    if (frame.len < 24) return null;
    return .{
        .remote_status = std.mem.readInt(u64, frame[0..8], .little),
        .body_len = std.mem.readInt(u64, frame[8..16], .little),
        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),
    };
}
