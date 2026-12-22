"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for franka."""
import struct
from _uwros_runtime import raw as _raw
from uwrosv2.memory import Buffer
import franka_observation as _obs

EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1"
DEFAULT_VERSION = 198145
DEFAULT_PROFILE_ID = 2696821091
HAS_PROFILE = True
HAS_RT = True
BIG_ENDIAN_CDR_FLAG = 1 << 32
RMW_BUFFER_FLAG = 1 << 33
PROFILE_COUNT = 121
WIRE_TYPE_COUNT = 172
OFFICIAL_RECORD_COUNT = 200
OFFICIAL_CONSTANT_COUNT = 89
ROUTE_COUNT = 13431
ROUTE_SAMPLE_COUNT = 16
FEEDBACK_ROUTE_COUNT = 2039
COMMAND_ROUTE_COUNT = 11392
RT_OP_COUNT = 14
NATIVE_METHOD_COUNT = 122
SAMPLE_FRAME = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 242, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 232, 191, 0, 0, 0, 0, 0, 0, 240, 63, 0, 0, 0, 0, 0, 0, 208, 63, 0, 0, 0, 0, 0, 0, 240, 191, 0, 0, 0, 0, 0, 0, 160, 63, 0, 0, 0, 0, 0, 0, 176, 191, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 208, 191])

