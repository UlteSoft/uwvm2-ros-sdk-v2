-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for hello_robot.
local obs = require("uwrosv2/platform/hello_robot/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1"
M.DEFAULT_VERSION = 512
M.DEFAULT_PROFILE_ID = 2260725097
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 175
M.WIRE_TYPE_COUNT = 120
M.OFFICIAL_RECORD_COUNT = 120
M.OFFICIAL_CONSTANT_COUNT = 103
M.ROUTE_COUNT = 9280
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 416
M.COMMAND_ROUTE_COUNT = 8864
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 168
M.OPERATIONS = {
    "hello_robot.version", "hello_robot.profile", "hello_robot.wire.decode", "hello_robot.wire.encode",
    "hello_robot.feedback.submit", "hello_robot.feedback.take", "hello_robot.command.submit", "hello_robot.command.result"
}
M.PROFILES = {
    PROFILE_AI_CLIENT_0_3_3 = 2405034601,
    PROFILE_BODY4_2026_10_21 = 2835648073,
    PROFILE_BODY4_2026_10_21_2 = 3616106549,
    PROFILE_BODY4_2026_11_2 = 3286626025,
    PROFILE_BODY4_2026_5_12 = 3379923799,
    PROFILE_BODY4_2026_5_14 = 3346368561,
    PROFILE_BODY4_2026_5_27 = 3027740895,
    PROFILE_BODY4_2026_6_25 = 2380396578,
    PROFILE_BODY4_2026_7_2 = 1167398460,
    PROFILE_BODY4_2026_7_3 = 1184176079,
    PROFILE_BODY4_2026_7_31 = 448054490,
    PROFILE_BODY4_2026_7_31_2 = 3991481450,
    PROFILE_BODY4_2026_7_6 = 1100287984,
    PROFILE_BODY4_2026_7_8 = 1335174650,
    PROFILE_BODY4_2026_8_21 = 3828412948,
    PROFILE_BODY4_2026_9_11 = 1713631142,
    PROFILE_BODY4_2026_9_4 = 3448911468,
    PROFILE_BODY_0_0_10 = 1124504142,
    PROFILE_BODY_0_0_11 = 1141281761,
    PROFILE_BODY_0_0_12 = 1090948904,
    PROFILE_BODY_0_0_13 = 1107726523,
    PROFILE_BODY_0_0_14 = 1191614618,
    PROFILE_BODY_0_0_15 = 1208392237,
    PROFILE_BODY_0_0_16 = 1158059380,
    PROFILE_BODY_0_0_17 = 1174836999,
    PROFILE_BODY_0_0_18 = 990283190,
    PROFILE_BODY_0_0_19 = 1007060809,
    PROFILE_BODY_0_0_20 = 3171123397,
    PROFILE_BODY_0_0_21 = 3154345778,
    PROFILE_BODY_0_0_22 = 3137568159,
    PROFILE_BODY_0_0_23 = 3120790540,
    PROFILE_BODY_0_0_24 = 3104012921,
    PROFILE_BODY_0_0_25 = 3087235302,
    PROFILE_BODY_0_0_26 = 3070457683,
    PROFILE_BODY_0_0_4 = 2657044561,
    PROFILE_BODY_0_0_5 = 2640266942,
    PROFILE_BODY_0_0_7 = 2606711704,
    PROFILE_BODY_0_0_8 = 2589934085,
    PROFILE_BODY_0_0_9 = 2573156466,
    PROFILE_BODY_0_1_0 = 2598640918,
    PROFILE_BODY_0_1_1 = 2615418537,
    PROFILE_BODY_0_1_10 = 18623195,
    PROFILE_BODY_0_1_11 = 1845576,
    PROFILE_BODY_0_1_11_DEV0 = 1017200027,
    PROFILE_BODY_0_1_12 = 52178433,
    PROFILE_BODY_0_1_12_DEV0 = 357549532,
    PROFILE_BODY_0_1_12_DEV1 = 374327151,
    PROFILE_BODY_0_1_12_DEV2 = 391104770,
    PROFILE_BODY_0_1_12_DEV3 = 407882389,
    PROFILE_BODY_0_1_12_DEV4 = 290439056,
    PROFILE_BODY_0_1_12_DEV5 = 307216675,
    PROFILE_BODY_0_1_12_DEV6 = 323994294,
    PROFILE_BODY_0_1_13 = 35400814,
    PROFILE_BODY_0_1_13_DEV0 = 2147842357,
    PROFILE_BODY_0_1_14 = 85733671,
    PROFILE_BODY_0_1_15 = 68956052,
    PROFILE_BODY_0_1_16 = 119288909,
    PROFILE_BODY_0_1_17 = 102511290,
    PROFILE_BODY_0_1_18 = 4179369539,
    PROFILE_BODY_0_1_19 = 4162591920,
    PROFILE_BODY_0_1_2 = 2565085680,
    PROFILE_BODY_0_1_20 = 1863616832,
    PROFILE_BODY_0_1_21 = 1880394451,
    PROFILE_BODY_0_1_22 = 1897172070,
    PROFILE_BODY_0_1_3 = 2581863299,
    PROFILE_BODY_0_1_4 = 2665751394,
    PROFILE_BODY_0_1_4_DEV0 = 2864685761,
    PROFILE_BODY_0_1_5_DEV0 = 1204040616,
    PROFILE_BODY_0_1_5_DEV1 = 1220818235,
    PROFILE_BODY_0_1_6 = 2632196156,
    PROFILE_BODY_0_1_7 = 2648973775,
    PROFILE_BODY_0_1_8 = 2732861870,
    PROFILE_BODY_0_1_9 = 2749639489,
    PROFILE_BODY_0_2_0 = 4156572231,
    PROFILE_BODY_0_2_1 = 4139794612,
    PROFILE_BODY_0_2_2 = 4190127469,
    PROFILE_BODY_0_3_0 = 4046623584,
    PROFILE_BODY_0_3_1 = 4063401203,
    PROFILE_BODY_0_3_2 = 4080178822,
    PROFILE_BODY_0_3_3 = 4096956441,
    PROFILE_BODY_0_3_4 = 4113734060,
    PROFILE_BODY_0_3_5_DEV0 = 2129521270,
    PROFILE_BODY_0_3_5_DEV1 = 2146298889,
    PROFILE_BODY_0_3_5_DEV2 = 2095966032,
    PROFILE_BODY_0_4_0_DEV0 = 3325210828,
    PROFILE_BODY_0_4_1_DEV0 = 3591179813,
    PROFILE_BODY_0_4_10 = 451711434,
    PROFILE_BODY_0_4_11 = 468489053,
    PROFILE_BODY_0_4_12 = 418156196,
    PROFILE_BODY_0_4_13 = 434933815,
    PROFILE_BODY_0_4_14 = 384600958,
    PROFILE_BODY_0_4_15 = 401378577,
    PROFILE_BODY_0_4_16 = 351045720,
    PROFILE_BODY_0_4_17 = 367823339,
    PROFILE_BODY_0_4_18 = 317490482,
    PROFILE_BODY_0_4_19 = 334268101,
    PROFILE_BODY_0_4_2_DEV0 = 3842198554,
    PROFILE_BODY_0_4_20 = 350898625,
    PROFILE_BODY_0_4_21 = 334121006,
    PROFILE_BODY_0_4_22 = 317343387,
    PROFILE_BODY_0_4_23 = 300565768,
    PROFILE_BODY_0_4_24 = 418009101,
    PROFILE_BODY_0_4_25 = 401231482,
    PROFILE_BODY_0_4_26 = 384453863,
    PROFILE_BODY_0_4_27 = 367676244,
    PROFILE_BODY_0_4_28 = 216677673,
    PROFILE_BODY_0_4_29 = 199900054,
    PROFILE_BODY_0_4_3_DEV0 = 4230998091,
    PROFILE_BODY_0_4_30 = 250085816,
    PROFILE_BODY_0_4_31 = 266863435,
    PROFILE_BODY_0_4_32 = 283641054,
    PROFILE_BODY_0_4_33 = 300418673,
    PROFILE_BODY_0_4_4_DEV0 = 3353352464,
    PROFILE_BODY_0_4_5_DEV0 = 3112599145,
    PROFILE_BODY_0_4_6_DEV0 = 2921933998,
    PROFILE_BODY_0_4_7_DEV0 = 3576216207,
    PROFILE_BODY_0_4_8 = 3322798713,
    PROFILE_BODY_0_4_9 = 3306021094,
    PROFILE_BODY_0_5_0_DEV0 = 1120732105,
    PROFILE_BODY_0_5_1 = 1748077501,
    PROFILE_BODY_0_5_1_DEV0 = 2766586864,
    PROFILE_BODY_0_5_2 = 1697744644,
    PROFILE_BODY_0_5_3 = 1714522263,
    PROFILE_BODY_0_5_4 = 1664189406,
    PROFILE_BODY_0_5_5 = 1680967025,
    PROFILE_BODY_0_5_6 = 1630634168,
    PROFILE_BODY_0_5_7 = 1647411787,
    PROFILE_BODY_0_6_0 = 589246683,
    PROFILE_BODY_0_6_1 = 572469064,
    PROFILE_BODY_0_6_2 = 622801921,
    PROFILE_BODY_0_6_3 = 606024302,
    PROFILE_BODY_0_6_4 = 656357159,
    PROFILE_BODY_0_6_5 = 639579540,
    PROFILE_BODY_0_6_6 = 689912397,
    PROFILE_BODY_0_6_7 = 673134778,
    PROFILE_BODY_0_6_8 = 455025731,
    PROFILE_BODY_0_7_0 = 3158494196,
    PROFILE_BODY_0_7_1 = 3175271815,
    PROFILE_BODY_0_7_10 = 2804537109,
    PROFILE_BODY_0_7_11 = 2787759490,
    PROFILE_BODY_0_7_12 = 2770981871,
    PROFILE_BODY_0_7_13 = 2754204252,
    PROFILE_BODY_0_7_14 = 2737426633,
    PROFILE_BODY_0_7_15 = 2720649014,
    PROFILE_BODY_0_7_16 = 2703871395,
    PROFILE_BODY_0_7_17 = 2687093776,
    PROFILE_BODY_0_7_18 = 2938758061,
    PROFILE_BODY_0_7_19 = 2921980442,
    PROFILE_BODY_0_7_2 = 3192049434,
    PROFILE_BODY_0_7_20 = 2905349918,
    PROFILE_BODY_0_7_21 = 2922127537,
    PROFILE_BODY_0_7_22 = 2871794680,
    PROFILE_BODY_0_7_23 = 2888572299,
    PROFILE_BODY_0_7_24 = 2972460394,
    PROFILE_BODY_0_7_25 = 2989238013,
    PROFILE_BODY_0_7_26 = 2938905156,
    PROFILE_BODY_0_7_27 = 2955682775,
    PROFILE_BODY_0_7_28 = 2771128966,
    PROFILE_BODY_0_7_29 = 2787906585,
    PROFILE_BODY_0_7_3 = 3208827053,
    PROFILE_BODY_0_7_30 = 3006162727,
    PROFILE_BODY_0_7_31 = 2989385108,
    PROFILE_BODY_0_7_4 = 3091383720,
    PROFILE_BODY_0_7_6 = 3124938958,
    PROFILE_BODY_0_7_8 = 3024273244,
    PROFILE_BODY_0_7_9 = 3041050863,
    PROFILE_GALACTIC_0_2_0 = 505087531,
    PROFILE_HUMBLE_0_2_0 = 1301925768,
    PROFILE_JAZZY_0_2_0 = 1300537497,
    PROFILE_MELODIC_0_2_0 = 3307980152,
    PROFILE_MUJOCO4_2026_5_7 = 2662064110,
    PROFILE_MUJOCO_0_5_0 = 974232077,
    PROFILE_NOETIC_0_2_0 = 1046466333,
    PROFILE_ROS1_MASTER_0_2_0 = 555792169,
    PROFILE_STRETCH4_JAZZY_0_2_0 = 2260725097,
}
M.WIRE_TYPES = {
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED = 27731427,
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE = 209019002,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST = 216336934,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE = 261969784,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY = 265191608,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED = 379056723,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST = 410791881,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT = 452671656,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE = 497220313,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT = 513572668,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK = 578427945,
    WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME = 602331535,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST = 876846328,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL = 1176471202,
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE = 1208276023,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS = 1229241973,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST = 1229721565,
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006,
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK = 1364176134,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE = 1398552394,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK = 1500781242,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY = 1509570000,
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE = 1526209352,
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE = 1529606835,
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST = 1542098331,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST = 1546736695,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED = 1549077947,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG = 1735752628,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL = 1756420151,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST = 1884041620,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600,
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE = 1998823941,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST = 2017688258,
    WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK = 2032789587,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL = 2126304205,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE = 2162908813,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE = 2242827201,
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858,
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438,
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST = 2385052046,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955,
    WIRE_TYPE_NAV_MSGS_MSG_PATH = 2465935183,
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276,
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE = 2519221657,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE = 2644063790,
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY = 2649450038,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK = 2704869635,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800,
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969,
    WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD = 2879021989,
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE = 2973667971,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773,
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005,
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352,
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE = 3082561106,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOY = 3130898549,
    WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN = 3257335253,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST = 3284668379,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE = 3386635648,
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT = 3461040661,
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL = 3482099582,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D = 3577842101,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS = 3740891698,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445,
    WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D = 3945943615,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT = 4056475851,
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE = 4084602068,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR = 2,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK = 0,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE = 3,
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN = 1,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED = 206,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP = 204,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER = 201,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE = 0,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH = 208,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED = 205,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP = 203,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR = 202,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT = 207,
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN = 200,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING = 3,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION = 2,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE = 1,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE = 0,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY = 5,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE = 4,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB = 901,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID = 902,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE = 906,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL = 905,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK = 904,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE = 903,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE = 0,
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN = 999,
    CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE = 0,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID = 902,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL = 905,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE = 0,
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN = 999,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0,
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP = 12,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9,
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
    "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
    "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/aruco/axes"] = 'feedback',
    ["/aruco/marker_array"] = 'feedback',
    ["/aruco/point_cloud2"] = 'feedback',
    ["/aruco/wrist_inside"] = 'feedback',
    ["/aruco/wrist_top"] = 'feedback',
    ["/backup/_action/feedback"] = 'feedback',
    ["/body/agent/query"] = 'command',
    ["/body/core/query"] = 'command',
    ["/body/motion/query"] = 'command',
    ["/body/simulation/query"] = 'command',
    ["/body/behavior/query"] = 'command',
    ["/body/agent/execute"] = 'command',
    ["/body/core/execute"] = 'command',
    ["/body/motion/execute"] = 'command',
    ["/body/simulation/execute"] = 'command',
    ["/body/behavior/execute"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "ax", num = 0, idx = 0, off = 1, w = 4, big = false, sample = { 0, 0, 0, 63 } },
    { name = "az", num = 2, idx = 0, off = 9, w = 4, big = false, sample = { 0, 0, 24, 65 } },
    { name = "a0", num = 3, idx = 0, off = 13, w = 2, big = false, sample = { 136, 255 } },
    { name = "single_tap_count", num = 8, idx = 0, off = 19, w = 4, big = false, sample = { 1, 2, 0, 0 } },
    { name = "timestamp", num = 10, idx = 0, off = 27, w = 4, big = false, sample = { 120, 86, 52, 18 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 0, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("hello_robot.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("hello_robot.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("hello_robot.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("hello_robot.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("hello_robot.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("hello_robot.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("hello_robot.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("hello_robot.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 5
M.DOMAIN_CONTROL_HZ = 100
M.DOMAIN_ENUMS = {
    STRETCH_RUNSTOP_OFF = 0,
    STRETCH_RUNSTOP_ON = 1,
    STRETCH_MODE_POSITION = 1,
    STRETCH_MODE_NAVIGATION = 2,
    STRETCH_MODE_TRAJECTORY = 3,
    STRETCH_HOMED_TRUE = 1,
    STRETCH_GRIPPER_CLOSE = 0,
    STRETCH_GRIPPER_OPEN = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.stretch_runstop_mode_cmd_sample()
    return { ctrl_mode_code = 1, runstop_engage_bit = 0, home_lift_arm_bit = 1, wacc_safety_flag = 1, watchdog_ms = 200 }
end
function M.stretch_runstop_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.ctrl_mode_code, 0, 4) then return false end
    if not is_int_in(r.runstop_engage_bit, 0, 1) then return false end
    if not is_int_in(r.home_lift_arm_bit, 0, 1) then return false end
    if not is_int_in(r.wacc_safety_flag, 0, 1) then return false end
    if not is_int_in(r.watchdog_ms, 20, 5000) then return false end
    return true
end
function M.stretch_runstop_mode_cmd_encode(r)
    if not M.stretch_runstop_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995585)
    push_i32_le(out, r.ctrl_mode_code)
    push_i32_le(out, r.runstop_engage_bit)
    push_i32_le(out, r.home_lift_arm_bit)
    push_i32_le(out, r.wacc_safety_flag)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.stretch_runstop_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995585 then return nil end
    local r = { ctrl_mode_code = read_i32_le(b, 5), runstop_engage_bit = read_i32_le(b, 9), home_lift_arm_bit = read_i32_le(b, 13), wacc_safety_flag = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.stretch_runstop_mode_cmd_validate(r) then return r end
    return nil
end
M.StretchRunstopModeCmd = { sample = M.stretch_runstop_mode_cmd_sample, validate = M.stretch_runstop_mode_cmd_validate, encode = M.stretch_runstop_mode_cmd_encode, decode = M.stretch_runstop_mode_cmd_decode }
function M.stretch_mobile_arm_cmd_sample()
    return { axis_group_code = 1, base_vx_mm_s = 220, lift_pos_mm = 620, arm_ext_mm = 280, base_wz_mrad_s = 0 }
end
function M.stretch_mobile_arm_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.axis_group_code, 0, 3) then return false end
    if not is_int_in(r.base_vx_mm_s, -600, 600) then return false end
    if not is_int_in(r.lift_pos_mm, 0, 1100) then return false end
    if not is_int_in(r.arm_ext_mm, 0, 520) then return false end
    if not is_int_in(r.base_wz_mrad_s, -1500, 1500) then return false end
    return true
end
function M.stretch_mobile_arm_cmd_encode(r)
    if not M.stretch_mobile_arm_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995586)
    push_i32_le(out, r.axis_group_code)
    push_i32_le(out, r.base_vx_mm_s)
    push_i32_le(out, r.lift_pos_mm)
    push_i32_le(out, r.arm_ext_mm)
    push_i32_le(out, r.base_wz_mrad_s)
    return out
end
function M.stretch_mobile_arm_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995586 then return nil end
    local r = { axis_group_code = read_i32_le(b, 5), base_vx_mm_s = read_i32_le(b, 9), lift_pos_mm = read_i32_le(b, 13), arm_ext_mm = read_i32_le(b, 17), base_wz_mrad_s = read_i32_le(b, 21) }
    if M.stretch_mobile_arm_cmd_validate(r) then return r end
    return nil
end
M.StretchMobileArmCmd = { sample = M.stretch_mobile_arm_cmd_sample, validate = M.stretch_mobile_arm_cmd_validate, encode = M.stretch_mobile_arm_cmd_encode, decode = M.stretch_mobile_arm_cmd_decode }
function M.stretch_dex_wrist_gripper_cmd_sample()
    return { wrist_yaw_mrad = 120, wrist_pitch_mrad = -250, gripper_pct = 50, head_pan_mrad = 0, head_tilt_mrad = -400 }
end
function M.stretch_dex_wrist_gripper_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.wrist_yaw_mrad, -1750, 3900) then return false end
    if not is_int_in(r.wrist_pitch_mrad, -1570, 560) then return false end
    if not is_int_in(r.gripper_pct, -100, 100) then return false end
    if not is_int_in(r.head_pan_mrad, -3800, 1600) then return false end
    if not is_int_in(r.head_tilt_mrad, -1600, 450) then return false end
    return true
end
function M.stretch_dex_wrist_gripper_cmd_encode(r)
    if not M.stretch_dex_wrist_gripper_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995587)
    push_i32_le(out, r.wrist_yaw_mrad)
    push_i32_le(out, r.wrist_pitch_mrad)
    push_i32_le(out, r.gripper_pct)
    push_i32_le(out, r.head_pan_mrad)
    push_i32_le(out, r.head_tilt_mrad)
    return out
end
function M.stretch_dex_wrist_gripper_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995587 then return nil end
    local r = { wrist_yaw_mrad = read_i32_le(b, 5), wrist_pitch_mrad = read_i32_le(b, 9), gripper_pct = read_i32_le(b, 13), head_pan_mrad = read_i32_le(b, 17), head_tilt_mrad = read_i32_le(b, 21) }
    if M.stretch_dex_wrist_gripper_cmd_validate(r) then return r end
    return nil
end
M.StretchDexWristGripperCmd = { sample = M.stretch_dex_wrist_gripper_cmd_sample, validate = M.stretch_dex_wrist_gripper_cmd_validate, encode = M.stretch_dex_wrist_gripper_cmd_encode, decode = M.stretch_dex_wrist_gripper_cmd_decode }
function M.stretch_robot_telemetry_sample()
    return { runstop_active_bit = 0, homed_ready_bit = 1, pack_voltage_mv = 12800, lift_meas_mm = 618, arm_meas_mm = 279 }
end
function M.stretch_robot_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.runstop_active_bit, 0, 1) then return false end
    if not is_int_in(r.homed_ready_bit, 0, 1) then return false end
    if not is_int_in(r.pack_voltage_mv, 10500, 14600) then return false end
    if not is_int_in(r.lift_meas_mm, 0, 1100) then return false end
    if not is_int_in(r.arm_meas_mm, 0, 520) then return false end
    return true
end
function M.stretch_robot_telemetry_encode(r)
    if not M.stretch_robot_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464995588)
    push_i32_le(out, r.runstop_active_bit)
    push_i32_le(out, r.homed_ready_bit)
    push_i32_le(out, r.pack_voltage_mv)
    push_i32_le(out, r.lift_meas_mm)
    push_i32_le(out, r.arm_meas_mm)
    return out
end
function M.stretch_robot_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464995588 then return nil end
    local r = { runstop_active_bit = read_i32_le(b, 5), homed_ready_bit = read_i32_le(b, 9), pack_voltage_mv = read_i32_le(b, 13), lift_meas_mm = read_i32_le(b, 17), arm_meas_mm = read_i32_le(b, 21) }
    if M.stretch_robot_telemetry_validate(r) then return r end
    return nil
end
M.StretchRobotTelemetry = { sample = M.stretch_robot_telemetry_sample, validate = M.stretch_robot_telemetry_validate, encode = M.stretch_robot_telemetry_encode, decode = M.stretch_robot_telemetry_decode }
function M.new_stretch_homing_mode_client(client)
    local s = { client = client, next_seq = 1 }
    function s:home_and_set_runstop(cmd)
        local wire = M.stretch_runstop_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.StretchHomingModeClient = M.new_stretch_homing_mode_client
function M.new_stretch_base_lift_arm_client(client)
    local s = { client = client, next_seq = 1 }
    function s:move_base_lift_and_arm(cmd)
        local wire = M.stretch_mobile_arm_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.StretchBaseLiftArmClient = M.new_stretch_base_lift_arm_client
function M.new_stretch_wrist_gripper_head_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_dex_wrist_and_gripper(cmd)
        local wire = M.stretch_dex_wrist_gripper_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.StretchWristGripperHeadClient = M.new_stretch_wrist_gripper_head_client
function M.new_stretch_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:unpack_wacc_status(cmd)
        local wire = M.stretch_robot_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.StretchTelemetryClient = M.new_stretch_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 31
M.MUJOCO_NV = 29
M.MUJOCO_NU = 8
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',vendor_native,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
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
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
