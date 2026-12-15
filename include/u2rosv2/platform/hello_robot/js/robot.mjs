/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for hello_robot. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1";
export const DEFAULT_VERSION = 512;
export const DEFAULT_PROFILE_ID = 2260725097;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 175;
export const WIRE_TYPE_COUNT = 120;
export const OFFICIAL_RECORD_COUNT = 120;
export const OFFICIAL_CONSTANT_COUNT = 103;
export const ROUTE_COUNT = 9280;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 416;
export const COMMAND_ROUTE_COUNT = 8864;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 168;

export const Profiles = Object.freeze({
    PROFILE_AI_CLIENT_0_3_3: 2405034601,
    PROFILE_BODY4_2026_10_21: 2835648073,
    PROFILE_BODY4_2026_10_21_2: 3616106549,
    PROFILE_BODY4_2026_11_2: 3286626025,
    PROFILE_BODY4_2026_5_12: 3379923799,
    PROFILE_BODY4_2026_5_14: 3346368561,
    PROFILE_BODY4_2026_5_27: 3027740895,
    PROFILE_BODY4_2026_6_25: 2380396578,
    PROFILE_BODY4_2026_7_2: 1167398460,
    PROFILE_BODY4_2026_7_3: 1184176079,
    PROFILE_BODY4_2026_7_31: 448054490,
    PROFILE_BODY4_2026_7_31_2: 3991481450,
    PROFILE_BODY4_2026_7_6: 1100287984,
    PROFILE_BODY4_2026_7_8: 1335174650,
    PROFILE_BODY4_2026_8_21: 3828412948,
    PROFILE_BODY4_2026_9_11: 1713631142,
    PROFILE_BODY4_2026_9_4: 3448911468,
    PROFILE_BODY_0_0_10: 1124504142,
    PROFILE_BODY_0_0_11: 1141281761,
    PROFILE_BODY_0_0_12: 1090948904,
    PROFILE_BODY_0_0_13: 1107726523,
    PROFILE_BODY_0_0_14: 1191614618,
    PROFILE_BODY_0_0_15: 1208392237,
    PROFILE_BODY_0_0_16: 1158059380,
    PROFILE_BODY_0_0_17: 1174836999,
    PROFILE_BODY_0_0_18: 990283190,
    PROFILE_BODY_0_0_19: 1007060809,
    PROFILE_BODY_0_0_20: 3171123397,
    PROFILE_BODY_0_0_21: 3154345778,
    PROFILE_BODY_0_0_22: 3137568159,
    PROFILE_BODY_0_0_23: 3120790540,
    PROFILE_BODY_0_0_24: 3104012921,
    PROFILE_BODY_0_0_25: 3087235302,
    PROFILE_BODY_0_0_26: 3070457683,
    PROFILE_BODY_0_0_4: 2657044561,
    PROFILE_BODY_0_0_5: 2640266942,
    PROFILE_BODY_0_0_7: 2606711704,
    PROFILE_BODY_0_0_8: 2589934085,
    PROFILE_BODY_0_0_9: 2573156466,
    PROFILE_BODY_0_1_0: 2598640918,
    PROFILE_BODY_0_1_1: 2615418537,
    PROFILE_BODY_0_1_10: 18623195,
    PROFILE_BODY_0_1_11: 1845576,
    PROFILE_BODY_0_1_11_DEV0: 1017200027,
    PROFILE_BODY_0_1_12: 52178433,
    PROFILE_BODY_0_1_12_DEV0: 357549532,
    PROFILE_BODY_0_1_12_DEV1: 374327151,
    PROFILE_BODY_0_1_12_DEV2: 391104770,
    PROFILE_BODY_0_1_12_DEV3: 407882389,
    PROFILE_BODY_0_1_12_DEV4: 290439056,
    PROFILE_BODY_0_1_12_DEV5: 307216675,
    PROFILE_BODY_0_1_12_DEV6: 323994294,
    PROFILE_BODY_0_1_13: 35400814,
    PROFILE_BODY_0_1_13_DEV0: 2147842357,
    PROFILE_BODY_0_1_14: 85733671,
    PROFILE_BODY_0_1_15: 68956052,
    PROFILE_BODY_0_1_16: 119288909,
    PROFILE_BODY_0_1_17: 102511290,
    PROFILE_BODY_0_1_18: 4179369539,
    PROFILE_BODY_0_1_19: 4162591920,
    PROFILE_BODY_0_1_2: 2565085680,
    PROFILE_BODY_0_1_20: 1863616832,
    PROFILE_BODY_0_1_21: 1880394451,
    PROFILE_BODY_0_1_22: 1897172070,
    PROFILE_BODY_0_1_3: 2581863299,
    PROFILE_BODY_0_1_4: 2665751394,
    PROFILE_BODY_0_1_4_DEV0: 2864685761,
    PROFILE_BODY_0_1_5_DEV0: 1204040616,
    PROFILE_BODY_0_1_5_DEV1: 1220818235,
    PROFILE_BODY_0_1_6: 2632196156,
    PROFILE_BODY_0_1_7: 2648973775,
    PROFILE_BODY_0_1_8: 2732861870,
    PROFILE_BODY_0_1_9: 2749639489,
    PROFILE_BODY_0_2_0: 4156572231,
    PROFILE_BODY_0_2_1: 4139794612,
    PROFILE_BODY_0_2_2: 4190127469,
    PROFILE_BODY_0_3_0: 4046623584,
    PROFILE_BODY_0_3_1: 4063401203,
    PROFILE_BODY_0_3_2: 4080178822,
    PROFILE_BODY_0_3_3: 4096956441,
    PROFILE_BODY_0_3_4: 4113734060,
    PROFILE_BODY_0_3_5_DEV0: 2129521270,
    PROFILE_BODY_0_3_5_DEV1: 2146298889,
    PROFILE_BODY_0_3_5_DEV2: 2095966032,
    PROFILE_BODY_0_4_0_DEV0: 3325210828,
    PROFILE_BODY_0_4_1_DEV0: 3591179813,
    PROFILE_BODY_0_4_10: 451711434,
    PROFILE_BODY_0_4_11: 468489053,
    PROFILE_BODY_0_4_12: 418156196,
    PROFILE_BODY_0_4_13: 434933815,
    PROFILE_BODY_0_4_14: 384600958,
    PROFILE_BODY_0_4_15: 401378577,
    PROFILE_BODY_0_4_16: 351045720,
    PROFILE_BODY_0_4_17: 367823339,
    PROFILE_BODY_0_4_18: 317490482,
    PROFILE_BODY_0_4_19: 334268101,
    PROFILE_BODY_0_4_2_DEV0: 3842198554,
    PROFILE_BODY_0_4_20: 350898625,
    PROFILE_BODY_0_4_21: 334121006,
    PROFILE_BODY_0_4_22: 317343387,
    PROFILE_BODY_0_4_23: 300565768,
    PROFILE_BODY_0_4_24: 418009101,
    PROFILE_BODY_0_4_25: 401231482,
    PROFILE_BODY_0_4_26: 384453863,
    PROFILE_BODY_0_4_27: 367676244,
    PROFILE_BODY_0_4_28: 216677673,
    PROFILE_BODY_0_4_29: 199900054,
    PROFILE_BODY_0_4_3_DEV0: 4230998091,
    PROFILE_BODY_0_4_30: 250085816,
    PROFILE_BODY_0_4_31: 266863435,
    PROFILE_BODY_0_4_32: 283641054,
    PROFILE_BODY_0_4_33: 300418673,
    PROFILE_BODY_0_4_4_DEV0: 3353352464,
    PROFILE_BODY_0_4_5_DEV0: 3112599145,
    PROFILE_BODY_0_4_6_DEV0: 2921933998,
    PROFILE_BODY_0_4_7_DEV0: 3576216207,
    PROFILE_BODY_0_4_8: 3322798713,
    PROFILE_BODY_0_4_9: 3306021094,
    PROFILE_BODY_0_5_0_DEV0: 1120732105,
    PROFILE_BODY_0_5_1: 1748077501,
    PROFILE_BODY_0_5_1_DEV0: 2766586864,
    PROFILE_BODY_0_5_2: 1697744644,
    PROFILE_BODY_0_5_3: 1714522263,
    PROFILE_BODY_0_5_4: 1664189406,
    PROFILE_BODY_0_5_5: 1680967025,
    PROFILE_BODY_0_5_6: 1630634168,
    PROFILE_BODY_0_5_7: 1647411787,
    PROFILE_BODY_0_6_0: 589246683,
    PROFILE_BODY_0_6_1: 572469064,
    PROFILE_BODY_0_6_2: 622801921,
    PROFILE_BODY_0_6_3: 606024302,
    PROFILE_BODY_0_6_4: 656357159,
    PROFILE_BODY_0_6_5: 639579540,
    PROFILE_BODY_0_6_6: 689912397,
    PROFILE_BODY_0_6_7: 673134778,
    PROFILE_BODY_0_6_8: 455025731,
    PROFILE_BODY_0_7_0: 3158494196,
    PROFILE_BODY_0_7_1: 3175271815,
    PROFILE_BODY_0_7_10: 2804537109,
    PROFILE_BODY_0_7_11: 2787759490,
    PROFILE_BODY_0_7_12: 2770981871,
    PROFILE_BODY_0_7_13: 2754204252,
    PROFILE_BODY_0_7_14: 2737426633,
    PROFILE_BODY_0_7_15: 2720649014,
    PROFILE_BODY_0_7_16: 2703871395,
    PROFILE_BODY_0_7_17: 2687093776,
    PROFILE_BODY_0_7_18: 2938758061,
    PROFILE_BODY_0_7_19: 2921980442,
    PROFILE_BODY_0_7_2: 3192049434,
    PROFILE_BODY_0_7_20: 2905349918,
    PROFILE_BODY_0_7_21: 2922127537,
    PROFILE_BODY_0_7_22: 2871794680,
    PROFILE_BODY_0_7_23: 2888572299,
    PROFILE_BODY_0_7_24: 2972460394,
    PROFILE_BODY_0_7_25: 2989238013,
    PROFILE_BODY_0_7_26: 2938905156,
    PROFILE_BODY_0_7_27: 2955682775,
    PROFILE_BODY_0_7_28: 2771128966,
    PROFILE_BODY_0_7_29: 2787906585,
    PROFILE_BODY_0_7_3: 3208827053,
    PROFILE_BODY_0_7_30: 3006162727,
    PROFILE_BODY_0_7_31: 2989385108,
    PROFILE_BODY_0_7_4: 3091383720,
    PROFILE_BODY_0_7_6: 3124938958,
    PROFILE_BODY_0_7_8: 3024273244,
    PROFILE_BODY_0_7_9: 3041050863,
    PROFILE_GALACTIC_0_2_0: 505087531,
    PROFILE_HUMBLE_0_2_0: 1301925768,
    PROFILE_JAZZY_0_2_0: 1300537497,
    PROFILE_MELODIC_0_2_0: 3307980152,
    PROFILE_MUJOCO4_2026_5_7: 2662064110,
    PROFILE_MUJOCO_0_5_0: 974232077,
    PROFILE_NOETIC_0_2_0: 1046466333,
    PROFILE_ROS1_MASTER_0_2_0: 555792169,
    PROFILE_STRETCH4_JAZZY_0_2_0: 2260725097,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED: 27731427,
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE: 92045115,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE: 209019002,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST: 216336934,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE: 232456162,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE: 261969784,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY: 265191608,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED: 379056723,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED: 400168000,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST: 410791881,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT: 452671656,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE: 497220313,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT: 513572668,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK: 578427945,
    WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME: 602331535,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST: 876846328,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER: 1039484123,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL: 1176471202,
    WIRE_TYPE_STD_MSGS_MSG_STRING: 1195749121,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE: 1208276023,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS: 1229241973,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST: 1229721565,
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO: 1264000006,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY: 1303890382,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK: 1364176134,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE: 1398552394,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT: 1460987083,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK: 1500781242,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2: 1505041768,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY: 1509570000,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE: 1526209352,
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE: 1529606835,
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST: 1542098331,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST: 1546736695,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED: 1549077947,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: 1666071670,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU: 1719955074,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE: 1731710282,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG: 1735752628,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL: 1756420151,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE: 1872740098,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST: 1884041620,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY: 1939916691,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE: 1958916600,
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST: 1969367320,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE: 1998823941,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION: 2007778622,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST: 2017688258,
    WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK: 2032789587,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL: 2126304205,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE: 2162908813,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE: 2224074000,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE: 2242827201,
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST: 2356305858,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE: 2382950438,
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST: 2385052046,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE: 2430634955,
    WIRE_TYPE_NAV_MSGS_MSG_PATH: 2465935183,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST: 2503681276,
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE: 2519221657,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE: 2644063790,
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY: 2649450038,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK: 2704869635,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED: 2848275800,
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE: 2849356969,
    WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD: 2879021989,
    WIRE_TYPE_STD_MSGS_MSG_BOOL: 2889004680,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE: 2973667971,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_STD_MSGS_MSG_COLORRGBA: 3005912773,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER: 3050940005,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT: 3073711352,
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE: 3082561106,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOY: 3130898549,
    WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN: 3257335253,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST: 3284668379,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE: 3386635648,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT: 3461040661,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL: 3482099582,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE: 3505427558,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD: 3512663715,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: 3525738587,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D: 3577842101,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE: 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE: 3724410228,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS: 3740891698,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED: 3741478445,
    WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D: 3945943615,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT: 4056475851,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE: 4084602068,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST: 4123542794,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: 3,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR: 2,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK: 0,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE: 3,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN: 1,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED: 206,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP: 204,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER: 201,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE: 0,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH: 208,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED: 205,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP: 203,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR: 202,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT: 207,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN: 200,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING: 3,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION: 2,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE: 1,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE: 0,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY: 5,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE: 4,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB: 901,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID: 902,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE: 906,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL: 905,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK: 904,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE: 903,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE: 0,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN: 999,
    CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE: 0,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID: 902,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL: 905,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE: 0,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN: 999,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD: 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE: 8,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE: 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE: 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE: 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN: 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION: 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO: 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD: 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH: 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY: 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN: 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA: 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32: 7,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64: 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16: 3,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32: 5,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8: 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16: 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32: 6,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8: 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD: 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW: 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP: 12,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE: 1,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST: 6,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER: 3,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE: 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL: 3,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST: 5,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP: 4,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE: 10,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY: 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS: 8,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE: 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST: 7,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING: 9,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST: 11,
});