class Profiles:
    PROFILE_LIBFRANKA_0_1_0 = 3150428748
    PROFILE_LIBFRANKA_0_10_0 = 2160523800
    PROFILE_LIBFRANKA_0_11_0 = 1738811519
    PROFILE_LIBFRANKA_0_12_0 = 2860076366
    PROFILE_LIBFRANKA_0_12_1 = 2876853985
    PROFILE_LIBFRANKA_0_13_0 = 290828853
    PROFILE_LIBFRANKA_0_13_1 = 274051234
    PROFILE_LIBFRANKA_0_13_2 = 257273615
    PROFILE_LIBFRANKA_0_13_3 = 240495996
    PROFILE_LIBFRANKA_0_13_4 = 223718377
    PROFILE_LIBFRANKA_0_13_5 = 206940758
    PROFILE_LIBFRANKA_0_13_6 = 190163139
    PROFILE_LIBFRANKA_0_14_0 = 2893388428
    PROFILE_LIBFRANKA_0_14_1 = 2910166047
    PROFILE_LIBFRANKA_0_14_2 = 2926943666
    PROFILE_LIBFRANKA_0_15_0 = 313798323
    PROFILE_LIBFRANKA_0_15_1 = 297020704
    PROFILE_LIBFRANKA_0_15_2 = 347353561
    PROFILE_LIBFRANKA_0_15_3 = 330575942
    PROFILE_LIBFRANKA_0_16_0 = 3587718114
    PROFILE_LIBFRANKA_0_16_1 = 3604495733
    PROFILE_LIBFRANKA_0_17_0 = 3166005833
    PROFILE_LIBFRANKA_0_18_0 = 1473598112
    PROFILE_LIBFRANKA_0_18_1 = 1490375731
    PROFILE_LIBFRANKA_0_18_2 = 1507153350
    PROFILE_LIBFRANKA_0_19_0 = 1583546759
    PROFILE_LIBFRANKA_0_2_0 = 3423046153
    PROFILE_LIBFRANKA_0_20_0 = 248562299
    PROFILE_LIBFRANKA_0_20_1 = 231784680
    PROFILE_LIBFRANKA_0_20_2 = 282117537
    PROFILE_LIBFRANKA_0_20_3 = 265339918
    PROFILE_LIBFRANKA_0_20_4 = 315672775
    PROFILE_LIBFRANKA_0_20_5 = 298895156
    PROFILE_LIBFRANKA_0_21_0 = 670274580
    PROFILE_LIBFRANKA_0_21_1 = 687052199
    PROFILE_LIBFRANKA_0_21_2 = 703829818
    PROFILE_LIBFRANKA_0_21_3 = 720607437
    PROFILE_LIBFRANKA_0_3_0 = 3844758434
    PROFILE_LIBFRANKA_0_4_0 = 1995851839
    PROFILE_LIBFRANKA_0_5_0 = 2417564120
    PROFILE_LIBFRANKA_0_6_0 = 547869173
    PROFILE_LIBFRANKA_0_7_0 = 3117116686
    PROFILE_LIBFRANKA_0_7_1 = 3133894305
    PROFILE_LIBFRANKA_0_8_0 = 2568228827
    PROFILE_LIBFRANKA_0_9_0 = 842509044
    PROFILE_LIBFRANKA_0_9_1 = 859286663
    PROFILE_LIBFRANKA_0_9_2 = 876064282
    PROFILE_PYLIBFRANKA_0_20_2 = 338020798
    PROFILE_PYLIBFRANKA_0_20_3 = 354798417
    PROFILE_PYLIBFRANKA_0_20_4 = 371576036
    PROFILE_PYLIBFRANKA_0_20_5 = 388353655
    PROFILE_PYLIBFRANKA_0_21_1 = 4160942956
    PROFILE_PYLIBFRANKA_0_21_2 = 4211275813
    PROFILE_PYLIBFRANKA_0_21_3 = 4194498194
    PROFILE_ROS1_0_1_0 = 207590073
    PROFILE_ROS1_0_1_1 = 190812454
    PROFILE_ROS1_0_1_2 = 174034835
    PROFILE_ROS1_0_10_0 = 1183551211
    PROFILE_ROS1_0_10_1 = 1166773592
    PROFILE_ROS1_0_10_2 = 1217106449
    PROFILE_ROS1_0_2_0 = 2061719548
    PROFILE_ROS1_0_2_1 = 2078497167
    PROFILE_ROS1_0_2_2 = 2095274786
    PROFILE_ROS1_0_3_0 = 1640007267
    PROFILE_ROS1_0_4_0 = 2038750078
    PROFILE_ROS1_0_4_1 = 2055527697
    PROFILE_ROS1_0_5_0 = 3774915621
    PROFILE_ROS1_0_6_0 = 3486732744
    PROFILE_ROS1_0_7_0 = 907142639
    PROFILE_ROS1_0_7_1 = 890365020
    PROFILE_ROS1_0_8_0 = 484483354
    PROFILE_ROS1_0_8_1 = 501260973
    PROFILE_ROS1_0_8_2 = 450928116
    PROFILE_ROS1_0_9_0 = 52325313
    PROFILE_ROS1_0_9_1 = 35547694
    PROFILE_ROS2_0_1_0 = 1271179488
    PROFILE_ROS2_0_1_10 = 479725433
    PROFILE_ROS2_0_1_11 = 462947814
    PROFILE_ROS2_0_1_12 = 446170195
    PROFILE_ROS2_0_1_13 = 429392576
    PROFILE_ROS2_0_1_15 = 530058290
    PROFILE_ROS2_0_1_3 = 1321512345
    PROFILE_ROS2_0_1_4 = 1338289964
    PROFILE_ROS2_0_1_5 = 1355067583
    PROFILE_ROS2_0_1_6 = 1371845202
    PROFILE_ROS2_0_1_7 = 1388622821
    PROFILE_ROS2_0_1_8 = 1405400440
    PROFILE_ROS2_0_1_9 = 1422178059
    PROFILE_ROS2_1_0_0 = 3676036820
    PROFILE_ROS2_1_0_1 = 3692814439
    PROFILE_ROS2_1_0_2 = 3709592058
    PROFILE_ROS2_1_1_0 = 3254324539
    PROFILE_ROS2_2_0_0 = 222466029
    PROFILE_ROS2_2_0_1 = 205688410
    PROFILE_ROS2_2_0_2 = 188910791
    PROFILE_ROS2_2_0_3 = 172133172
    PROFILE_ROS2_2_0_4 = 155355553
    PROFILE_ROS2_2_1_0 = 107294502
    PROFILE_ROS2_2_2_0 = 1665225815
    PROFILE_ROS2_2_3_0 = 1555277168
    PROFILE_ROS2_2_4_0 = 3113208481
    PROFILE_ROS2_2_5_0 = 1377042938
    PROFILE_ROS2_2_5_1 = 1393820557
    PROFILE_ROS2_2_6_0 = 2392867563
    PROFILE_ROS2_2_7_0 = 2825025604
    PROFILE_ROS2_2_7_1 = 2841803223
    PROFILE_ROS2_3_0_0 = 2522597594
    PROFILE_ROS2_3_1_0 = 2090439553
    PROFILE_ROS2_3_1_1 = 2073661934
    PROFILE_ROS2_3_2_0 = 1802256676
    PROFILE_ROS2_3_2_1 = 1819034295
    PROFILE_ROS2_3_2_2 = 1835811914
    PROFILE_ROS2_3_3_0 = 3538422219
    PROFILE_ROS2_3_4_0 = 1252849158
    PROFILE_ROS2_3_4_1 = 1269626777
    PROFILE_ROS2_3_5_0 = 3515452749
    PROFILE_ROS2_3_5_1 = 3498675130
    PROFILE_ROS2_3_5_2 = 3481897511
    PROFILE_ROS2_3_5_3 = 3465119892
    PROFILE_ROS2_3_6_0 = 2680043472
    PROFILE_ROS2_3_6_1 = 2696821091

