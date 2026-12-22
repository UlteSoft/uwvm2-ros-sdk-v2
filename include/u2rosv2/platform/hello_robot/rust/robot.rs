//! Complete hello_robot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.

pub const EXTENSION_MODULE: &str = "uwvm_ros_v2.platform_extension.hello_robot.v1";
pub const DEFAULT_VERSION: u32 = 512u32;
pub const DEFAULT_PROFILE_ID: u32 = 2260725097u32;
pub const HAS_PROFILE: bool = true;
pub const HAS_RT: bool = false;
pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;
pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;
pub const WIRE_TYPE_COUNT: usize = 120;
pub const PROFILE_COUNT: usize = 175;
pub const OFFICIAL_RECORD_COUNT: usize = 120;
pub const OFFICIAL_CONSTANT_COUNT: usize = 103;
pub const ROUTE_COUNT: usize = 9280;
pub const ROUTE_SAMPLE_COUNT: usize = 16;
pub const FEEDBACK_ROUTE_COUNT: usize = 416;
pub const COMMAND_ROUTE_COUNT: usize = 8864;
pub const RT_OP_COUNT: usize = 0;
pub const NATIVE_METHOD_COUNT: usize = 1083;

pub mod profiles {
    //! Pinned driver profile identifiers for this platform.
    pub const PROFILE_AI_CLIENT_0_3_3: u32 = 2405034601u32;
    pub const PROFILE_BODY4_2026_10_21: u32 = 2835648073u32;
    pub const PROFILE_BODY4_2026_10_21_2: u32 = 3616106549u32;
    pub const PROFILE_BODY4_2026_11_2: u32 = 3286626025u32;
    pub const PROFILE_BODY4_2026_5_12: u32 = 3379923799u32;
    pub const PROFILE_BODY4_2026_5_14: u32 = 3346368561u32;
    pub const PROFILE_BODY4_2026_5_27: u32 = 3027740895u32;
    pub const PROFILE_BODY4_2026_6_25: u32 = 2380396578u32;
    pub const PROFILE_BODY4_2026_7_2: u32 = 1167398460u32;
    pub const PROFILE_BODY4_2026_7_3: u32 = 1184176079u32;
    pub const PROFILE_BODY4_2026_7_31: u32 = 448054490u32;
    pub const PROFILE_BODY4_2026_7_31_2: u32 = 3991481450u32;
    pub const PROFILE_BODY4_2026_7_6: u32 = 1100287984u32;
    pub const PROFILE_BODY4_2026_7_8: u32 = 1335174650u32;
    pub const PROFILE_BODY4_2026_8_21: u32 = 3828412948u32;
    pub const PROFILE_BODY4_2026_9_11: u32 = 1713631142u32;
    pub const PROFILE_BODY4_2026_9_4: u32 = 3448911468u32;
    pub const PROFILE_BODY_0_0_10: u32 = 1124504142u32;
    pub const PROFILE_BODY_0_0_11: u32 = 1141281761u32;
    pub const PROFILE_BODY_0_0_12: u32 = 1090948904u32;
    pub const PROFILE_BODY_0_0_13: u32 = 1107726523u32;
    pub const PROFILE_BODY_0_0_14: u32 = 1191614618u32;
    pub const PROFILE_BODY_0_0_15: u32 = 1208392237u32;
    pub const PROFILE_BODY_0_0_16: u32 = 1158059380u32;
    pub const PROFILE_BODY_0_0_17: u32 = 1174836999u32;
    pub const PROFILE_BODY_0_0_18: u32 = 990283190u32;
    pub const PROFILE_BODY_0_0_19: u32 = 1007060809u32;
    pub const PROFILE_BODY_0_0_20: u32 = 3171123397u32;
    pub const PROFILE_BODY_0_0_21: u32 = 3154345778u32;
    pub const PROFILE_BODY_0_0_22: u32 = 3137568159u32;
    pub const PROFILE_BODY_0_0_23: u32 = 3120790540u32;
    pub const PROFILE_BODY_0_0_24: u32 = 3104012921u32;
    pub const PROFILE_BODY_0_0_25: u32 = 3087235302u32;
    pub const PROFILE_BODY_0_0_26: u32 = 3070457683u32;
    pub const PROFILE_BODY_0_0_4: u32 = 2657044561u32;
    pub const PROFILE_BODY_0_0_5: u32 = 2640266942u32;
    pub const PROFILE_BODY_0_0_7: u32 = 2606711704u32;
    pub const PROFILE_BODY_0_0_8: u32 = 2589934085u32;
    pub const PROFILE_BODY_0_0_9: u32 = 2573156466u32;
    pub const PROFILE_BODY_0_1_0: u32 = 2598640918u32;
    pub const PROFILE_BODY_0_1_1: u32 = 2615418537u32;
    pub const PROFILE_BODY_0_1_10: u32 = 18623195u32;
    pub const PROFILE_BODY_0_1_11: u32 = 1845576u32;
    pub const PROFILE_BODY_0_1_11_DEV0: u32 = 1017200027u32;
    pub const PROFILE_BODY_0_1_12: u32 = 52178433u32;
    pub const PROFILE_BODY_0_1_12_DEV0: u32 = 357549532u32;
    pub const PROFILE_BODY_0_1_12_DEV1: u32 = 374327151u32;
    pub const PROFILE_BODY_0_1_12_DEV2: u32 = 391104770u32;
    pub const PROFILE_BODY_0_1_12_DEV3: u32 = 407882389u32;
    pub const PROFILE_BODY_0_1_12_DEV4: u32 = 290439056u32;
    pub const PROFILE_BODY_0_1_12_DEV5: u32 = 307216675u32;
    pub const PROFILE_BODY_0_1_12_DEV6: u32 = 323994294u32;
    pub const PROFILE_BODY_0_1_13: u32 = 35400814u32;
    pub const PROFILE_BODY_0_1_13_DEV0: u32 = 2147842357u32;
    pub const PROFILE_BODY_0_1_14: u32 = 85733671u32;
    pub const PROFILE_BODY_0_1_15: u32 = 68956052u32;
    pub const PROFILE_BODY_0_1_16: u32 = 119288909u32;
    pub const PROFILE_BODY_0_1_17: u32 = 102511290u32;
    pub const PROFILE_BODY_0_1_18: u32 = 4179369539u32;
    pub const PROFILE_BODY_0_1_19: u32 = 4162591920u32;
    pub const PROFILE_BODY_0_1_2: u32 = 2565085680u32;
    pub const PROFILE_BODY_0_1_20: u32 = 1863616832u32;
    pub const PROFILE_BODY_0_1_21: u32 = 1880394451u32;
    pub const PROFILE_BODY_0_1_22: u32 = 1897172070u32;
    pub const PROFILE_BODY_0_1_3: u32 = 2581863299u32;
    pub const PROFILE_BODY_0_1_4: u32 = 2665751394u32;
    pub const PROFILE_BODY_0_1_4_DEV0: u32 = 2864685761u32;
    pub const PROFILE_BODY_0_1_5_DEV0: u32 = 1204040616u32;
    pub const PROFILE_BODY_0_1_5_DEV1: u32 = 1220818235u32;
    pub const PROFILE_BODY_0_1_6: u32 = 2632196156u32;
    pub const PROFILE_BODY_0_1_7: u32 = 2648973775u32;
    pub const PROFILE_BODY_0_1_8: u32 = 2732861870u32;
    pub const PROFILE_BODY_0_1_9: u32 = 2749639489u32;
    pub const PROFILE_BODY_0_2_0: u32 = 4156572231u32;
    pub const PROFILE_BODY_0_2_1: u32 = 4139794612u32;
    pub const PROFILE_BODY_0_2_2: u32 = 4190127469u32;
    pub const PROFILE_BODY_0_3_0: u32 = 4046623584u32;
    pub const PROFILE_BODY_0_3_1: u32 = 4063401203u32;
    pub const PROFILE_BODY_0_3_2: u32 = 4080178822u32;
    pub const PROFILE_BODY_0_3_3: u32 = 4096956441u32;
    pub const PROFILE_BODY_0_3_4: u32 = 4113734060u32;
    pub const PROFILE_BODY_0_3_5_DEV0: u32 = 2129521270u32;
    pub const PROFILE_BODY_0_3_5_DEV1: u32 = 2146298889u32;
    pub const PROFILE_BODY_0_3_5_DEV2: u32 = 2095966032u32;
    pub const PROFILE_BODY_0_4_0_DEV0: u32 = 3325210828u32;
    pub const PROFILE_BODY_0_4_1_DEV0: u32 = 3591179813u32;
    pub const PROFILE_BODY_0_4_10: u32 = 451711434u32;
    pub const PROFILE_BODY_0_4_11: u32 = 468489053u32;
    pub const PROFILE_BODY_0_4_12: u32 = 418156196u32;
    pub const PROFILE_BODY_0_4_13: u32 = 434933815u32;
    pub const PROFILE_BODY_0_4_14: u32 = 384600958u32;
    pub const PROFILE_BODY_0_4_15: u32 = 401378577u32;
    pub const PROFILE_BODY_0_4_16: u32 = 351045720u32;
    pub const PROFILE_BODY_0_4_17: u32 = 367823339u32;
    pub const PROFILE_BODY_0_4_18: u32 = 317490482u32;
    pub const PROFILE_BODY_0_4_19: u32 = 334268101u32;
    pub const PROFILE_BODY_0_4_2_DEV0: u32 = 3842198554u32;
    pub const PROFILE_BODY_0_4_20: u32 = 350898625u32;
    pub const PROFILE_BODY_0_4_21: u32 = 334121006u32;
    pub const PROFILE_BODY_0_4_22: u32 = 317343387u32;
    pub const PROFILE_BODY_0_4_23: u32 = 300565768u32;
    pub const PROFILE_BODY_0_4_24: u32 = 418009101u32;
    pub const PROFILE_BODY_0_4_25: u32 = 401231482u32;
    pub const PROFILE_BODY_0_4_26: u32 = 384453863u32;
    pub const PROFILE_BODY_0_4_27: u32 = 367676244u32;
    pub const PROFILE_BODY_0_4_28: u32 = 216677673u32;
    pub const PROFILE_BODY_0_4_29: u32 = 199900054u32;
    pub const PROFILE_BODY_0_4_3_DEV0: u32 = 4230998091u32;
    pub const PROFILE_BODY_0_4_30: u32 = 250085816u32;
    pub const PROFILE_BODY_0_4_31: u32 = 266863435u32;
    pub const PROFILE_BODY_0_4_32: u32 = 283641054u32;
    pub const PROFILE_BODY_0_4_33: u32 = 300418673u32;
    pub const PROFILE_BODY_0_4_4_DEV0: u32 = 3353352464u32;
    pub const PROFILE_BODY_0_4_5_DEV0: u32 = 3112599145u32;
    pub const PROFILE_BODY_0_4_6_DEV0: u32 = 2921933998u32;
    pub const PROFILE_BODY_0_4_7_DEV0: u32 = 3576216207u32;
    pub const PROFILE_BODY_0_4_8: u32 = 3322798713u32;
    pub const PROFILE_BODY_0_4_9: u32 = 3306021094u32;
    pub const PROFILE_BODY_0_5_0_DEV0: u32 = 1120732105u32;
    pub const PROFILE_BODY_0_5_1: u32 = 1748077501u32;
    pub const PROFILE_BODY_0_5_1_DEV0: u32 = 2766586864u32;
    pub const PROFILE_BODY_0_5_2: u32 = 1697744644u32;
    pub const PROFILE_BODY_0_5_3: u32 = 1714522263u32;
    pub const PROFILE_BODY_0_5_4: u32 = 1664189406u32;
    pub const PROFILE_BODY_0_5_5: u32 = 1680967025u32;
    pub const PROFILE_BODY_0_5_6: u32 = 1630634168u32;
    pub const PROFILE_BODY_0_5_7: u32 = 1647411787u32;
    pub const PROFILE_BODY_0_6_0: u32 = 589246683u32;
    pub const PROFILE_BODY_0_6_1: u32 = 572469064u32;
    pub const PROFILE_BODY_0_6_2: u32 = 622801921u32;
    pub const PROFILE_BODY_0_6_3: u32 = 606024302u32;
    pub const PROFILE_BODY_0_6_4: u32 = 656357159u32;
    pub const PROFILE_BODY_0_6_5: u32 = 639579540u32;
    pub const PROFILE_BODY_0_6_6: u32 = 689912397u32;
    pub const PROFILE_BODY_0_6_7: u32 = 673134778u32;
    pub const PROFILE_BODY_0_6_8: u32 = 455025731u32;
    pub const PROFILE_BODY_0_7_0: u32 = 3158494196u32;
    pub const PROFILE_BODY_0_7_1: u32 = 3175271815u32;
    pub const PROFILE_BODY_0_7_10: u32 = 2804537109u32;
    pub const PROFILE_BODY_0_7_11: u32 = 2787759490u32;
    pub const PROFILE_BODY_0_7_12: u32 = 2770981871u32;
    pub const PROFILE_BODY_0_7_13: u32 = 2754204252u32;
    pub const PROFILE_BODY_0_7_14: u32 = 2737426633u32;
    pub const PROFILE_BODY_0_7_15: u32 = 2720649014u32;
    pub const PROFILE_BODY_0_7_16: u32 = 2703871395u32;
    pub const PROFILE_BODY_0_7_17: u32 = 2687093776u32;
    pub const PROFILE_BODY_0_7_18: u32 = 2938758061u32;
    pub const PROFILE_BODY_0_7_19: u32 = 2921980442u32;
    pub const PROFILE_BODY_0_7_2: u32 = 3192049434u32;
    pub const PROFILE_BODY_0_7_20: u32 = 2905349918u32;
    pub const PROFILE_BODY_0_7_21: u32 = 2922127537u32;
    pub const PROFILE_BODY_0_7_22: u32 = 2871794680u32;
    pub const PROFILE_BODY_0_7_23: u32 = 2888572299u32;
    pub const PROFILE_BODY_0_7_24: u32 = 2972460394u32;
    pub const PROFILE_BODY_0_7_25: u32 = 2989238013u32;
    pub const PROFILE_BODY_0_7_26: u32 = 2938905156u32;
    pub const PROFILE_BODY_0_7_27: u32 = 2955682775u32;
    pub const PROFILE_BODY_0_7_28: u32 = 2771128966u32;
    pub const PROFILE_BODY_0_7_29: u32 = 2787906585u32;
    pub const PROFILE_BODY_0_7_3: u32 = 3208827053u32;
    pub const PROFILE_BODY_0_7_30: u32 = 3006162727u32;
    pub const PROFILE_BODY_0_7_31: u32 = 2989385108u32;
    pub const PROFILE_BODY_0_7_4: u32 = 3091383720u32;
    pub const PROFILE_BODY_0_7_6: u32 = 3124938958u32;
    pub const PROFILE_BODY_0_7_8: u32 = 3024273244u32;
    pub const PROFILE_BODY_0_7_9: u32 = 3041050863u32;
    pub const PROFILE_GALACTIC_0_2_0: u32 = 505087531u32;
    pub const PROFILE_HUMBLE_0_2_0: u32 = 1301925768u32;
    pub const PROFILE_JAZZY_0_2_0: u32 = 1300537497u32;
    pub const PROFILE_MELODIC_0_2_0: u32 = 3307980152u32;
    pub const PROFILE_MUJOCO4_2026_5_7: u32 = 2662064110u32;
    pub const PROFILE_MUJOCO_0_5_0: u32 = 974232077u32;
    pub const PROFILE_NOETIC_0_2_0: u32 = 1046466333u32;
    pub const PROFILE_ROS1_MASTER_0_2_0: u32 = 555792169u32;
    pub const PROFILE_STRETCH4_JAZZY_0_2_0: u32 = 2260725097u32;
}

