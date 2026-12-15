"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for hello_robot."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import hello_robot_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.hello_robot.v1"
DEFAULT_VERSION = 512
DEFAULT_PROFILE_ID = 2260725097
HAS_PROFILE = True
HAS_RT = False
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 175
WIRE_TYPE_COUNT = 120
OFFICIAL_RECORD_COUNT = 120
OFFICIAL_CONSTANT_COUNT = 103
ROUTE_COUNT = 9280
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 416
COMMAND_ROUTE_COUNT = 8864
RT_OP_COUNT = 0
NATIVE_METHOD_COUNT = 168
SAMPLE_FRAME = bytes([0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 24, 65, 136, 255, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 120, 86, 52, 18, 0, 0, 0, 0])

class Profiles:
    PROFILE_AI_CLIENT_0_3_3 = 2405034601
    PROFILE_BODY4_2026_10_21 = 2835648073
    PROFILE_BODY4_2026_10_21_2 = 3616106549
    PROFILE_BODY4_2026_11_2 = 3286626025
    PROFILE_BODY4_2026_5_12 = 3379923799
    PROFILE_BODY4_2026_5_14 = 3346368561
    PROFILE_BODY4_2026_5_27 = 3027740895
    PROFILE_BODY4_2026_6_25 = 2380396578
    PROFILE_BODY4_2026_7_2 = 1167398460
    PROFILE_BODY4_2026_7_3 = 1184176079
    PROFILE_BODY4_2026_7_31 = 448054490
    PROFILE_BODY4_2026_7_31_2 = 3991481450
    PROFILE_BODY4_2026_7_6 = 1100287984
    PROFILE_BODY4_2026_7_8 = 1335174650
    PROFILE_BODY4_2026_8_21 = 3828412948
    PROFILE_BODY4_2026_9_11 = 1713631142
    PROFILE_BODY4_2026_9_4 = 3448911468
    PROFILE_BODY_0_0_10 = 1124504142
    PROFILE_BODY_0_0_11 = 1141281761
    PROFILE_BODY_0_0_12 = 1090948904
    PROFILE_BODY_0_0_13 = 1107726523
    PROFILE_BODY_0_0_14 = 1191614618
    PROFILE_BODY_0_0_15 = 1208392237
    PROFILE_BODY_0_0_16 = 1158059380
    PROFILE_BODY_0_0_17 = 1174836999
    PROFILE_BODY_0_0_18 = 990283190
    PROFILE_BODY_0_0_19 = 1007060809
    PROFILE_BODY_0_0_20 = 3171123397
    PROFILE_BODY_0_0_21 = 3154345778
    PROFILE_BODY_0_0_22 = 3137568159
    PROFILE_BODY_0_0_23 = 3120790540
    PROFILE_BODY_0_0_24 = 3104012921
    PROFILE_BODY_0_0_25 = 3087235302
    PROFILE_BODY_0_0_26 = 3070457683
    PROFILE_BODY_0_0_4 = 2657044561
    PROFILE_BODY_0_0_5 = 2640266942
    PROFILE_BODY_0_0_7 = 2606711704
    PROFILE_BODY_0_0_8 = 2589934085
    PROFILE_BODY_0_0_9 = 2573156466
    PROFILE_BODY_0_1_0 = 2598640918
    PROFILE_BODY_0_1_1 = 2615418537
    PROFILE_BODY_0_1_10 = 18623195
    PROFILE_BODY_0_1_11 = 1845576
    PROFILE_BODY_0_1_11_DEV0 = 1017200027
    PROFILE_BODY_0_1_12 = 52178433
    PROFILE_BODY_0_1_12_DEV0 = 357549532
    PROFILE_BODY_0_1_12_DEV1 = 374327151
    PROFILE_BODY_0_1_12_DEV2 = 391104770
    PROFILE_BODY_0_1_12_DEV3 = 407882389
    PROFILE_BODY_0_1_12_DEV4 = 290439056
    PROFILE_BODY_0_1_12_DEV5 = 307216675
    PROFILE_BODY_0_1_12_DEV6 = 323994294
    PROFILE_BODY_0_1_13 = 35400814
    PROFILE_BODY_0_1_13_DEV0 = 2147842357
    PROFILE_BODY_0_1_14 = 85733671
    PROFILE_BODY_0_1_15 = 68956052
    PROFILE_BODY_0_1_16 = 119288909
    PROFILE_BODY_0_1_17 = 102511290
    PROFILE_BODY_0_1_18 = 4179369539
    PROFILE_BODY_0_1_19 = 4162591920
    PROFILE_BODY_0_1_2 = 2565085680
    PROFILE_BODY_0_1_20 = 1863616832
    PROFILE_BODY_0_1_21 = 1880394451
    PROFILE_BODY_0_1_22 = 1897172070
    PROFILE_BODY_0_1_3 = 2581863299
    PROFILE_BODY_0_1_4 = 2665751394
    PROFILE_BODY_0_1_4_DEV0 = 2864685761
    PROFILE_BODY_0_1_5_DEV0 = 1204040616
    PROFILE_BODY_0_1_5_DEV1 = 1220818235
    PROFILE_BODY_0_1_6 = 2632196156
    PROFILE_BODY_0_1_7 = 2648973775
    PROFILE_BODY_0_1_8 = 2732861870
    PROFILE_BODY_0_1_9 = 2749639489
    PROFILE_BODY_0_2_0 = 4156572231
    PROFILE_BODY_0_2_1 = 4139794612
    PROFILE_BODY_0_2_2 = 4190127469
    PROFILE_BODY_0_3_0 = 4046623584
    PROFILE_BODY_0_3_1 = 4063401203
    PROFILE_BODY_0_3_2 = 4080178822
    PROFILE_BODY_0_3_3 = 4096956441
    PROFILE_BODY_0_3_4 = 4113734060
    PROFILE_BODY_0_3_5_DEV0 = 2129521270
    PROFILE_BODY_0_3_5_DEV1 = 2146298889
    PROFILE_BODY_0_3_5_DEV2 = 2095966032
    PROFILE_BODY_0_4_0_DEV0 = 3325210828
    PROFILE_BODY_0_4_1_DEV0 = 3591179813
    PROFILE_BODY_0_4_10 = 451711434
    PROFILE_BODY_0_4_11 = 468489053
    PROFILE_BODY_0_4_12 = 418156196
    PROFILE_BODY_0_4_13 = 434933815
    PROFILE_BODY_0_4_14 = 384600958
    PROFILE_BODY_0_4_15 = 401378577
    PROFILE_BODY_0_4_16 = 351045720
    PROFILE_BODY_0_4_17 = 367823339
    PROFILE_BODY_0_4_18 = 317490482
    PROFILE_BODY_0_4_19 = 334268101
    PROFILE_BODY_0_4_2_DEV0 = 3842198554
    PROFILE_BODY_0_4_20 = 350898625
    PROFILE_BODY_0_4_21 = 334121006
    PROFILE_BODY_0_4_22 = 317343387
    PROFILE_BODY_0_4_23 = 300565768
    PROFILE_BODY_0_4_24 = 418009101
    PROFILE_BODY_0_4_25 = 401231482
    PROFILE_BODY_0_4_26 = 384453863
    PROFILE_BODY_0_4_27 = 367676244
    PROFILE_BODY_0_4_28 = 216677673
    PROFILE_BODY_0_4_29 = 199900054
    PROFILE_BODY_0_4_3_DEV0 = 4230998091
    PROFILE_BODY_0_4_30 = 250085816
    PROFILE_BODY_0_4_31 = 266863435
    PROFILE_BODY_0_4_32 = 283641054
    PROFILE_BODY_0_4_33 = 300418673
    PROFILE_BODY_0_4_4_DEV0 = 3353352464
    PROFILE_BODY_0_4_5_DEV0 = 3112599145
    PROFILE_BODY_0_4_6_DEV0 = 2921933998
    PROFILE_BODY_0_4_7_DEV0 = 3576216207
    PROFILE_BODY_0_4_8 = 3322798713
    PROFILE_BODY_0_4_9 = 3306021094
    PROFILE_BODY_0_5_0_DEV0 = 1120732105
    PROFILE_BODY_0_5_1 = 1748077501
    PROFILE_BODY_0_5_1_DEV0 = 2766586864
    PROFILE_BODY_0_5_2 = 1697744644
    PROFILE_BODY_0_5_3 = 1714522263
    PROFILE_BODY_0_5_4 = 1664189406
    PROFILE_BODY_0_5_5 = 1680967025
    PROFILE_BODY_0_5_6 = 1630634168
    PROFILE_BODY_0_5_7 = 1647411787
    PROFILE_BODY_0_6_0 = 589246683
    PROFILE_BODY_0_6_1 = 572469064
    PROFILE_BODY_0_6_2 = 622801921
    PROFILE_BODY_0_6_3 = 606024302
    PROFILE_BODY_0_6_4 = 656357159
    PROFILE_BODY_0_6_5 = 639579540
    PROFILE_BODY_0_6_6 = 689912397
    PROFILE_BODY_0_6_7 = 673134778
    PROFILE_BODY_0_6_8 = 455025731
    PROFILE_BODY_0_7_0 = 3158494196
    PROFILE_BODY_0_7_1 = 3175271815
    PROFILE_BODY_0_7_10 = 2804537109
    PROFILE_BODY_0_7_11 = 2787759490
    PROFILE_BODY_0_7_12 = 2770981871
    PROFILE_BODY_0_7_13 = 2754204252
    PROFILE_BODY_0_7_14 = 2737426633
    PROFILE_BODY_0_7_15 = 2720649014
    PROFILE_BODY_0_7_16 = 2703871395
    PROFILE_BODY_0_7_17 = 2687093776
    PROFILE_BODY_0_7_18 = 2938758061
    PROFILE_BODY_0_7_19 = 2921980442
    PROFILE_BODY_0_7_2 = 3192049434
    PROFILE_BODY_0_7_20 = 2905349918
    PROFILE_BODY_0_7_21 = 2922127537
    PROFILE_BODY_0_7_22 = 2871794680
    PROFILE_BODY_0_7_23 = 2888572299
    PROFILE_BODY_0_7_24 = 2972460394
    PROFILE_BODY_0_7_25 = 2989238013
    PROFILE_BODY_0_7_26 = 2938905156
    PROFILE_BODY_0_7_27 = 2955682775
    PROFILE_BODY_0_7_28 = 2771128966
    PROFILE_BODY_0_7_29 = 2787906585
    PROFILE_BODY_0_7_3 = 3208827053
    PROFILE_BODY_0_7_30 = 3006162727
    PROFILE_BODY_0_7_31 = 2989385108
    PROFILE_BODY_0_7_4 = 3091383720
    PROFILE_BODY_0_7_6 = 3124938958
    PROFILE_BODY_0_7_8 = 3024273244
    PROFILE_BODY_0_7_9 = 3041050863
    PROFILE_GALACTIC_0_2_0 = 505087531
    PROFILE_HUMBLE_0_2_0 = 1301925768
    PROFILE_JAZZY_0_2_0 = 1300537497
    PROFILE_MELODIC_0_2_0 = 3307980152
    PROFILE_MUJOCO4_2026_5_7 = 2662064110
    PROFILE_MUJOCO_0_5_0 = 974232077
    PROFILE_NOETIC_0_2_0 = 1046466333
    PROFILE_ROS1_MASTER_0_2_0 = 555792169
    PROFILE_STRETCH4_JAZZY_0_2_0 = 2260725097