export const OFFICIAL_RECORDS = Object.freeze([
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
    "control_msgs/msg/JointJog", "control_msgs/msg/JointTolerance", "diagnostic_msgs/msg/DiagnosticArray", "diagnostic_msgs/msg/DiagnosticStatus",
    "diagnostic_msgs/msg/KeyValue", "geometry_msgs/msg/Point", "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon",
    "geometry_msgs/msg/PolygonStamped", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/PoseWithCovarianceStamped", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped",
    "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/TwistWithCovarianceStamped",
    "geometry_msgs/msg/Vector3", "hello_robot_serial/msg/UsbFrame", "nav2_msgs/action/ComputePathToPose_Feedback", "nav2_msgs/action/ComputePathToPose_FeedbackMessage",
    "nav2_msgs/action/ComputePathToPose_GetResult_Request", "nav2_msgs/action/ComputePathToPose_GetResult_Response", "nav2_msgs/action/ComputePathToPose_Goal", "nav2_msgs/action/ComputePathToPose_Result",
    "nav2_msgs/action/ComputePathToPose_SendGoal_Request", "nav2_msgs/action/ComputePathToPose_SendGoal_Response", "nav2_msgs/action/DockRobot_Feedback", "nav2_msgs/action/DockRobot_FeedbackMessage",
    "nav2_msgs/action/DockRobot_GetResult_Request", "nav2_msgs/action/DockRobot_GetResult_Response", "nav2_msgs/action/DockRobot_Goal", "nav2_msgs/action/DockRobot_Result",
    "nav2_msgs/action/DockRobot_SendGoal_Request", "nav2_msgs/action/DockRobot_SendGoal_Response", "nav2_msgs/action/NavigateToPose_Feedback", "nav2_msgs/action/NavigateToPose_FeedbackMessage",
    "nav2_msgs/action/NavigateToPose_GetResult_Request", "nav2_msgs/action/NavigateToPose_GetResult_Response", "nav2_msgs/action/NavigateToPose_Goal", "nav2_msgs/action/NavigateToPose_Result",
    "nav2_msgs/action/NavigateToPose_SendGoal_Request", "nav2_msgs/action/NavigateToPose_SendGoal_Response", "nav2_msgs/action/UndockRobot_Feedback", "nav2_msgs/action/UndockRobot_FeedbackMessage",
    "nav2_msgs/action/UndockRobot_GetResult_Request", "nav2_msgs/action/UndockRobot_GetResult_Response", "nav2_msgs/action/UndockRobot_Goal", "nav2_msgs/action/UndockRobot_Result",
    "nav2_msgs/action/UndockRobot_SendGoal_Request", "nav2_msgs/action/UndockRobot_SendGoal_Response", "nav2_msgs/srv/ReloadDockDatabase_Request", "nav2_msgs/srv/ReloadDockDatabase_Response",
    "nav_msgs/msg/Odometry", "nav_msgs/msg/Path", "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue",
    "rcl_interfaces/msg/SetParametersResult", "rcl_interfaces/srv/GetParameters_Request", "rcl_interfaces/srv/GetParameters_Response", "rcl_interfaces/srv/SetParameters_Request",
    "rcl_interfaces/srv/SetParameters_Response", "rosgraph_msgs/msg/Clock", "sensor_msgs/msg/BatteryState", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/CompressedImage", "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Joy", "sensor_msgs/msg/LaserScan", "sensor_msgs/msg/MagneticField", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Bool", "std_msgs/msg/ColorRGBA",
    "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header", "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout",
    "std_msgs/msg/String", "std_srvs/srv/SetBool_Request", "std_srvs/srv/SetBool_Response", "std_srvs/srv/Trigger_Request",
    "std_srvs/srv/Trigger_Response", "tf2_msgs/msg/TFMessage", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
    "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID", "vision_msgs/msg/BoundingBox3D",
    "vision_msgs/msg/Detection3D", "vision_msgs/msg/Detection3DArray", "vision_msgs/msg/ObjectHypothesis", "vision_msgs/msg/ObjectHypothesisWithPose",
    "visualization_msgs/msg/Marker", "visualization_msgs/msg/MarkerArray", "visualization_msgs/msg/MeshFile", "visualization_msgs/msg/UVCoordinate"
]);
export const ROUTES = Object.freeze([
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
    "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
    "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/body/agent/query", "/body/core/query", "/body/motion/query", "/body/simulation/query",
    "/body/behavior/query", "/body/agent/execute", "/body/core/execute", "/body/motion/execute",
    "/body/simulation/execute", "/body/behavior/execute"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41, 0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00]);