pub mod wire_types {
    //! Pinned ROS / vendor wire type identifiers for this platform.
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED: u32 = 27731427u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: u32 = 92045115u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: u32 = 120001644u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: u32 = 190631043u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE: u32 = 209019002u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST: u32 = 216336934u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: u32 = 232456162u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE: u32 = 261969784u32;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY: u32 = 265191608u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: u32 = 330273489u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED: u32 = 379056723u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: u32 = 400168000u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST: u32 = 410791881u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT: u32 = 452671656u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE: u32 = 497220313u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT: u32 = 513572668u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK: u32 = 578427945u32;
    pub const WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME: u32 = 602331535u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: u32 = 674125851u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: u32 = 856739846u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST: u32 = 876846328u32;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER: u32 = 1039484123u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_HEADER: u32 = 1051438685u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: u32 = 1082430533u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: u32 = 1127843338u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL: u32 = 1176471202u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_STRING: u32 = 1195749121u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE: u32 = 1208276023u32;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS: u32 = 1229241973u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST: u32 = 1229721565u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: u32 = 1264000006u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: u32 = 1303890382u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK: u32 = 1364176134u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: u32 = 1385888647u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE: u32 = 1398552394u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: u32 = 1403995258u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: u32 = 1460987083u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: u32 = 1468727807u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK: u32 = 1500781242u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: u32 = 1505041768u32;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY: u32 = 1509570000u32;
    pub const WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE: u32 = 1526209352u32;
    pub const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE: u32 = 1529606835u32;
    pub const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST: u32 = 1542098331u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST: u32 = 1546736695u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED: u32 = 1549077947u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: u32 = 1571244019u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: u32 = 1666071670u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_IMU: u32 = 1719955074u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: u32 = 1731710282u32;
    pub const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG: u32 = 1735752628u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL: u32 = 1756420151u32;
    pub const WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: u32 = 1872740098u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST: u32 = 1884041620u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: u32 = 1939916691u32;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE: u32 = 1958916600u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST: u32 = 1969367320u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE: u32 = 1998823941u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: u32 = 2007778622u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST: u32 = 2017688258u32;
    pub const WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK: u32 = 2032789587u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: u32 = 2062206021u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: u32 = 2076999440u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: u32 = 2078656193u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL: u32 = 2126304205u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE: u32 = 2162908813u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: u32 = 2170580265u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: u32 = 2224074000u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE: u32 = 2242827201u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: u32 = 2356305858u32;
    pub const WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE: u32 = 2382950438u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST: u32 = 2385052046u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: u32 = 2430634955u32;
    pub const WIRE_TYPE_NAV_MSGS_MSG_PATH: u32 = 2465935183u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: u32 = 2503681276u32;
    pub const WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE: u32 = 2519221657u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE: u32 = 2644063790u32;
    pub const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY: u32 = 2649450038u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK: u32 = 2704869635u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: u32 = 2709551861u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: u32 = 2728878210u32;
    pub const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: u32 = 2749373673u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: u32 = 2818941008u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: u32 = 2848275800u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: u32 = 2849356969u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD: u32 = 2879021989u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_BOOL: u32 = 2889004680u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE: u32 = 2973667971u32;
    pub const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: u32 = 2975255862u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_COLORRGBA: u32 = 3005912773u32;
    pub const WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: u32 = 3050940005u32;
    pub const WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: u32 = 3073711352u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE: u32 = 3082561106u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_JOY: u32 = 3130898549u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN: u32 = 3257335253u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST: u32 = 3284668379u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE: u32 = 3386635648u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT: u32 = 3461040661u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL: u32 = 3482099582u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: u32 = 3490289368u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: u32 = 3505427558u32;
    pub const WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: u32 = 3512663715u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: u32 = 3525738587u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: u32 = 3542516987u32;
    pub const WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D: u32 = 3577842101u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: u32 = 3610239674u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: u32 = 3617021779u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: u32 = 3634546013u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: u32 = 3637406015u32;
    pub const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: u32 = 3690838273u32;
    pub const WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE: u32 = 3724410228u32;
    pub const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: u32 = 3732943991u32;
    pub const WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS: u32 = 3740891698u32;
    pub const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: u32 = 3741478445u32;
    pub const WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D: u32 = 3945943615u32;
    pub const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: u32 = 4013926049u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT: u32 = 4056475851u32;
    pub const WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE: u32 = 4084602068u32;
    pub const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: u32 = 4103457345u32;
    pub const WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: u32 = 4123542794u32;
}