class WireTypes:
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED = 27731427
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE = 209019002
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST = 216336934
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE = 261969784
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY = 265191608
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED = 379056723
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST = 410791881
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT = 452671656
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE = 497220313
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT = 513572668
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK = 578427945
    WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME = 602331535
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST = 876846328
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER = 1039484123
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL = 1176471202
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE = 1208276023
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS = 1229241973
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST = 1229721565
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006
    WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK = 1364176134
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE = 1398552394
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK = 1500781242
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY = 1509570000
    WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE = 1526209352
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE = 1529606835
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST = 1542098331
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST = 1546736695
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED = 1549077947
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG = 1735752628
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL = 1756420151
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST = 1884041620
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE = 1958916600
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST = 1969367320
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE = 1998823941
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST = 2017688258
    WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK = 2032789587
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL = 2126304205
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE = 2162908813
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE = 2242827201
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858
    WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE = 2382950438
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST = 2385052046
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955
    WIRE_TYPE_NAV_MSGS_MSG_PATH = 2465935183
    WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276
    WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE = 2519221657
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE = 2644063790
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY = 2649450038
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK = 2704869635
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800
    WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE = 2849356969
    WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD = 2879021989
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE = 2973667971
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862
    WIRE_TYPE_STD_MSGS_MSG_COLORRGBA = 3005912773
    WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005
    WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352
    WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE = 3082561106
    WIRE_TYPE_SENSOR_MSGS_MSG_JOY = 3130898549
    WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN = 3257335253
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST = 3284668379
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE = 3386635648
    WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT = 3461040661
    WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL = 3482099582
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D = 3577842101
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273
    WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE = 3724410228
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991
    WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS = 3740891698
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445
    WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D = 3945943615
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049
    WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT = 4056475851
    WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE = 4084602068
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794