const _OBS_REQS = [[0, 0], [2, 0], [3, 0], [8, 0], [10, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.ax = init.ax !== undefined ? init.ax : Math.fround(0.5);
        this.az = init.az !== undefined ? init.az : Math.fround(9.5);
        this.a0 = init.a0 !== undefined ? init.a0 : -120;
        this.single_tap_count = init.single_tap_count !== undefined ? init.single_tap_count : 513;
        this.timestamp = init.timestamp !== undefined ? init.timestamp : 305419896;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.ax = res[0];
        rec.az = res[1];
        rec.a0 = res[2];
        rec.single_tap_count = res[3];
        rec.timestamp = res[4];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [0, true];
        view.setFloat32(pos0, this.ax, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [8, true];
        view.setFloat32(pos1, this.az, le1);
        const [pos2, le2] = saved ? saved.positions[2] : [12, true];
        view.setInt16(pos2, this.a0, le2);
        const [pos3, le3] = saved ? saved.positions[3] : [18, true];
        view.setUint32(pos3, this.single_tap_count, le3);
        const [pos4, le4] = saved ? saved.positions[4] : [26, true];
        view.setUint32(pos4, this.timestamp, le4);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["hello_robot.wire.encode", "hello_robot.wire.decode", "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["hello_robot.version"](); }
    profile() { return globalThis.wros.raw["hello_robot.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("hello_robot.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("hello_robot.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("hello_robot.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("hello_robot.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("hello_robot.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("hello_robot.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 5;
export const DOMAIN_CONTROL_HZ = 100;
export const DomainEnums = Object.freeze({
    STRETCH_RUNSTOP_OFF: 0,
    STRETCH_RUNSTOP_ON: 1,
    STRETCH_MODE_POSITION: 1,
    STRETCH_MODE_NAVIGATION: 2,
    STRETCH_MODE_TRAJECTORY: 3,
    STRETCH_HOMED_TRUE: 1,
    STRETCH_GRIPPER_CLOSE: 0,
    STRETCH_GRIPPER_OPEN: 1,
});

export class StretchRunstopModeCmd {
    constructor(init = {}) {
        this.ctrlModeCode = init.ctrlModeCode !== undefined ? init.ctrlModeCode : 1;
        this.runstopEngageBit = init.runstopEngageBit !== undefined ? init.runstopEngageBit : 0;
        this.homeLiftArmBit = init.homeLiftArmBit !== undefined ? init.homeLiftArmBit : 1;
        this.waccSafetyFlag = init.waccSafetyFlag !== undefined ? init.waccSafetyFlag : 1;
        this.watchdogMs = init.watchdogMs !== undefined ? init.watchdogMs : 200;
    }
    static sample() { return new StretchRunstopModeCmd(); }
    validate() {
        if (!Number.isInteger(this.ctrlModeCode) || this.ctrlModeCode < 0 || this.ctrlModeCode > 4) return false;
        if (!Number.isInteger(this.runstopEngageBit) || this.runstopEngageBit < 0 || this.runstopEngageBit > 1) return false;
        if (!Number.isInteger(this.homeLiftArmBit) || this.homeLiftArmBit < 0 || this.homeLiftArmBit > 1) return false;
        if (!Number.isInteger(this.waccSafetyFlag) || this.waccSafetyFlag < 0 || this.waccSafetyFlag > 1) return false;
        if (!Number.isInteger(this.watchdogMs) || this.watchdogMs < 20 || this.watchdogMs > 5000) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 15; out[2] = 82; out[3] = 87;
        const v0 = this.ctrlModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.runstopEngageBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.homeLiftArmBit | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.waccSafetyFlag | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.watchdogMs | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995585) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 4) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 20 || v4 > 5000) return null;
        const r = Object.create(StretchRunstopModeCmd.prototype);
        r.ctrlModeCode = v0;
        r.runstopEngageBit = v1;
        r.homeLiftArmBit = v2;
        r.waccSafetyFlag = v3;
        r.watchdogMs = v4;
        return r;
    }
}

export class StretchMobileArmCmd {
    constructor(init = {}) {
        this.axisGroupCode = init.axisGroupCode !== undefined ? init.axisGroupCode : 1;
        this.baseVxMmS = init.baseVxMmS !== undefined ? init.baseVxMmS : 220;
        this.liftPosMm = init.liftPosMm !== undefined ? init.liftPosMm : 620;
        this.armExtMm = init.armExtMm !== undefined ? init.armExtMm : 280;
        this.baseWzMradS = init.baseWzMradS !== undefined ? init.baseWzMradS : 0;
    }
    static sample() { return new StretchMobileArmCmd(); }
    validate() {
        if (!Number.isInteger(this.axisGroupCode) || this.axisGroupCode < 0 || this.axisGroupCode > 3) return false;
        if (!Number.isInteger(this.baseVxMmS) || this.baseVxMmS < -600 || this.baseVxMmS > 600) return false;
        if (!Number.isInteger(this.liftPosMm) || this.liftPosMm < 0 || this.liftPosMm > 1100) return false;
        if (!Number.isInteger(this.armExtMm) || this.armExtMm < 0 || this.armExtMm > 520) return false;
        if (!Number.isInteger(this.baseWzMradS) || this.baseWzMradS < -1500 || this.baseWzMradS > 1500) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 15; out[2] = 82; out[3] = 87;
        const v0 = this.axisGroupCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.baseVxMmS | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.liftPosMm | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.armExtMm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.baseWzMradS | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995586) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 3) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -600 || v1 > 600) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 1100) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 520) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -1500 || v4 > 1500) return null;
        const r = Object.create(StretchMobileArmCmd.prototype);
        r.axisGroupCode = v0;
        r.baseVxMmS = v1;
        r.liftPosMm = v2;
        r.armExtMm = v3;
        r.baseWzMradS = v4;
        return r;
    }
}

