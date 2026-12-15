/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for hello_robot. */

export const EXTENSION_MODULE: string = "uwvm_ros_v2.platform_extension.hello_robot.v1";
export const DEFAULT_VERSION: u32 = 512;
export const DEFAULT_PROFILE_ID: u32 = 2260725097;
export const HAS_PROFILE: bool = true;
export const HAS_RT: bool = false;
export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;
export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;
export const PROFILE_COUNT: i32 = 175;
export const WIRE_TYPE_COUNT: i32 = 120;
export const OFFICIAL_RECORD_COUNT: i32 = 120;
export const OFFICIAL_CONSTANT_COUNT: i32 = 103;
export const ROUTE_COUNT: i32 = 9280;
export const ROUTE_SAMPLE_COUNT: i32 = 16;
export const FEEDBACK_ROUTE_COUNT: i32 = 416;
export const COMMAND_ROUTE_COUNT: i32 = 8864;
export const RT_OP_COUNT: i32 = 0;
export const NATIVE_METHOD_COUNT: i32 = 168;
export const PROFILE_AI_CLIENT_0_3_3: u32 = 2405034601;
export const PROFILE_BODY4_2026_10_21: u32 = 2835648073;
export const PROFILE_BODY4_2026_10_21_2: u32 = 3616106549;
export const PROFILE_BODY4_2026_11_2: u32 = 3286626025;
export const PROFILE_BODY4_2026_5_12: u32 = 3379923799;
export const PROFILE_BODY4_2026_5_14: u32 = 3346368561;
export const PROFILE_BODY4_2026_5_27: u32 = 3027740895;
export const PROFILE_BODY4_2026_6_25: u32 = 2380396578;
export const PROFILE_BODY4_2026_7_2: u32 = 1167398460;
export const PROFILE_BODY4_2026_7_3: u32 = 1184176079;
export const PROFILE_BODY4_2026_7_31: u32 = 448054490;
export const PROFILE_BODY4_2026_7_31_2: u32 = 3991481450;
export const PROFILE_BODY4_2026_7_6: u32 = 1100287984;
export const PROFILE_BODY4_2026_7_8: u32 = 1335174650;
export const PROFILE_BODY4_2026_8_21: u32 = 3828412948;
export const PROFILE_BODY4_2026_9_11: u32 = 1713631142;
export const PROFILE_BODY4_2026_9_4: u32 = 3448911468;
export const PROFILE_BODY_0_0_10: u32 = 1124504142;
export const PROFILE_BODY_0_0_11: u32 = 1141281761;
export const PROFILE_BODY_0_0_12: u32 = 1090948904;
export const PROFILE_BODY_0_0_13: u32 = 1107726523;
export const PROFILE_BODY_0_0_14: u32 = 1191614618;
export const PROFILE_BODY_0_0_15: u32 = 1208392237;
export const PROFILE_BODY_0_0_16: u32 = 1158059380;
export const PROFILE_BODY_0_0_17: u32 = 1174836999;
export const PROFILE_BODY_0_0_18: u32 = 990283190;
export const PROFILE_BODY_0_0_19: u32 = 1007060809;
export const PROFILE_BODY_0_0_20: u32 = 3171123397;
export const PROFILE_BODY_0_0_21: u32 = 3154345778;
export const PROFILE_BODY_0_0_22: u32 = 3137568159;
export const PROFILE_BODY_0_0_23: u32 = 3120790540;
export const PROFILE_BODY_0_0_24: u32 = 3104012921;
export const PROFILE_BODY_0_0_25: u32 = 3087235302;
export const PROFILE_BODY_0_0_26: u32 = 3070457683;
export const PROFILE_BODY_0_0_4: u32 = 2657044561;
export const PROFILE_BODY_0_0_5: u32 = 2640266942;
export const PROFILE_BODY_0_0_7: u32 = 2606711704;
export const PROFILE_BODY_0_0_8: u32 = 2589934085;
export const PROFILE_BODY_0_0_9: u32 = 2573156466;
export const PROFILE_BODY_0_1_0: u32 = 2598640918;
export const PROFILE_BODY_0_1_1: u32 = 2615418537;
export const PROFILE_BODY_0_1_10: u32 = 18623195;
export const PROFILE_BODY_0_1_11: u32 = 1845576;
export const PROFILE_BODY_0_1_11_DEV0: u32 = 1017200027;
export const PROFILE_BODY_0_1_12: u32 = 52178433;
export const PROFILE_BODY_0_1_12_DEV0: u32 = 357549532;
export const PROFILE_BODY_0_1_12_DEV1: u32 = 374327151;
export const PROFILE_BODY_0_1_12_DEV2: u32 = 391104770;
export const PROFILE_BODY_0_1_12_DEV3: u32 = 407882389;
export const PROFILE_BODY_0_1_12_DEV4: u32 = 290439056;
export const PROFILE_BODY_0_1_12_DEV5: u32 = 307216675;
export const PROFILE_BODY_0_1_12_DEV6: u32 = 323994294;
export const PROFILE_BODY_0_1_13: u32 = 35400814;
export const PROFILE_BODY_0_1_13_DEV0: u32 = 2147842357;
export const PROFILE_BODY_0_1_14: u32 = 85733671;
export const PROFILE_BODY_0_1_15: u32 = 68956052;
export const PROFILE_BODY_0_1_16: u32 = 119288909;
export const PROFILE_BODY_0_1_17: u32 = 102511290;
export const PROFILE_BODY_0_1_18: u32 = 4179369539;
export const PROFILE_BODY_0_1_19: u32 = 4162591920;
export const PROFILE_BODY_0_1_2: u32 = 2565085680;
export const PROFILE_BODY_0_1_20: u32 = 1863616832;
export const PROFILE_BODY_0_1_21: u32 = 1880394451;
export const PROFILE_BODY_0_1_22: u32 = 1897172070;
export const PROFILE_BODY_0_1_3: u32 = 2581863299;
export const PROFILE_BODY_0_1_4: u32 = 2665751394;
export const PROFILE_BODY_0_1_4_DEV0: u32 = 2864685761;
export const PROFILE_BODY_0_1_5_DEV0: u32 = 1204040616;
export const PROFILE_BODY_0_1_5_DEV1: u32 = 1220818235;
export const PROFILE_BODY_0_1_6: u32 = 2632196156;
export const PROFILE_BODY_0_1_7: u32 = 2648973775;
export const PROFILE_BODY_0_1_8: u32 = 2732861870;
export const PROFILE_BODY_0_1_9: u32 = 2749639489;
export const PROFILE_BODY_0_2_0: u32 = 4156572231;
export const PROFILE_BODY_0_2_1: u32 = 4139794612;
export const PROFILE_BODY_0_2_2: u32 = 4190127469;
export const PROFILE_BODY_0_3_0: u32 = 4046623584;
export const PROFILE_BODY_0_3_1: u32 = 4063401203;
export const PROFILE_BODY_0_3_2: u32 = 4080178822;
export const PROFILE_BODY_0_3_3: u32 = 4096956441;
export const PROFILE_BODY_0_3_4: u32 = 4113734060;
export const PROFILE_BODY_0_3_5_DEV0: u32 = 2129521270;
export const PROFILE_BODY_0_3_5_DEV1: u32 = 2146298889;
export const PROFILE_BODY_0_3_5_DEV2: u32 = 2095966032;
export const PROFILE_BODY_0_4_0_DEV0: u32 = 3325210828;
export const PROFILE_BODY_0_4_1_DEV0: u32 = 3591179813;
export const PROFILE_BODY_0_4_10: u32 = 451711434;
export const PROFILE_BODY_0_4_11: u32 = 468489053;
export const PROFILE_BODY_0_4_12: u32 = 418156196;
export const PROFILE_BODY_0_4_13: u32 = 434933815;
export const PROFILE_BODY_0_4_14: u32 = 384600958;
export const PROFILE_BODY_0_4_15: u32 = 401378577;
export const PROFILE_BODY_0_4_16: u32 = 351045720;
export const PROFILE_BODY_0_4_17: u32 = 367823339;
export const PROFILE_BODY_0_4_18: u32 = 317490482;
export const PROFILE_BODY_0_4_19: u32 = 334268101;
export const PROFILE_BODY_0_4_2_DEV0: u32 = 3842198554;
export const PROFILE_BODY_0_4_20: u32 = 350898625;
export const PROFILE_BODY_0_4_21: u32 = 334121006;
export const PROFILE_BODY_0_4_22: u32 = 317343387;
export const PROFILE_BODY_0_4_23: u32 = 300565768;
export const PROFILE_BODY_0_4_24: u32 = 418009101;
export const PROFILE_BODY_0_4_25: u32 = 401231482;
export const PROFILE_BODY_0_4_26: u32 = 384453863;
export const PROFILE_BODY_0_4_27: u32 = 367676244;
export const PROFILE_BODY_0_4_28: u32 = 216677673;
export const PROFILE_BODY_0_4_29: u32 = 199900054;
export const PROFILE_BODY_0_4_3_DEV0: u32 = 4230998091;
export const PROFILE_BODY_0_4_30: u32 = 250085816;
export const PROFILE_BODY_0_4_31: u32 = 266863435;
export const PROFILE_BODY_0_4_32: u32 = 283641054;
export const PROFILE_BODY_0_4_33: u32 = 300418673;
export const PROFILE_BODY_0_4_4_DEV0: u32 = 3353352464;
export const PROFILE_BODY_0_4_5_DEV0: u32 = 3112599145;
export const PROFILE_BODY_0_4_6_DEV0: u32 = 2921933998;
export const PROFILE_BODY_0_4_7_DEV0: u32 = 3576216207;
export const PROFILE_BODY_0_4_8: u32 = 3322798713;
export const PROFILE_BODY_0_4_9: u32 = 3306021094;
export const PROFILE_BODY_0_5_0_DEV0: u32 = 1120732105;
export const PROFILE_BODY_0_5_1: u32 = 1748077501;
export const PROFILE_BODY_0_5_1_DEV0: u32 = 2766586864;
export const PROFILE_BODY_0_5_2: u32 = 1697744644;
export const PROFILE_BODY_0_5_3: u32 = 1714522263;
export const PROFILE_BODY_0_5_4: u32 = 1664189406;
export const PROFILE_BODY_0_5_5: u32 = 1680967025;
export const PROFILE_BODY_0_5_6: u32 = 1630634168;
export const PROFILE_BODY_0_5_7: u32 = 1647411787;
export const PROFILE_BODY_0_6_0: u32 = 589246683;
export const PROFILE_BODY_0_6_1: u32 = 572469064;
export const PROFILE_BODY_0_6_2: u32 = 622801921;
export const PROFILE_BODY_0_6_3: u32 = 606024302;
export const PROFILE_BODY_0_6_4: u32 = 656357159;
export const PROFILE_BODY_0_6_5: u32 = 639579540;
export const PROFILE_BODY_0_6_6: u32 = 689912397;
export const PROFILE_BODY_0_6_7: u32 = 673134778;
export const PROFILE_BODY_0_6_8: u32 = 455025731;
export const PROFILE_BODY_0_7_0: u32 = 3158494196;
export const PROFILE_BODY_0_7_1: u32 = 3175271815;
export const PROFILE_BODY_0_7_10: u32 = 2804537109;
export const PROFILE_BODY_0_7_11: u32 = 2787759490;
export const PROFILE_BODY_0_7_12: u32 = 2770981871;
export const PROFILE_BODY_0_7_13: u32 = 2754204252;
export const PROFILE_BODY_0_7_14: u32 = 2737426633;
export const PROFILE_BODY_0_7_15: u32 = 2720649014;
export const PROFILE_BODY_0_7_16: u32 = 2703871395;
export const PROFILE_BODY_0_7_17: u32 = 2687093776;
export const PROFILE_BODY_0_7_18: u32 = 2938758061;
export const PROFILE_BODY_0_7_19: u32 = 2921980442;
export const PROFILE_BODY_0_7_2: u32 = 3192049434;
export const PROFILE_BODY_0_7_20: u32 = 2905349918;
export const PROFILE_BODY_0_7_21: u32 = 2922127537;
export const PROFILE_BODY_0_7_22: u32 = 2871794680;
export const PROFILE_BODY_0_7_23: u32 = 2888572299;
export const PROFILE_BODY_0_7_24: u32 = 2972460394;
export const PROFILE_BODY_0_7_25: u32 = 2989238013;
export const PROFILE_BODY_0_7_26: u32 = 2938905156;
export const PROFILE_BODY_0_7_27: u32 = 2955682775;
export const PROFILE_BODY_0_7_28: u32 = 2771128966;
export const PROFILE_BODY_0_7_29: u32 = 2787906585;
export const PROFILE_BODY_0_7_3: u32 = 3208827053;
export const PROFILE_BODY_0_7_30: u32 = 3006162727;
export const PROFILE_BODY_0_7_31: u32 = 2989385108;
export const PROFILE_BODY_0_7_4: u32 = 3091383720;
export const PROFILE_BODY_0_7_6: u32 = 3124938958;
export const PROFILE_BODY_0_7_8: u32 = 3024273244;
export const PROFILE_BODY_0_7_9: u32 = 3041050863;
export const PROFILE_GALACTIC_0_2_0: u32 = 505087531;
export const PROFILE_HUMBLE_0_2_0: u32 = 1301925768;
export const PROFILE_JAZZY_0_2_0: u32 = 1300537497;
export const PROFILE_MELODIC_0_2_0: u32 = 3307980152;
export const PROFILE_MUJOCO4_2026_5_7: u32 = 2662064110;
export const PROFILE_MUJOCO_0_5_0: u32 = 974232077;
export const PROFILE_NOETIC_0_2_0: u32 = 1046466333;
export const PROFILE_ROS1_MASTER_0_2_0: u32 = 555792169;
export const PROFILE_STRETCH4_JAZZY_0_2_0: u32 = 2260725097;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED: u32 = 27731427;
export const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: u32 = 92045115;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE: u32 = 209019002;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST: u32 = 216336934;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE: u32 = 261969784;
export const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY: u32 = 265191608;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED: u32 = 379056723;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST: u32 = 410791881;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT: u32 = 452671656;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE: u32 = 497220313;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT: u32 = 513572668;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK: u32 = 578427945;
export const WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME: u32 = 602331535;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST: u32 = 876846328;
export const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER: u32 = 1039484123;
export const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL: u32 = 1176471202;
export const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE: u32 = 1208276023;
export const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS: u32 = 1229241973;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST: u32 = 1229721565;
export const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006;
export const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK: u32 = 1364176134;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE: u32 = 1398552394;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258;
export const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK: u32 = 1500781242;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768;
export const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY: u32 = 1509570000;
export const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE: u32 = 1526209352;
export const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE: u32 = 1529606835;
export const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST: u32 = 1542098331;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST: u32 = 1546736695;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED: u32 = 1549077947;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670;
export const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074;
export const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282;
export const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG: u32 = 1735752628;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL: u32 = 1756420151;
export const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST: u32 = 1884041620;
export const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691;
export const WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE: u32 = 1958916600;
export const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST: u32 = 1969367320;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE: u32 = 1998823941;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST: u32 = 2017688258;
export const WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK: u32 = 2032789587;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL: u32 = 2126304205;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE: u32 = 2162908813;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265;
export const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE: u32 = 2242827201;
export const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858;
export const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE: u32 = 2382950438;
export const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST: u32 = 2385052046;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955;
export const WIRE_TYPE_NAV_MSGS_MSG_PATH: u32 = 2465935183;
export const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276;
export const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE: u32 = 2519221657;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE: u32 = 2644063790;
export const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY: u32 = 2649450038;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK: u32 = 2704869635;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210;
export const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800;
export const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969;
export const WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD: u32 = 2879021989;
export const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE: u32 = 2973667971;
export const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862;
export const WIRE_TYPE_STD_MSGS_MSG_COLORRGBA: u32 = 3005912773;
export const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005;
export const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352;
export const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE: u32 = 3082561106;
export const WIRE_TYPE_SENSOR_MSGS_MSG_JOY: u32 = 3130898549;
export const WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN: u32 = 3257335253;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST: u32 = 3284668379;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE: u32 = 3386635648;
export const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT: u32 = 3461040661;
export const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL: u32 = 3482099582;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368;
export const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558;
export const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987;
export const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D: u32 = 3577842101;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015;
export const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273;
export const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE: u32 = 3724410228;
export const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991;
export const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS: u32 = 3740891698;
export const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445;
export const WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D: u32 = 3945943615;
export const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049;
export const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT: u32 = 4056475851;
export const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE: u32 = 4084602068;
export const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345;
export const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4;
export const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1;
export const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4;
export const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2;
export const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3;
export const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR: i32 = 2;
export const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK: i32 = 0;
export const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE: i32 = 3;
export const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN: i32 = 1;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED: i32 = 206;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP: i32 = 204;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER: i32 = 201;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE: i32 = 0;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH: i32 = 208;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED: i32 = 205;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP: i32 = 203;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR: i32 = 202;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT: i32 = 207;
export const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN: i32 = 200;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING: i32 = 3;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION: i32 = 2;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE: i32 = 1;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE: i32 = 0;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY: i32 = 5;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE: i32 = 4;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB: i32 = 901;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE: i32 = 906;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK: i32 = 904;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE: i32 = 903;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE: i32 = 0;
export const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN: i32 = 999;
export const CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE: i32 = 0;
export const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902;
export const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905;
export const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE: i32 = 0;
export const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN: i32 = 999;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: i32 = 2;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: i32 = 0;
export const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6;
export const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD: i32 = 0;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW: i32 = 0;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP: i32 = 12;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE: i32 = 1;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST: i32 = 6;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER: i32 = 3;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE: i32 = 2;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL: i32 = 3;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST: i32 = 5;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP: i32 = 4;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE: i32 = 10;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY: i32 = 0;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS: i32 = 8;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE: i32 = 2;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST: i32 = 7;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING: i32 = 9;
export const CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST: i32 = 11;

function officialRecordChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,";
        case 1: return ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,";
        case 2: return ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,";
        default: return "";
    }
}
function routeChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
        default: return "";
    }
}
function feedbackRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,";
        default: return "";
    }
}
function commandRouteChunk(idx: i32): string {
    switch (idx) {
        case 0: return ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,";
        default: return "";
    }
}
export function hasOfficialRecord(name: string): bool {
    if (name.length == 0 || name.includes(",")) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 3; ++i) if (officialRecordChunk(i).includes(needle)) return true;
    return false;
}
export function hasRoute(endpoint: string): bool {
    if (endpoint.length == 0 || endpoint.includes(",")) return false;
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (routeChunk(i).includes(needle)) return true;
    return false;
}
export function routeRole(endpoint: string): string {
    if (endpoint.length == 0 || endpoint.includes(",")) return "";
    const needle = "," + endpoint + ",";
    for (let i: i32 = 0; i < 1; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";
    for (let i: i32 = 0; i < 1; ++i) if (commandRouteChunk(i).includes(needle)) return "command";
    return "";
}
export function agpPageCount(totalLen: u64, pageCap: u32): u64 {
    if (totalLen == 0 || pageCap == 0) return 0;
    const c: u64 = <u64>pageCap;
    return (totalLen - 1) / c + 1;
}
export function rtOpName(typeId: u32): string {
    return "";
}

export class AgpPage {
    flags: u32 = 0;
    totalLen: u64 = 0;
    pageOffset: u32 = 0;
    pageLen: u32 = 0;
    payload: Uint8Array = new Uint8Array(0);

    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {
        const plen = payload.length;
        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;
        const need = 24 + plen;
        if (out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);
        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];
        return need;
    }

    static decode(frame: Uint8Array): AgpPage | null {
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;
        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));
        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));
        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));
        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;
        const res = new AgpPage();
        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;
        const pay = new Uint8Array(frame.length - 24);
        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];
        res.payload = pay;
        return res;
    }
}