class OfficialConstants:
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR = 2
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK = 0
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE = 3
    CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN = 1
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED = 206
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP = 204
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER = 201
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE = 0
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH = 208
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED = 205
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP = 203
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR = 202
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT = 207
    CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN = 200
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING = 3
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION = 2
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE = 1
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE = 0
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY = 5
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE = 4
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB = 901
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID = 902
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE = 906
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL = 905
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK = 904
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE = 903
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE = 0
    CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN = 999
    CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE = 0
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID = 902
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL = 905
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE = 0
    CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN = 999
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0
    CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD = 0
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW = 0
    CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP = 12
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE = 1
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST = 6
    CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER = 3
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE = 2
    CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL = 3
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST = 5
    CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP = 4
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE = 10
    CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY = 0
    CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS = 8
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE = 2
    CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST = 7
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING = 9
    CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST = 11

OFFICIAL_RECORDS = (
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
)
ROUTES = (
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback", "/body/agent/query", "/body/core/query",
    "/body/motion/query", "/body/simulation/query", "/body/behavior/query", "/body/agent/execute",
    "/body/core/execute", "/body/motion/execute", "/body/simulation/execute", "/body/behavior/execute"
)
FEEDBACK_ROUTES = (
    "/aruco/axes", "/aruco/marker_array", "/aruco/point_cloud2", "/aruco/wrist_inside",
    "/aruco/wrist_top", "/backup/_action/feedback"
)
COMMAND_ROUTES = (
    "/body/agent/query", "/body/core/query", "/body/motion/query", "/body/simulation/query",
    "/body/behavior/query", "/body/agent/execute", "/body/core/execute", "/body/motion/execute",
    "/body/simulation/execute", "/body/behavior/execute"
)
RT_OPERATIONS = {
}
_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)
_ROUTE_SET = frozenset(ROUTES)
_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)
_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)
def has_official_record(name): return name in _OFFICIAL_RECORD_SET
def has_route(endpoint): return endpoint in _ROUTE_SET
def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)
def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_as_bytes(raw):
    if isinstance(raw, (bytes, bytearray, memoryview)): return raw
    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)
    return None
