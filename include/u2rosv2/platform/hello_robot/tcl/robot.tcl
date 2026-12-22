if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.hello_robot.v1"
    variable default_version 512
    variable default_profile_id 2260725097
    variable has_profile 1
    variable has_rt 0
    variable profile_count 175
    variable wire_type_count 120
    variable official_record_count 120
    variable official_constant_count 103
    variable route_count 9280
    variable route_sample_count 16
    variable feedback_route_count 416
    variable command_route_count 8864
    variable rt_op_count 0
    variable native_method_count 1083
    variable operations [list \
        [list hello_robot.version] \
        [list hello_robot.profile] \
        [list hello_robot.wire.decode] \
        [list hello_robot.wire.encode] \
        [list hello_robot.feedback.submit] \
        [list hello_robot.feedback.take] \
        [list hello_robot.command.submit] \
        [list hello_robot.command.result] \
    ]
    variable sample_frame [list 0 0 0 63 0 0 0 0 0 0 24 65 136 255 0 0 0 0 1 2 0 0 0 0 0 0 120 86 52 18 0 0 0 0]
    variable record_fields [list {ax 0 0 0 4 0 {0 0 0 63}} {az 2 0 8 4 0 {0 0 24 65}} {a0 3 0 12 2 0 {136 255}} {single_tap_count 8 0 18 4 0 {1 2 0 0}} {timestamp 10 0 26 4 0 {120 86 52 18}}]
    array set profiles {
        PROFILE_AI_CLIENT_0_3_3 2405034601 PROFILE_BODY4_2026_10_21 2835648073 PROFILE_BODY4_2026_10_21_2 3616106549 PROFILE_BODY4_2026_11_2 3286626025
        PROFILE_BODY4_2026_5_12 3379923799 PROFILE_BODY4_2026_5_14 3346368561 PROFILE_BODY4_2026_5_27 3027740895 PROFILE_BODY4_2026_6_25 2380396578
        PROFILE_BODY4_2026_7_2 1167398460 PROFILE_BODY4_2026_7_3 1184176079 PROFILE_BODY4_2026_7_31 448054490 PROFILE_BODY4_2026_7_31_2 3991481450
        PROFILE_BODY4_2026_7_6 1100287984 PROFILE_BODY4_2026_7_8 1335174650 PROFILE_BODY4_2026_8_21 3828412948 PROFILE_BODY4_2026_9_11 1713631142
        PROFILE_BODY4_2026_9_4 3448911468 PROFILE_BODY_0_0_10 1124504142 PROFILE_BODY_0_0_11 1141281761 PROFILE_BODY_0_0_12 1090948904
        PROFILE_BODY_0_0_13 1107726523 PROFILE_BODY_0_0_14 1191614618 PROFILE_BODY_0_0_15 1208392237 PROFILE_BODY_0_0_16 1158059380
        PROFILE_BODY_0_0_17 1174836999 PROFILE_BODY_0_0_18 990283190 PROFILE_BODY_0_0_19 1007060809 PROFILE_BODY_0_0_20 3171123397
        PROFILE_BODY_0_0_21 3154345778 PROFILE_BODY_0_0_22 3137568159 PROFILE_BODY_0_0_23 3120790540 PROFILE_BODY_0_0_24 3104012921
        PROFILE_BODY_0_0_25 3087235302 PROFILE_BODY_0_0_26 3070457683 PROFILE_BODY_0_0_4 2657044561 PROFILE_BODY_0_0_5 2640266942
        PROFILE_BODY_0_0_7 2606711704 PROFILE_BODY_0_0_8 2589934085 PROFILE_BODY_0_0_9 2573156466 PROFILE_BODY_0_1_0 2598640918
        PROFILE_BODY_0_1_1 2615418537 PROFILE_BODY_0_1_10 18623195 PROFILE_BODY_0_1_11 1845576 PROFILE_BODY_0_1_11_DEV0 1017200027
        PROFILE_BODY_0_1_12 52178433 PROFILE_BODY_0_1_12_DEV0 357549532 PROFILE_BODY_0_1_12_DEV1 374327151 PROFILE_BODY_0_1_12_DEV2 391104770
        PROFILE_BODY_0_1_12_DEV3 407882389 PROFILE_BODY_0_1_12_DEV4 290439056 PROFILE_BODY_0_1_12_DEV5 307216675 PROFILE_BODY_0_1_12_DEV6 323994294
        PROFILE_BODY_0_1_13 35400814 PROFILE_BODY_0_1_13_DEV0 2147842357 PROFILE_BODY_0_1_14 85733671 PROFILE_BODY_0_1_15 68956052
        PROFILE_BODY_0_1_16 119288909 PROFILE_BODY_0_1_17 102511290 PROFILE_BODY_0_1_18 4179369539 PROFILE_BODY_0_1_19 4162591920
        PROFILE_BODY_0_1_2 2565085680 PROFILE_BODY_0_1_20 1863616832 PROFILE_BODY_0_1_21 1880394451 PROFILE_BODY_0_1_22 1897172070
        PROFILE_BODY_0_1_3 2581863299 PROFILE_BODY_0_1_4 2665751394 PROFILE_BODY_0_1_4_DEV0 2864685761 PROFILE_BODY_0_1_5_DEV0 1204040616
        PROFILE_BODY_0_1_5_DEV1 1220818235 PROFILE_BODY_0_1_6 2632196156 PROFILE_BODY_0_1_7 2648973775 PROFILE_BODY_0_1_8 2732861870
        PROFILE_BODY_0_1_9 2749639489 PROFILE_BODY_0_2_0 4156572231 PROFILE_BODY_0_2_1 4139794612 PROFILE_BODY_0_2_2 4190127469
        PROFILE_BODY_0_3_0 4046623584 PROFILE_BODY_0_3_1 4063401203 PROFILE_BODY_0_3_2 4080178822 PROFILE_BODY_0_3_3 4096956441
        PROFILE_BODY_0_3_4 4113734060 PROFILE_BODY_0_3_5_DEV0 2129521270 PROFILE_BODY_0_3_5_DEV1 2146298889 PROFILE_BODY_0_3_5_DEV2 2095966032
        PROFILE_BODY_0_4_0_DEV0 3325210828 PROFILE_BODY_0_4_1_DEV0 3591179813 PROFILE_BODY_0_4_10 451711434 PROFILE_BODY_0_4_11 468489053
        PROFILE_BODY_0_4_12 418156196 PROFILE_BODY_0_4_13 434933815 PROFILE_BODY_0_4_14 384600958 PROFILE_BODY_0_4_15 401378577
        PROFILE_BODY_0_4_16 351045720 PROFILE_BODY_0_4_17 367823339 PROFILE_BODY_0_4_18 317490482 PROFILE_BODY_0_4_19 334268101
        PROFILE_BODY_0_4_2_DEV0 3842198554 PROFILE_BODY_0_4_20 350898625 PROFILE_BODY_0_4_21 334121006 PROFILE_BODY_0_4_22 317343387
        PROFILE_BODY_0_4_23 300565768 PROFILE_BODY_0_4_24 418009101 PROFILE_BODY_0_4_25 401231482 PROFILE_BODY_0_4_26 384453863
        PROFILE_BODY_0_4_27 367676244 PROFILE_BODY_0_4_28 216677673 PROFILE_BODY_0_4_29 199900054 PROFILE_BODY_0_4_3_DEV0 4230998091
        PROFILE_BODY_0_4_30 250085816 PROFILE_BODY_0_4_31 266863435 PROFILE_BODY_0_4_32 283641054 PROFILE_BODY_0_4_33 300418673
        PROFILE_BODY_0_4_4_DEV0 3353352464 PROFILE_BODY_0_4_5_DEV0 3112599145 PROFILE_BODY_0_4_6_DEV0 2921933998 PROFILE_BODY_0_4_7_DEV0 3576216207
        PROFILE_BODY_0_4_8 3322798713 PROFILE_BODY_0_4_9 3306021094 PROFILE_BODY_0_5_0_DEV0 1120732105 PROFILE_BODY_0_5_1 1748077501
        PROFILE_BODY_0_5_1_DEV0 2766586864 PROFILE_BODY_0_5_2 1697744644 PROFILE_BODY_0_5_3 1714522263 PROFILE_BODY_0_5_4 1664189406
        PROFILE_BODY_0_5_5 1680967025 PROFILE_BODY_0_5_6 1630634168 PROFILE_BODY_0_5_7 1647411787 PROFILE_BODY_0_6_0 589246683
        PROFILE_BODY_0_6_1 572469064 PROFILE_BODY_0_6_2 622801921 PROFILE_BODY_0_6_3 606024302 PROFILE_BODY_0_6_4 656357159
        PROFILE_BODY_0_6_5 639579540 PROFILE_BODY_0_6_6 689912397 PROFILE_BODY_0_6_7 673134778 PROFILE_BODY_0_6_8 455025731
        PROFILE_BODY_0_7_0 3158494196 PROFILE_BODY_0_7_1 3175271815 PROFILE_BODY_0_7_10 2804537109 PROFILE_BODY_0_7_11 2787759490
        PROFILE_BODY_0_7_12 2770981871 PROFILE_BODY_0_7_13 2754204252 PROFILE_BODY_0_7_14 2737426633 PROFILE_BODY_0_7_15 2720649014
        PROFILE_BODY_0_7_16 2703871395 PROFILE_BODY_0_7_17 2687093776 PROFILE_BODY_0_7_18 2938758061 PROFILE_BODY_0_7_19 2921980442
        PROFILE_BODY_0_7_2 3192049434 PROFILE_BODY_0_7_20 2905349918 PROFILE_BODY_0_7_21 2922127537 PROFILE_BODY_0_7_22 2871794680
        PROFILE_BODY_0_7_23 2888572299 PROFILE_BODY_0_7_24 2972460394 PROFILE_BODY_0_7_25 2989238013 PROFILE_BODY_0_7_26 2938905156
        PROFILE_BODY_0_7_27 2955682775 PROFILE_BODY_0_7_28 2771128966 PROFILE_BODY_0_7_29 2787906585 PROFILE_BODY_0_7_3 3208827053
        PROFILE_BODY_0_7_30 3006162727 PROFILE_BODY_0_7_31 2989385108 PROFILE_BODY_0_7_4 3091383720 PROFILE_BODY_0_7_6 3124938958
        PROFILE_BODY_0_7_8 3024273244 PROFILE_BODY_0_7_9 3041050863 PROFILE_GALACTIC_0_2_0 505087531 PROFILE_HUMBLE_0_2_0 1301925768
        PROFILE_JAZZY_0_2_0 1300537497 PROFILE_MELODIC_0_2_0 3307980152 PROFILE_MUJOCO4_2026_5_7 2662064110 PROFILE_MUJOCO_0_5_0 974232077
        PROFILE_NOETIC_0_2_0 1046466333 PROFILE_ROS1_MASTER_0_2_0 555792169 PROFILE_STRETCH4_JAZZY_0_2_0 2260725097
    }
    array set wire_types {
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGONSTAMPED 27731427 WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE 92045115 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043
        WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_RESPONSE 209019002 WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_SENDGOAL_REQUEST 216336934 WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE 232456162 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_RESPONSE 261969784
        WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICARRAY 265191608 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCESTAMPED 379056723 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED 400168000
        WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_REQUEST 410791881 WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_RESULT 452671656 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_RESPONSE 497220313 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT 513572668
        WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACK 578427945 WIRE_TYPE_HELLO_ROBOT_SERIAL_MSG_USBFRAME 602331535 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846
        WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_REQUEST 876846328 WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER 1039484123 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GOAL 1176471202 WIRE_TYPE_STD_MSGS_MSG_STRING 1195749121 WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GETRESULT_RESPONSE 1208276023
        WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS 1229241973 WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_REQUEST 1229721565 WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO 1264000006 WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY 1303890382
        WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK 1364176134 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACKMESSAGE 1398552394 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258
        WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT 1460987083 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACK 1500781242 WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 1505041768
        WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKERARRAY 1509570000 WIRE_TYPE_DIAGNOSTIC_MSGS_MSG_KEYVALUE 1526209352 WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESISWITHPOSE 1529606835 WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_REQUEST 1542098331
        WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_REQUEST 1546736695 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCESTAMPED 1549077947 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 1666071670
        WIRE_TYPE_SENSOR_MSGS_MSG_IMU 1719955074 WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE 1731710282 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTJOG 1735752628 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GOAL 1756420151
        WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE 1872740098 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GETRESULT_REQUEST 1884041620 WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY 1939916691 WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE 1958916600
        WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST 1969367320 WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACKMESSAGE 1998823941 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION 2007778622 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_REQUEST 2017688258
        WIRE_TYPE_ROSGRAPH_MSGS_MSG_CLOCK 2032789587 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193
        WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_GOAL 2126304205 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_GETRESULT_RESPONSE 2162908813 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE 2224074000
        WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_FEEDBACKMESSAGE 2242827201 WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST 2356305858 WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE 2382950438 WIRE_TYPE_STD_SRVS_SRV_SETBOOL_REQUEST 2385052046
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE 2430634955 WIRE_TYPE_NAV_MSGS_MSG_PATH 2465935183 WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST 2503681276 WIRE_TYPE_NAV2_MSGS_SRV_RELOADDOCKDATABASE_RESPONSE 2519221657
        WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_SENDGOAL_RESPONSE 2644063790 WIRE_TYPE_VISION_MSGS_MSG_DETECTION3DARRAY 2649450038 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_FEEDBACK 2704869635 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED 2848275800
        WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE 2849356969 WIRE_TYPE_SENSOR_MSGS_MSG_MAGNETICFIELD 2879021989 WIRE_TYPE_STD_MSGS_MSG_BOOL 2889004680 WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_SENDGOAL_RESPONSE 2973667971
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_STD_MSGS_MSG_COLORRGBA 3005912773 WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER 3050940005 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT 3073711352
        WIRE_TYPE_STD_SRVS_SRV_SETBOOL_RESPONSE 3082561106 WIRE_TYPE_SENSOR_MSGS_MSG_JOY 3130898549 WIRE_TYPE_SENSOR_MSGS_MSG_LASERSCAN 3257335253 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_SENDGOAL_REQUEST 3284668379
        WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_FEEDBACKMESSAGE 3386635648 WIRE_TYPE_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT 3461040661 WIRE_TYPE_NAV2_MSGS_ACTION_NAVIGATETOPOSE_GOAL 3482099582 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368
        WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE 3505427558 WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD 3512663715 WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON 3525738587 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987
        WIRE_TYPE_VISION_MSGS_MSG_DETECTION3D 3577842101 WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE 3617021779 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE 3724410228 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991
        WIRE_TYPE_VISION_MSGS_MSG_OBJECTHYPOTHESIS 3740891698 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED 3741478445 WIRE_TYPE_VISION_MSGS_MSG_BOUNDINGBOX3D 3945943615 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049
        WIRE_TYPE_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT 4056475851 WIRE_TYPE_NAV2_MSGS_ACTION_DOCKROBOT_GETRESULT_RESPONSE 4084602068 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345 WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST 4123542794
    }
    variable official_records [list \
        "action_msgs/msg/GoalInfo" \
        "action_msgs/msg/GoalStatus" \
        "action_msgs/msg/GoalStatusArray" \
        "action_msgs/srv/CancelGoal_Request" \
        "action_msgs/srv/CancelGoal_Response" \
        "builtin_interfaces/msg/Duration" \
        "builtin_interfaces/msg/Time" \
        "control_msgs/action/FollowJointTrajectory_Feedback" \
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Request" \
        "control_msgs/action/FollowJointTrajectory_GetResult_Response" \
        "control_msgs/action/FollowJointTrajectory_Goal" \
        "control_msgs/action/FollowJointTrajectory_Result" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Request" \
        "control_msgs/action/FollowJointTrajectory_SendGoal_Response" \
        "control_msgs/msg/JointComponentTolerance" \
        "control_msgs/msg/JointJog" \
        "control_msgs/msg/JointTolerance" \
        "diagnostic_msgs/msg/DiagnosticArray" \
        "diagnostic_msgs/msg/DiagnosticStatus" \
        "diagnostic_msgs/msg/KeyValue" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Point32" \
        "geometry_msgs/msg/Polygon" \
        "geometry_msgs/msg/PolygonStamped" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseStamped" \
        "geometry_msgs/msg/PoseWithCovariance" \
        "geometry_msgs/msg/PoseWithCovarianceStamped" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/TransformStamped" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/TwistStamped" \
        "geometry_msgs/msg/TwistWithCovariance" \
        "geometry_msgs/msg/TwistWithCovarianceStamped" \
        "geometry_msgs/msg/Vector3" \
        "hello_robot_serial/msg/UsbFrame" \
        "nav2_msgs/action/ComputePathToPose_Feedback" \
        "nav2_msgs/action/ComputePathToPose_FeedbackMessage" \
        "nav2_msgs/action/ComputePathToPose_GetResult_Request" \
        "nav2_msgs/action/ComputePathToPose_GetResult_Response" \
        "nav2_msgs/action/ComputePathToPose_Goal" \
        "nav2_msgs/action/ComputePathToPose_Result" \
        "nav2_msgs/action/ComputePathToPose_SendGoal_Request" \
        "nav2_msgs/action/ComputePathToPose_SendGoal_Response" \
        "nav2_msgs/action/DockRobot_Feedback" \
        "nav2_msgs/action/DockRobot_FeedbackMessage" \
        "nav2_msgs/action/DockRobot_GetResult_Request" \
        "nav2_msgs/action/DockRobot_GetResult_Response" \
        "nav2_msgs/action/DockRobot_Goal" \
        "nav2_msgs/action/DockRobot_Result" \
        "nav2_msgs/action/DockRobot_SendGoal_Request" \
        "nav2_msgs/action/DockRobot_SendGoal_Response" \
        "nav2_msgs/action/NavigateToPose_Feedback" \
        "nav2_msgs/action/NavigateToPose_FeedbackMessage" \
        "nav2_msgs/action/NavigateToPose_GetResult_Request" \
        "nav2_msgs/action/NavigateToPose_GetResult_Response" \
        "nav2_msgs/action/NavigateToPose_Goal" \
        "nav2_msgs/action/NavigateToPose_Result" \
        "nav2_msgs/action/NavigateToPose_SendGoal_Request" \
        "nav2_msgs/action/NavigateToPose_SendGoal_Response" \
        "nav2_msgs/action/UndockRobot_Feedback" \
        "nav2_msgs/action/UndockRobot_FeedbackMessage" \
        "nav2_msgs/action/UndockRobot_GetResult_Request" \
        "nav2_msgs/action/UndockRobot_GetResult_Response" \
        "nav2_msgs/action/UndockRobot_Goal" \
        "nav2_msgs/action/UndockRobot_Result" \
        "nav2_msgs/action/UndockRobot_SendGoal_Request" \
        "nav2_msgs/action/UndockRobot_SendGoal_Response" \
        "nav2_msgs/srv/ReloadDockDatabase_Request" \
        "nav2_msgs/srv/ReloadDockDatabase_Response" \
        "nav_msgs/msg/Odometry" \
        "nav_msgs/msg/Path" \
        "rcl_interfaces/msg/Parameter" \
        "rcl_interfaces/msg/ParameterValue" \
        "rcl_interfaces/msg/SetParametersResult" \
        "rcl_interfaces/srv/GetParameters_Request" \
        "rcl_interfaces/srv/GetParameters_Response" \
        "rcl_interfaces/srv/SetParameters_Request" \
        "rcl_interfaces/srv/SetParameters_Response" \
        "rosgraph_msgs/msg/Clock" \
        "sensor_msgs/msg/BatteryState" \
        "sensor_msgs/msg/CameraInfo" \
        "sensor_msgs/msg/CompressedImage" \
        "sensor_msgs/msg/Image" \
        "sensor_msgs/msg/Imu" \
        "sensor_msgs/msg/JointState" \
        "sensor_msgs/msg/Joy" \
        "sensor_msgs/msg/LaserScan" \
        "sensor_msgs/msg/MagneticField" \
        "sensor_msgs/msg/PointCloud2" \
        "sensor_msgs/msg/PointField" \
        "sensor_msgs/msg/RegionOfInterest" \
        "std_msgs/msg/Bool" \
        "std_msgs/msg/ColorRGBA" \
        "std_msgs/msg/Float64MultiArray" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/MultiArrayDimension" \
        "std_msgs/msg/MultiArrayLayout" \
        "std_msgs/msg/String" \
        "std_srvs/srv/SetBool_Request" \
        "std_srvs/srv/SetBool_Response" \
        "std_srvs/srv/Trigger_Request" \
        "std_srvs/srv/Trigger_Response" \
        "tf2_msgs/msg/TFMessage" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
        "vision_msgs/msg/BoundingBox3D" \
        "vision_msgs/msg/Detection3D" \
        "vision_msgs/msg/Detection3DArray" \
        "vision_msgs/msg/ObjectHypothesis" \
        "vision_msgs/msg/ObjectHypothesisWithPose" \
        "visualization_msgs/msg/Marker" \
        "visualization_msgs/msg/MarkerArray" \
        "visualization_msgs/msg/MeshFile" \
        "visualization_msgs/msg/UVCoordinate" \
    ]
    variable routes [list \
        "/aruco/axes" \
        "/aruco/marker_array" \
        "/aruco/point_cloud2" \
        "/aruco/wrist_inside" \
        "/aruco/wrist_top" \
        "/backup/_action/feedback" \
        "/body/agent/query" \
        "/body/core/query" \
        "/body/motion/query" \
        "/body/simulation/query" \
        "/body/behavior/query" \
        "/body/agent/execute" \
        "/body/core/execute" \
        "/body/motion/execute" \
        "/body/simulation/execute" \
        "/body/behavior/execute" \
    ]
    array set official_constants {
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED 6
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED 1
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED 5
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING 3
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING 2
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED 4
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN 0
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED 3
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE 0
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED 1
        CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID 2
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
        CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_ERROR 2
        CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_OK 0
        CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_STALE 3
        CONST_DIAGNOSTIC_MSGS_MSG_DIAGNOSTICSTATUS_WARN 1
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OCCUPIED 206
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_GOAL_OUTSIDE_MAP 204
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_INVALID_PLANNER 201
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NONE 0
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_NO_VALID_PATH 208
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OCCUPIED 205
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_START_OUTSIDE_MAP 203
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TF_ERROR 202
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_TIMEOUT 207
        CONST_NAV2_MSGS_ACTION_COMPUTEPATHTOPOSE_RESULT_UNKNOWN 200
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_CONTROLLING 3
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_INITIAL_PERCEPTION 2
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NAV_TO_STAGING_POSE 1
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_NONE 0
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_RETRY 5
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_FEEDBACK_WAIT_FOR_CHARGE 4
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_IN_DB 901
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_DOCK_NOT_VALID 902
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CHARGE 906
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_CONTROL 905
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_DETECT_DOCK 904
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_FAILED_TO_STAGE 903
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_NONE 0
        CONST_NAV2_MSGS_ACTION_DOCKROBOT_RESULT_UNKNOWN 999
        CONST_NAV2_MSGS_ACTION_NAVIGATETOPOSE_RESULT_NONE 0
        CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_DOCK_NOT_VALID 902
        CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_FAILED_TO_CONTROL 905
        CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_NONE 0
        CONST_NAV2_MSGS_ACTION_UNDOCKROBOT_RESULT_UNKNOWN 999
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
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 7
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 8
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 3
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 5
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 1
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 4
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 6
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 2
        CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW_STRIP 12
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE 1
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST 6
        CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER 3
        CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE 2
        CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL 3
        CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST 5
        CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP 4
        CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE 10
        CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY 0
        CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS 8
        CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE 2
        CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST 7
        CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING 9
        CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST 11
    }
    array set rt_operations {
    }
    array set route_roles {
        "/aruco/axes" feedback
        "/aruco/marker_array" feedback
        "/aruco/point_cloud2" feedback
        "/aruco/wrist_inside" feedback
        "/aruco/wrist_top" feedback
        "/backup/_action/feedback" feedback
        "/body/agent/query" command
        "/body/core/query" command
        "/body/motion/query" command
        "/body/simulation/query" command
        "/body/behavior/query" command
        "/body/agent/execute" command
        "/body/core/execute" command
        "/body/motion/execute" command
        "/body/simulation/execute" command
        "/body/behavior/execute" command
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
            set v [::uwrosv2_obs::project_bytes $data $n 0 $num $idx loc]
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "hello_robot.command.result" $cap $mem $req]] }
        return [list 0 {}]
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
    variable domain_dof 5
    variable domain_control_hz 100
    variable domain_records [list StretchRunstopModeCmd StretchMobileArmCmd StretchDexWristGripperCmd StretchRobotTelemetry]
    variable domain_subsystems [list StretchHomingModeClient StretchBaseLiftArmClient StretchWristGripperHeadClient StretchTelemetryClient]
    array set domain_enums {
        STRETCH_RUNSTOP_OFF 0
        STRETCH_RUNSTOP_ON 1
        STRETCH_MODE_POSITION 1
        STRETCH_MODE_NAVIGATION 2
        STRETCH_MODE_TRAJECTORY 3
        STRETCH_HOMED_TRUE 1
        STRETCH_GRIPPER_CLOSE 0
        STRETCH_GRIPPER_OPEN 1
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
    proc stretch_runstop_mode_cmd_sample {} { return [dict create ctrl_mode_code 1 runstop_engage_bit 0 home_lift_arm_bit 1 wacc_safety_flag 1 watchdog_ms 200] }
    proc stretch_runstop_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 4]} { return 0 }
        if {![dict exists $r runstop_engage_bit] || ![is_int_in [dict get $r runstop_engage_bit] 0 1]} { return 0 }
        if {![dict exists $r home_lift_arm_bit] || ![is_int_in [dict get $r home_lift_arm_bit] 0 1]} { return 0 }
        if {![dict exists $r wacc_safety_flag] || ![is_int_in [dict get $r wacc_safety_flag] 0 1]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 20 5000]} { return 0 }
        return 1
    }
    proc stretch_runstop_mode_cmd_encode {r} {
        if {![stretch_runstop_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995585]
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r runstop_engage_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r home_lift_arm_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r wacc_safety_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc stretch_runstop_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995585} { return {} }
        set r [dict create ctrl_mode_code [read_i32_le $b 4] runstop_engage_bit [read_i32_le $b 8] home_lift_arm_bit [read_i32_le $b 12] wacc_safety_flag [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[stretch_runstop_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc stretch_mobile_arm_cmd_sample {} { return [dict create axis_group_code 1 base_vx_mm_s 220 lift_pos_mm 620 arm_ext_mm 280 base_wz_mrad_s 0] }
    proc stretch_mobile_arm_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r axis_group_code] || ![is_int_in [dict get $r axis_group_code] 0 3]} { return 0 }
        if {![dict exists $r base_vx_mm_s] || ![is_int_in [dict get $r base_vx_mm_s] -600 600]} { return 0 }
        if {![dict exists $r lift_pos_mm] || ![is_int_in [dict get $r lift_pos_mm] 0 1100]} { return 0 }
        if {![dict exists $r arm_ext_mm] || ![is_int_in [dict get $r arm_ext_mm] 0 520]} { return 0 }
        if {![dict exists $r base_wz_mrad_s] || ![is_int_in [dict get $r base_wz_mrad_s] -1500 1500]} { return 0 }
        return 1
    }
    proc stretch_mobile_arm_cmd_encode {r} {
        if {![stretch_mobile_arm_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995586]
        foreach _wb [write_i32_le [dict get $r axis_group_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r base_vx_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r lift_pos_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r arm_ext_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r base_wz_mrad_s]] { lappend out $_wb }
        return $out
    }
    proc stretch_mobile_arm_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995586} { return {} }
        set r [dict create axis_group_code [read_i32_le $b 4] base_vx_mm_s [read_i32_le $b 8] lift_pos_mm [read_i32_le $b 12] arm_ext_mm [read_i32_le $b 16] base_wz_mrad_s [read_i32_le $b 20]]
        if {[stretch_mobile_arm_cmd_validate $r]} { return $r }; return {}
    }
    proc stretch_dex_wrist_gripper_cmd_sample {} { return [dict create wrist_yaw_mrad 120 wrist_pitch_mrad -250 gripper_pct 50 head_pan_mrad 0 head_tilt_mrad -400] }
    proc stretch_dex_wrist_gripper_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r wrist_yaw_mrad] || ![is_int_in [dict get $r wrist_yaw_mrad] -1750 3900]} { return 0 }
        if {![dict exists $r wrist_pitch_mrad] || ![is_int_in [dict get $r wrist_pitch_mrad] -1570 560]} { return 0 }
        if {![dict exists $r gripper_pct] || ![is_int_in [dict get $r gripper_pct] -100 100]} { return 0 }
        if {![dict exists $r head_pan_mrad] || ![is_int_in [dict get $r head_pan_mrad] -3800 1600]} { return 0 }
        if {![dict exists $r head_tilt_mrad] || ![is_int_in [dict get $r head_tilt_mrad] -1600 450]} { return 0 }
        return 1
    }
    proc stretch_dex_wrist_gripper_cmd_encode {r} {
        if {![stretch_dex_wrist_gripper_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995587]
        foreach _wb [write_i32_le [dict get $r wrist_yaw_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r wrist_pitch_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_pan_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_tilt_mrad]] { lappend out $_wb }
        return $out
    }
    proc stretch_dex_wrist_gripper_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995587} { return {} }
        set r [dict create wrist_yaw_mrad [read_i32_le $b 4] wrist_pitch_mrad [read_i32_le $b 8] gripper_pct [read_i32_le $b 12] head_pan_mrad [read_i32_le $b 16] head_tilt_mrad [read_i32_le $b 20]]
        if {[stretch_dex_wrist_gripper_cmd_validate $r]} { return $r }; return {}
    }
    proc stretch_robot_telemetry_sample {} { return [dict create runstop_active_bit 0 homed_ready_bit 1 pack_voltage_mv 12800 lift_meas_mm 618 arm_meas_mm 279] }
    proc stretch_robot_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r runstop_active_bit] || ![is_int_in [dict get $r runstop_active_bit] 0 1]} { return 0 }
        if {![dict exists $r homed_ready_bit] || ![is_int_in [dict get $r homed_ready_bit] 0 1]} { return 0 }
        if {![dict exists $r pack_voltage_mv] || ![is_int_in [dict get $r pack_voltage_mv] 10500 14600]} { return 0 }
        if {![dict exists $r lift_meas_mm] || ![is_int_in [dict get $r lift_meas_mm] 0 1100]} { return 0 }
        if {![dict exists $r arm_meas_mm] || ![is_int_in [dict get $r arm_meas_mm] 0 520]} { return 0 }
        return 1
    }
    proc stretch_robot_telemetry_encode {r} {
        if {![stretch_robot_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464995588]
        foreach _wb [write_i32_le [dict get $r runstop_active_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r homed_ready_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pack_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r lift_meas_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r arm_meas_mm]] { lappend out $_wb }
        return $out
    }
    proc stretch_robot_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995588} { return {} }
        set r [dict create runstop_active_bit [read_i32_le $b 4] homed_ready_bit [read_i32_le $b 8] pack_voltage_mv [read_i32_le $b 12] lift_meas_mm [read_i32_le $b 16] arm_meas_mm [read_i32_le $b 20]]
        if {[stretch_robot_telemetry_validate $r]} { return $r }; return {}
    }
    variable _stretch_homing_mode_client_seq 1
    proc stretch_homing_mode_client_home_and_set_runstop {cmd {cap 0} {mem 0} {transport {}}} {
        variable _stretch_homing_mode_client_seq
        set wire [stretch_runstop_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_stretch_homing_mode_client_seq; incr _stretch_homing_mode_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _stretch_base_lift_arm_client_seq 1
    proc stretch_base_lift_arm_client_move_base_lift_and_arm {cmd {cap 0} {mem 0} {transport {}}} {
        variable _stretch_base_lift_arm_client_seq
        set wire [stretch_mobile_arm_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_stretch_base_lift_arm_client_seq; incr _stretch_base_lift_arm_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _stretch_wrist_gripper_head_client_seq 1
    proc stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper {cmd {cap 0} {mem 0} {transport {}}} {
        variable _stretch_wrist_gripper_head_client_seq
        set wire [stretch_dex_wrist_gripper_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_stretch_wrist_gripper_head_client_seq; incr _stretch_wrist_gripper_head_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _stretch_telemetry_client_seq 1
    proc stretch_telemetry_client_unpack_wacc_status {cmd {cap 0} {mem 0} {transport {}}} {
        variable _stretch_telemetry_client_seq
        set wire [stretch_robot_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_stretch_telemetry_client_seq; incr _stretch_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 31
    variable mujoco_nv 29
    variable mujoco_nu 8
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",AbstractRobotClient.at_goal,AbstractRobotClient.execute_trajectory,AbstractRobotClient.get_base_pose,AbstractRobotClient.get_pose_graph,AbstractRobotClient.get_robot_model,AbstractRobotClient.in_manipulation_mode,AbstractRobotClient.in_navigation_mode,AbstractRobotClient.last_motion_failed,AbstractRobotClient.move_base_to,AbstractRobotClient.move_to_manip_posture,AbstractRobotClient.move_to_nav_posture,AbstractRobotClient.reset,AbstractRobotClient.start,AbstractRobotClient.switch_to_navigation_mode,Arm.follow_trajectory,Arm.get_soft_motion_limits,Arm.get_trajectory_time_remaining,Arm.get_trajectory_ts,Arm.home,Arm.is_trajectory_active,Arm.motor_current_to_translate_force,Arm.motor_rad_to_translate,Arm.motor_rad_to_translate_m,Arm.move_by,Arm.move_to,Arm.pretty_print,Arm.pull_status,Arm.push_command,Arm.set_soft_motion_limit_max,Arm.set_soft_motion_limit_min,Arm.set_soft_motion_limits,Arm.set_velocity,Arm.startup,Arm.step_sentry,Arm.stop,Arm.stop_trajectory,Arm.translate_force_to_motor_current,Arm.translate_m_to_motor_rad,Arm.translate_to_motor_rad,Arm.update_trajectory,Base.check_deprecated_contact_model,Base.contact_thresh_to_motor_current,Base.enable_freewheel_mode,Base.enable_pos_incr_mode,Base.follow_trajectory,Base.get_trajectory_time_remaining,Base.get_trajectory_ts,Base.is_trajectory_active,Base.motor_current_to_rotation_effort_pct,Base.motor_current_to_rotation_pseudo_N,Base.motor_current_to_rotation_torque,Base.motor_current_to_translate_effort_pct,Base.motor_current_to_translation_force,Base.motor_current_to_translation_pseudo_N,Base.motor_rad_to_rotate,Base.motor_rad_to_translate,Base.pretty_print,Base.pull_status,Base.pull_status_async,Base.push_command,Base.reset_odometry,Base.rotate_by,Base.rotate_to_motor_rad,Base.rotation_effort_pct_to_motor_current," \
        ",Base.rotation_pseudo_N_to_motor_current,Base.rotation_to_translation,Base.rotation_torque_to_motor_current,Base.set_rotational_velocity,Base.set_translate_velocity,Base.set_velocity,Base.startup,Base.step_sentry,Base.stop,Base.stop_trajectory,Base.translate_by,Base.translate_to_motor_rad,Base.translation_effort_pct_to_motor_current,Base.translation_force_to_motor_current,Base.translation_pseudo_N_to_motor_current,Base.translation_to_rotation,Base.update_trajectory,Base.wait_for_contact,Base.wait_until_at_setpoint,Base.wait_while_is_moving,BaseController.base_vel_to_motor_vel,BaseController.compute_motor_acceleration,BaseController.compute_wheel_acceleration,BaseController.get_base_pose,BaseController.handle_move_by,BaseController.motor_vel_to_base_vel,BaseController.push_command,BaseController.update,BaseSubsystem.rotate_by,BaseSubsystem.set_velocity,BaseSubsystem.translate_by,BaseTunning.get_gains,BaseTunning.init,BaseTunning.menu,BaseTunning.plot,BaseTunning.reset,BaseTunning.set_gains,BaseTunning.set_traj,BaseTunning.update,BaseZmqServer.get_control_mode,BaseZmqServer.get_full_observation_message,BaseZmqServer.get_servo_message,BaseZmqServer.get_state_message,BaseZmqServer.handle_action,BaseZmqServer.is_running,BaseZmqServer.spin_recv,BaseZmqServer.spin_send,BaseZmqServer.spin_send_servo,BaseZmqServer.spin_send_state,BaseZmqServer.start,CalibrateIntrinsicsThreeHeadCameras.calculate_per_image_rmse,CalibrateIntrinsicsThreeHeadCameras.do_calibration,CalibrateIntrinsicsThreeHeadCameras.has_frame_been_stable,CalibrateIntrinsicsThreeHeadCameras.is_capture_request_pending,CalibrateIntrinsicsThreeHeadCameras.log_instructions,CalibrateIntrinsicsThreeHeadCameras.log_message,CalibrateIntrinsicsThreeHeadCameras.print_calibration_results," \
        ",CalibrateIntrinsicsThreeHeadCameras.process_image_frame,CalibrateIntrinsicsThreeHeadCameras.process_synced_image_frame,CalibrateIntrinsicsThreeHeadCameras.request_capture,CalibrateIntrinsicsThreeHeadCameras.reset_stability,CalibrateIntrinsicsThreeHeadCameras.save_calibration,CalibrateIntrinsicsThreeHeadCameras.show_dropped_frame,CalibrateIntrinsicsThreeHeadCameras.show_interactive_windows,CollisionArmCamera.lift_in_danger_zone,CollisionArmCamera.lift_near_danger_zone,CollisionArmCamera.pan_in_danger_zone,CollisionArmCamera.prevent_lift_raise_into_camera,CollisionArmCamera.prevent_pan_camera_into_arm,CollisionArmCamera.prevent_tilt_camera_into_arm,CollisionArmCamera.step,CollisionArmCamera.tilt_in_danger_zone,CollisionStretchGripper.dist_fingertips_forward_of_base,CollisionStretchGripper.dist_fingertips_forward_of_yaw,CollisionStretchGripper.dist_fingertips_side_of_base,CollisionStretchGripper.dist_fingertips_side_of_yaw,CollisionStretchGripper.dist_palm_past_base,CollisionStretchGripper.dist_puller_forward_of_yaw,CollisionStretchGripper.dist_puller_past_base,CollisionStretchGripper.dist_yaw_forward_of_base,CollisionStretchGripper.dist_yaw_side_of_base,CollisionStretchGripper.prevent_fingertips_lower_into_base,CollisionStretchGripper.prevent_fingtips_yaw_into_base,CollisionStretchGripper.prevent_palm_lower_into_base,CollisionStretchGripper.prevent_palm_retract_into_base,CollisionStretchGripper.prevent_puller_lower_into_base,CollisionStretchGripper.prevent_puller_retract_into_base,CollisionStretchGripper.step,CommandArm.command_button_to_motion,CommandArm.command_stick_to_motion,CommandArm.stop_motion,CommandBase.command_button_to_linear_motion,CommandBase.command_button_to_rotation_motion,CommandBase.command_stick_to_motion,CommandBase.is_fastbase_safe," \
        ",CommandBase.stop_motion,CommandGripperPosition.close_gripper,CommandGripperPosition.open_gripper,CommandGripperPosition.stop_gripper,CommandLift.command_button_to_motion,CommandLift.command_stick_to_motion,CommandLift.stop_motion,CommandParallelGripperPosition.close_gripper,CommandParallelGripperPosition.open_gripper,CommandParallelGripperPosition.stop_gripper,CommandStretchGripperPosition.close_gripper,CommandStretchGripperPosition.open_gripper,CommandStretchGripperPosition.stop_gripper,DXLEndOfArmStatusThread.run,DXLEndOfArmStatusThread.step,DXLHeadStatusThread.run,DXLHeadStatusThread.step,EndOfArm.cancel_homing,EndOfArm.change_handedness,EndOfArm.disable_torque,EndOfArm.enable_torque,EndOfArm.get_joint,EndOfArm.get_joint_configuration,EndOfArm.hold_position,EndOfArm.home,EndOfArm.home_joint,EndOfArm.is_homed,EndOfArm.is_tool_present,EndOfArm.move_by,EndOfArm.move_by_mm,EndOfArm.move_to,EndOfArm.move_to_mm,EndOfArm.pause_sentry,EndOfArm.pose,EndOfArm.pre_stow,EndOfArm.pull_status,EndOfArm.quick_stop,EndOfArm.set_velocity,EndOfArm.startup,EndOfArm.step_collision_avoidance,EndOfArm.stow,EndOfArm.unpause_sentry,EndOfArmClient.TODOwait_on_motion_finish,EndOfArmClient.TODOwait_on_motion_start,EndOfArmClient.change_handedness,EndOfArmClient.disable_torque,EndOfArmClient.do_ping,EndOfArmClient.enable_torque,EndOfArmClient.hold_position,EndOfArmClient.home,EndOfArmClient.is_homed,EndOfArmClient.is_moving,EndOfArmClient.is_tool_present,EndOfArmClient.move_by,EndOfArmClient.move_by_mm,EndOfArmClient.move_to,EndOfArmClient.move_to_mm,EndOfArmClient.pause_sentry,EndOfArmClient.pose,EndOfArmClient.quick_stop,EndOfArmClient.set_velocity,EndOfArmClient.stop,EndOfArmClient.stow,EndOfArmClient.unpause_sentry,EndOfArmClient.wait_on_motion_finish,EndOfArmClient.wait_on_motion_start," \
        ",EndOfArmForwardKinematics.tool_fk,EndOfArmLoop.enable_rate_logging,EndOfArmLoop.get_rate_log,EndOfArmLoop.is_homed,EndOfArmLoop.pull_status,EndOfArmLoop.push_command,EndOfArmLoop.startup,EndOfArmLoop.step_collision_avoidance,EndOfArmLoop.step_sentry,EndOfArmLoop.stop,EndOfArmStatusThread.run,EndOfArmStatusThread.step,GripperCameraLuxonis.focus_roi,GripperCameraLuxonis.get_frames,GripperCameraLuxonis.get_gripper_intrinsics,GripperCameraLuxonis.is_open,GripperCameraLuxonis.set_auto_exposure,GripperCameraLuxonis.set_auto_white_balance,GripperCameraLuxonis.set_manual_exposure,GripperCameraLuxonis.set_manual_white_balance,GripperCameraLuxonis.stop,GripperConversion.aperture_angle_degrees_to_servo_angle_degrees,GripperConversion.aperture_m_to_aperture_angle_degrees,GripperConversion.aperture_m_to_servo_angle_degrees,GripperConversion.aperture_to_finger_rad,GripperConversion.aperture_to_robotis,GripperConversion.aperture_to_servo,GripperConversion.finger_rad_to_aperture,GripperConversion.finger_to_robotis,GripperConversion.finger_to_servo,GripperConversion.get_status,GripperConversion.robotis_to_aperture,GripperConversion.robotis_to_finger,GripperConversion.servo_angle_degrees_to_aperture_angle_degrees,GripperConversion.servo_angle_degrees_to_aperture_m,GripperConversion.servo_to_aperture,GripperConversion.servo_to_finger,GripperConversion.status_to_all,GripperHandedness.get_joint_targets,GripperHandedness.get_name,GripperHandedness.move_to,GripperHandedness.opposite,GripperHandedness.play_sound_file,GripperSlider.close,GripperSlider.connect,GripperSlider.get_value,Head.get_joint,Head.home,Head.move_by,Head.move_to,Head.pose,Head.set_velocity,Head.startup,HeadAtlas.pixel,HeadAtlas.row_slice,HeadAtlas.uv,HomeRobotZmqClient.arm_to,HomeRobotZmqClient.at_goal," \
        ",HomeRobotZmqClient.blocking_spin,HomeRobotZmqClient.blocking_spin_rerun,HomeRobotZmqClient.blocking_spin_servo,HomeRobotZmqClient.blocking_spin_state,HomeRobotZmqClient.close_gripper,HomeRobotZmqClient.execute_trajectory,HomeRobotZmqClient.get_base_pose,HomeRobotZmqClient.get_camera_K,HomeRobotZmqClient.get_ee_pose,HomeRobotZmqClient.get_ee_rgbd,HomeRobotZmqClient.get_frame_pose,HomeRobotZmqClient.get_gripper_position,HomeRobotZmqClient.get_head_pose,HomeRobotZmqClient.get_head_rgbd,HomeRobotZmqClient.get_images,HomeRobotZmqClient.get_joint_efforts,HomeRobotZmqClient.get_joint_positions,HomeRobotZmqClient.get_joint_state,HomeRobotZmqClient.get_joint_velocities,HomeRobotZmqClient.get_observation,HomeRobotZmqClient.get_pan_tilt,HomeRobotZmqClient.get_pose_graph,HomeRobotZmqClient.get_robot_model,HomeRobotZmqClient.get_servo_observation,HomeRobotZmqClient.get_six_joints,HomeRobotZmqClient.get_zmq_context,HomeRobotZmqClient.gripper_to,HomeRobotZmqClient.head_to,HomeRobotZmqClient.in_manipulation_mode,HomeRobotZmqClient.in_navigation_mode,HomeRobotZmqClient.is_running,HomeRobotZmqClient.is_up_to_date,HomeRobotZmqClient.last_motion_failed,HomeRobotZmqClient.look_at_ee,HomeRobotZmqClient.look_front,HomeRobotZmqClient.move_base_to,HomeRobotZmqClient.move_to_manip_posture,HomeRobotZmqClient.move_to_nav_posture,HomeRobotZmqClient.open_gripper,HomeRobotZmqClient.out_of_date,HomeRobotZmqClient.reset,HomeRobotZmqClient.robot_to,HomeRobotZmqClient.say,HomeRobotZmqClient.say_sync,HomeRobotZmqClient.send_action,HomeRobotZmqClient.send_message,HomeRobotZmqClient.set_base_velocity,HomeRobotZmqClient.set_velocity,HomeRobotZmqClient.solve_ik,HomeRobotZmqClient.start,HomeRobotZmqClient.stop,HomeRobotZmqClient.switch_to_manipulation_mode,HomeRobotZmqClient.switch_to_navigation_mode," \
        ",HomeRobotZmqClient.update_servo,HomeRobotZmqClient.wait_for_waypoint,IKSolverBase.compute_fk,IKSolverBase.compute_ik,IKSolverBase.get_dof,IKSolverBase.get_frame_pose,IKSolverBase.get_num_controllable_joints,IMUBase.calculate_tilt_angle,IMUBase.get_quaternion,IMUBase.get_status,IMUBase.pretty_print,IMUBase.quat_to_ypr,IMUBase.unpack_status,Lift.follow_trajectory,Lift.get_soft_motion_limits,Lift.get_trajectory_time_remaining,Lift.get_trajectory_ts,Lift.home,Lift.is_trajectory_active,Lift.motor_current_to_translate_force,Lift.motor_rad_to_translate_m,Lift.move_by,Lift.move_to,Lift.pretty_print,Lift.pull_status,Lift.push_command,Lift.set_i_feedforward_payload,Lift.set_soft_motion_limit_max,Lift.set_soft_motion_limit_min,Lift.set_soft_motion_limits,Lift.set_velocity,Lift.startup,Lift.step_sentry,Lift.stop,Lift.stop_trajectory,Lift.translate_force_to_motor_current,Lift.translate_m_to_motor_rad,Lift.translate_to_motor_rad,Lift.update_trajectory,MobileBaseImuCalibrator.calculate_error,MobileBaseImuCalibrator.calculate_normalization,MobileBaseImuCalibrator.get_calibration_options,MobileBaseImuCalibrator.get_names_of_parameters_to_fit,MobileBaseImuCalibrator.initial_parameters,MobileBaseImuCalibrator.load_data,MobileBaseImuCalibrator.pack_parameters,MobileBaseImuCalibrator.parameter_error_term,MobileBaseImuCalibrator.post_fit_processing,MobileBaseImuCalibrator.print_data,MobileBaseImuCalibrator.qc_draw_geometries,MobileBaseImuCalibrator.set_soft_constraints,MobileBaseImuCalibrator.unpack_parameters,MobileBaseImuCalibrator.visualize_data,MobileBaseImuCalibrator.visualize_fit,OmniBase.base_vel_to_motor_vel,OmniBase.compute_motor_acceleration,OmniBase.compute_wheel_acceleration,OmniBase.disable_guarded_mode,OmniBase.enable_freewheel_mode,OmniBase.enable_guarded_mode," \
        ",OmniBase.enable_hold_mode,OmniBase.enable_pos_incr_mode,OmniBase.enable_rate_logging,OmniBase.get_odom,OmniBase.get_rate_log,OmniBase.hard_stop,OmniBase.is_homed,OmniBase.is_sync_required,OmniBase.load_rpc_results,OmniBase.motor_vel_to_base_vel,OmniBase.move_by,OmniBase.pause_transport,OmniBase.pretty_print,OmniBase.pull_status,OmniBase.push_command,OmniBase.rotate_by,OmniBase.set_curr_max_accel_w_r,OmniBase.set_curr_max_accel_xy_m,OmniBase.set_curr_max_vel_w_r,OmniBase.set_curr_max_vel_xy_m,OmniBase.set_guarded_contact_sensitivity,OmniBase.set_velocity,OmniBase.startup,OmniBase.step_sentry,OmniBase.stop,OmniBase.translate_by,OmniBase.unpause_transport,OmniBase.wait_until_at_setpoint,OmniBase.wait_while_is_moving,OmniBase.wheel_move_by,OmniBase.wheel_move_to,OmniBaseClient.enable_freewheel_mode,OmniBaseClient.enable_hold_mode,OmniBaseClient.get_guarded_contact_modes,OmniBaseClient.hard_stop,OmniBaseClient.is_moving,OmniBaseClient.rotate_by,OmniBaseClient.set_guarded_contact_sensitivity,OmniBaseClient.set_velocity,OmniBaseClient.stop,OmniBaseClient.translate_by,OmniBaseClient.wheel_move_by,OmniBaseClient.wheel_move_to,ParallelGripper.home,ParallelGripper.mm_to_servo_rad,ParallelGripper.move_by,ParallelGripper.move_by_mm,ParallelGripper.move_to,ParallelGripper.move_to_mm,ParallelGripper.pose,ParallelGripper.pretty_print,ParallelGripper.pull_status,ParallelGripper.servo_rad_to_mm,ParallelGripper.set_velocity,ParallelGripper.startup,ParallelGripper.step_sentry,ParallelGripperClient.move_by_mm,ParallelGripperClient.move_to_mm,ParallelGripperMetadata.actuator_to_aperture,ParallelGripperMetadata.actuator_to_command,ParallelGripperMetadata.aperture_to_actuator,ParallelGripperMetadata.client_class,ParallelGripperMetadata.command_to_actuator," \
        ",ParallelGripperMetadata.command_to_urdf,ParallelGripperMetadata.status_to_metadata,ParallelGripperMetadata.urdf_to_command,Pimu.board_reset,Pimu.cliff_event_reset,Pimu.get_cpu_temp,Pimu.get_current,Pimu.get_temp,Pimu.get_voltage,Pimu.imu_reset,Pimu.pack_config,Pimu.pack_trigger,Pimu.pretty_print,Pimu.pull_status,Pimu.push_command,Pimu.rpc_board_info_reply,Pimu.rpc_config_reply,Pimu.rpc_motor_sync_reply,Pimu.rpc_status_reply,Pimu.rpc_trigger_reply,Pimu.runstop_event_reset,Pimu.runstop_event_trigger,Pimu.set_buzzer_off,Pimu.set_buzzer_on,Pimu.set_fan_off,Pimu.set_fan_on,Pimu.startup,Pimu.step_sentry,Pimu.stop,Pimu.trigger_beep,Pimu.trigger_motor_sync,Pimu.unpack_board_info,Pimu.unpack_status,PimuBase.board_reset,PimuBase.cliff_event_reset,PimuBase.disable_firmware_trace,PimuBase.enable_firmware_trace,PimuBase.get_cpu_temp,PimuBase.get_current,PimuBase.get_current_charge,PimuBase.get_current_efuse,PimuBase.get_current_shunt,PimuBase.get_temp,PimuBase.get_tilt_type,PimuBase.get_voltage,PimuBase.imu_reset,PimuBase.is_ready_for_sync,PimuBase.pack_config,PimuBase.pack_trigger,PimuBase.pretty_print,PimuBase.pull_load_test,PimuBase.pull_status,PimuBase.pull_status_async,PimuBase.pull_status_aux,PimuBase.push_command,PimuBase.push_command_async,PimuBase.push_load_test,PimuBase.read_firmware_trace,PimuBase.rpc_board_info_reply,PimuBase.rpc_config_reply,PimuBase.rpc_motor_sync_reply,PimuBase.rpc_read_firmware_trace_reply,PimuBase.rpc_status_reply,PimuBase.rpc_trigger_reply,PimuBase.runstop_event_reset,PimuBase.runstop_event_trigger,PimuBase.set_buzzer_off,PimuBase.set_buzzer_on,PimuBase.set_config,PimuBase.set_fan_off,PimuBase.set_fan_on,PimuBase.startup,PimuBase.step_sentry,PimuBase.stop,PimuBase.trigger_beep,PimuBase.trigger_lightbar_test,PimuBase.trigger_motor_sync," \
        ",PimuBase.unpack_board_info,PimuBase.unpack_status,Pimu_Protocol_P0.unpack_status,Pimu_Protocol_P1.disable_firmware_trace,Pimu_Protocol_P1.enable_firmware_trace,Pimu_Protocol_P1.read_firmware_trace,Pimu_Protocol_P1.rpc_read_firmware_trace_reply,Pimu_Protocol_P1.unpack_status,Pimu_Protocol_P2.disable_firmware_trace,Pimu_Protocol_P2.enable_firmware_trace,Pimu_Protocol_P2.read_firmware_trace,Pimu_Protocol_P2.rpc_read_firmware_trace_reply,Pimu_Protocol_P2.unpack_debug_trace,Pimu_Protocol_P2.unpack_print_trace,Pimu_Protocol_P2.unpack_status,Pimu_Protocol_P3.is_ready_for_sync,Pimu_Protocol_P3.pull_load_test,Pimu_Protocol_P3.pull_status_aux,Pimu_Protocol_P3.push_load_test,Pimu_Protocol_P3.rpc_load_test_pull_reply,Pimu_Protocol_P3.rpc_load_test_push_reply,Pimu_Protocol_P3.rpc_motor_sync_reply,Pimu_Protocol_P3.rpc_status_aux_reply,Pimu_Protocol_P3.trigger_motor_sync,Pimu_Protocol_P3.unpack_motor_sync_reply,Pimu_Protocol_P3.unpack_status_aux,Pimu_Protocol_P4.unpack_status,Pimu_Protocol_P5.unpack_status,Pimu_Protocol_P6.unpack_status,PowerPeriphBase.board_reset,PowerPeriphBase.enable_rate_logging,PowerPeriphBase.get_periph_power_state,PowerPeriphBase.get_rate_log,PowerPeriphBase.get_runstop_cause,PowerPeriphBase.load_rpc_results,PowerPeriphBase.pause_transport,PowerPeriphBase.pretty_print,PowerPeriphBase.pull_status,PowerPeriphBase.push_command,PowerPeriphBase.startup,PowerPeriphBase.step_sentry,PowerPeriphBase.stop,PowerPeriphBase.trigger_motor_sync,PowerPeriphBase.unpause_transport,Robot.custom_excepthook,Robot.disable_collision_mgmt,Robot.enable_collision_mgmt,Robot.follow_trajectory,Robot.get_status,Robot.get_stow_pos,Robot.home,Robot.is_calibrated,Robot.is_homed,Robot.is_trajectory_active,Robot.pretty_print,Robot.push_command,Robot.push_command_coro," \
        ",Robot.set_guarded_contact_sensitivity,Robot.start_event_loop,Robot.startup,Robot.stop,Robot.stop_event_loop,Robot.stop_trajectory,Robot.stow,Robot.wait_command,RobotClient.clear_runstop,RobotClient.get_guarded_contact_modes,RobotClient.home,RobotClient.is_homed,RobotClient.is_moving,RobotClient.is_runstopped,RobotClient.pause_sentry,RobotClient.run,RobotClient.set_guarded_contact_sensitivity,RobotClient.stow,RobotClient.trigger_motor_sync,RobotClient.trigger_runstop,RobotClient.unpause_sentry,RobotClient.wait_command,RobotClient.wait_on_motion_finish,RobotClient.wait_on_motion_start,RobotClientLineSensorLoop.apply_tare,RobotClientLineSensorLoop.calibrated_sensors,RobotClientLineSensorLoop.is_sensor_updated,RobotClientLineSensorLoop.pull_status,RobotClientLineSensorLoop.stop,RobotClientLineSensorLoop.uncalibrated_sensors,RobotClientLineSensorLoop.wait_on_sensor_updated,RobotCollision.disable_model,RobotCollision.enable_model,RobotCollision.startup,RobotCollision.step,RobotCollisionCompute.alert,RobotCollisionCompute.is_link_in_collsion,RobotCollisionCompute.pretty_print,RobotCollisionCompute.startup,RobotCollisionCompute.step,RobotCollisionCompute.was_link_in_collsion,RobotCollisionMgmt.alert,RobotCollisionMgmt.check_pts_in_cube,RobotCollisionMgmt.disable,RobotCollisionMgmt.enable,RobotCollisionMgmt.get_joint_configuration,RobotCollisionMgmt.get_joint_motor,RobotCollisionMgmt.is_link_in_collsion,RobotCollisionMgmt.pretty_print,RobotCollisionMgmt.startup,RobotCollisionMgmt.step,RobotCollisionMgmt.stop,RobotCollisionMgmt.was_link_in_collsion,RobotCollisionModel.limit,RobotCollisionModel.step,RobotCore.clear_runstop,RobotCore.get_rate_log,RobotCore.get_status,RobotCore.get_status_aux,RobotCore.get_subsystem,RobotCore.home,RobotCore.is_homed,RobotCore.is_runstopped," \
        ",RobotCore.is_stowed,RobotCore.load_rpc_results,RobotCore.pause_transport,RobotCore.pretty_print,RobotCore.pull_status,RobotCore.pull_status_aux,RobotCore.push_command,RobotCore.startup,RobotCore.stop,RobotCore.stow,RobotCore.trigger_motor_sync,RobotCore.trigger_runstop,RobotCore.unpause_transport,RobotCore.wait_command,RobotDynamixelThread.run,RobotJoints.actuator_to_aperture,RobotJoints.actuator_to_command,RobotJoints.actuator_to_command_velocity,RobotJoints.actuator_to_normalized,RobotJoints.actuator_to_urdf,RobotJoints.actuator_to_urdf_velocity,RobotJoints.aperture_to_actuator,RobotJoints.aperture_to_normalized,RobotJoints.aperture_to_urdf,RobotJoints.command_to_actuator,RobotJoints.command_to_actuator_velocity,RobotJoints.command_to_urdf,RobotJoints.command_to_urdf_velocity,RobotJoints.conversion_gain,RobotJoints.convert_delta,RobotJoints.get_base_params,RobotJoints.get_gripper,RobotJoints.get_gripper_model,RobotJoints.get_joint_params,RobotJoints.gripper_name,RobotJoints.normalized_to_actuator,RobotJoints.normalized_to_aperture,RobotJoints.normalized_to_urdf,RobotJoints.position_independent_velocity_limit,RobotJoints.raise_joint_specific_warning,RobotJoints.to_subsystem_units,RobotJoints.urdf_to_actuator,RobotJoints.urdf_to_actuator_velocity,RobotJoints.urdf_to_aperture,RobotJoints.urdf_to_command,RobotJoints.urdf_to_command_velocity,RobotJoints.urdf_to_normalized,RobotJoints.velocity_limit,RobotModel.get_config,RobotModel.get_dof,RobotModel.get_footprint,RobotModel.set_camera_to_head,RobotModel.set_config,RobotModel.set_head_config,RobotMonitor.monitor_base_bump_event,RobotMonitor.monitor_base_cliff_event,RobotMonitor.monitor_current,RobotMonitor.monitor_dynamixel_flags,RobotMonitor.monitor_guarded_contact,RobotMonitor.monitor_over_tilt_alert," \
        ",RobotMonitor.monitor_runstop,RobotMonitor.monitor_voltage,RobotMonitor.monitor_wrist_single_tap,RobotMonitor.startup,RobotMonitor.step,RobotMovementController.start_movement,RobotMovementController.stop,RobotPose.to_dict,RobotSentry.startup,RobotSentry.step,RobotServer.cb_routine_update_controller,RobotServer.is_homed,RobotServer.pause_sentry,RobotServer.publish_status_msg,RobotServer.run_controller,RobotServer.startup,RobotServer.stop,RobotServer.unpause_sentry,RobotServer.update_cpu_status,RobotThread.run,RobotTrace.add_trace_callback,RobotTrace.cleanup,RobotTrace.default_trace,RobotTrace.get_trace,RobotTrace.step,RoutineEndOfArmHome.cancel,RoutineRobotHome.cancel,RoutineRobotStow.run,SentryOmniBaseGuardedContact.step,Stepper.board_reset,Stepper.current_to_effort,Stepper.current_to_torque,Stepper.disable_guarded_mode,Stepper.disable_runstop,Stepper.disable_sync_mode,Stepper.effort_to_current,Stepper.enable_current,Stepper.enable_freewheel,Stepper.enable_guarded_mode,Stepper.enable_hold,Stepper.enable_pos_pid,Stepper.enable_pos_traj,Stepper.enable_pos_traj_incr,Stepper.enable_runstop,Stepper.enable_safety,Stepper.enable_sync_mode,Stepper.enable_vel_pid,Stepper.enable_vel_traj,Stepper.expand_protocol_methods,Stepper.get_chip_id,Stepper.mark_position,Stepper.menu_transaction,Stepper.pack_command,Stepper.pack_gains,Stepper.pack_motion_limits,Stepper.pack_trigger,Stepper.pretty_print,Stepper.print_menu,Stepper.pull_status,Stepper.push_command,Stepper.read_encoder_calibration_from_YAML,Stepper.read_encoder_calibration_from_flash,Stepper.read_gains_from_flash,Stepper.reset_motion_gen,Stepper.reset_pos_calibrated,Stepper.rpc_board_info_reply,Stepper.rpc_command_reply,Stepper.rpc_enc_calib_reply,Stepper.rpc_gains_reply,Stepper.rpc_load_test_reply,Stepper.rpc_menu_on_reply," \
        ",Stepper.rpc_motion_limits_reply,Stepper.rpc_read_gains_from_flash_reply,Stepper.rpc_status_reply,Stepper.rpc_trigger_reply,Stepper.set_command,Stepper.set_gains,Stepper.set_load_test,Stepper.set_motion_limits,Stepper.set_pos_calibrated,Stepper.startup,Stepper.step_sentry,Stepper.stop,Stepper.torque_to_current,Stepper.turn_menu_interface_on,Stepper.turn_rpc_interface_on,Stepper.unpack_board_info,Stepper.unpack_gains,Stepper.unpack_status,Stepper.wait_until_at_setpoint,Stepper.write_encoder_calibration_to_YAML,Stepper.write_encoder_calibration_to_flash,Stepper.write_gains_to_YAML,Stepper.write_gains_to_flash,StepperAux.pull_load_test,StepperAux.pull_status_aux,StepperAux.push_load_test,StepperBase.board_reset,StepperBase.check_nan_value,StepperBase.current_to_effort,StepperBase.current_to_effort_pct,StepperBase.current_to_effort_ticks,StepperBase.current_to_torque,StepperBase.disable_firmware_trace,StepperBase.disable_guarded_mode,StepperBase.disable_runstop,StepperBase.disable_sync_mode,StepperBase.effort_pct_to_current,StepperBase.effort_ticks_to_current,StepperBase.effort_to_current,StepperBase.enable_current,StepperBase.enable_firmware_trace,StepperBase.enable_freewheel,StepperBase.enable_guarded_mode,StepperBase.enable_hold,StepperBase.enable_pos_pid,StepperBase.enable_pos_traj,StepperBase.enable_pos_traj_incr,StepperBase.enable_pos_traj_waypoint,StepperBase.enable_rate_logging,StepperBase.enable_runstop,StepperBase.enable_safety,StepperBase.enable_sync_mode,StepperBase.enable_vel_pid,StepperBase.enable_vel_traj,StepperBase.get_chip_id,StepperBase.get_rate_log,StepperBase.get_stepper_type,StepperBase.is_sync_required,StepperBase.load_rpc_results,StepperBase.mark_position,StepperBase.mark_position_on_contact,StepperBase.menu_transaction,StepperBase.pack_command," \
        ",StepperBase.pack_gains,StepperBase.pack_motion_limits,StepperBase.pack_trajectory_segment,StepperBase.pack_trigger,StepperBase.pause_transport,StepperBase.pretty_print,StepperBase.print_menu,StepperBase.pull_load_test,StepperBase.pull_status,StepperBase.pull_status_async,StepperBase.pull_status_aux,StepperBase.push_command,StepperBase.push_command_async,StepperBase.push_load_test,StepperBase.read_encoder_calibration_from_YAML,StepperBase.read_encoder_calibration_from_flash,StepperBase.read_gains_from_flash,StepperBase.read_stepper_type_from_flash,StepperBase.reset_mark_position_on_contact,StepperBase.reset_motion_gen,StepperBase.reset_pos_calibrated,StepperBase.rpc_board_info_reply,StepperBase.rpc_command_reply,StepperBase.rpc_enc_calib_reply,StepperBase.rpc_gains_reply,StepperBase.rpc_load_test_reply,StepperBase.rpc_menu_on_reply,StepperBase.rpc_motion_limits_reply,StepperBase.rpc_read_firmware_trace_reply,StepperBase.rpc_read_gains_from_flash_reply,StepperBase.rpc_reset_traj_reply,StepperBase.rpc_set_next_traj_seg_reply,StepperBase.rpc_start_new_traj_reply,StepperBase.rpc_status_reply,StepperBase.rpc_trigger_reply,StepperBase.set_command,StepperBase.set_gains,StepperBase.set_load_test,StepperBase.set_motion_limits,StepperBase.set_next_trajectory_segment,StepperBase.set_pos_calibrated,StepperBase.start_waypoint_trajectory,StepperBase.startup,StepperBase.step_sentry,StepperBase.stop,StepperBase.stop_waypoint_trajectory,StepperBase.torque_to_current,StepperBase.turn_menu_interface_on,StepperBase.turn_rpc_interface_on,StepperBase.unpack_board_info,StepperBase.unpack_gains,StepperBase.unpack_status,StepperBase.unpause_transport,StepperBase.wait_until_at_setpoint,StepperBase.wait_while_is_moving,StepperBase.write_encoder_calibration_to_YAML," \
        ",StepperBase.write_encoder_calibration_to_flash,StepperBase.write_gains_to_YAML,StepperBase.write_gains_to_flash,StepperBase.write_stepper_type_to_flash,StepperCalibration.get_chip_id,StepperCalibration.menu_transaction,StepperCalibration.print_menu,StepperCalibration.read_encoder_calibration_from_YAML,StepperCalibration.read_encoder_calibration_from_flash,StepperCalibration.turn_menu_interface_on,StepperCalibration.turn_rpc_interface_on,StepperCalibration.write_encoder_calibration_to_YAML,StepperCalibration.write_encoder_calibration_to_flash,StepperHelpers.check_nan_value,StepperHelpers.current_to_effort_pct,StepperHelpers.current_to_effort_ticks,StepperHelpers.effort_pct_to_current,StepperHelpers.effort_ticks_to_current,StepperHelpers.get_decay_mode,StepperHelpers.get_stepper_type,StepperHelpers.get_temperature,StepperHelpers.get_toff_time,StepperHelpers.get_voltage,StepperHelpers.read_stepper_type_from_flash,StepperHelpers.write_stepper_type_to_flash,StepperMotion.disable_guarded_mode,StepperMotion.disable_runstop,StepperMotion.disable_sync_mode,StepperMotion.enable_current,StepperMotion.enable_freewheel,StepperMotion.enable_guarded_mode,StepperMotion.enable_hold,StepperMotion.enable_pos_pid,StepperMotion.enable_pos_traj,StepperMotion.enable_pos_traj_incr,StepperMotion.enable_runstop,StepperMotion.enable_safety,StepperMotion.enable_sync_mode,StepperMotion.enable_vel_pid,StepperMotion.enable_vel_traj,StepperMotion.is_sync_required,StepperMotion.set_command,StepperMotion.set_guarded_contact_sensitivity,StepperMotion.set_motion_limits,StepperMotion.step_sentry,StepperMotion.wait_until_at_setpoint,StepperMotion.wait_while_is_moving,StepperTrace.disable_firmware_trace,StepperTrace.enable_firmware_trace,StepperTrace.read_firmware_trace,Stepper_Protocol_P0.pretty_print," \
        ",Stepper_Protocol_P0.unpack_status,Stepper_Protocol_P1.disable_firmware_trace,Stepper_Protocol_P1.enable_firmware_trace,Stepper_Protocol_P1.enable_pos_traj_waypoint,Stepper_Protocol_P1.pack_trajectory_segment,Stepper_Protocol_P1.pretty_print,Stepper_Protocol_P1.read_firmware_trace,Stepper_Protocol_P1.rpc_read_firmware_trace_reply,Stepper_Protocol_P1.rpc_reset_traj_reply,Stepper_Protocol_P1.rpc_set_next_traj_seg_reply,Stepper_Protocol_P1.rpc_start_new_traj_reply,Stepper_Protocol_P1.set_next_trajectory_segment,Stepper_Protocol_P1.start_waypoint_trajectory,Stepper_Protocol_P1.stop_waypoint_trajectory,Stepper_Protocol_P1.unpack_debug_trace,Stepper_Protocol_P1.unpack_status,Stepper_Protocol_P2.disable_firmware_trace,Stepper_Protocol_P2.enable_firmware_trace,Stepper_Protocol_P2.read_firmware_trace,Stepper_Protocol_P2.rpc_read_firmware_trace_reply,Stepper_Protocol_P2.unpack_debug_trace,Stepper_Protocol_P2.unpack_print_trace,Stepper_Protocol_P2.unpack_status,Stepper_Protocol_P3.pull_load_test,Stepper_Protocol_P3.pull_status_aux,Stepper_Protocol_P3.push_load_test,Stepper_Protocol_P3.rpc_command_reply,Stepper_Protocol_P3.rpc_load_test_pull_reply,Stepper_Protocol_P3.rpc_load_test_push_reply,Stepper_Protocol_P3.rpc_set_next_traj_seg_reply,Stepper_Protocol_P3.rpc_start_new_traj_reply,Stepper_Protocol_P3.rpc_status_aux_reply,Stepper_Protocol_P3.unpack_command_reply,Stepper_Protocol_P3.unpack_status_aux,Stepper_Protocol_P4.get_voltage,Stepper_Protocol_P4.pack_gains,Stepper_Protocol_P4.unpack_gains,Stepper_Protocol_P4.unpack_status,Stepper_Protocol_P5.read_stepper_type_from_flash,Stepper_Protocol_P5.rpc_read_stepper_type_from_flash_reply,Stepper_Protocol_P5.rpc_write_stepper_type_to_flash_reply,Stepper_Protocol_P5.write_stepper_type_to_flash,Stepper_Protocol_P7.foo," \
        ",Stepper_Protocol_P8.set_command,StretchGripper.home,StretchGripper.move_by,StretchGripper.move_to,StretchGripper.pct_to_world_rad,StretchGripper.pose,StretchGripper.pretty_print,StretchGripper.pull_status,StretchGripper.set_velocity,StretchGripper.startup,StretchGripper.step_sentry,StretchGripper.world_rad_to_pct,StretchGripper3Pro.home,StretchGripper3Pro.pull_status,StretchGripper3Pro.step_sentry,StretchGripperMetadata.actuator_to_aperture,StretchGripperMetadata.actuator_to_command,StretchGripperMetadata.aperture_to_actuator,StretchGripperMetadata.client_class,StretchGripperMetadata.command_to_actuator,StretchGripperMetadata.command_to_urdf,StretchGripperMetadata.status_to_metadata,StretchGripperMetadata.urdf_to_command,ToolStretchGripper.get_joint_configuration,ToolStretchGripper.stow,Wacc.board_reset,Wacc.pack_command,Wacc.pack_config,Wacc.pretty_print,Wacc.pull_status,Wacc.push_command,Wacc.rpc_board_info_reply,Wacc.rpc_command_reply,Wacc.rpc_config_reply,Wacc.rpc_status_reply,Wacc.set_D2,Wacc.set_D3,Wacc.startup,Wacc.stop,Wacc.unpack_board_info,Wacc.unpack_status,WaccBase.board_reset,WaccBase.disable_firmware_trace,WaccBase.enable_firmware_trace,WaccBase.pack_command,WaccBase.pack_config,WaccBase.pretty_print,WaccBase.pull_load_test,WaccBase.pull_status,WaccBase.pull_status_async,WaccBase.push_command,WaccBase.push_command_async,WaccBase.push_load_test,WaccBase.read_firmware_trace,WaccBase.rpc_board_info_reply,WaccBase.rpc_command_reply,WaccBase.rpc_config_reply,WaccBase.rpc_enable_transport_v1_reply,WaccBase.rpc_read_firmware_trace_reply,WaccBase.rpc_status_reply,WaccBase.set_D2,WaccBase.set_D3,WaccBase.startup,WaccBase.stop,WaccBase.unpack_board_info,WaccBase.unpack_status,Wacc_Protocol_P0.unpack_status,Wacc_Protocol_P1.disable_firmware_trace," \
        ",Wacc_Protocol_P1.enable_firmware_trace,Wacc_Protocol_P1.read_firmware_trace,Wacc_Protocol_P1.rpc_read_firmware_trace_reply,Wacc_Protocol_P1.unpack_status,Wacc_Protocol_P2.disable_firmware_trace,Wacc_Protocol_P2.enable_firmware_trace,Wacc_Protocol_P2.read_firmware_trace,Wacc_Protocol_P2.rpc_read_firmware_trace_reply,Wacc_Protocol_P2.unpack_debug_trace,Wacc_Protocol_P2.unpack_print_trace,Wacc_Protocol_P2.unpack_status,Wacc_Protocol_P3.pull_load_test,Wacc_Protocol_P3.push_load_test,Wacc_Protocol_P3.rpc_load_test_pull_reply,Wacc_Protocol_P3.rpc_load_test_push_reply," \
    ]
    variable native_group_chunks [list \
        ",vendor_native," \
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