export class StretchDexWristGripperCmd {
    constructor(init = {}) {
        this.wristYawMrad = init.wristYawMrad !== undefined ? init.wristYawMrad : 120;
        this.wristPitchMrad = init.wristPitchMrad !== undefined ? init.wristPitchMrad : -250;
        this.gripperPct = init.gripperPct !== undefined ? init.gripperPct : 50;
        this.headPanMrad = init.headPanMrad !== undefined ? init.headPanMrad : 0;
        this.headTiltMrad = init.headTiltMrad !== undefined ? init.headTiltMrad : -400;
    }
    static sample() { return new StretchDexWristGripperCmd(); }
    validate() {
        if (!Number.isInteger(this.wristYawMrad) || this.wristYawMrad < -1750 || this.wristYawMrad > 3900) return false;
        if (!Number.isInteger(this.wristPitchMrad) || this.wristPitchMrad < -1570 || this.wristPitchMrad > 560) return false;
        if (!Number.isInteger(this.gripperPct) || this.gripperPct < -100 || this.gripperPct > 100) return false;
        if (!Number.isInteger(this.headPanMrad) || this.headPanMrad < -3800 || this.headPanMrad > 1600) return false;
        if (!Number.isInteger(this.headTiltMrad) || this.headTiltMrad < -1600 || this.headTiltMrad > 450) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 15; out[2] = 82; out[3] = 87;
        const v0 = this.wristYawMrad | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.wristPitchMrad | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.gripperPct | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.headPanMrad | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.headTiltMrad | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995587) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < -1750 || v0 > 3900) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < -1570 || v1 > 560) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -100 || v2 > 100) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -3800 || v3 > 1600) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < -1600 || v4 > 450) return null;
        const r = Object.create(StretchDexWristGripperCmd.prototype);
        r.wristYawMrad = v0;
        r.wristPitchMrad = v1;
        r.gripperPct = v2;
        r.headPanMrad = v3;
        r.headTiltMrad = v4;
        return r;
    }
}