def agp_page_count(total_len, page_cap):
    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0
    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0
    return (total_len - 1) // page_cap + 1
def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None

_AGP_HDR_ST = struct.Struct('<4sIQII')
_AGP_VAL_ST = struct.Struct('<IQII')
_U64_LE_ST = struct.Struct('<Q')
class AgpPage:
    HEADER_LEN = 24
    MAGIC = b"AGP\x01"
    @staticmethod
    def encode(flags, total_len, page_offset, payload=b'', out=None):
        pay = _wros_as_bytes(payload)
        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):
            return -1 if out is not None else None
        plen = len(pay)
        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:
            return -1 if out is not None else None
        if out is not None:
            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1
            try:
                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)
                if plen: out[24 : 24 + plen] = pay
            except TypeError: return -1
            return 24 + plen
        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)
    @staticmethod
    def decode(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:
            return None
        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)
        if 24 + page_len != len(mv) or page_offset + page_len > total_len:
            return None
        return flags, total_len, page_offset, page_len, bytes(mv[24:])
_OBS_REQS = ((0, 0, _obs._S_ax_LE, _obs._S_ax_BE, False), (2, 0, _obs._S_az_LE, _obs._S_az_BE, False), (3, 0, _obs._S_a0_LE, _obs._S_a0_BE, False), (8, 0, _obs._S_single_tap_count_LE, _obs._S_single_tap_count_BE, False), (10, 0, _obs._S_timestamp_LE, _obs._S_timestamp_BE, False),)
_ENC_ST_0 = struct.Struct('<f')
_ENC_ST_1 = struct.Struct('<f')
_ENC_ST_2 = struct.Struct('<h')
_ENC_ST_3 = struct.Struct('<I')
_ENC_ST_4 = struct.Struct('<I')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, ax=0.5, az=9.5, a0=-120, single_tap_count=513, timestamp=305419896):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.ax = ax
        self.az = az
        self.a0 = a0
        self.single_tap_count = single_tap_count
        self.timestamp = timestamp

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 0, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.ax = vals[0]
        rec.az = vals[1]
        rec.a0 = vals[2]
        rec.single_tap_count = vals[3]
        rec.timestamp = vals[4]
        return rec

    def encode(self, out=None):
        slen = len(self._wire)
        if out is not None:
            if len(out) < slen:
                return -1
            out[:slen] = self._wire
            buf = out
        else:
            buf = bytearray(self._wire)
        pos, big = self._positions[0] if self._positions else (0, False)
        _ENC_ST_0.pack_into(buf, pos, self.ax)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[1] if self._positions else (8, False)
        _ENC_ST_1.pack_into(buf, pos, self.az)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[2] if self._positions else (12, False)
        _ENC_ST_2.pack_into(buf, pos, self.a0)
        if big != False:
            buf[pos:pos+2] = buf[pos:pos+2][::-1]
        pos, big = self._positions[3] if self._positions else (18, False)
        _ENC_ST_3.pack_into(buf, pos, self.single_tap_count)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        pos, big = self._positions[4] if self._positions else (26, False)
        _ENC_ST_4.pack_into(buf, pos, self.timestamp)
        if big != False:
            buf[pos:pos+4] = buf[pos:pos+4][::-1]
        if out is not None:
            return slen
        return bytes(buf)

