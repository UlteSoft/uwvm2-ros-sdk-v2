if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.franka.v1"
    variable default_version 198145
    variable default_profile_id 2696821091
    variable has_profile 1
    variable has_rt 1
    variable profile_count 121
    variable wire_type_count 172
    variable official_record_count 200
    variable official_constant_count 89
    variable route_count 13431
    variable route_sample_count 16
    variable feedback_route_count 2039
    variable command_route_count 11392
    variable rt_op_count 14
    variable native_method_count 122
    variable operations [list \
        [list franka.version] \
        [list franka.profile] \
        [list franka.wire.decode] \
        [list franka.wire.encode] \
        [list franka.rt.compute] \
        [list franka.rt.validate] \
        [list franka.feedback.submit] \
        [list franka.feedback.take] \
        [list franka.command.submit] \
        [list franka.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 0 0 0 0 242 63 0 0 0 0 0 0 240 191 0 0 0 0 0 0 232 191 0 0 0 0 0 0 240 63 0 0 0 0 0 0 208 63 0 0 0 0 0 0 240 191 0 0 0 0 0 0 160 63 0 0 0 0 0 0 176 191 0 0 0 0 0 0 192 63 0 0 0 0 0 0 208 191]
    variable record_fields [list {position 0 1 12 8 0 {0 0 0 0 0 0 240 191}} {desired_position 1 1 28 8 0 {0 0 0 0 0 0 240 63}} {commanded_position 2 1 44 8 0 {0 0 0 0 0 0 240 191}} {commanded_velocity 3 1 60 8 0 {0 0 0 0 0 0 176 191}} {commanded_acceleration 4 1 76 8 0 {0 0 0 0 0 0 208 191}}]
    array set profiles {
        PROFILE_LIBFRANKA_0_1_0 3150428748 PROFILE_LIBFRANKA_0_10_0 2160523800 PROFILE_LIBFRANKA_0_11_0 1738811519 PROFILE_LIBFRANKA_0_12_0 2860076366
        PROFILE_LIBFRANKA_0_12_1 2876853985 PROFILE_LIBFRANKA_0_13_0 290828853 PROFILE_LIBFRANKA_0_13_1 274051234 PROFILE_LIBFRANKA_0_13_2 257273615
        PROFILE_LIBFRANKA_0_13_3 240495996 PROFILE_LIBFRANKA_0_13_4 223718377 PROFILE_LIBFRANKA_0_13_5 206940758 PROFILE_LIBFRANKA_0_13_6 190163139
        PROFILE_LIBFRANKA_0_14_0 2893388428 PROFILE_LIBFRANKA_0_14_1 2910166047 PROFILE_LIBFRANKA_0_14_2 2926943666 PROFILE_LIBFRANKA_0_15_0 313798323
        PROFILE_LIBFRANKA_0_15_1 297020704 PROFILE_LIBFRANKA_0_15_2 347353561 PROFILE_LIBFRANKA_0_15_3 330575942 PROFILE_LIBFRANKA_0_16_0 3587718114
        PROFILE_LIBFRANKA_0_16_1 3604495733 PROFILE_LIBFRANKA_0_17_0 3166005833 PROFILE_LIBFRANKA_0_18_0 1473598112 PROFILE_LIBFRANKA_0_18_1 1490375731
        PROFILE_LIBFRANKA_0_18_2 1507153350 PROFILE_LIBFRANKA_0_19_0 1583546759 PROFILE_LIBFRANKA_0_2_0 3423046153 PROFILE_LIBFRANKA_0_20_0 248562299
        PROFILE_LIBFRANKA_0_20_1 231784680 PROFILE_LIBFRANKA_0_20_2 282117537 PROFILE_LIBFRANKA_0_20_3 265339918 PROFILE_LIBFRANKA_0_20_4 315672775
        PROFILE_LIBFRANKA_0_20_5 298895156 PROFILE_LIBFRANKA_0_21_0 670274580 PROFILE_LIBFRANKA_0_21_1 687052199 PROFILE_LIBFRANKA_0_21_2 703829818
        PROFILE_LIBFRANKA_0_21_3 720607437 PROFILE_LIBFRANKA_0_3_0 3844758434 PROFILE_LIBFRANKA_0_4_0 1995851839 PROFILE_LIBFRANKA_0_5_0 2417564120
        PROFILE_LIBFRANKA_0_6_0 547869173 PROFILE_LIBFRANKA_0_7_0 3117116686 PROFILE_LIBFRANKA_0_7_1 3133894305 PROFILE_LIBFRANKA_0_8_0 2568228827
        PROFILE_LIBFRANKA_0_9_0 842509044 PROFILE_LIBFRANKA_0_9_1 859286663 PROFILE_LIBFRANKA_0_9_2 876064282 PROFILE_PYLIBFRANKA_0_20_2 338020798
        PROFILE_PYLIBFRANKA_0_20_3 354798417 PROFILE_PYLIBFRANKA_0_20_4 371576036 PROFILE_PYLIBFRANKA_0_20_5 388353655 PROFILE_PYLIBFRANKA_0_21_1 4160942956
        PROFILE_PYLIBFRANKA_0_21_2 4211275813 PROFILE_PYLIBFRANKA_0_21_3 4194498194 PROFILE_ROS1_0_1_0 207590073 PROFILE_ROS1_0_1_1 190812454
        PROFILE_ROS1_0_1_2 174034835 PROFILE_ROS1_0_10_0 1183551211 PROFILE_ROS1_0_10_1 1166773592 PROFILE_ROS1_0_10_2 1217106449
        PROFILE_ROS1_0_2_0 2061719548 PROFILE_ROS1_0_2_1 2078497167 PROFILE_ROS1_0_2_2 2095274786 PROFILE_ROS1_0_3_0 1640007267
        PROFILE_ROS1_0_4_0 2038750078 PROFILE_ROS1_0_4_1 2055527697 PROFILE_ROS1_0_5_0 3774915621 PROFILE_ROS1_0_6_0 3486732744
        PROFILE_ROS1_0_7_0 907142639 PROFILE_ROS1_0_7_1 890365020 PROFILE_ROS1_0_8_0 484483354 PROFILE_ROS1_0_8_1 501260973
        PROFILE_ROS1_0_8_2 450928116 PROFILE_ROS1_0_9_0 52325313 PROFILE_ROS1_0_9_1 35547694 PROFILE_ROS2_0_1_0 1271179488
        PROFILE_ROS2_0_1_10 479725433 PROFILE_ROS2_0_1_11 462947814 PROFILE_ROS2_0_1_12 446170195 PROFILE_ROS2_0_1_13 429392576
        PROFILE_ROS2_0_1_15 530058290 PROFILE_ROS2_0_1_3 1321512345 PROFILE_ROS2_0_1_4 1338289964 PROFILE_ROS2_0_1_5 1355067583
        PROFILE_ROS2_0_1_6 1371845202 PROFILE_ROS2_0_1_7 1388622821 PROFILE_ROS2_0_1_8 1405400440 PROFILE_ROS2_0_1_9 1422178059
        PROFILE_ROS2_1_0_0 3676036820 PROFILE_ROS2_1_0_1 3692814439 PROFILE_ROS2_1_0_2 3709592058 PROFILE_ROS2_1_1_0 3254324539
        PROFILE_ROS2_2_0_0 222466029 PROFILE_ROS2_2_0_1 205688410 PROFILE_ROS2_2_0_2 188910791 PROFILE_ROS2_2_0_3 172133172
        PROFILE_ROS2_2_0_4 155355553 PROFILE_ROS2_2_1_0 107294502 PROFILE_ROS2_2_2_0 1665225815 PROFILE_ROS2_2_3_0 1555277168
        PROFILE_ROS2_2_4_0 3113208481 PROFILE_ROS2_2_5_0 1377042938 PROFILE_ROS2_2_5_1 1393820557 PROFILE_ROS2_2_6_0 2392867563
        PROFILE_ROS2_2_7_0 2825025604 PROFILE_ROS2_2_7_1 2841803223 PROFILE_ROS2_3_0_0 2522597594 PROFILE_ROS2_3_1_0 2090439553
        PROFILE_ROS2_3_1_1 2073661934 PROFILE_ROS2_3_2_0 1802256676 PROFILE_ROS2_3_2_1 1819034295 PROFILE_ROS2_3_2_2 1835811914
        PROFILE_ROS2_3_3_0 3538422219 PROFILE_ROS2_3_4_0 1252849158 PROFILE_ROS2_3_4_1 1269626777 PROFILE_ROS2_3_5_0 3515452749
        PROFILE_ROS2_3_5_1 3498675130 PROFILE_ROS2_3_5_2 3481897511 PROFILE_ROS2_3_5_3 3465119892 PROFILE_ROS2_3_6_0 2680043472
        PROFILE_ROS2_3_6_1 2696821091
    }
    array set wire_types {
        WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST 26861737 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST 28580658 WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE 92045115 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644
        WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT 169612047 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE 174931075 WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST 179576370 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043
        WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE 202607566 WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE 222037854 WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE 229149636 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE 233314272
        WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST 235347292 WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT 277953604 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE 280592501 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489
        WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE 380105111 WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND 386927652 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED 400168000 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST 404153913
        WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL 406361709 WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST 448457499 WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE 481395734 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE 504552599
        WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST 542806126 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST 614564063 WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK 627255842 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851
        WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE 703391163 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE 757954533 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST 765262326 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE 771025729
        WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST 810821551 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE 844970356 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846 WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST 1025597306
        WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL 1039016086 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533 WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST 1103391130
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT 1139690655 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST 1169489373 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE 1170734897
        WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE 1225660329 WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT 1226830404 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE 1246216812 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST 1315100854
        WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST 1320202076 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST 1327966933 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST 1334204997 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE 1352355064
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST 1370595381 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST 1413612435
        WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL 1445393477 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE 1461439035 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST 1468558181 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807
        WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST 1497749012 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST 1553841429 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA 1593484027
        WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT 1621096399 WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS 1625496971 WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE 1628919209 WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST 1706587520
        WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST 1721025914 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST 1727757592 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST 1759063465 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST 1782591349
        WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST 1805987810 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST 1862482225 WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE 1872740098 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL 1888508601
        WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY 1939916691 WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW 1941384227 WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS 1968888547 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST 1970925239
        WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE 2016114201 WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE 2055112269 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE 2064257995
        WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT 2159287147 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST 2164356777
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK 2217820413 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE 2232704643 WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE 2284089328
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE 2287607014 WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH 2294980202 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST 2355596921 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE 2382477975
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST 2407245185 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE 2430634955 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK 2443909577 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST 2481692989
        WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS 2499705607 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK 2508624141 WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED 2560675523 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK 2564137944
        WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED 2583135253 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE 2612483939 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210
        WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST 2783876061 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE 2792830924 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008
        WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED 2824307337 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED 2848275800 WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS 2867622930 WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED 2868157576
        WIRE_TYPE_STD_MSGS_MSG_BOOL 2889004680 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE 2967587723 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE 2972935882 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862
        WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL 2979292822 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT 3038253594 WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST 3062975735 WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE 3092262346
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST 3102730890 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL 3110734428 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE 3171409643 WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE 3174275568
        WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE 3196941331 WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS 3214075491 WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK 3332886562 WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE 3341134063
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST 3351620800 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE 3354987035 WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST 3363372077 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL 3366687993
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE 3459683853 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON 3494655707 WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE 3505427558
        WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE 3536423228 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE 3617021779
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE 3679247612 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273
        WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE 3691508246 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED 3741478445 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE 3748546959
        WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST 3750995219 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE 3795275358 WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL 3835670089 WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE 3840813490
        WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST 3852387557 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK 3910217405 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE 3988577023 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049
        WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE 4016294070 WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE 4024462732 WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY 4048259678 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345
        WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST 4123542794 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE 4127604903 WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE 4154321835 WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION 4232383136
        WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST 4236421635 WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE 4247756938 WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE 4248762343 WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE 4285933505
    }
    variable official_records [list \
        "unique_identifier_msgs/msg/UUID" \
        "builtin_interfaces/msg/Time" \
        "action_msgs/msg/GoalInfo" \
        "action_msgs/msg/GoalStatus" \
        "action_msgs/msg/GoalStatusArray" \
        "service_msgs/msg/ServiceEventInfo" \
        "action_msgs/srv/CancelGoal_Request" \
        "action_msgs/srv/CancelGoal_Response" \
        "action_msgs/srv/CancelGoal_Event" \
        "franka_msgs/action/ErrorRecovery_Feedback" \
        "franka_msgs/action/ErrorRecovery_FeedbackMessage" \
        "franka_msgs/action/ErrorRecovery_GetResult_Request" \
        "franka_msgs/action/ErrorRecovery_Result" \
        "franka_msgs/action/ErrorRecovery_GetResult_Response" \
        "franka_msgs/action/ErrorRecovery_GetResult_Event" \
        "franka_msgs/action/ErrorRecovery_Goal" \
        "franka_msgs/action/ErrorRecovery_SendGoal_Request" \
        "franka_msgs/action/ErrorRecovery_SendGoal_Response" \
        "franka_msgs/action/ErrorRecovery_SendGoal_Event" \
        "franka_msgs/action/Grasp_Feedback" \
        "franka_msgs/action/Grasp_FeedbackMessage" \
        "franka_msgs/action/Grasp_GetResult_Request" \
        "franka_msgs/action/Grasp_Result" \
        "franka_msgs/action/Grasp_GetResult_Response" \
        "franka_msgs/action/Grasp_GetResult_Event" \
        "franka_msgs/msg/GraspEpsilon" \
        "franka_msgs/action/Grasp_Goal" \
        "franka_msgs/action/Grasp_SendGoal_Request" \
        "franka_msgs/action/Grasp_SendGoal_Response" \
        "franka_msgs/action/Grasp_SendGoal_Event" \
        "franka_msgs/action/Homing_Feedback" \
        "franka_msgs/action/Homing_FeedbackMessage" \
        "franka_msgs/action/Homing_GetResult_Request" \
        "franka_msgs/action/Homing_Result" \
        "franka_msgs/action/Homing_GetResult_Response" \
        "franka_msgs/action/Homing_GetResult_Event" \
        "franka_msgs/action/Homing_Goal" \
        "franka_msgs/action/Homing_SendGoal_Request" \
        "franka_msgs/action/Homing_SendGoal_Response" \
        "franka_msgs/action/Homing_SendGoal_Event" \
        "franka_msgs/action/Move_Feedback" \
        "franka_msgs/action/Move_FeedbackMessage" \
        "franka_msgs/action/Move_GetResult_Request" \
        "franka_msgs/action/Move_Result" \
        "franka_msgs/action/Move_GetResult_Response" \
        "franka_msgs/action/Move_GetResult_Event" \
        "franka_msgs/action/Move_Goal" \
        "franka_msgs/action/Move_SendGoal_Request" \
        "franka_msgs/action/Move_SendGoal_Response" \
        "franka_msgs/action/Move_SendGoal_Event" \
        "franka_msgs/msg/TargetStatus" \
        "franka_msgs/action/PTPMotion_Feedback" \
        "franka_msgs/action/PTPMotion_FeedbackMessage" \
        "franka_msgs/action/PTPMotion_GetResult_Request" \
        "franka_msgs/action/PTPMotion_Result" \
        "franka_msgs/action/PTPMotion_GetResult_Response" \
        "franka_msgs/action/PTPMotion_GetResult_Event" \
        "franka_msgs/action/PTPMotion_Goal" \
        "franka_msgs/action/PTPMotion_SendGoal_Request" \
        "franka_msgs/action/PTPMotion_SendGoal_Response" \
        "franka_msgs/action/PTPMotion_SendGoal_Event" \
        "geometry_msgs/msg/Vector3" \
        "franka_msgs/msg/CollisionIndicators" \
        "franka_msgs/msg/Elbow" \
        "franka_msgs/msg/Errors" \
        "std_msgs/msg/Header" \
        "sensor_msgs/msg/JointState" \
        "geometry_msgs/msg/Wrench" \
        "geometry_msgs/msg/WrenchStamped" \
        "geometry_msgs/msg/Inertia" \
        "geometry_msgs/msg/InertiaStamped" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseStamped" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/TwistStamped" \
        "geometry_msgs/msg/Accel" \
        "geometry_msgs/msg/AccelStamped" \
        "geometry_msgs/msg/Vector3Stamped" \
        "franka_msgs/msg/FrankaRobotState" \
        "franka_msgs/srv/SetCartesianStiffness_Request" \
        "franka_msgs/srv/SetCartesianStiffness_Response" \
        "franka_msgs/srv/SetCartesianStiffness_Event" \
        "franka_msgs/srv/SetForceTorqueCollisionBehavior_Request" \
        "franka_msgs/srv/SetForceTorqueCollisionBehavior_Response" \
        "franka_msgs/srv/SetForceTorqueCollisionBehavior_Event" \
        "franka_msgs/srv/SetFullCollisionBehavior_Request" \
        "franka_msgs/srv/SetFullCollisionBehavior_Response" \
        "franka_msgs/srv/SetFullCollisionBehavior_Event" \
        "franka_msgs/srv/SetJointStiffness_Request" \
        "franka_msgs/srv/SetJointStiffness_Response" \
        "franka_msgs/srv/SetJointStiffness_Event" \
        "franka_msgs/srv/SetLoad_Request" \
        "franka_msgs/srv/SetLoad_Response" \
        "franka_msgs/srv/SetLoad_Event" \
        "franka_msgs/srv/SetStiffnessFrame_Request" \
        "franka_msgs/srv/SetStiffnessFrame_Response" \
        "franka_msgs/srv/SetStiffnessFrame_Event" \
        "franka_msgs/srv/SetTCPFrame_Request" \
        "franka_msgs/srv/SetTCPFrame_Response" \
        "franka_msgs/srv/SetTCPFrame_Event" \
        "franka_spine_msgs/action/MoveAbsolute_Feedback" \
        "franka_spine_msgs/action/MoveAbsolute_FeedbackMessage" \
        "franka_spine_msgs/action/MoveAbsolute_GetResult_Request" \
        "franka_spine_msgs/action/MoveAbsolute_Result" \
        "franka_spine_msgs/action/MoveAbsolute_GetResult_Response" \
        "franka_spine_msgs/action/MoveAbsolute_GetResult_Event" \
        "franka_spine_msgs/action/MoveAbsolute_Goal" \
        "franka_spine_msgs/action/MoveAbsolute_SendGoal_Request" \
        "franka_spine_msgs/action/MoveAbsolute_SendGoal_Response" \
        "franka_spine_msgs/action/MoveAbsolute_SendGoal_Event" \
        "franka_spine_msgs/msg/UserLimits" \
        "franka_spine_msgs/msg/SpineParameters" \
        "franka_spine_msgs/msg/SpinePosition" \
        "franka_spine_msgs/msg/SpineState" \
        "franka_spine_msgs/srv/FaultReset_Request" \
        "franka_spine_msgs/srv/FaultReset_Response" \
        "franka_spine_msgs/srv/FaultReset_Event" \
        "franka_spine_msgs/srv/GetParameters_Request" \
        "franka_spine_msgs/srv/GetParameters_Response" \
        "franka_spine_msgs/srv/GetParameters_Event" \
        "franka_spine_msgs/srv/GetPosition_Request" \
        "franka_spine_msgs/srv/GetPosition_Response" \
        "franka_spine_msgs/srv/GetPosition_Event" \
        "franka_spine_msgs/srv/GetSpineState_Request" \
        "franka_spine_msgs/srv/GetSpineState_Response" \
        "franka_spine_msgs/srv/GetSpineState_Event" \
        "franka_spine_msgs/srv/Halt_Request" \
        "franka_spine_msgs/srv/Halt_Response" \
        "franka_spine_msgs/srv/Halt_Event" \
        "franka_spine_msgs/srv/SwitchOff_Request" \
        "franka_spine_msgs/srv/SwitchOff_Response" \
        "franka_spine_msgs/srv/SwitchOff_Event" \
        "franka_spine_msgs/srv/SwitchOn_Request" \
        "franka_spine_msgs/srv/SwitchOn_Response" \
        "franka_spine_msgs/srv/SwitchOn_Event" \
        "builtin_interfaces/msg/Duration" \
        "control_msgs/action/FollowJointTrajectory_Feedback" \
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Request" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Response" \
        "control_msgs/action/FollowJointTrajectory_Goal" \
        "control_msgs/action/FollowJointTrajectory_Result" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Request" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Response" \
        "control_msgs/action/GripperCommand_Feedback" \
        "control_msgs/action/GripperCommand_FeedbackMessage" \
        "control_msgs/action/GripperCommand_GetResult_Request" \
        "control_msgs/action/GripperCommand_GetResult_Response" \
        "control_msgs/action/GripperCommand_Goal" \
        "control_msgs/action/GripperCommand_Result" \
        "control_msgs/action/GripperCommand_SendGoal_Request" \
        "control_msgs/action/GripperCommand_SendGoal_Response" \
        "control_msgs/msg/GripperCommand" \
        "control_msgs/msg/JointComponentTolerance" \
        "control_msgs/msg/JointTolerance" \
        "franka_fci/msg/HttpReply" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response" \
        "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response" \
        "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request" \
        "franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response" \
        "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request" \
        "franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response" \
        "geometry_msgs/msg/PoseWithCovariance" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/TransformStamped" \
        "geometry_msgs/msg/TwistWithCovariance" \
        "nav_msgs/msg/Odometry" \
        "sensor_msgs/msg/BatteryState" \
        "std_msgs/msg/Bool" \
        "std_srvs/srv/Trigger_Request" \
        "std_srvs/srv/Trigger_Response" \
        "tf2_msgs/msg/TFMessage" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
    ]
    variable routes [list \
        "/libfranka/Gripper/readOnce_2f7ea1253d54" \
        "/libfranka/Robot/readOnce_5f240c9df64c" \
        "/libfranka/Gripper/readOnce_2f7ea1253d54" \
        "/libfranka/Robot/readOnce_5f240c9df64c" \
        "/libfranka/VacuumGripper/readOnce_9b95285c9264" \
        "/libfranka/ActiveControl/readOnce_3abe296b3955" \
        "/libfranka/CartesianPose/CartesianPose_12b492039855" \
        "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79" \
        "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" \
        "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb" \
        "/libfranka/Duration/Duration_277182aaddc0" \
        "/libfranka/Gripper/Gripper_eaf72f5aedab" \
        "/libfranka/Gripper/grasp_bce9bca8ab5d" \
        "/libfranka/Gripper/homing_1a9dc4f35a5b" \
        "/libfranka/Gripper/move_18b6a892ca85" \
        "/libfranka/Gripper/stop_c19b42c1db00" \
    ]
    array set official_constants {
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN 0
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED 1
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING 2
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING 3
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED 4
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED 5
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED 6
        CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT 0
        CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED 1
        CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT 2
        CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED 3
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE 0
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED 1
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID 2
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED 3
        CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE 0
        CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING 1
        CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED 2
        CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED 3
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER 0
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE 1
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE 2
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING 3
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX 4
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED 5
        CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY 6
        CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE 1
        CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE 0
        CONST_FRANKA_FRAME_KENDEFFECTOR 8
        CONST_FRANKA_FRAME_KFLANGE 7
        CONST_FRANKA_FRAME_KJOINT1 0
        CONST_FRANKA_FRAME_KJOINT2 1
        CONST_FRANKA_FRAME_KJOINT3 2
        CONST_FRANKA_FRAME_KJOINT4 3
        CONST_FRANKA_FRAME_KJOINT5 4
        CONST_FRANKA_FRAME_KJOINT6 5
        CONST_FRANKA_FRAME_KJOINT7 6
        CONST_FRANKA_FRAME_KSTIFFNESS 9
        CONST_FRANKA_REALTIMECONFIG_KENFORCE 0
        CONST_FRANKA_REALTIMECONFIG_KIGNORE 1
        CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY 6
        CONST_FRANKA_ROBOTMODE_KGUIDING 3
        CONST_FRANKA_ROBOTMODE_KIDLE 1
        CONST_FRANKA_ROBOTMODE_KMOVE 2
        CONST_FRANKA_ROBOTMODE_KOTHER 0
        CONST_FRANKA_ROBOTMODE_KREFLEX 4
        CONST_FRANKA_ROBOTMODE_KUSERSTOPPED 5
        CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 0
        CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 1
        CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 2
        CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 3
        CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN 0
        CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE 2
        CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED 3
        CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW 1
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED -5
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL -1
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS -2
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP -3
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED -4
        CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL 0
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION 5
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION 4
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS 1
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS 2
        CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS 3
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD 6
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD 3
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD 1
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT 2
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE 4
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE 8
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN 0
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE 5
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE 7
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING 1
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING 2
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL 4
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING 3
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN 0
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE 4
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN 6
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION 2
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO 3
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD 5
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH 1
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY 7
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN 0
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA 8
    }
    array set rt_operations {
        1232880649 "gripper_motion_latch"
        2109818221 "gripper_motion_latch"
        3009754277 "gripper_motion_latch"
        4260184489 "gripper_motion_latch"
        2718100971 "gripper_motion_latch"
        1522955617 "gripper_motion_latch"
        3072569626 "gripper_motion_latch"
        3217916999 "gripper_motion_latch"
        888183795 "gripper_motion_latch"
        1540695730 "gripper_motion_latch"
        1348431311 "homogeneous_pose_validate"
        3155763269 "elbow_sign_validate"
        2641506101 "rate_limit_7dof"
        1874912192 "lowpass_filter"
    }
    array set route_roles {
        "/libfranka/Gripper/readOnce_2f7ea1253d54" feedback
        "/libfranka/Robot/readOnce_5f240c9df64c" feedback
        "/libfranka/VacuumGripper/readOnce_9b95285c9264" feedback
        "/libfranka/ActiveControl/readOnce_3abe296b3955" feedback
        "/libfranka/CartesianPose/CartesianPose_12b492039855" command
        "/libfranka/CartesianPose/CartesianPose_b6edc0d63b79" command
        "/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde" command
        "/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb" command
        "/libfranka/Duration/Duration_277182aaddc0" command
        "/libfranka/Gripper/Gripper_eaf72f5aedab" command
        "/libfranka/Gripper/grasp_bce9bca8ab5d" command
        "/libfranka/Gripper/homing_1a9dc4f35a5b" command
        "/libfranka/Gripper/move_18b6a892ca85" command
        "/libfranka/Gripper/stop_c19b42c1db00" command
    }
    array set official_record_set {}
    foreach _k $official_records { set official_record_set($_k) 1 }
    array set route_set {}
    foreach _k $routes { set route_set($_k) 1 }
    proc _plat_is_u32 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 4294967295} }
    proc _plat_is_u64 {v} { expr {[regexp {^(?:0|[1-9][0-9]*)$} $v] && $v <= 18446744073709551615} }
    proc _plat_is_bytes {b min} { if {[catch {llength $b} len] || $len < $min} { return 0 }; foreach x $b { if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 } }; return 1 }
    proc has_official_record {name} { variable official_record_set; info exists official_record_set($name) }
    proc has_route {ep} { variable route_set; info exists route_set($ep) }
    proc route_role {ep} { variable route_roles; if {[info exists route_roles($ep)]} { return $route_roles($ep) }; return {} }
    proc agp_page_count {total_len page_cap} { if {![_plat_is_u64 $total_len] || $total_len == 0 || ![_plat_is_u32 $page_cap] || $page_cap == 0} { return 0 }; expr {($total_len - 1) / $page_cap + 1} }
    proc rt_op_name {tid} { variable rt_operations; if {[info exists rt_operations($tid)]} { return $rt_operations($tid) }; return {} }
    proc agp_encode_page {flags total_len page_offset payload} {
        if {![_plat_is_u32 $flags] || ![_plat_is_u64 $total_len] || ![_plat_is_u32 $page_offset] || ![_plat_is_bytes $payload 0]} { return {} }
        set plen [llength $payload]
        if {$plen > 4294967295 || ($page_offset + $plen) > $total_len} { return {} }
        set out {65 71 80 1}
        set fl [expr {$flags}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($fl >> ($i * 8)) & 0xff}] }
        set tl [expr {$total_len}]; for {set i 0} {$i < 8} {incr i} { lappend out [expr {($tl >> ($i * 8)) & 0xff}] }
        set off [expr {$page_offset}]; for {set i 0} {$i < 4} {incr i} { lappend out [expr {($off >> ($i * 8)) & 0xff}] }
        for {set i 0} {$i < 4} {incr i} { lappend out [expr {($plen >> ($i * 8)) & 0xff}] }
        foreach b $payload { lappend out $b }
        return $out
    }
    proc agp_decode_page {frame} {
        if {![_plat_is_bytes $frame 24]} { return {} }
        set n [llength $frame]
        if {[lindex $frame 0] != 65 || [lindex $frame 1] != 71 || [lindex $frame 2] != 80 || [lindex $frame 3] != 1} { return {} }
        set fl 0; for {set i 0} {$i < 4} {incr i} { set fl [expr {$fl | ([lindex $frame [expr {4 + $i}]] << ($i * 8))}] }
        set tl 0; for {set i 0} {$i < 8} {incr i} { set tl [expr {$tl | ([lindex $frame [expr {8 + $i}]] << ($i * 8))}] }
        set off 0; for {set i 0} {$i < 4} {incr i} { set off [expr {$off | ([lindex $frame [expr {16 + $i}]] << ($i * 8))}] }
        set pl 0; for {set i 0} {$i < 4} {incr i} { set pl [expr {$pl | ([lindex $frame [expr {20 + $i}]] << ($i * 8))}] }
        if {(24 + $pl) != $n || ($off + $pl) > $tl} { return {} }
        return [list $fl $tl $off $pl [lrange $frame 24 end]]
    }

    proc sample_observation {} {
        variable record_fields
        set rec [dict create]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            dict set rec $name $smp
        }
        return $rec
    }

    proc decode_observation {data} {
        variable record_fields
        set n [llength $data]
        if {$n == 0} { return {} }
        set rec [dict create _wire $data]
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            set v [::uwrosv2_obs::project_bytes $data $n 1 $num $idx loc]
            if {[llength $v] == 0} { return {} }
            dict set rec $name $v
            dict set rec _positions $name $loc
        }
        return $rec
    }

    proc encode_observation {rec} {
        variable sample_frame; variable record_fields
        set out $sample_frame
        if {[dict exists $rec _wire]} { set out [dict get $rec _wire] }
        foreach f $record_fields {
            lassign $f name num idx off w big smp
            if {[catch {dict exists $rec $name} ok] || !$ok} { return {} }
            if {[dict exists $rec _positions $name]} { lassign [dict get $rec _positions $name] off big }
            set v [dict get $rec $name]
            if {[catch {llength $v} vlen] || $vlen != $w} { return {} }
            for {set k 0} {$k < $w} {incr k} {
                set si [expr {$big ? ($w - 1 - $k) : $k}]
                lset out [expr {$off + $k}] [expr {[lindex $v $si] & 0xff}]
            }
        }
        return $out
    }

    proc encode_command_envelope {seq payload} {
        if {![_plat_is_u64 $seq] || ![_plat_is_bytes $payload 0]} { return {} }
        set out {}
        set s [expr {$seq}]
        for {set i 0} {$i < 8} {incr i} {
            lappend out [expr {($s >> ($i * 8)) & 0xff}]
        }
        foreach b $payload { lappend out $b }
        return $out
    }

    proc decode_feedback_envelope {frame} {
        if {![_plat_is_bytes $frame 8]} { return {} }
        set seq 0
        for {set i 0} {$i < 8} {incr i} {
            set b [lindex $frame $i]
            set seq [expr {$seq | ($b << ($i * 8))}]
        }
        set payload [lrange $frame 8 end]
        return [list $seq $payload]
    }

    proc version {{transport {}}} {
        variable default_version
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.command.result" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc rt_compute {selector src {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.rt.compute" $selector $mem $src]] }
        if {[llength $src] == 0} { return [list 22 {}] }
        return [list 0 $src]
    }
    proc rt_validate {selector src {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "franka.rt.validate" $selector $mem $src]] }
        if {[llength $src] == 0} { return [list 22 {}] }
        return [list 0 $src]
    }
    proc submit_command_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [command_submit $env $cap $mem $transport]
    }
    proc submit_feedback_seq {seq payload {cap 0} {mem 0} {transport {}}} {
        set env [encode_command_envelope $seq $payload]
        if {[llength $env] == 0} { return [list 22 {}] }
        return [feedback_submit $env $cap $mem $transport]
    }
    proc encode_observation_wire {rec {tid 0} {big 0} {mem 0} {transport {}}} {
        set raw [encode_observation $rec]
        if {[llength $raw] == 0} { return [list 22 {}] }
        return [encode_wire $tid $raw $big $mem $transport]
    }
    variable domain_dof 7
    variable domain_control_hz 1000
    variable domain_records [list FrankaModeCmd FrankaJointMotionCmd FrankaGripperGraspCmd FrankaModelTelemetry]
    variable domain_subsystems [list FrankaModeRecoveryClient FrankaArmMotionClient FrankaGripperClient FrankaModelTelemetryClient]
    array set domain_enums {
        FRANKA_MODE_OTHER 0
        FRANKA_MODE_IDLE 1
        FRANKA_MODE_MOVE 2
        FRANKA_MODE_GUIDING 3
        FRANKA_MODE_REFLEX 4
        FRANKA_MODE_RECOVERY 6
        FRANKA_CTRL_JOINT_IMPEDANCE 0
        FRANKA_CTRL_CARTESIAN_IMPEDANCE 1
    }
    proc write_i32_le {v} {
        set u [expr {wide($v) & 0xffffffff}]
        return [list [expr {$u & 0xff}] [expr {($u >> 8) & 0xff}] [expr {($u >> 16) & 0xff}] [expr {($u >> 24) & 0xff}]]
    }
    proc read_i32_le {b o} {
        set u [expr {([lindex $b $o] & 0xff) | (([lindex $b [expr {$o+1}]] & 0xff) << 8) | (([lindex $b [expr {$o+2}]] & 0xff) << 16) | (([lindex $b [expr {$o+3}]] & 0xff) << 24)}]
        if {$u >= 2147483648} { return [expr {$u - 4294967296}] }
        return $u
    }
    proc is_int_in {v lo hi} {
        return [expr {[regexp {^-?(?:0|[1-9][0-9]*)$} $v] && wide($v) >= $lo && wide($v) <= $hi}]
    }
    proc is_bytes24 {b} {
        if {[catch {llength $b} n] || $n != 24} { return 0 }
        foreach x $b {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc franka_mode_cmd_sample {} { return [dict create robot_mode_req 2 controller_mode 0 error_recovery_flag 1 rt_enforce_flag 1 collision_torque_mnm 20000] }
    proc franka_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_req] || ![is_int_in [dict get $r robot_mode_req] 0 6]} { return 0 }
        if {![dict exists $r controller_mode] || ![is_int_in [dict get $r controller_mode] 0 3]} { return 0 }
        if {![dict exists $r error_recovery_flag] || ![is_int_in [dict get $r error_recovery_flag] 0 1]} { return 0 }
        if {![dict exists $r rt_enforce_flag] || ![is_int_in [dict get $r rt_enforce_flag] 0 1]} { return 0 }
        if {![dict exists $r collision_torque_mnm] || ![is_int_in [dict get $r collision_torque_mnm] 1000 100000]} { return 0 }
        return 1
    }
    proc franka_mode_cmd_encode {r} {
        if {![franka_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995329]
        foreach _wb [write_i32_le [dict get $r robot_mode_req]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r controller_mode]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r error_recovery_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rt_enforce_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r collision_torque_mnm]] { lappend out $_wb }
        return $out
    }
    proc franka_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995329} { return {} }
        set r [dict create robot_mode_req [read_i32_le $b 4] controller_mode [read_i32_le $b 8] error_recovery_flag [read_i32_le $b 12] rt_enforce_flag [read_i32_le $b 16] collision_torque_mnm [read_i32_le $b 20]]
        if {[franka_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc franka_joint_motion_cmd_sample {} { return [dict create motion_type_code 1 joint_index 2 pos_q_mrad 450 vel_dq_mrad_s 600 torque_tau_mnm 12000] }
    proc franka_joint_motion_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r motion_type_code] || ![is_int_in [dict get $r motion_type_code] 0 3]} { return 0 }
        if {![dict exists $r joint_index] || ![is_int_in [dict get $r joint_index] 0 6]} { return 0 }
        if {![dict exists $r pos_q_mrad] || ![is_int_in [dict get $r pos_q_mrad] -2897 2897]} { return 0 }
        if {![dict exists $r vel_dq_mrad_s] || ![is_int_in [dict get $r vel_dq_mrad_s] -2175 2175]} { return 0 }
        if {![dict exists $r torque_tau_mnm] || ![is_int_in [dict get $r torque_tau_mnm] -87000 87000]} { return 0 }
        return 1
    }
    proc franka_joint_motion_cmd_encode {r} {
        if {![franka_joint_motion_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995330]
        foreach _wb [write_i32_le [dict get $r motion_type_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vel_dq_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_tau_mnm]] { lappend out $_wb }
        return $out
    }
    proc franka_joint_motion_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995330} { return {} }
        set r [dict create motion_type_code [read_i32_le $b 4] joint_index [read_i32_le $b 8] pos_q_mrad [read_i32_le $b 12] vel_dq_mrad_s [read_i32_le $b 16] torque_tau_mnm [read_i32_le $b 20]]
        if {[franka_joint_motion_cmd_validate $r]} { return $r }; return {}
    }
    proc franka_gripper_grasp_cmd_sample {} { return [dict create gripper_op_code 2 target_width_um 40000 speed_um_s 35000 grasp_force_mn 25000 eps_outer_um 2000] }
    proc franka_gripper_grasp_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_op_code] || ![is_int_in [dict get $r gripper_op_code] 0 3]} { return 0 }
        if {![dict exists $r target_width_um] || ![is_int_in [dict get $r target_width_um] 0 80000]} { return 0 }
        if {![dict exists $r speed_um_s] || ![is_int_in [dict get $r speed_um_s] 1000 100000]} { return 0 }
        if {![dict exists $r grasp_force_mn] || ![is_int_in [dict get $r grasp_force_mn] 1000 140000]} { return 0 }
        if {![dict exists $r eps_outer_um] || ![is_int_in [dict get $r eps_outer_um] 0 10000]} { return 0 }
        return 1
    }
    proc franka_gripper_grasp_cmd_encode {r} {
        if {![franka_gripper_grasp_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995331]
        foreach _wb [write_i32_le [dict get $r gripper_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_width_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_um_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r grasp_force_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r eps_outer_um]] { lappend out $_wb }
        return $out
    }
    proc franka_gripper_grasp_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995331} { return {} }
        set r [dict create gripper_op_code [read_i32_le $b 4] target_width_um [read_i32_le $b 8] speed_um_s [read_i32_le $b 12] grasp_force_mn [read_i32_le $b 16] eps_outer_um [read_i32_le $b 20]]
        if {[franka_gripper_grasp_cmd_validate $r]} { return $r }; return {}
    }
    proc franka_model_telemetry_sample {} { return [dict create robot_mode_state 2 control_rate_pct 99 meas_q_mrad 448 ext_tau_mnm 850 contact_flag_mask 0] }
    proc franka_model_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_state] || ![is_int_in [dict get $r robot_mode_state] 0 6]} { return 0 }
        if {![dict exists $r control_rate_pct] || ![is_int_in [dict get $r control_rate_pct] 0 100]} { return 0 }
        if {![dict exists $r meas_q_mrad] || ![is_int_in [dict get $r meas_q_mrad] -2897 2897]} { return 0 }
        if {![dict exists $r ext_tau_mnm] || ![is_int_in [dict get $r ext_tau_mnm] -87000 87000]} { return 0 }
        if {![dict exists $r contact_flag_mask] || ![is_int_in [dict get $r contact_flag_mask] 0 127]} { return 0 }
        return 1
    }
    proc franka_model_telemetry_encode {r} {
        if {![franka_model_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464995332]
        foreach _wb [write_i32_le [dict get $r robot_mode_state]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r control_rate_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ext_tau_mnm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r contact_flag_mask]] { lappend out $_wb }
        return $out
    }
    proc franka_model_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995332} { return {} }
        set r [dict create robot_mode_state [read_i32_le $b 4] control_rate_pct [read_i32_le $b 8] meas_q_mrad [read_i32_le $b 12] ext_tau_mnm [read_i32_le $b 16] contact_flag_mask [read_i32_le $b 20]]
        if {[franka_model_telemetry_validate $r]} { return $r }; return {}
    }
    variable _franka_mode_recovery_client_seq 1
    proc franka_mode_recovery_client_recover_and_set_collision {cmd {cap 0} {mem 0} {transport {}}} {
        variable _franka_mode_recovery_client_seq
        set wire [franka_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_franka_mode_recovery_client_seq; incr _franka_mode_recovery_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _franka_arm_motion_client_seq 1
    proc franka_arm_motion_client_send_rt_joint_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _franka_arm_motion_client_seq
        set wire [franka_joint_motion_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_franka_arm_motion_client_seq; incr _franka_arm_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _franka_gripper_client_seq 1
    proc franka_gripper_client_execute_grasp_action {cmd {cap 0} {mem 0} {transport {}}} {
        variable _franka_gripper_client_seq
        set wire [franka_gripper_grasp_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_franka_gripper_client_seq; incr _franka_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _franka_model_telemetry_client_seq 1
    proc franka_model_telemetry_client_decode_robot_state_and_elbow {cmd {cap 0} {mem 0} {transport {}}} {
        variable _franka_model_telemetry_client_seq
        set wire [franka_model_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_franka_model_telemetry_client_seq; incr _franka_model_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 9
    variable mujoco_nv 9
    variable mujoco_nu 8
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce," \
        ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian," \
        ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose," \
    ]
    variable native_group_chunks [list \
        ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper," \
    ]
    array set native_method_set {}
    foreach _ch $native_method_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_method_set($_k) 1 } } }
    array set native_group_set {}
    foreach _ch $native_group_chunks { foreach _k [split [string trim $_ch ","] ","] { if {$_k ne ""} { set native_group_set($_k) 1 } } }
    proc has_native_method {name} {
        variable native_method_set
        return [info exists native_method_set($name)]
    }
    proc has_native_group {name} {
        variable native_group_set
        return [info exists native_group_set($name)]
    }
    variable mujoco_submit_template_288 [list \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        8 1 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 \
        1 0 0 0 0 0 0 0 19 0 0 0 0 0 0 0 \
        115 105 109 117 108 97 116 105 111 110 46 112 111 115 105 116 \
        105 111 110 32 0 0 0 0 0 0 0 36 174 149 136 66 \
        81 32 232 249 128 106 124 177 103 119 153 177 76 231 217 21 \
        232 47 195 59 126 246 177 105 126 188 196 25 0 0 0 0 \
        0 0 0 115 105 109 117 108 97 116 105 111 110 46 114 97 \
        100 105 97 110 46 108 111 103 105 99 97 108 32 0 0 0 \
        0 0 0 0 221 100 142 193 224 11 176 172 99 68 14 33 \
        34 201 227 220 155 233 230 53 255 59 178 247 124 138 69 58 \
        32 4 170 36 16 0 0 0 0 0 0 0 115 105 109 117 \
        108 97 116 105 111 110 46 106 111 105 110 116 4 0 0 0 \
        0 0 0 0 108 101 54 52 8 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
        0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 \
    ]
    proc write_u64_le_list {outVar off v} {
        upvar 1 $outVar out
        set wv [expr {$v}]
        for {set i 0} {$i < 8} {incr i} {
            lset out [expr {$off + $i}] [expr {($wv >> (8 * $i)) & 0xff}]
        }
    }
    proc read_u64_le {b o} {
        set r 0
        for {set i 0} {$i < 8} {incr i} {
            set r [expr {$r | (([lindex $b [expr {$o + $i}]] & 0xff) << (8 * $i))}]
        }
        return $r
    }
    proc is_int_any {v} { return [regexp {^-?(?:0|[1-9][0-9]*)$} $v] }
    proc is_u64 {v} {
        if {![regexp {^(?:0|[1-9][0-9]*)$} $v]} { return 0 }
        return [expr {$v <= 18446744073709551615}]
    }
    proc is_bytes_min {b n} {
        if {[catch {llength $b} len] || $len < $n} { return 0 }
        foreach x [lrange $b 0 [expr {$n - 1}]] {
            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }
        }
        return 1
    }
    proc mrad_f64_le_bytes {angle_mrad} {
        set a [expr {wide($angle_mrad)}]
        if {$a == 0} { return {0 0 0 0 0 0 0 0} }
        set sign [expr {$a < 0 ? 1 : 0}]
        set n [expr {$a < 0 ? -$a : $a}]
        set d 1000; set e 0
        while {$n >= ($d * 2)} { set d [expr {$d * 2}]; incr e }
        while {$n < $d} { set n [expr {$n * 2}]; incr e -1 }
        set n [expr {$n - $d}]
        set hi20 0; set mid16 0; set lo16 0
        for {set i 0} {$i < 20} {incr i} { set n [expr {$n * 2}]; set hi20 [expr {$hi20 * 2}]; if {$n >= $d} { incr hi20; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set mid16 [expr {$mid16 * 2}]; if {$n >= $d} { incr mid16; set n [expr {$n - $d}] } }
        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set lo16 [expr {$lo16 * 2}]; if {$n >= $d} { incr lo16; set n [expr {$n - $d}] } }
        if {($n * 2) > $d || (($n * 2) == $d && ($lo16 & 1) == 1)} {
            incr lo16
            if {$lo16 == 65536} { set lo16 0; incr mid16; if {$mid16 == 65536} { set mid16 0; incr hi20; if {$hi20 == 1048576} { set hi20 0; incr e } } }
        }
        set b45 [expr {$hi20 & 65535}]
        set b67 [expr {(($sign * 2048 + ($e + 1023)) * 16) + ($hi20 >> 16)}]
        return [list [expr {$lo16 & 255}] [expr {($lo16 >> 8) & 255}] [expr {$mid16 & 255}] [expr {($mid16 >> 8) & 255}] [expr {$b45 & 255}] [expr {($b45 >> 8) & 255}] [expr {$b67 & 255}] [expr {($b67 >> 8) & 255}]]
    }
    proc mujoco_admit_target_mrad {angle_mrad} {
        return [is_int_in $angle_mrad -1000 1000]
    }
    proc mujoco_compute_pd_milli {target_mrad qpos_mrad qvel_mrad_s} {
        if {![is_int_any $target_mrad] || ![is_int_any $qpos_mrad] || ![is_int_any $qvel_mrad_s]} { return {} }
        set num [expr {2000 * ($target_mrad - $qpos_mrad) - 100 * $qvel_mrad_s}]
        set pos [expr {$num < 0 ? -$num : $num}]
        set mag [expr {$pos / 1000}]
        set q [expr {$num < 0 ? -$mag : $mag}]
        if {$q > 1000} { return 1000 }
        if {$q < -1000} { return -1000 }
        return $q
    }
    proc mujoco_encode_driver_submit {seq deadline_ns angle_mrad} {
        variable mujoco_submit_template_288
        if {![is_u64 $seq] || ![is_u64 $deadline_ns] || ![mujoco_admit_target_mrad $angle_mrad]} { return {} }
        set out $mujoco_submit_template_288
        write_u64_le_list out 0 $seq
        write_u64_le_list out 8 $deadline_ns
        write_u64_le_list out 32 $seq
        set fb [mrad_f64_le_bytes $angle_mrad]
        for {set i 0} {$i < 8} {incr i} { lset out [expr {256 + $i}] [lindex $fb $i] }
        write_u64_le_list out 280 $deadline_ns
        return $out
    }
    proc mujoco_decode_driver_result {frame} {
        if {![is_bytes_min $frame 24]} { return {} }
        return [dict create remote_status [read_u64_le $frame 0] body_len [read_u64_le $frame 8] echoed_seq [read_u64_le $frame 16]]
    }
}