pub mod official_constants {
    //! All official IDL / SDK constants registered for this platform.
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: i32 = 6i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: i32 = 5i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: i32 = 3i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: i32 = 2i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: i32 = 4i32;
    pub const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: i32 = 3i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: i32 = 0i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: i32 = 1i32;
    pub const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: i32 = -5i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: i32 = -1i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: i32 = -2i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: i32 = -3i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: i32 = -4i32;
    pub const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: i32 = 0i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: i32 = 5i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: i32 = 4i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: i32 = 1i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: i32 = 2i32;
    pub const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: i32 = 3i32;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR: i32 = 2i32;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK: i32 = 0i32;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE: i32 = 3i32;
    pub const CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN: i32 = 1i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED: i32 = 206i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP: i32 = 204i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER: i32 = 201i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE: i32 = 0i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH: i32 = 208i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED: i32 = 205i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP: i32 = 203i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR: i32 = 202i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT: i32 = 207i32;
    pub const CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN: i32 = 200i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING: i32 = 3i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION: i32 = 2i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE: i32 = 1i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE: i32 = 0i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY: i32 = 5i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE: i32 = 4i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB: i32 = 901i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE: i32 = 906i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK: i32 = 904i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE: i32 = 903i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE: i32 = 0i32;
    pub const CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN: i32 = 999i32;
    pub const CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE: i32 = 0i32;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID: i32 = 902i32;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL: i32 = 905i32;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE: i32 = 0i32;
    pub const CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN: i32 = 999i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: i32 = 6i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: i32 = 2i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: i32 = 8i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: i32 = 0i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: i32 = 5i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: i32 = 7i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: i32 = 2i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: i32 = 0i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: i32 = 6i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: i32 = 2i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: i32 = 5i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: i32 = 7i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: i32 = 0i32;
    pub const CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: i32 = 8i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: i32 = 7i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: i32 = 8i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: i32 = 3i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: i32 = 5i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: i32 = 1i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: i32 = 4i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: i32 = 6i32;
    pub const CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: i32 = 2i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD: i32 = 0i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW: i32 = 0i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP: i32 = 12i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE: i32 = 1i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST: i32 = 6i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER: i32 = 3i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE: i32 = 2i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL: i32 = 3i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST: i32 = 5i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP: i32 = 4i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE: i32 = 10i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY: i32 = 0i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS: i32 = 8i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE: i32 = 2i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST: i32 = 7i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING: i32 = 9i32;
    pub const CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST: i32 = 11i32;
}