@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "version")
export declare function rawVersion(): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "profile")
export declare function rawProfile(): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "wire.decode")
export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "wire.encode")
export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "feedback.submit")
export declare function rawFeedbackSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "feedback.take")
export declare function rawFeedbackTake(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "command.submit")
export declare function rawCommandSubmit(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;
@external("uwvm_ros_v2.platform_extension.hello_robot.v1", "command.result")
export declare function rawCommandResult(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;

const LAYOUT_W: StaticArray<i32> = [4, 4, 4, 2, 1, 1, 1, 1, 4, 4, 4, 4];
const LAYOUT_R: StaticArray<i32> = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1];
const LAYOUT_K: StaticArray<i32> = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
const SAMPLE_STATIC: StaticArray<u8> = [0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41, 0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00];
let lastProjectedBits: u64 = 0;
const _dummyBuf = new Uint8Array(1);
const _wBuf8 = new Uint8Array(8);

export function sampleFrame(): Uint8Array {
    const out = new Uint8Array(SAMPLE_STATIC.length);
    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
    return out;
}

function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {
    let res: u64 = 0;
    for (let i = 0; i < w; ++i) {
        const idx = big ? (off + w - 1 - i) : (off + i);
        res |= (<u64>data[idx]) << (<u64>(8 * i));
    }
    return res;
}

function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {
    let i: i32 = 0;
    while (i < slen) {
        const b = data[start + i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            i += 1;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > slen) return false;
            const b1 = data[start + i + 1];
            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}

let lastPosition: i32 = 0;
export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {
    const len = data.length;
    if (index < 0) return false;
    const cdr = (fmt == 1) || (fmt == 3 && len != 32);
    let big = (fmt == 2);
    let prefix = 0;
    let tail = 0;
    if (cdr) {
        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];
    } else if (fmt == 2) {
        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;
        prefix = 8;
    }
    const bodyLen = len - prefix;
    let off = 0;
    let saved = 0;
    let val: u64 = 0;
    let found = false;
    for (let j = 0; j < LAYOUT_W.length; ++j) {
        const fw = unchecked(LAYOUT_W[j]);
        const fr = unchecked(LAYOUT_R[j]);
        const fk = unchecked(LAYOUT_K[j]);
        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
        let count = 0;
        if (fr > 0) count = fr;
        else if (fr == 0) {
            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (4 > bodyLen - off) return false;
            const c = readWord(data, prefix + off, 4, big); off += 4;
            if (c > 0x7fffffff) return false;
            count = <i32>c;
        } else if (fr == -1) count = saved;
        else {
            if (fw == 0 || fr < -32767) return false;
            const stride = (-1 - fr) * fw;
            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
            count = (bodyLen - off) / fw;
        }
        if (fw == 0) {
            for (let s = 0; s < count; ++s) {
                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                const sl = readWord(data, prefix + off, 4, big); off += 4;
                if (sl > <u64>(bodyLen - off)) return false;
                const slen = <i32>sl;
                if (cdr) {
                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;
                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
        if (pad2 > bodyLen - off) return false; off += pad2;
        if (count > (bodyLen - off) / fw) return false;
        const baseOff = prefix + off; off += count * fw;
        if (fk == 2) {
            if (fw != 4) return false;
            const sc = readWord(data, baseOff, 4, big);
            if (sc > 0x7fffffff) return false;
            saved = <i32>sc;
        } else if (fk == 1) {
            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
        }
        if (j == wanted && index < count) {
            val = readWord(data, baseOff + index * fw, fw, big);
            lastPosition = baseOff + index * fw;
            found = true;
        }
    }
    const left = bodyLen - off;
    const expTail = (4 - (off & 3)) & 3;
    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
    lastProjectedBits = val;
    return true;
}

export class ObservationRecord {
    private wire: Uint8Array | null = null;
    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }
    private positions: StaticArray<i32> = new StaticArray<i32>(5);
    ax: f32 = <f32>0.0;
    az: f32 = <f32>0.0;
    a0: i16 = <i16>0;
    single_tap_count: u32 = <u32>0;
    timestamp: u32 = <u32>0;

    static sample(): ObservationRecord {
        const rec = new ObservationRecord();
        rec.ax = <f32>(0.5);
        rec.az = <f32>(9.5);
        rec.a0 = <i16>(-120);
        rec.single_tap_count = <u32>(513);
        rec.timestamp = <u32>(305419896);
        return rec;
    }

    static decode(data: Uint8Array): ObservationRecord | null {
        const rec = new ObservationRecord();
        data = data.slice();
        rec.wire = data;
        if (!projectBits(data, 0, 0, 0)) return null;
        rec.positions[0] = lastPosition;
        rec.ax = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 2, 0)) return null;
        rec.positions[1] = lastPosition;
        rec.az = reinterpret<f32>(<u32>lastProjectedBits);
        if (!projectBits(data, 0, 3, 0)) return null;
        rec.positions[2] = lastPosition;
        rec.a0 = <i16>lastProjectedBits;
        if (!projectBits(data, 0, 8, 0)) return null;
        rec.positions[3] = lastPosition;
        rec.single_tap_count = <u32>lastProjectedBits;
        if (!projectBits(data, 0, 10, 0)) return null;
        rec.positions[4] = lastPosition;
        rec.timestamp = <u32>lastProjectedBits;
        return rec;
    }

    encode(out: Uint8Array): i32 {
        const frame = this.wire;
        const size = this.encodedSize();
        if (out.length < size) return -1;
        if (frame) out.set(frame!);
        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);
        const at0 = frame ? this.positions[0] : 0;
        { const bw: u64 = <u64>reinterpret<u32>(this.ax);
          out[at0 + 0] = <u8>((bw >> 0) & 0xff);
          out[at0 + 1] = <u8>((bw >> 8) & 0xff);
          out[at0 + 2] = <u8>((bw >> 16) & 0xff);
          out[at0 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at1 = frame ? this.positions[1] : 8;
        { const bw: u64 = <u64>reinterpret<u32>(this.az);
          out[at1 + 0] = <u8>((bw >> 0) & 0xff);
          out[at1 + 1] = <u8>((bw >> 8) & 0xff);
          out[at1 + 2] = <u8>((bw >> 16) & 0xff);
          out[at1 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at2 = frame ? this.positions[2] : 12;
        { const bw: u64 = <u64>this.a0;
          out[at2 + 0] = <u8>((bw >> 0) & 0xff);
          out[at2 + 1] = <u8>((bw >> 8) & 0xff);
        }
        const at3 = frame ? this.positions[3] : 18;
        { const bw: u64 = <u64>this.single_tap_count;
          out[at3 + 0] = <u8>((bw >> 0) & 0xff);
          out[at3 + 1] = <u8>((bw >> 8) & 0xff);
          out[at3 + 2] = <u8>((bw >> 16) & 0xff);
          out[at3 + 3] = <u8>((bw >> 24) & 0xff);
        }
        const at4 = frame ? this.positions[4] : 26;
        { const bw: u64 = <u64>this.timestamp;
          out[at4 + 0] = <u8>((bw >> 0) & 0xff);
          out[at4 + 1] = <u8>((bw >> 8) & 0xff);
          out[at4 + 2] = <u8>((bw >> 16) & 0xff);
          out[at4 + 3] = <u8>((bw >> 24) & 0xff);
        }
        return size;
    }
}

export class DriverEnvelope {
    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {
        const need = 8 + payload.length;
        if (out.length < need) return -1;
        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);
        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];
        return need;
    }

    static decodeFeedbackSeq(frame: Uint8Array): u64 {
        if (frame.length < 8) return 0;
        let seq: u64 = 0;
        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));
        return seq;
    }

    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {
        if (frame.length < 8) return null;
        const out = new Uint8Array(frame.length - 8);
        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];
        return out;
    }
}