class WireTypes:
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = 26861737
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = 28580658
    WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = 92045115
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = 169612047
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = 174931075
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = 179576370
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = 202607566
    WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = 222037854
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = 229149636
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = 233314272
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = 235347292
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = 277953604
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = 280592501
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = 380105111
    WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = 386927652
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = 400168000
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = 404153913
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = 406361709
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = 448457499
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = 481395734
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = 504552599
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = 542806126
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = 614564063
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = 627255842
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = 703391163
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = 757954533
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = 765262326
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = 771025729
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = 810821551
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = 844970356
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = 1025597306
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = 1039016086
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = 1103391130
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = 1139690655
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = 1169489373
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = 1170734897
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = 1225660329
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = 1226830404
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = 1246216812
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = 1315100854
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = 1320202076
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = 1327966933
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = 1334204997
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = 1352355064
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = 1370595381
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = 1413612435
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = 1445393477
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = 1461439035
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = 1468558181
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = 1497749012
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = 1553841429
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = 1593484027
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = 1621096399
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = 1625496971
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = 1628919209
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = 1706587520
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = 1721025914
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = 1727757592
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = 1759063465
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = 1782591349
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = 1805987810
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = 1862482225
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = 1888508601
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691
    WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = 1941384227
    WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = 1968888547
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = 1970925239
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = 2016114201
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = 2055112269
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = 2064257995
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = 2159287147
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = 2164356777
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = 2217820413
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = 2232704643
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = 2284089328
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = 2287607014
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = 2355596921
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = 2382477975
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = 2407245185
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = 2443909577
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = 2481692989
    WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = 2499705607
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = 2508624141
    WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = 2560675523
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = 2564137944
    WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = 2583135253
    WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = 2612483939
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = 2783876061
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = 2792830924
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = 2824307337
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = 2848275800
    WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = 2867622930
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = 2868157576
    WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = 2967587723
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = 2972935882
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = 2979292822
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = 3038253594
    WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = 3062975735
    WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = 3092262346
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = 3102730890
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = 3110734428
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = 3171409643
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = 3174275568
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = 3196941331
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = 3214075491
    WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = 3332886562
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = 3341134063
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = 3351620800
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = 3354987035
    WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = 3363372077
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = 3366687993
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = 3459683853
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368
    WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = 3494655707
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = 3505427558
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = 3536423228
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = 3679247612
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273
    WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = 3691508246
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = 3748546959
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = 3750995219
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = 3795275358
    WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = 3835670089
    WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = 3840813490
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = 3852387557
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = 3910217405
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = 3988577023
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049
    WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = 4016294070
    WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = 4024462732
    WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = 4048259678
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345
    WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = 4123542794
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = 4127604903
    WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = 4154321835
    WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = 4232383136
    WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = 4236421635
    WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = 4247756938
    WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = 4248762343
    WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = 4285933505

class OfficialConstants:
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2
    CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2
    CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5
    CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6
    CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1
    CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0
    CONST_FRANKA_FRAME_KENDEFFECTOR = 8
    CONST_FRANKA_FRAME_KFLANGE = 7
    CONST_FRANKA_FRAME_KJOINT1 = 0
    CONST_FRANKA_FRAME_KJOINT2 = 1
    CONST_FRANKA_FRAME_KJOINT3 = 2
    CONST_FRANKA_FRAME_KJOINT4 = 3
    CONST_FRANKA_FRAME_KJOINT5 = 4
    CONST_FRANKA_FRAME_KJOINT6 = 5
    CONST_FRANKA_FRAME_KJOINT7 = 6
    CONST_FRANKA_FRAME_KSTIFFNESS = 9
    CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0
    CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1
    CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6
    CONST_FRANKA_ROBOTMODE_KGUIDING = 3
    CONST_FRANKA_ROBOTMODE_KIDLE = 1
    CONST_FRANKA_ROBOTMODE_KMOVE = 2
    CONST_FRANKA_ROBOTMODE_KOTHER = 0
    CONST_FRANKA_ROBOTMODE_KREFLEX = 4
    CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2
    CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3
    CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1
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