export class StretchRobotTelemetry {
    constructor(init = {}) {
        this.runstopActiveBit = init.runstopActiveBit !== undefined ? init.runstopActiveBit : 0;
        this.homedReadyBit = init.homedReadyBit !== undefined ? init.homedReadyBit : 1;
        this.packVoltageMv = init.packVoltageMv !== undefined ? init.packVoltageMv : 12800;
        this.liftMeasMm = init.liftMeasMm !== undefined ? init.liftMeasMm : 618;
        this.armMeasMm = init.armMeasMm !== undefined ? init.armMeasMm : 279;
    }
    static sample() { return new StretchRobotTelemetry(); }
    validate() {
        if (!Number.isInteger(this.runstopActiveBit) || this.runstopActiveBit < 0 || this.runstopActiveBit > 1) return false;
        if (!Number.isInteger(this.homedReadyBit) || this.homedReadyBit < 0 || this.homedReadyBit > 1) return false;
        if (!Number.isInteger(this.packVoltageMv) || this.packVoltageMv < 10500 || this.packVoltageMv > 14600) return false;
        if (!Number.isInteger(this.liftMeasMm) || this.liftMeasMm < 0 || this.liftMeasMm > 1100) return false;
        if (!Number.isInteger(this.armMeasMm) || this.armMeasMm < 0 || this.armMeasMm > 520) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 15; out[2] = 82; out[3] = 87;
        const v0 = this.runstopActiveBit | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.homedReadyBit | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.packVoltageMv | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.liftMeasMm | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.armMeasMm | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464995588) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 1) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 10500 || v2 > 14600) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 1100) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 520) return null;
        const r = Object.create(StretchRobotTelemetry.prototype);
        r.runstopActiveBit = v0;
        r.homedReadyBit = v1;
        r.packVoltageMv = v2;
        r.liftMeasMm = v3;
        r.armMeasMm = v4;
        return r;
    }
}

export class StretchHomingModeClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    homeAndSetRunstop(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class StretchBaseLiftArmClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    moveBaseLiftAndArm(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class StretchWristGripperHeadClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setDexWristAndGripper(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class StretchTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    unpackWaccStatus(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 31;
export const MUJOCO_NV = 29;
export const MUJOCO_NU = 8;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,",
];
const NATIVE_GROUP_CHUNKS = [
    ",vendor_native,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