const OFFICIAL_RECORD_CHUNKS: &[&str] = &[
    ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointJog,control_msgs/msg/JointTolerance,diagnostic_msgs/msg/DiagnosticArray,diagnostic_msgs/msg/DiagnosticStatus,diagnostic_msgs/msg/KeyValue,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/PolygonStamped,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/PoseWithCovarianceStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/TwistWithCovarianceStamped,geometry_msgs/msg/Vector3,hello_robot_serial/msg/UsbFrame,nav2_msgs/action/ComputePathToPose_Feedback,nav2_msgs/action/ComputePathToPose_FeedbackMessage,nav2_msgs/action/ComputePathToPose_GetResult_Request,nav2_msgs/action/ComputePathToPose_GetResult_Response,nav2_msgs/action/ComputePathToPose_Goal,nav2_msgs/action/ComputePathToPose_Result,nav2_msgs/action/ComputePathToPose_SendGoal_Request,nav2_msgs/action/ComputePathToPose_SendGoal_Response,",
    ",nav2_msgs/action/DockRobot_Feedback,nav2_msgs/action/DockRobot_FeedbackMessage,nav2_msgs/action/DockRobot_GetResult_Request,nav2_msgs/action/DockRobot_GetResult_Response,nav2_msgs/action/DockRobot_Goal,nav2_msgs/action/DockRobot_Result,nav2_msgs/action/DockRobot_SendGoal_Request,nav2_msgs/action/DockRobot_SendGoal_Response,nav2_msgs/action/NavigateToPose_Feedback,nav2_msgs/action/NavigateToPose_FeedbackMessage,nav2_msgs/action/NavigateToPose_GetResult_Request,nav2_msgs/action/NavigateToPose_GetResult_Response,nav2_msgs/action/NavigateToPose_Goal,nav2_msgs/action/NavigateToPose_Result,nav2_msgs/action/NavigateToPose_SendGoal_Request,nav2_msgs/action/NavigateToPose_SendGoal_Response,nav2_msgs/action/UndockRobot_Feedback,nav2_msgs/action/UndockRobot_FeedbackMessage,nav2_msgs/action/UndockRobot_GetResult_Request,nav2_msgs/action/UndockRobot_GetResult_Response,nav2_msgs/action/UndockRobot_Goal,nav2_msgs/action/UndockRobot_Result,nav2_msgs/action/UndockRobot_SendGoal_Request,nav2_msgs/action/UndockRobot_SendGoal_Response,nav2_msgs/srv/ReloadDockDatabase_Request,nav2_msgs/srv/ReloadDockDatabase_Response,nav_msgs/msg/Odometry,nav_msgs/msg/Path,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/GetParameters_Request,rcl_interfaces/srv/GetParameters_Response,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,rosgraph_msgs/msg/Clock,sensor_msgs/msg/BatteryState,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/CompressedImage,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/Joy,sensor_msgs/msg/LaserScan,sensor_msgs/msg/MagneticField,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Bool,",
    ",std_msgs/msg/ColorRGBA,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,vision_msgs/msg/BoundingBox3D,vision_msgs/msg/Detection3D,vision_msgs/msg/Detection3DArray,vision_msgs/msg/ObjectHypothesis,vision_msgs/msg/ObjectHypothesisWithPose,visualization_msgs/msg/Marker,visualization_msgs/msg/MarkerArray,visualization_msgs/msg/MeshFile,visualization_msgs/msg/UVCoordinate,",
];
const ROUTE_CHUNKS: &[&str] = &[
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
];
const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[
    ",/aruco/axes,/aruco/marker_array,/aruco/point_cloud2,/aruco/wrist_inside,/aruco/wrist_top,/backup/_action/feedback,",
];
const COMMAND_ROUTE_CHUNKS: &[&str] = &[
    ",/body/agent/query,/body/core/query,/body/motion/query,/body/simulation/query,/body/behavior/query,/body/agent/execute,/body/core/execute,/body/motion/execute,/body/simulation/execute,/body/behavior/execute,",
];