OFFICIAL_RECORDS = (
    "unique_identifier_msgs/msg/UUID", "builtin_interfaces/msg/Time", "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus",
    "action_msgs/msg/GoalStatusArray", "service_msgs/msg/ServiceEventInfo", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
    "action_msgs/srv/CancelGoal_Event", "franka_msgs/action/ErrorRecovery_Feedback", "franka_msgs/action/ErrorRecovery_FeedbackMessage", "franka_msgs/action/ErrorRecovery_GetResult_Request",
    "franka_msgs/action/ErrorRecovery_Result", "franka_msgs/action/ErrorRecovery_GetResult_Response", "franka_msgs/action/ErrorRecovery_GetResult_Event", "franka_msgs/action/ErrorRecovery_Goal",
    "franka_msgs/action/ErrorRecovery_SendGoal_Request", "franka_msgs/action/ErrorRecovery_SendGoal_Response", "franka_msgs/action/ErrorRecovery_SendGoal_Event", "franka_msgs/action/Grasp_Feedback",
    "franka_msgs/action/Grasp_FeedbackMessage", "franka_msgs/action/Grasp_GetResult_Request", "franka_msgs/action/Grasp_Result", "franka_msgs/action/Grasp_GetResult_Response",
    "franka_msgs/action/Grasp_GetResult_Event", "franka_msgs/msg/GraspEpsilon", "franka_msgs/action/Grasp_Goal", "franka_msgs/action/Grasp_SendGoal_Request",
    "franka_msgs/action/Grasp_SendGoal_Response", "franka_msgs/action/Grasp_SendGoal_Event", "franka_msgs/action/Homing_Feedback", "franka_msgs/action/Homing_FeedbackMessage",
    "franka_msgs/action/Homing_GetResult_Request", "franka_msgs/action/Homing_Result", "franka_msgs/action/Homing_GetResult_Response", "franka_msgs/action/Homing_GetResult_Event",
    "franka_msgs/action/Homing_Goal", "franka_msgs/action/Homing_SendGoal_Request", "franka_msgs/action/Homing_SendGoal_Response", "franka_msgs/action/Homing_SendGoal_Event",
    "franka_msgs/action/Move_Feedback", "franka_msgs/action/Move_FeedbackMessage", "franka_msgs/action/Move_GetResult_Request", "franka_msgs/action/Move_Result",
    "franka_msgs/action/Move_GetResult_Response", "franka_msgs/action/Move_GetResult_Event", "franka_msgs/action/Move_Goal", "franka_msgs/action/Move_SendGoal_Request",
    "franka_msgs/action/Move_SendGoal_Response", "franka_msgs/action/Move_SendGoal_Event", "franka_msgs/msg/TargetStatus", "franka_msgs/action/PTPMotion_Feedback",
    "franka_msgs/action/PTPMotion_FeedbackMessage", "franka_msgs/action/PTPMotion_GetResult_Request", "franka_msgs/action/PTPMotion_Result", "franka_msgs/action/PTPMotion_GetResult_Response",
    "franka_msgs/action/PTPMotion_GetResult_Event", "franka_msgs/action/PTPMotion_Goal", "franka_msgs/action/PTPMotion_SendGoal_Request", "franka_msgs/action/PTPMotion_SendGoal_Response",
    "franka_msgs/action/PTPMotion_SendGoal_Event", "geometry_msgs/msg/Vector3", "franka_msgs/msg/CollisionIndicators", "franka_msgs/msg/Elbow",
    "franka_msgs/msg/Errors", "std_msgs/msg/Header", "sensor_msgs/msg/JointState", "geometry_msgs/msg/Wrench",
    "geometry_msgs/msg/WrenchStamped", "geometry_msgs/msg/Inertia", "geometry_msgs/msg/InertiaStamped", "geometry_msgs/msg/Point",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/Accel", "geometry_msgs/msg/AccelStamped", "geometry_msgs/msg/Vector3Stamped",
    "franka_msgs/msg/FrankaRobotState", "franka_msgs/srv/SetCartesianStiffness_Request", "franka_msgs/srv/SetCartesianStiffness_Response", "franka_msgs/srv/SetCartesianStiffness_Event",
    "franka_msgs/srv/SetForceTorqueCollisionBehavior_Request", "franka_msgs/srv/SetForceTorqueCollisionBehavior_Response", "franka_msgs/srv/SetForceTorqueCollisionBehavior_Event", "franka_msgs/srv/SetFullCollisionBehavior_Request",
    "franka_msgs/srv/SetFullCollisionBehavior_Response", "franka_msgs/srv/SetFullCollisionBehavior_Event", "franka_msgs/srv/SetJointStiffness_Request", "franka_msgs/srv/SetJointStiffness_Response",
    "franka_msgs/srv/SetJointStiffness_Event", "franka_msgs/srv/SetLoad_Request", "franka_msgs/srv/SetLoad_Response", "franka_msgs/srv/SetLoad_Event",
    "franka_msgs/srv/SetStiffnessFrame_Request", "franka_msgs/srv/SetStiffnessFrame_Response", "franka_msgs/srv/SetStiffnessFrame_Event", "franka_msgs/srv/SetTCPFrame_Request",
    "franka_msgs/srv/SetTCPFrame_Response", "franka_msgs/srv/SetTCPFrame_Event", "franka_spine_msgs/action/MoveAbsolute_Feedback", "franka_spine_msgs/action/MoveAbsolute_FeedbackMessage",
    "franka_spine_msgs/action/MoveAbsolute_GetResult_Request", "franka_spine_msgs/action/MoveAbsolute_Result", "franka_spine_msgs/action/MoveAbsolute_GetResult_Response", "franka_spine_msgs/action/MoveAbsolute_GetResult_Event",
    "franka_spine_msgs/action/MoveAbsolute_Goal", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Request", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Response", "franka_spine_msgs/action/MoveAbsolute_SendGoal_Event",
    "franka_spine_msgs/msg/UserLimits", "franka_spine_msgs/msg/SpineParameters", "franka_spine_msgs/msg/SpinePosition", "franka_spine_msgs/msg/SpineState",
    "franka_spine_msgs/srv/FaultReset_Request", "franka_spine_msgs/srv/FaultReset_Response", "franka_spine_msgs/srv/FaultReset_Event", "franka_spine_msgs/srv/GetParameters_Request",
    "franka_spine_msgs/srv/GetParameters_Response", "franka_spine_msgs/srv/GetParameters_Event", "franka_spine_msgs/srv/GetPosition_Request", "franka_spine_msgs/srv/GetPosition_Response",
    "franka_spine_msgs/srv/GetPosition_Event", "franka_spine_msgs/srv/GetSpineState_Request", "franka_spine_msgs/srv/GetSpineState_Response", "franka_spine_msgs/srv/GetSpineState_Event",
    "franka_spine_msgs/srv/Halt_Request", "franka_spine_msgs/srv/Halt_Response", "franka_spine_msgs/srv/Halt_Event", "franka_spine_msgs/srv/SwitchOff_Request",
    "franka_spine_msgs/srv/SwitchOff_Response", "franka_spine_msgs/srv/SwitchOff_Event", "franka_spine_msgs/srv/SwitchOn_Request", "franka_spine_msgs/srv/SwitchOn_Response",
    "franka_spine_msgs/srv/SwitchOn_Event", "builtin_interfaces/msg/Duration", "control_msgs/action/FollowJointTrajectory_Feedback", "control_msgs/action/FollowJointTrajectory_FeedbackMessage",
    "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal", "control_msgs/action/FollowJointTrajectory_Result",
    "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback", "control_msgs/action/GripperCommand_FeedbackMessage",
    "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal", "control_msgs/action/GripperCommand_Result",
    "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand", "control_msgs/msg/JointComponentTolerance",
    "control_msgs/msg/JointTolerance", "franka_fci/msg/HttpReply", "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response",
    "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response", "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response",
    "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request", "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response", "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request", "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response",
    "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request", "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response", "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request", "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response",
    "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request", "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response", "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request", "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response",
    "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request", "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response", "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request", "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response",
    "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request", "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response", "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request", "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response",
    "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request", "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response", "geometry_msgs/msg/PoseWithCovariance", "geometry_msgs/msg/Transform",
    "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/TwistWithCovariance", "nav_msgs/msg/Odometry", "sensor_msgs/msg/BatteryState",
    "std_msgs/msg/Bool", "std_srvs/srv/Trigger_Request", "std_srvs/srv/Trigger_Response", "tf2_msgs/msg/TFMessage",
    "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint"
)
ROUTES = (
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c",
    "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955", "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79",
    "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb", "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab",
    "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b", "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
)
FEEDBACK_ROUTES = (
    "/libfranka/Gripper/readOnce_2f7ea1253d54", "/libfranka/Robot/readOnce_5f240c9df64c", "/libfranka/VacuumGripper/readOnce_9b95285c9264", "/libfranka/ActiveControl/readOnce_3abe296b3955"
)
COMMAND_ROUTES = (
    "/libfranka/CartesianPose/CartesianPose_12b492039855", "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79", "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde", "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb",
    "/libfranka/Duration/Duration_277182aaddc0", "/libfranka/Gripper/Gripper_eaf72f5aedab", "/libfranka/Gripper/grasp_bce9bca8ab5d", "/libfranka/Gripper/homing_1a9dc4f35a5b",
    "/libfranka/Gripper/move_18b6a892ca85", "/libfranka/Gripper/stop_c19b42c1db00"
)
RT_OPERATIONS = {
    1232880649: "gripper_motion_latch",
    2109818221: "gripper_motion_latch",
    3009754277: "gripper_motion_latch",
    4260184489: "gripper_motion_latch",
    2718100971: "gripper_motion_latch",
    1522955617: "gripper_motion_latch",
    3072569626: "gripper_motion_latch",
    3217916999: "gripper_motion_latch",
    888183795: "gripper_motion_latch",
    1540695730: "gripper_motion_latch",
    1348431311: "homogeneous_pose_validate",
    3155763269: "elbow_sign_validate",
    2641506101: "rate_limit_7dof",
    1874912192: "lowpass_filter",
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
_OBS_REQS = ((0, 1, _obs._S_position_LE, _obs._S_position_BE, False), (1, 1, _obs._S_desired_position_LE, _obs._S_desired_position_BE, False), (2, 1, _obs._S_commanded_position_LE, _obs._S_commanded_position_BE, False), (3, 1, _obs._S_commanded_velocity_LE, _obs._S_commanded_velocity_BE, False), (4, 1, _obs._S_commanded_acceleration_LE, _obs._S_commanded_acceleration_BE, False),)
_ENC_ST_0 = struct.Struct('<d')
_ENC_ST_1 = struct.Struct('<d')
_ENC_ST_2 = struct.Struct('<d')
_ENC_ST_3 = struct.Struct('<d')
_ENC_ST_4 = struct.Struct('<d')

class ObservationRecord:
    __slots__ = ('__dict__', '_wire', '_positions')
    def __init__(self, position=-1.0, desired_position=1.0, commanded_position=-1.0, commanded_velocity=-0.0625, commanded_acceleration=-0.25):
        self._wire, self._positions = SAMPLE_FRAME, None
        self.position = position
        self.desired_position = desired_position
        self.commanded_position = commanded_position
        self.commanded_velocity = commanded_velocity
        self.commanded_acceleration = commanded_acceleration

    @classmethod
    def sample(cls):
        return cls()

    @classmethod
    def decode(cls, data):
        if not isinstance(data, (bytes, bytearray, memoryview)):
            return None
        data = bytes(data)
        positions = [None] * len(_OBS_REQS)
        vals = _obs.project_batch_raw(data, 1, _OBS_REQS, positions)
        if vals is None:
            return None
        rec = cls.__new__(cls)
        rec._wire, rec._positions = data, tuple(positions)
        rec.position = vals[0]
        rec.desired_position = vals[1]
        rec.commanded_position = vals[2]
        rec.commanded_velocity = vals[3]
        rec.commanded_acceleration = vals[4]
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
        pos, big = self._positions[0] if self._positions else (12, False)
        _ENC_ST_0.pack_into(buf, pos, self.position)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[1] if self._positions else (28, False)
        _ENC_ST_1.pack_into(buf, pos, self.desired_position)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[2] if self._positions else (44, False)
        _ENC_ST_2.pack_into(buf, pos, self.commanded_position)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[3] if self._positions else (60, False)
        _ENC_ST_3.pack_into(buf, pos, self.commanded_velocity)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
        pos, big = self._positions[4] if self._positions else (76, False)
        _ENC_ST_4.pack_into(buf, pos, self.commanded_acceleration)
        if big != False:
            buf[pos:pos+8] = buf[pos:pos+8][::-1]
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

_INDEXED_OPS = ('franka.rt.compute', 'franka.rt.validate', 'franka.wire.encode', 'franka.wire.decode', 'franka.feedback.submit', 'franka.feedback.take', 'franka.command.submit', 'franka.command.result')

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

    def version(self): return _raw("franka.version")
    def profile(self): return _raw("franka.profile")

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
        return self._call_io("franka.wire.encode", sel, src, capacity)

    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):
        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)
        return self._call_io("franka.wire.decode", sel, src, capacity)
    def rt_compute(self, selector, src, *, capacity=512): return self._call_io("franka.rt.compute", selector, src, capacity)
    def rt_validate(self, selector, src, *, capacity=512): return self._call_io("franka.rt.validate", selector, src, capacity)
    def feedback_submit(self, req, *, capacity=256): return self._call_io("franka.feedback.submit", self.capability, req, capacity)
    def feedback_take(self, req, *, capacity=256): return self._call_io("franka.feedback.take", self.capability, req, capacity)
    def command_submit(self, req, *, capacity=256): return self._call_io("franka.command.submit", self.capability, req, capacity)
    def command_result(self, req, *, capacity=256): return self._call_io("franka.command.result", self.capability, req, capacity)
    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)
    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):
        raw = rec.encode()
        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)
    def decode_observation(self, data): return ObservationRecord.decode(data)
    def encode_observation(self, rec, out=None): return rec.encode(out)