class DriverEnvelope:
    @staticmethod
    def encode_command(sequence, payload=b''):
        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None
        body = _wros_as_bytes(payload)
        if body is None: return None
        return _U64_LE_ST.pack(sequence) + bytes(body)

    @staticmethod
    def decode_feedback(frame):
        mv = _wros_as_bytes(frame)
        if mv is None or len(mv) < 8:
            return None
        seq = _U64_LE_ST.unpack_from(mv, 0)[0]
        return seq, bytes(mv[8:])

_INDEXED_OPS = ('hello_robot.wire.encode', 'hello_robot.wire.decode', 'hello_robot.feedback.submit', 'hello_robot.feedback.take', 'hello_robot.command.submit', 'hello_robot.command.result')

def call_raw_at(op_name, key, memory, request, size, output, capacity, written):
    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22
    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22
    for value in (key, request, size, output, capacity, written):
        if type(value) is not int or not 0 <= value < 1 << 64: return 22
    return _raw(op_name, key, memory, request, size, output, capacity, written)

class RobotClient:
    def __init__(self, memory_index=0, capability=0):
        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:
            raise ValueError('memory index')
        self.memory_index = memory_index
        self.capability = int(capability)

    def version(self): return _raw("hello_robot.version")
    def profile(self): return _raw("hello_robot.profile")

    def _call_io(self, op_name, arg0, src, capacity):
        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0
        s_bytes = bytes(src) if src is not None else b''
        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)
        d_cap = max(0, int(capacity))
        d_buf = Buffer(d_cap if d_cap > 0 else 1)
        w_buf = Buffer(8)
        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)
        got = w_buf.word(0)
        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''
        return st, out_bytes, got

    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)
        return self._call_io("hello_robot.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("hello_robot.wire.decode", sel, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("hello_robot.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("hello_robot.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("hello_robot.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("hello_robot.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 5
DOMAIN_CONTROL_HZ = 100
class DomainEnums:
    STRETCH_RUNSTOP_OFF = 0
    STRETCH_RUNSTOP_ON = 1
    STRETCH_MODE_POSITION = 1
    STRETCH_MODE_NAVIGATION = 2
    STRETCH_MODE_TRAJECTORY = 3
    STRETCH_HOMED_TRUE = 1
    STRETCH_GRIPPER_CLOSE = 0
    STRETCH_GRIPPER_OPEN = 1

class StretchRunstopModeCmd:
    MAGIC = 1464995585
    WIRE_BYTES = 24
    def __init__(self, ctrl_mode_code=1, runstop_engage_bit=0, home_lift_arm_bit=1, wacc_safety_flag=1, watchdog_ms=200):
        self.ctrl_mode_code = ctrl_mode_code
        self.runstop_engage_bit = runstop_engage_bit
        self.home_lift_arm_bit = home_lift_arm_bit
        self.wacc_safety_flag = wacc_safety_flag
        self.watchdog_ms = watchdog_ms
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.ctrl_mode_code, int) and not isinstance(self.ctrl_mode_code, bool) and 0 <= self.ctrl_mode_code <= 4 and isinstance(self.runstop_engage_bit, int) and not isinstance(self.runstop_engage_bit, bool) and 0 <= self.runstop_engage_bit <= 1 and isinstance(self.home_lift_arm_bit, int) and not isinstance(self.home_lift_arm_bit, bool) and 0 <= self.home_lift_arm_bit <= 1 and isinstance(self.wacc_safety_flag, int) and not isinstance(self.wacc_safety_flag, bool) and 0 <= self.wacc_safety_flag <= 1 and isinstance(self.watchdog_ms, int) and not isinstance(self.watchdog_ms, bool) and 20 <= self.watchdog_ms <= 5000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.ctrl_mode_code, self.runstop_engage_bit, self.home_lift_arm_bit, self.wacc_safety_flag, self.watchdog_ms)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(ctrl_mode_code=v0, runstop_engage_bit=v1, home_lift_arm_bit=v2, wacc_safety_flag=v3, watchdog_ms=v4)
        return r if r.validate() else None

class StretchMobileArmCmd:
    MAGIC = 1464995586
    WIRE_BYTES = 24
    def __init__(self, axis_group_code=1, base_vx_mm_s=220, lift_pos_mm=620, arm_ext_mm=280, base_wz_mrad_s=0):
        self.axis_group_code = axis_group_code
        self.base_vx_mm_s = base_vx_mm_s
        self.lift_pos_mm = lift_pos_mm
        self.arm_ext_mm = arm_ext_mm
        self.base_wz_mrad_s = base_wz_mrad_s
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.axis_group_code, int) and not isinstance(self.axis_group_code, bool) and 0 <= self.axis_group_code <= 3 and isinstance(self.base_vx_mm_s, int) and not isinstance(self.base_vx_mm_s, bool) and -600 <= self.base_vx_mm_s <= 600 and isinstance(self.lift_pos_mm, int) and not isinstance(self.lift_pos_mm, bool) and 0 <= self.lift_pos_mm <= 1100 and isinstance(self.arm_ext_mm, int) and not isinstance(self.arm_ext_mm, bool) and 0 <= self.arm_ext_mm <= 520 and isinstance(self.base_wz_mrad_s, int) and not isinstance(self.base_wz_mrad_s, bool) and -1500 <= self.base_wz_mrad_s <= 1500)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.axis_group_code, self.base_vx_mm_s, self.lift_pos_mm, self.arm_ext_mm, self.base_wz_mrad_s)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(axis_group_code=v0, base_vx_mm_s=v1, lift_pos_mm=v2, arm_ext_mm=v3, base_wz_mrad_s=v4)
        return r if r.validate() else None