fn chunk_contains(chunks: &[&str], name: &str) -> bool {
    let nb = name.as_bytes();
    if nb.is_empty() || nb.contains(&b',') { return false; }
    for &chunk in chunks {
        let cb = chunk.as_bytes();
        if cb.len() < nb.len() + 2 { continue; }
        let limit = cb.len() - nb.len() - 1;
        let mut pos = 0usize;
        while pos < limit {
            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };
            let idx = pos + rel;
            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {
                return true;
            }
            pos = idx + 1;
        }
    }
    false
}

pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }
pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }
pub fn route_role(endpoint: &str) -> Option<&'static str> {
    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }
    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }
    None
}
pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {
    if total_len == 0 || page_cap == 0 { return 0; }
    let cap = page_cap as u64;
    (total_len - 1) / cap + 1
}

pub fn rt_op_name(type_id: u32) -> Option<&'static str> {
    let _ = type_id; None
}

/// AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].
#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct AgpPage<'a> {
    pub flags: u32,
    pub total_len: u64,
    pub page_offset: u32,
    pub page_len: u32,
    pub payload: &'a [u8],
}

impl<'a> AgpPage<'a> {
    pub const HEADER_LEN: usize = 24;
    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];

    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let plen_u64 = payload.len() as u64;
        if plen_u64 > (u32::MAX as u64) { return None; }
        let end = (page_offset as u64).checked_add(plen_u64)?;
        if end > total_len { return None; }
        let need = 24usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[0..4].copy_from_slice(&Self::MAGIC);
        out[4..8].copy_from_slice(&flags.to_le_bytes());
        out[8..16].copy_from_slice(&total_len.to_le_bytes());
        out[16..20].copy_from_slice(&page_offset.to_le_bytes());
        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());
        out[24..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode(frame: &'a [u8]) -> Option<Self> {
        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }
        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);
        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);
        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);
        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);
        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }
        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }
        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })
    }
}

pub mod raw {
    //! Raw Wasm host imports for module `uwvm_ros_v2.platform_extension.hello_robot.v1`.
    #[link(wasm_import_module = "uwvm_ros_v2.platform_extension.hello_robot.v1")]
    extern "C" {
        pub fn version() -> u32;
        pub fn profile() -> u32;
        #[link_name = "wire.decode"]
        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "wire.encode"]
        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;
        #[link_name = "feedback.submit"]
        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "feedback.take"]
        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.submit"]
        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
        #[link_name = "command.result"]
        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;
    }
}