DOMAIN_DOF = 7
DOMAIN_CONTROL_HZ = 1000
class DomainEnums:
    FRANKA_MODE_OTHER = 0
    FRANKA_MODE_IDLE = 1
    FRANKA_MODE_MOVE = 2
    FRANKA_MODE_GUIDING = 3
    FRANKA_MODE_REFLEX = 4
    FRANKA_MODE_RECOVERY = 6
    FRANKA_CTRL_JOINT_IMPEDANCE = 0
    FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1

class FrankaModeCmd:
    MAGIC = 1464995329
    WIRE_BYTES = 24
    def __init__(self, robot_mode_req=2, controller_mode=0, error_recovery_flag=1, rt_enforce_flag=1, collision_torque_mnm=20000):
        self.robot_mode_req = robot_mode_req
        self.controller_mode = controller_mode
        self.error_recovery_flag = error_recovery_flag
        self.rt_enforce_flag = rt_enforce_flag
        self.collision_torque_mnm = collision_torque_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.robot_mode_req, int) and not isinstance(self.robot_mode_req, bool) and 0 <= self.robot_mode_req <= 6 and isinstance(self.controller_mode, int) and not isinstance(self.controller_mode, bool) and 0 <= self.controller_mode <= 3 and isinstance(self.error_recovery_flag, int) and not isinstance(self.error_recovery_flag, bool) and 0 <= self.error_recovery_flag <= 1 and isinstance(self.rt_enforce_flag, int) and not isinstance(self.rt_enforce_flag, bool) and 0 <= self.rt_enforce_flag <= 1 and isinstance(self.collision_torque_mnm, int) and not isinstance(self.collision_torque_mnm, bool) and 1000 <= self.collision_torque_mnm <= 100000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.robot_mode_req, self.controller_mode, self.error_recovery_flag, self.rt_enforce_flag, self.collision_torque_mnm)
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
        r = cls(robot_mode_req=v0, controller_mode=v1, error_recovery_flag=v2, rt_enforce_flag=v3, collision_torque_mnm=v4)
        return r if r.validate() else None