class StretchDexWristGripperCmd:
    MAGIC = 1464995587
    WIRE_BYTES = 24
    def __init__(self, wrist_yaw_mrad=120, wrist_pitch_mrad=-250, gripper_pct=50, head_pan_mrad=0, head_tilt_mrad=-400):
        self.wrist_yaw_mrad = wrist_yaw_mrad
        self.wrist_pitch_mrad = wrist_pitch_mrad
        self.gripper_pct = gripper_pct
        self.head_pan_mrad = head_pan_mrad
        self.head_tilt_mrad = head_tilt_mrad
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.wrist_yaw_mrad, int) and not isinstance(self.wrist_yaw_mrad, bool) and -1750 <= self.wrist_yaw_mrad <= 3900 and isinstance(self.wrist_pitch_mrad, int) and not isinstance(self.wrist_pitch_mrad, bool) and -1570 <= self.wrist_pitch_mrad <= 560 and isinstance(self.gripper_pct, int) and not isinstance(self.gripper_pct, bool) and -100 <= self.gripper_pct <= 100 and isinstance(self.head_pan_mrad, int) and not isinstance(self.head_pan_mrad, bool) and -3800 <= self.head_pan_mrad <= 1600 and isinstance(self.head_tilt_mrad, int) and not isinstance(self.head_tilt_mrad, bool) and -1600 <= self.head_tilt_mrad <= 450)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.wrist_yaw_mrad, self.wrist_pitch_mrad, self.gripper_pct, self.head_pan_mrad, self.head_tilt_mrad)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(wrist_yaw_mrad=v0, wrist_pitch_mrad=v1, gripper_pct=v2, head_pan_mrad=v3, head_tilt_mrad=v4)
        return r if r.validate() else None