/// Canonical sample wire frame for offline verification.
pub const SAMPLE_FRAME: [u8; 34] = [
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41, 0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
];

#[derive(Debug, Copy, Clone, PartialEq)]
pub struct ObservationRecord {
    wire: [u8; 34],
    positions: [usize; 5],
    wire_len: usize,
    pub ax: f32,
    pub az: f32,
    pub a0: i16,
    pub single_tap_count: u32,
    pub timestamp: u32,
}

impl ObservationRecord {
    pub const SAMPLE_LEN: usize = 34;

    pub const fn sample() -> Self {
        Self {
            wire: [0; 34], wire_len: 0, positions: [0; 5],
            ax: 0.5f32,
            az: 9.5f32,
            a0: -120i16,
            single_tap_count: 513u32,
            timestamp: 305419896u32,
        }
    }

    pub fn decode(data: &[u8]) -> Option<Self> {
        const REQS: [(usize, usize); 5] = [
            (0, 0),
            (2, 0),
            (3, 0),
            (8, 0),
            (10, 0),
        ];
        let mut bits = [0u64; 5];
        let mut positions = [0usize; 5];
        let mut wire = [0u8; 34];
        wire.get_mut(..data.len())?.copy_from_slice(data);
        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }
        Some(Self {
            wire, positions, wire_len: data.len(),
            ax: f32::from_bits(bits[0] as u32),
            az: f32::from_bits(bits[1] as u32),
            a0: bits[2] as i16,
            single_tap_count: bits[3] as u32,
            timestamp: bits[4] as u32,
        })
    }

    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };
        out.get_mut(..frame.len())?.copy_from_slice(frame);
        let at0 = if self.wire_len == 0 { 0 } else { self.positions[0] };
        out[at0..at0 + 4].copy_from_slice(&self.ax.to_le_bytes());
        let at1 = if self.wire_len == 0 { 8 } else { self.positions[1] };
        out[at1..at1 + 4].copy_from_slice(&self.az.to_le_bytes());
        let at2 = if self.wire_len == 0 { 12 } else { self.positions[2] };
        out[at2..at2 + 2].copy_from_slice(&self.a0.to_le_bytes());
        let at3 = if self.wire_len == 0 { 18 } else { self.positions[3] };
        out[at3..at3 + 4].copy_from_slice(&self.single_tap_count.to_le_bytes());
        let at4 = if self.wire_len == 0 { 26 } else { self.positions[4] };
        out[at4..at4 + 4].copy_from_slice(&self.timestamp.to_le_bytes());
        Some(frame.len())
    }
}

pub struct DriverEnvelope;

impl DriverEnvelope {
    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {
        let need = 8usize.checked_add(payload.len())?;
        if out.len() < need { return None; }
        out[..8].copy_from_slice(&sequence.to_le_bytes());
        out[8..need].copy_from_slice(payload);
        Some(need)
    }

    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {
        if frame.len() < 8 { return None; }
        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);
        Some((seq, &frame[8..]))
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct IoResult {
    pub status: u32,
    pub written: usize,
}

#[derive(Debug, Copy, Clone)]
pub struct RobotClient {
    pub memory_index: u32,
    pub capability: u64,
}

impl RobotClient {
    pub const fn new(memory_index: u32, capability: u64) -> Self {
        Self { memory_index, capability }
    }

    pub fn version(&self) -> u32 {
        unsafe { raw::version() }
    }

    pub fn profile(&self) -> u32 {
        unsafe { raw::profile() }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn encode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::encode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn decode_wire_at(&self, selector: u64, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::decode(selector, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn feedback_take_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::feedback_take(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_submit_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_submit(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    /// Use full addresses in this client's selected module memory.
    ///
    /// # Safety
    /// Keep the ranges live, non-overlapping and synchronized for the call.
    pub unsafe fn command_result_at(&self, src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {
        unsafe { raw::command_result(self.capability, self.memory_index, src, size, dst, capacity, written) }
    }

    #[inline(always)]
    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {
        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };
        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };
        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)
    }

    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);
        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };
        if self.memory_index != 0 { return Err(22); }
        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        if st == 0 { Ok(written as usize) } else { Err(st) }
    }