class FrankaJointMotionCmd:
    MAGIC = 1464995330
    WIRE_BYTES = 24
    def __init__(self, motion_type_code=1, joint_index=2, pos_q_mrad=450, vel_dq_mrad_s=600, torque_tau_mnm=12000):
        self.motion_type_code = motion_type_code
        self.joint_index = joint_index
        self.pos_q_mrad = pos_q_mrad
        self.vel_dq_mrad_s = vel_dq_mrad_s
        self.torque_tau_mnm = torque_tau_mnm
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.motion_type_code, int) and not isinstance(self.motion_type_code, bool) and 0 <= self.motion_type_code <= 3 and isinstance(self.joint_index, int) and not isinstance(self.joint_index, bool) and 0 <= self.joint_index <= 6 and isinstance(self.pos_q_mrad, int) and not isinstance(self.pos_q_mrad, bool) and -2897 <= self.pos_q_mrad <= 2897 and isinstance(self.vel_dq_mrad_s, int) and not isinstance(self.vel_dq_mrad_s, bool) and -2175 <= self.vel_dq_mrad_s <= 2175 and isinstance(self.torque_tau_mnm, int) and not isinstance(self.torque_tau_mnm, bool) and -87000 <= self.torque_tau_mnm <= 87000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.motion_type_code, self.joint_index, self.pos_q_mrad, self.vel_dq_mrad_s, self.torque_tau_mnm)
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
        r = cls(motion_type_code=v0, joint_index=v1, pos_q_mrad=v2, vel_dq_mrad_s=v3, torque_tau_mnm=v4)
        return r if r.validate() else None