export class IoResult {
    status: u32;
    written: i32;
    constructor(status: u32, written: i32) { this.status = status; this.written = written; }
}

export class RobotClient {
    memoryIndex: u32;
    capability: u64;
    lastStatus: u32 = 0;
    lastWritten: i32 = 0;

    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {
        this.memoryIndex = memoryIndex;
        this.capability = capability;
    }

    version(): u32 { return rawVersion(); }
    profile(): u32 { return rawProfile(); }

    private readWritten(wBuf: Uint8Array): i32 {
        let w: u64 = 0;
        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));
        return <i32>w;
    }

    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {
        const s = src.length > 0 ? src : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return st == 0 ? this.lastWritten : -(<i32>st);
    }

    feedbackSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    feedbackTakeIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawFeedbackTake(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    feedbackTake(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.feedbackTakeIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandSubmitIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandSubmit(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandSubmit(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandSubmitIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    commandResultIo(req: Uint8Array, dst: Uint8Array): IoResult {
        const s = req.length > 0 ? req : _dummyBuf;
        const d = dst.length > 0 ? dst : _dummyBuf;
        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        const st = rawCommandResult(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));
        this.lastStatus = st;
        this.lastWritten = this.readWritten(_wBuf8);
        return new IoResult(st, this.lastWritten);
    }

    commandResult(req: Uint8Array, dst: Uint8Array): i32 {
        const r = this.commandResultIo(req, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }

    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }
    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }
    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.commandSubmitIo(env, dst);
    }
    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {
        const env = new Uint8Array(8 + payload.length);
        const n = DriverEnvelope.encodeCommand(seq, payload, env);
        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
        return this.feedbackSubmitIo(env, dst);
    }
    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitCommandSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {
        const r = this.submitFeedbackSeqIo(seq, payload, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {
        const raw = new Uint8Array(rec.encodedSize());
        const n = rec.encode(raw);
        if (n <= 0) { this.lastStatus = 22; return -22; }
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF: i32 = 5;
export const DOMAIN_CONTROL_HZ: i32 = 100;
export const STRETCH_RUNSTOP_OFF: i32 = 0;
export const STRETCH_RUNSTOP_ON: i32 = 1;
export const STRETCH_MODE_POSITION: i32 = 1;
export const STRETCH_MODE_NAVIGATION: i32 = 2;
export const STRETCH_MODE_TRAJECTORY: i32 = 3;
export const STRETCH_HOMED_TRUE: i32 = 1;
export const STRETCH_GRIPPER_CLOSE: i32 = 0;
export const STRETCH_GRIPPER_OPEN: i32 = 1;

function readI32Le(b: Uint8Array, off: i32): i32 {
    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);
    return <i32>u;
}
function writeI32Le(b: Uint8Array, off: i32, v: i32): void {
    const u: u32 = <u32>v;
    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);
    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);
}

export class StretchRunstopModeCmd {
    static readonly MAGIC: i32 = 1464995585;
    ctrlModeCode: i32 = 1;
    runstopEngageBit: i32 = 0;
    homeLiftArmBit: i32 = 1;
    waccSafetyFlag: i32 = 1;
    watchdogMs: i32 = 200;
    static sample(): StretchRunstopModeCmd { return new StretchRunstopModeCmd(); }
    validate(): bool {
        if (this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
        if (this.runstopEngageBit < 0 || this.runstopEngageBit > 1) return false;
        if (this.homeLiftArmBit < 0 || this.homeLiftArmBit > 1) return false;
        if (this.waccSafetyFlag < 0 || this.waccSafetyFlag > 1) return false;
        if (this.watchdogMs < 20 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, StretchRunstopModeCmd.MAGIC);
        writeI32Le(out, 4, this.ctrlModeCode);
        writeI32Le(out, 8, this.runstopEngageBit);
        writeI32Le(out, 12, this.homeLiftArmBit);
        writeI32Le(out, 16, this.waccSafetyFlag);
        writeI32Le(out, 20, this.watchdogMs);
        return 24;
    }
    static decode(data: Uint8Array): StretchRunstopModeCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != StretchRunstopModeCmd.MAGIC) return null;
        const r = new StretchRunstopModeCmd();
        r.ctrlModeCode = readI32Le(data, 4);
        r.runstopEngageBit = readI32Le(data, 8);
        r.homeLiftArmBit = readI32Le(data, 12);
        r.waccSafetyFlag = readI32Le(data, 16);
        r.watchdogMs = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class StretchMobileArmCmd {
    static readonly MAGIC: i32 = 1464995586;
    axisGroupCode: i32 = 1;
    baseVxMmS: i32 = 220;
    liftPosMm: i32 = 620;
    armExtMm: i32 = 280;
    baseWzMradS: i32 = 0;
    static sample(): StretchMobileArmCmd { return new StretchMobileArmCmd(); }
    validate(): bool {
        if (this.axisGroupCode < 0 || this.axisGroupCode > 3) return false;
        if (this.baseVxMmS < -600 || this.baseVxMmS > 600) return false;
        if (this.liftPosMm < 0 || this.liftPosMm > 1100) return false;
        if (this.armExtMm < 0 || this.armExtMm > 520) return false;
        if (this.baseWzMradS < -1500 || this.baseWzMradS > 1500) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, StretchMobileArmCmd.MAGIC);
        writeI32Le(out, 4, this.axisGroupCode);
        writeI32Le(out, 8, this.baseVxMmS);
        writeI32Le(out, 12, this.liftPosMm);
        writeI32Le(out, 16, this.armExtMm);
        writeI32Le(out, 20, this.baseWzMradS);
        return 24;
    }
    static decode(data: Uint8Array): StretchMobileArmCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != StretchMobileArmCmd.MAGIC) return null;
        const r = new StretchMobileArmCmd();
        r.axisGroupCode = readI32Le(data, 4);
        r.baseVxMmS = readI32Le(data, 8);
        r.liftPosMm = readI32Le(data, 12);
        r.armExtMm = readI32Le(data, 16);
        r.baseWzMradS = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class StretchDexWristGripperCmd {
    static readonly MAGIC: i32 = 1464995587;
    wristYawMrad: i32 = 120;
    wristPitchMrad: i32 = -250;
    gripperPct: i32 = 50;
    headPanMrad: i32 = 0;
    headTiltMrad: i32 = -400;
    static sample(): StretchDexWristGripperCmd { return new StretchDexWristGripperCmd(); }
    validate(): bool {
        if (this.wristYawMrad < -1750 || this.wristYawMrad > 3900) return false;
        if (this.wristPitchMrad < -1570 || this.wristPitchMrad > 560) return false;
        if (this.gripperPct < -100 || this.gripperPct > 100) return false;
        if (this.headPanMrad < -3800 || this.headPanMrad > 1600) return false;
        if (this.headTiltMrad < -1600 || this.headTiltMrad > 450) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, StretchDexWristGripperCmd.MAGIC);
        writeI32Le(out, 4, this.wristYawMrad);
        writeI32Le(out, 8, this.wristPitchMrad);
        writeI32Le(out, 12, this.gripperPct);
        writeI32Le(out, 16, this.headPanMrad);
        writeI32Le(out, 20, this.headTiltMrad);
        return 24;
    }
    static decode(data: Uint8Array): StretchDexWristGripperCmd | null {
        if (data.length != 24 || readI32Le(data, 0) != StretchDexWristGripperCmd.MAGIC) return null;
        const r = new StretchDexWristGripperCmd();
        r.wristYawMrad = readI32Le(data, 4);
        r.wristPitchMrad = readI32Le(data, 8);
        r.gripperPct = readI32Le(data, 12);
        r.headPanMrad = readI32Le(data, 16);
        r.headTiltMrad = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class StretchRobotTelemetry {
    static readonly MAGIC: i32 = 1464995588;
    runstopActiveBit: i32 = 0;
    homedReadyBit: i32 = 1;
    packVoltageMv: i32 = 12800;
    liftMeasMm: i32 = 618;
    armMeasMm: i32 = 279;
    static sample(): StretchRobotTelemetry { return new StretchRobotTelemetry(); }
    validate(): bool {
        if (this.runstopActiveBit < 0 || this.runstopActiveBit > 1) return false;
        if (this.homedReadyBit < 0 || this.homedReadyBit > 1) return false;
        if (this.packVoltageMv < 10500 || this.packVoltageMv > 14600) return false;
        if (this.liftMeasMm < 0 || this.liftMeasMm > 1100) return false;
        if (this.armMeasMm < 0 || this.armMeasMm > 520) return false;
        return true;
    }
    encode(out: Uint8Array): i32 {
        if (out.length < 24 || !this.validate()) return -1;
        writeI32Le(out, 0, StretchRobotTelemetry.MAGIC);
        writeI32Le(out, 4, this.runstopActiveBit);
        writeI32Le(out, 8, this.homedReadyBit);
        writeI32Le(out, 12, this.packVoltageMv);
        writeI32Le(out, 16, this.liftMeasMm);
        writeI32Le(out, 20, this.armMeasMm);
        return 24;
    }
    static decode(data: Uint8Array): StretchRobotTelemetry | null {
        if (data.length != 24 || readI32Le(data, 0) != StretchRobotTelemetry.MAGIC) return null;
        const r = new StretchRobotTelemetry();
        r.runstopActiveBit = readI32Le(data, 4);
        r.homedReadyBit = readI32Le(data, 8);
        r.packVoltageMv = readI32Le(data, 12);
        r.liftMeasMm = readI32Le(data, 16);
        r.armMeasMm = readI32Le(data, 20);
        return r.validate() ? r : null;
    }
}

export class StretchHomingModeClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    homeAndSetRunstopIo(cmd: StretchRunstopModeCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    homeAndSetRunstop(cmd: StretchRunstopModeCmd, dst: Uint8Array): i32 {
        const r = this.homeAndSetRunstopIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class StretchBaseLiftArmClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    moveBaseLiftAndArmIo(cmd: StretchMobileArmCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    moveBaseLiftAndArm(cmd: StretchMobileArmCmd, dst: Uint8Array): i32 {
        const r = this.moveBaseLiftAndArmIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class StretchWristGripperHeadClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    setDexWristAndGripperIo(cmd: StretchDexWristGripperCmd, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitCommandSeqIo(seq, wire, dst);
    }
    setDexWristAndGripper(cmd: StretchDexWristGripperCmd, dst: Uint8Array): i32 {
        const r = this.setDexWristAndGripperIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export class StretchTelemetryClient {
    client: RobotClient;
    nextSeq: u64 = 1;
    constructor(client: RobotClient) { this.client = client; }
    unpackWaccStatusIo(cmd: StretchRobotTelemetry, dst: Uint8Array): IoResult {
        const wire = new Uint8Array(24);
        if (cmd.encode(wire) != 24) return new IoResult(22, 0);
        const seq = this.nextSeq; this.nextSeq += 1;
        return this.client.submitFeedbackSeqIo(seq, wire, dst);
    }
    unpackWaccStatus(cmd: StretchRobotTelemetry, dst: Uint8Array): i32 {
        const r = this.unpackWaccStatusIo(cmd, dst);
        return r.status == 0 ? r.written : -(<i32>r.status);
    }
}

export const MUJOCO_SUBMIT_BYTES: i32 = 288;
export const MUJOCO_RESULT_BYTES: i32 = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
export const MUJOCO_NQ: i32 = 31;
export const MUJOCO_NV: i32 = 29;
export const MUJOCO_NU: i32 = 8;
export const MUJOCO_DIRECT_STEPS: i32 = 128;
function nativeMethodChunk(idx: i32): string {
    if (idx == 0) return ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,";
    return "";
}
function nativeGroupChunk(idx: i32): string {
    if (idx == 0) return ",vendor_native,";
    return "";
}
export function hasNativeMethod(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
export function hasNativeGroup(name: string): bool {
    if (name.length == 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i: i32 = 0; i < 1; i++) { if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [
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
function writeU64Le(b: Uint8Array, off: i32, v: u64): void {
    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);
}
function readU64Le(b: Uint8Array, off: i32): u64 {
    let r: u64 = 0;
    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));
    return r;
}
export class MujocoDriverResult {
    remoteStatus: u64;
    bodyLen: u64;
    echoedSeq: u64;
    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {
        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
    }
}
export function mujocoAdmitTargetMrad(angleMrad: i32): bool {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {
    const diff: i64 = <i64>targetMrad - <i64>qposMrad;
    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;
    const q: i64 = num / (<i64>1000);
    if (q > 1000) return 1000;
    if (q < -1000) return -1000;
    return <i32>q;
}
export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {
    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);
    writeU64Le(out, 256, bits);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {
    if (frame.length < 24) return null;
    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
}