class StretchRobotTelemetry:
    MAGIC = 1464995588
    WIRE_BYTES = 24
    def __init__(self, runstop_active_bit=0, homed_ready_bit=1, pack_voltage_mv=12800, lift_meas_mm=618, arm_meas_mm=279):
        self.runstop_active_bit = runstop_active_bit
        self.homed_ready_bit = homed_ready_bit
        self.pack_voltage_mv = pack_voltage_mv
        self.lift_meas_mm = lift_meas_mm
        self.arm_meas_mm = arm_meas_mm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.runstop_active_bit, int) and not isinstance(self.runstop_active_bit, bool) and 0 <= self.runstop_active_bit <= 1 and isinstance(self.homed_ready_bit, int) and not isinstance(self.homed_ready_bit, bool) and 0 <= self.homed_ready_bit <= 1 and isinstance(self.pack_voltage_mv, int) and not isinstance(self.pack_voltage_mv, bool) and 10500 <= self.pack_voltage_mv <= 14600 and isinstance(self.lift_meas_mm, int) and not isinstance(self.lift_meas_mm, bool) and 0 <= self.lift_meas_mm <= 1100 and isinstance(self.arm_meas_mm, int) and not isinstance(self.arm_meas_mm, bool) and 0 <= self.arm_meas_mm <= 520)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.runstop_active_bit, self.homed_ready_bit, self.pack_voltage_mv, self.lift_meas_mm, self.arm_meas_mm)
        if out is not None:
            if len(out) < 24: return -1
            out[:24] = raw; return 24
        return raw
    @classmethod
    def decode(cls, data):
        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)
        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)
        else: return None
        if len(b) != 24: return None
        mg, v0, v1, v2, v3, v4 = struct.unpack('<6i', b)
        if mg != cls.MAGIC: return None
        r = cls(runstop_active_bit=v0, homed_ready_bit=v1, pack_voltage_mv=v2, lift_meas_mm=v3, arm_meas_mm=v4)
        return r if r.validate() else None

class StretchHomingModeClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def home_and_set_runstop(self, cmd, *, capacity=256):
        if not isinstance(cmd, StretchRunstopModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class StretchBaseLiftArmClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def move_base_lift_and_arm(self, cmd, *, capacity=256):
        if not isinstance(cmd, StretchMobileArmCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class StretchWristGripperHeadClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def set_dex_wrist_and_gripper(self, cmd, *, capacity=256):
        if not isinstance(cmd, StretchDexWristGripperCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class StretchTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def unpack_wacc_status(self, cmd, *, capacity=256):
        if not isinstance(cmd, StretchRobotTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 31
MUJOCO_NV = 29
MUJOCO_NU = 8
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current,",
]
_NATIVE_GROUP_CHUNKS = [
    ",vendor_native,",
]
def has_native_method(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_METHOD_CHUNKS)
def has_native_group(name):
    if not isinstance(name, str) or not name or ',' in name: return False
    needle = ',' + name + ','
    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)
_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([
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
])
def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)
def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff
def mujoco_admit_target_mrad(angle_mrad):
    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000
def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):
    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    q = (num // 1000) if num >= 0 else -((-num) // 1000)
    if q > 1000: return 1000
    if q < -1000: return -1000
    return q
def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):
    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):
        return -1 if out is not None else None
    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)
    struct.pack_into('<Q', buf, 0, seq)
    struct.pack_into('<Q', buf, 8, deadline_ns)
    struct.pack_into('<Q', buf, 32, seq)
    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)
    struct.pack_into('<Q', buf, 280, deadline_ns)
    if out is not None:
        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1
        try: out[:288] = buf
        except TypeError: return -1
        return 288
    return bytes(buf)
def mujoco_decode_driver_result(frame):
    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame
    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])
    else: return None
    if len(b) < 24: return None
    st, bl, sq = struct.unpack_from('<3Q', b, 0)
    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}