class FrankaGripperGraspCmd:
    MAGIC = 1464995331
    WIRE_BYTES = 24
    def __init__(self, gripper_op_code=2, target_width_um=40000, speed_um_s=35000, grasp_force_mn=25000, eps_outer_um=2000):
        self.gripper_op_code = gripper_op_code
        self.target_width_um = target_width_um
        self.speed_um_s = speed_um_s
        self.grasp_force_mn = grasp_force_mn
        self.eps_outer_um = eps_outer_um
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.gripper_op_code, int) and not isinstance(self.gripper_op_code, bool) and 0 <= self.gripper_op_code <= 3 and isinstance(self.target_width_um, int) and not isinstance(self.target_width_um, bool) and 0 <= self.target_width_um <= 80000 and isinstance(self.speed_um_s, int) and not isinstance(self.speed_um_s, bool) and 1000 <= self.speed_um_s <= 100000 and isinstance(self.grasp_force_mn, int) and not isinstance(self.grasp_force_mn, bool) and 1000 <= self.grasp_force_mn <= 140000 and isinstance(self.eps_outer_um, int) and not isinstance(self.eps_outer_um, bool) and 0 <= self.eps_outer_um <= 10000)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.gripper_op_code, self.target_width_um, self.speed_um_s, self.grasp_force_mn, self.eps_outer_um)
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
        r = cls(gripper_op_code=v0, target_width_um=v1, speed_um_s=v2, grasp_force_mn=v3, eps_outer_um=v4)
        return r if r.validate() else None