    pub fn feedback_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn feedback_take_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::feedback_take(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn feedback_take(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.feedback_take_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_submit_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_submit(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_submit(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_submit_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn command_result_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {
        let mut dummy = [0u8; 1];
        let mut written: u64 = 0;
        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);
        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }
        let st = unsafe { raw::command_result(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };
        IoResult { status: st, written: written as usize }
    }

    pub fn command_result(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.command_result_io(req, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.command_submit_io(&env[..n], dst)
    }

    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {
        let mut env = [0u8; 520];
        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };
        self.feedback_submit_io(&env[..n], dst)
    }

    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_command_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.submit_feedback_seq_io(seq, payload, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }

    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {
        let mut raw = [0u8; 34];
        let n = rec.encode(&mut raw).ok_or(22u32)?;
        self.encode_wire(type_id, big_endian, &raw[..n], dst)
    }

    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {
        ObservationRecord::decode(data)
    }

    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {
        rec.encode(out)
    }
}

pub const DOMAIN_DOF: usize = 5;
pub const DOMAIN_CONTROL_HZ: u32 = 100u32;
pub const STRETCH_RUNSTOP_OFF: i32 = 0;
pub const STRETCH_RUNSTOP_ON: i32 = 1;
pub const STRETCH_MODE_POSITION: i32 = 1;
pub const STRETCH_MODE_NAVIGATION: i32 = 2;
pub const STRETCH_MODE_TRAJECTORY: i32 = 3;
pub const STRETCH_HOMED_TRUE: i32 = 1;
pub const STRETCH_GRIPPER_CLOSE: i32 = 0;
pub const STRETCH_GRIPPER_OPEN: i32 = 1;

#[inline]
fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {
    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])
}
#[inline]
fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {
    b[off..off + 4].copy_from_slice(&v.to_le_bytes());
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct StretchRunstopModeCmd {
    pub ctrl_mode_code: i32,
    pub runstop_engage_bit: i32,
    pub home_lift_arm_bit: i32,
    pub wacc_safety_flag: i32,
    pub watchdog_ms: i32,
}
impl StretchRunstopModeCmd {
    pub const MAGIC: i32 = 1464995585;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            ctrl_mode_code: 1,
            runstop_engage_bit: 0,
            home_lift_arm_bit: 1,
            wacc_safety_flag: 1,
            watchdog_ms: 200,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            ctrl_mode_code: 32,
            runstop_engage_bit: 0,
            home_lift_arm_bit: 1,
            wacc_safety_flag: 1,
            watchdog_ms: 200,
        }
    }
    pub fn validate(&self) -> bool {
        if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 4 { return false; }
        if self.runstop_engage_bit < 0 || self.runstop_engage_bit > 1 { return false; }
        if self.home_lift_arm_bit < 0 || self.home_lift_arm_bit > 1 { return false; }
        if self.wacc_safety_flag < 0 || self.wacc_safety_flag > 1 { return false; }
        if self.watchdog_ms < 20 || self.watchdog_ms > 5000 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.ctrl_mode_code);
        wros_write_i32_le(out, 8, self.runstop_engage_bit);
        wros_write_i32_le(out, 12, self.home_lift_arm_bit);
        wros_write_i32_le(out, 16, self.wacc_safety_flag);
        wros_write_i32_le(out, 20, self.watchdog_ms);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            ctrl_mode_code: wros_read_i32_le(data, 4),
            runstop_engage_bit: wros_read_i32_le(data, 8),
            home_lift_arm_bit: wros_read_i32_le(data, 12),
            wacc_safety_flag: wros_read_i32_le(data, 16),
            watchdog_ms: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct StretchMobileArmCmd {
    pub axis_group_code: i32,
    pub base_vx_mm_s: i32,
    pub lift_pos_mm: i32,
    pub arm_ext_mm: i32,
    pub base_wz_mrad_s: i32,
}
impl StretchMobileArmCmd {
    pub const MAGIC: i32 = 1464995586;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            axis_group_code: 1,
            base_vx_mm_s: 220,
            lift_pos_mm: 620,
            arm_ext_mm: 280,
            base_wz_mrad_s: 0,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            axis_group_code: 15,
            base_vx_mm_s: 220,
            lift_pos_mm: 620,
            arm_ext_mm: 280,
            base_wz_mrad_s: 0,
        }
    }
    pub fn validate(&self) -> bool {
        if self.axis_group_code < 0 || self.axis_group_code > 3 { return false; }
        if self.base_vx_mm_s < -600 || self.base_vx_mm_s > 600 { return false; }
        if self.lift_pos_mm < 0 || self.lift_pos_mm > 1100 { return false; }
        if self.arm_ext_mm < 0 || self.arm_ext_mm > 520 { return false; }
        if self.base_wz_mrad_s < -1500 || self.base_wz_mrad_s > 1500 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.axis_group_code);
        wros_write_i32_le(out, 8, self.base_vx_mm_s);
        wros_write_i32_le(out, 12, self.lift_pos_mm);
        wros_write_i32_le(out, 16, self.arm_ext_mm);
        wros_write_i32_le(out, 20, self.base_wz_mrad_s);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            axis_group_code: wros_read_i32_le(data, 4),
            base_vx_mm_s: wros_read_i32_le(data, 8),
            lift_pos_mm: wros_read_i32_le(data, 12),
            arm_ext_mm: wros_read_i32_le(data, 16),
            base_wz_mrad_s: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct StretchDexWristGripperCmd {
    pub wrist_yaw_mrad: i32,
    pub wrist_pitch_mrad: i32,
    pub gripper_pct: i32,
    pub head_pan_mrad: i32,
    pub head_tilt_mrad: i32,
}
impl StretchDexWristGripperCmd {
    pub const MAGIC: i32 = 1464995587;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            wrist_yaw_mrad: 120,
            wrist_pitch_mrad: -250,
            gripper_pct: 50,
            head_pan_mrad: 0,
            head_tilt_mrad: -400,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            wrist_yaw_mrad: 9000,
            wrist_pitch_mrad: -250,
            gripper_pct: 50,
            head_pan_mrad: 0,
            head_tilt_mrad: -400,
        }
    }
    pub fn validate(&self) -> bool {
        if self.wrist_yaw_mrad < -1750 || self.wrist_yaw_mrad > 3900 { return false; }
        if self.wrist_pitch_mrad < -1570 || self.wrist_pitch_mrad > 560 { return false; }
        if self.gripper_pct < -100 || self.gripper_pct > 100 { return false; }
        if self.head_pan_mrad < -3800 || self.head_pan_mrad > 1600 { return false; }
        if self.head_tilt_mrad < -1600 || self.head_tilt_mrad > 450 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.wrist_yaw_mrad);
        wros_write_i32_le(out, 8, self.wrist_pitch_mrad);
        wros_write_i32_le(out, 12, self.gripper_pct);
        wros_write_i32_le(out, 16, self.head_pan_mrad);
        wros_write_i32_le(out, 20, self.head_tilt_mrad);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            wrist_yaw_mrad: wros_read_i32_le(data, 4),
            wrist_pitch_mrad: wros_read_i32_le(data, 8),
            gripper_pct: wros_read_i32_le(data, 12),
            head_pan_mrad: wros_read_i32_le(data, 16),
            head_tilt_mrad: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct StretchRobotTelemetry {
    pub runstop_active_bit: i32,
    pub homed_ready_bit: i32,
    pub pack_voltage_mv: i32,
    pub lift_meas_mm: i32,
    pub arm_meas_mm: i32,
}
impl StretchRobotTelemetry {
    pub const MAGIC: i32 = 1464995588;
    pub const WIRE_BYTES: usize = 24;
    pub const fn sample() -> Self {
        Self {
            runstop_active_bit: 0,
            homed_ready_bit: 1,
            pack_voltage_mv: 12800,
            lift_meas_mm: 618,
            arm_meas_mm: 279,
        }
    }
    pub const fn invalid_sample() -> Self {
        Self {
            runstop_active_bit: 8,
            homed_ready_bit: 1,
            pack_voltage_mv: 12800,
            lift_meas_mm: 618,
            arm_meas_mm: 279,
        }
    }
    pub fn validate(&self) -> bool {
        if self.runstop_active_bit < 0 || self.runstop_active_bit > 1 { return false; }
        if self.homed_ready_bit < 0 || self.homed_ready_bit > 1 { return false; }
        if self.pack_voltage_mv < 10500 || self.pack_voltage_mv > 14600 { return false; }
        if self.lift_meas_mm < 0 || self.lift_meas_mm > 1100 { return false; }
        if self.arm_meas_mm < 0 || self.arm_meas_mm > 520 { return false; }
        true
    }
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {
        if out.len() < 24 || !self.validate() { return None; }
        wros_write_i32_le(out, 0, Self::MAGIC);
        wros_write_i32_le(out, 4, self.runstop_active_bit);
        wros_write_i32_le(out, 8, self.homed_ready_bit);
        wros_write_i32_le(out, 12, self.pack_voltage_mv);
        wros_write_i32_le(out, 16, self.lift_meas_mm);
        wros_write_i32_le(out, 20, self.arm_meas_mm);
        Some(24)
    }
    pub fn decode(data: &[u8]) -> Option<Self> {
        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }
        let rec = Self {
            runstop_active_bit: wros_read_i32_le(data, 4),
            homed_ready_bit: wros_read_i32_le(data, 8),
            pack_voltage_mv: wros_read_i32_le(data, 12),
            lift_meas_mm: wros_read_i32_le(data, 16),
            arm_meas_mm: wros_read_i32_le(data, 20),
        };
        if rec.validate() { Some(rec) } else { None }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct StretchHomingModeClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl StretchHomingModeClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn home_and_set_runstop_io(&mut self, cmd: &StretchRunstopModeCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn home_and_set_runstop(&mut self, cmd: &StretchRunstopModeCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.home_and_set_runstop_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct StretchBaseLiftArmClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl StretchBaseLiftArmClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn move_base_lift_and_arm_io(&mut self, cmd: &StretchMobileArmCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn move_base_lift_and_arm(&mut self, cmd: &StretchMobileArmCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.move_base_lift_and_arm_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct StretchWristGripperHeadClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl StretchWristGripperHeadClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn set_dex_wrist_and_gripper_io(&mut self, cmd: &StretchDexWristGripperCmd, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_command_seq_io(seq, &wire, dst)
    }
    pub fn set_dex_wrist_and_gripper(&mut self, cmd: &StretchDexWristGripperCmd, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.set_dex_wrist_and_gripper_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

#[derive(Debug, Copy, Clone)]
pub struct StretchTelemetryClient {
    pub client: RobotClient,
    pub next_seq: u64,
}
impl StretchTelemetryClient {
    pub const fn new(client: RobotClient) -> Self {
        Self { client, next_seq: 1 }
    }
    pub fn unpack_wacc_status_io(&mut self, cmd: &StretchRobotTelemetry, dst: &mut [u8]) -> IoResult {
        let mut wire = [0u8; 24];
        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }
        let seq = self.next_seq;
        self.next_seq += 1;
        self.client.submit_feedback_seq_io(seq, &wire, dst)
    }
    pub fn unpack_wacc_status(&mut self, cmd: &StretchRobotTelemetry, dst: &mut [u8]) -> Result<usize, u32> {
        let r = self.unpack_wacc_status_io(cmd, dst);
        if r.status == 0 { Ok(r.written) } else { Err(r.status) }
    }
}

const NATIVE_METHOD_CHUNKS: &[&str] = &[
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
];
const NATIVE_GROUP_CHUNKS: &[&str] = &[
    ",vendor_native,",
];
pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }
pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }
pub const NATIVE_GROUP_COUNT: usize = 1;
pub const MUJOCO_SUBMIT_BYTES: usize = 288;
pub const MUJOCO_RESULT_BYTES: usize = 40;
pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = 13;
pub const MUJOCO_MODEL: &str = "scene.xml";
pub const MUJOCO_JOINT: &str = "joint_head_pan";
pub const MUJOCO_ACTUATOR: &str = "head_pan";
pub const MUJOCO_ACTUATION: &str = "actuator";
pub const MUJOCO_NQ: usize = 31;
pub const MUJOCO_NV: usize = 29;
pub const MUJOCO_NU: usize = 8;
pub const MUJOCO_DIRECT_STEPS: u32 = 128;
pub const MUJOCO_DIRECT_POS_URAD: i64 = -7162;

static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [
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

#[inline]
pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {
    angle_mrad >= -1000 && angle_mrad <= 1000
}

#[inline]
pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {
    let diff = (target_mrad as i64) - (qpos_mrad as i64);
    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);
    let q = num / 1000i64;
    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }
}

pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {
    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }
    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);
    out[0..8].copy_from_slice(&seq.to_le_bytes());
    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());
    out[32..40].copy_from_slice(&seq.to_le_bytes());
    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();
    out[256..264].copy_from_slice(&abits.to_le_bytes());
    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());
    Some(288)
}

#[derive(Debug, Copy, Clone, PartialEq, Eq)]
pub struct MujocoDriverResult {
    pub remote_status: u64,
    pub body_len: u64,
    pub echoed_seq: u64,
}

pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {
    if frame.len() < 24 { return None; }
    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);
    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);
    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);
    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })
}