class FrankaModelTelemetry:
    MAGIC = 1464995332
    WIRE_BYTES = 24
    def __init__(self, robot_mode_state=2, control_rate_pct=99, meas_q_mrad=448, ext_tau_mnm=850, contact_flag_mask=0):
        self.robot_mode_state = robot_mode_state
        self.control_rate_pct = control_rate_pct
        self.meas_q_mrad = meas_q_mrad
        self.ext_tau_mnm = ext_tau_mnm
        self.contact_flag_mask = contact_flag_mask
    @classmethod
    def sample(cls): return cls()
    def validate(self):
        return (isinstance(self.robot_mode_state, int) and not isinstance(self.robot_mode_state, bool) and 0 <= self.robot_mode_state <= 6 and isinstance(self.control_rate_pct, int) and not isinstance(self.control_rate_pct, bool) and 0 <= self.control_rate_pct <= 100 and isinstance(self.meas_q_mrad, int) and not isinstance(self.meas_q_mrad, bool) and -2897 <= self.meas_q_mrad <= 2897 and isinstance(self.ext_tau_mnm, int) and not isinstance(self.ext_tau_mnm, bool) and -87000 <= self.ext_tau_mnm <= 87000 and isinstance(self.contact_flag_mask, int) and not isinstance(self.contact_flag_mask, bool) and 0 <= self.contact_flag_mask <= 127)
    def encode(self, out=None):
        if not self.validate(): return -1 if out is not None else None
        raw = struct.pack('<6i', self.MAGIC, self.robot_mode_state, self.control_rate_pct, self.meas_q_mrad, self.ext_tau_mnm, self.contact_flag_mask)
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
        r = cls(robot_mode_state=v0, control_rate_pct=v1, meas_q_mrad=v2, ext_tau_mnm=v3, contact_flag_mask=v4)
        return r if r.validate() else None

class FrankaModeRecoveryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def recover_and_set_collision(self, cmd, *, capacity=256):
        if not isinstance(cmd, FrankaModeCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FrankaArmMotionClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def send_rt_joint_command(self, cmd, *, capacity=256):
        if not isinstance(cmd, FrankaJointMotionCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FrankaGripperClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def execute_grasp_action(self, cmd, *, capacity=256):
        if not isinstance(cmd, FrankaGripperGraspCmd) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_command_seq(seq, wire, capacity=capacity)

class FrankaModelTelemetryClient:
    def __init__(self, client): self.client = client; self.next_seq = 1
    def decode_robot_state_and_elbow(self, cmd, *, capacity=256):
        if not isinstance(cmd, FrankaModelTelemetry) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)
        wire = cmd.encode()
        if wire is None: return (22, b'', 0)
        seq = self.next_seq; self.next_seq += 1
        return self.client.submit_feedback_seq(seq, wire, capacity=capacity)

MUJOCO_SUBMIT_BYTES = 288
MUJOCO_RESULT_BYTES = 40
MUJOCO_STATUS_OUT_OF_RANGE = 13
MUJOCO_NQ = 9
MUJOCO_NV = 9
MUJOCO_NU = 8
MUJOCO_DIRECT_STEPS = 128
_NATIVE_METHOD_CHUNKS = [
    ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,",
    ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,",
    ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,",
]
_NATIVE_GROUP_CHUNKS = [
    ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,",
]
_NATIVE_METHOD_SET = frozenset(k for ch in _NATIVE_METHOD_CHUNKS for k in ch.split(',') if k)
def has_native_method(name):
    return isinstance(name, str) and name in _NATIVE_METHOD_SET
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
