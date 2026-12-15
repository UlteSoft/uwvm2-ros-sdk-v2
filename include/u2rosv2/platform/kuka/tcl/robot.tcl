if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.kuka.v1"
    variable default_version 131072
    variable default_profile_id 1645821729
    variable has_profile 1
    variable has_rt 0
    variable profile_count 104
    variable wire_type_count 67
    variable official_record_count 67
    variable official_constant_count 76
    variable route_count 3575
    variable route_sample_count 16
    variable feedback_route_count 1850
    variable command_route_count 1725
    variable rt_op_count 0
    variable native_method_count 24
    variable operations [list \
        [list kuka.version] \
        [list kuka.profile] \
        [list kuka.wire.decode] \
        [list kuka.wire.encode] \
        [list kuka.feedback.submit] \
        [list kuka.feedback.take] \
        [list kuka.command.submit] \
        [list kuka.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 2 1 0 0 0 0 3 0]
    variable record_fields [list {cycle_time 1 0 5 1 0 {2}} {drives_powered 2 0 6 1 0 {1}} {guard_stop 4 0 8 1 0 {0}} {operation_mode 7 0 11 1 0 {3}}]
    array set profiles {
        PROFILE_EAC_HEAD_2_0_0 1769215551 PROFILE_EAC_1_3_0 2434008114 PROFILE_EAC_1_3_1 2450785733 PROFILE_EAC_1_4_0 2722190991
        PROFILE_EAC_1_4_1 2705413372 PROFILE_EAC_2_0_0 4204571414 PROFILE_FRI_1_11_0 2677494039 PROFILE_FRI_1_13_0 1234734253
        PROFILE_FRI_1_14_0 3837293828 PROFILE_FRI_1_15_0 3405135787 PROFILE_FRI_1_16_0 2389311162 PROFILE_FRI_1_17_0 4125476705
        PROFILE_FRI_2_5_0 513508745 PROFILE_FRI_2_6_0 240891340 PROFILE_FRI_2_7_0 1956268531 PROFILE_IIQKA_OS2_HUMBLE_1_1_0 2919605201
        PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 1798136452 PROFILE_IIQKA_OS2_2_0_0 1645821729 PROFILE_IIWA_MOVEIT_1_4_0 260836321 PROFILE_IIWA_1_1_0 2635446719
        PROFILE_IIWA_1_2_0 3756711566 PROFILE_IIWA_1_2_5 3840599661 PROFILE_IIWA_1_3_0 1187464053 PROFILE_IIWA_2_3_1 51942631
        PROFILE_KROSHU_2_0_0_2_0_0 2628871860 PROFILE_KROSHU_HUMBLE_1_1_0 1551120567 PROFILE_KROSHU_ROLLING_0_9_0 2296793338 PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 943347448
        PROFILE_KROSHU_0_0_1 2108413734 PROFILE_KROSHU_0_0_2 2091636115 PROFILE_KROSHU_0_0_3 2074858496 PROFILE_KROSHU_0_0_4 2192301829
        PROFILE_KROSHU_0_0_5 2175524210 PROFILE_KROSHU_0_0_6 2158746591 PROFILE_KROSHU_0_0_7 2141968972 PROFILE_KROSHU_0_9_0 2402084634
        PROFILE_KROSHU_0_9_1 2418862253 PROFILE_KROSHU_0_9_2 2368529396 PROFILE_KROSHU_1_0_0 1859239526 PROFILE_KROSHU_1_1_0 1974411053
        PROFILE_KROSHU_2_0_0 3283853459 PROFILE_KSS_EKI_2_0_0 3967730588 PROFILE_KSS_MXA_2_0_0 573768899 PROFILE_KSS_RSI_2_0_0 589044077
        PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 3816900930 PROFILE_LBR_FOXY_1_1_3 2059532327 PROFILE_LBR_FOXY_1_1_5 2025977089 PROFILE_LBR_GALACTIC_1_0_0 1249361429
        PROFILE_LBR_HUMBLE_FRI_1_2_0_0 2174109963 PROFILE_LBR_HUMBLE_FRI_1_2_1_0 437944420 PROFILE_LBR_HUMBLE_FRI_1_2_1_1 454722039 PROFILE_LBR_HUMBLE_FRI_1_2_1_2 471499658
        PROFILE_LBR_HUMBLE_FRI_1_2_2_0 726127297 PROFILE_LBR_HUMBLE_FRI_1_2_2_1 709349678 PROFILE_LBR_HUMBLE_FRI_1_2_2_2 692572059 PROFILE_LBR_HUMBLE_FRI_1_2_2_3 675794440
        PROFILE_LBR_HUMBLE_FRI_2_2_0_0 3790340246 PROFILE_LBR_HUMBLE_FRI_2_2_1_0 3915854365 PROFILE_LBR_HUMBLE_FRI_2_2_1_1 3899076746 PROFILE_LBR_HUMBLE_FRI_2_2_1_2 3882299127
        PROFILE_LBR_HUMBLE_FRI_2_2_2_0 943355616 PROFILE_LBR_HUMBLE_FRI_2_2_2_1 960133235 PROFILE_LBR_HUMBLE_FRI_2_2_2_2 976910854 PROFILE_LBR_HUMBLE_FRI_2_2_2_3 993688473
        PROFILE_LBR_HUMBLE_1_2_0 2269821660 PROFILE_LBR_HUMBLE_1_2_1 2286599279 PROFILE_LBR_HUMBLE_1_2_2 2303376898 PROFILE_LBR_HUMBLE_1_2_3 2320154517
        PROFILE_LBR_HUMBLE_1_2_4 2202711184 PROFILE_LBR_HUMBLE_1_2_5 2219488803 PROFILE_LBR_HUMBLE_1_3_0 3995541443 PROFILE_LBR_HUMBLE_1_3_1 3978763824
        PROFILE_LBR_HUMBLE_1_4_0 2246852190 PROFILE_LBR_HUMBLE_1_4_1 2263629809 PROFILE_LBR_HUMBLE_1_4_2 2213296952 PROFILE_LBR_HUMBLE_1_4_3 2230074571
        PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 1870294616 PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 105816459 PROFILE_LBR_JAZZY_FRI_1_2_3_0 763813541 PROFILE_LBR_JAZZY_FRI_1_2_4_0 3345584764
        PROFILE_LBR_JAZZY_FRI_1_2_4_1 3362362383 PROFILE_LBR_JAZZY_FRI_1_2_4_2 3379140002 PROFILE_LBR_JAZZY_FRI_1_2_4_3 3395917621 PROFILE_LBR_JAZZY_FRI_1_2_5_0 2923872483
        PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 3920909543 PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 2569487334 PROFILE_LBR_JAZZY_FRI_2_2_3_0 2320831212 PROFILE_LBR_JAZZY_FRI_2_2_4_0 4034027285
        PROFILE_LBR_JAZZY_FRI_2_2_4_1 4017249666 PROFILE_LBR_JAZZY_FRI_2_2_4_2 4000472047 PROFILE_LBR_JAZZY_FRI_2_2_4_3 3983694428 PROFILE_LBR_JAZZY_FRI_2_2_5_0 160772270
        PROFILE_LBR_MELODIC_0_0_0 3308160899 PROFILE_LBR_NOETIC_0_0_0 2698457472 PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 2703669497 PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 3422665589
        PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 878580702 PROFILE_YOUBOT_HYDRO_1_1_0 1783703798 PROFILE_YOUBOT_INDIGO_1_1_2 1277631664 PROFILE_YOUBOT_1_0_0 3468441526
        PROFILE_YOUBOT_1_1_0 3573167293 PROFILE_YOUBOT_1_1_1 3556389674 PROFILE_YOUBOT_1_1_2 3539612055 PROFILE_YOUBOT_1_1_3 3522834436
    }
    array set wire_types {
        WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST 10692987 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS 291740885
        WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION 329757886 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_STD_MSGS_MSG_FLOAT64 429464344 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE 444847766
        WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY 470553110 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE 640635596 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846
        WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_STD_MSGS_MSG_STRING 1195749121
        WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY 1303890382 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT 1460987083 WIRE_TYPE_STD_MSGS_MSG_UINT8 1462880640
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT 1481005428 WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE 1522127028 WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION 1634692807
        WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE 1731710282 WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE 1928177903 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST 2003436992 WIRE_TYPE_STD_MSGS_MSG_UINT32 2004587353
        WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION 2007778622 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193
        WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE 2115202616 WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE 2124629306 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE 2224074000
        WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST 2434480433 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST 2478991880 WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST 2503681276 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE 2777044750 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE 2793640100
        WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_STD_MSGS_MSG_BOOL 2889004680 WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY 2970347861 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862
        WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER 3050940005 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT 3073711352 WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE 3079258384 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST 3404056546
        WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST 3411689724 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION 3590859424
        WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE 3591148025 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST 3595526178 WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991 WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES 3962115201
        WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345 WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE 4274181070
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
        "control_msgs/msg/DynamicInterfaceGroupValues" \
        "control_msgs/msg/InterfaceValue" \
        "control_msgs/msg/JointComponentTolerance" \
        "control_msgs/msg/JointTolerance" \
        "control_msgs/msg/JointTrajectoryControllerState" \
        "control_msgs/srv/QueryTrajectoryState_Request" \
        "control_msgs/srv/QueryTrajectoryState_Response" \
        "controller_manager_msgs/srv/SetHardwareComponentState_Request" \
        "controller_manager_msgs/srv/SetHardwareComponentState_Response" \
        "controller_manager_msgs/srv/SwitchController_Request" \
        "controller_manager_msgs/srv/SwitchController_Response" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Vector3" \
        "kuka_driver_interfaces/msg/FRIState" \
        "kuka_driver_interfaces/msg/FRIStateArray" \
        "kuka_driver_interfaces/msg/FriConfiguration" \
        "kuka_driver_interfaces/msg/HardwareEvent" \
        "kuka_driver_interfaces/msg/KssStatus" \
        "kuka_driver_interfaces/msg/KssStatusArray" \
        "lifecycle_msgs/msg/State" \
        "lifecycle_msgs/msg/Transition" \
        "lifecycle_msgs/msg/TransitionDescription" \
        "lifecycle_msgs/srv/ChangeState_Request" \
        "lifecycle_msgs/srv/ChangeState_Response" \
        "lifecycle_msgs/srv/GetAvailableStates_Request" \
        "lifecycle_msgs/srv/GetAvailableStates_Response" \
        "lifecycle_msgs/srv/GetAvailableTransitions_Request" \
        "lifecycle_msgs/srv/GetAvailableTransitions_Response" \
        "lifecycle_msgs/srv/GetState_Request" \
        "lifecycle_msgs/srv/GetState_Response" \
        "rcl_interfaces/msg/Parameter" \
        "rcl_interfaces/msg/ParameterValue" \
        "rcl_interfaces/msg/SetParametersResult" \
        "rcl_interfaces/srv/SetParameters_Request" \
        "rcl_interfaces/srv/SetParameters_Response" \
        "sensor_msgs/msg/JointState" \
        "std_msgs/msg/Bool" \
        "std_msgs/msg/Float64" \
        "std_msgs/msg/Float64MultiArray" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/MultiArrayDimension" \
        "std_msgs/msg/MultiArrayLayout" \
        "std_msgs/msg/String" \
        "std_msgs/msg/UInt32" \
        "std_msgs/msg/UInt8" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/eac/MotionStateExternal" \
        "/eac/MotionStateExternal" \
        "/eac/MotionStateExternal" \
        "/eac/MotionStateExternal" \
        "/eac/MotionStateExternal" \
        "/eac/MotionStateExternal" \
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" \
        "/robot_manager/get_available_states" \
        "/robot_manager/get_available_transitions" \
        "/robot_manager/get_state" \
        "/robot_manager/get_transition_graph" \
        "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState" \
        "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" \
        "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile" \
        "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" \
        "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring" \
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
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO 3
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT 1
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO 4
        CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT 2
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT 3
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL 5
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT 4
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL 1
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS 2
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS 1
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 1
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 2
        CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED 0
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE 3
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED 4
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE 2
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED 1
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN 0
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING 13
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP 11
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING 10
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING 14
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING 15
        CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN 12
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE 3
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN 7
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR 99
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE 98
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS 97
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP 2
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE 1
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE 0
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE 4
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY 8
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN 6
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR 32
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE 31
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS 30
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR 22
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE 21
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS 20
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR 12
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE 11
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS 10
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR 42
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE 41
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS 40
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR 62
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE 61
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS 60
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR 52
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE 51
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS 50
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN 5
    }
    array set rt_operations {
    }
    array set route_roles {
        "/eac/MotionStateExternal" feedback
        "/joint_trajectory_controller/follow_joint_trajectory/_action/get_result" command
        "/robot_manager/get_available_states" command
        "/robot_manager/get_available_transitions" command
        "/robot_manager/get_state" command
        "/robot_manager/get_transition_graph" command
        "/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState" command
        "/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel" command
        "/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile" command
        "/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring" command
        "/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kuka.command.result" $cap $mem $req]] }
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
    variable domain_dof 7
    variable domain_control_hz 1000
    variable domain_records [list KukaFriSessionModeCmd KukaFriJointTorqueCmd KukaRsiCartesianCmd KukaFriMonitorTelemetry]
    variable domain_subsystems [list KukaFriSessionClient KukaFriJointOverlayClient KukaRsiCartesianIoClient KukaFriMonitorClient]
    array set domain_enums {
        KUKA_FRI_SESSION_IDLE 1
        KUKA_FRI_MONITORING_READY 2
        KUKA_FRI_COMMANDING_WAIT 3
        KUKA_FRI_COMMANDING_ACTIVE 4
        KUKA_CTRL_POSITION 10
        KUKA_CTRL_JOINT_IMPEDANCE 20
        KUKA_SAFETY_NORMAL 0
        KUKA_DRIVES_ENABLE 1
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
    proc kuka_fri_session_mode_cmd_sample {} { return [dict create session_state_req 4 ctrl_mode_code 20 drives_enable_bit 1 safety_ack_bit 1 sample_rate_ms 1] }
    proc kuka_fri_session_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r session_state_req] || ![is_int_in [dict get $r session_state_req] 1 5]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 10 30]} { return 0 }
        if {![dict exists $r drives_enable_bit] || ![is_int_in [dict get $r drives_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r safety_ack_bit] || ![is_int_in [dict get $r safety_ack_bit] 0 1]} { return 0 }
        if {![dict exists $r sample_rate_ms] || ![is_int_in [dict get $r sample_rate_ms] 1 20]} { return 0 }
        return 1
    }
    proc kuka_fri_session_mode_cmd_encode {r} {
        if {![kuka_fri_session_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996097]
        foreach _wb [write_i32_le [dict get $r session_state_req]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r drives_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_ack_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sample_rate_ms]] { lappend out $_wb }
        return $out
    }
    proc kuka_fri_session_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996097} { return {} }
        set r [dict create session_state_req [read_i32_le $b 4] ctrl_mode_code [read_i32_le $b 8] drives_enable_bit [read_i32_le $b 12] safety_ack_bit [read_i32_le $b 16] sample_rate_ms [read_i32_le $b 20]]
        if {[kuka_fri_session_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc kuka_fri_joint_torque_cmd_sample {} { return [dict create axis_index 3 pos_q_mrad 500 stiffness_nm_rad 450 damping_permille 700 torque_overlay_mnm 8000] }
    proc kuka_fri_joint_torque_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 6]} { return 0 }
        if {![dict exists $r pos_q_mrad] || ![is_int_in [dict get $r pos_q_mrad] -2967 2967]} { return 0 }
        if {![dict exists $r stiffness_nm_rad] || ![is_int_in [dict get $r stiffness_nm_rad] 0 3000]} { return 0 }
        if {![dict exists $r damping_permille] || ![is_int_in [dict get $r damping_permille] 0 1000]} { return 0 }
        if {![dict exists $r torque_overlay_mnm] || ![is_int_in [dict get $r torque_overlay_mnm] -176000 176000]} { return 0 }
        return 1
    }
    proc kuka_fri_joint_torque_cmd_encode {r} {
        if {![kuka_fri_joint_torque_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996098]
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stiffness_nm_rad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r damping_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_overlay_mnm]] { lappend out $_wb }
        return $out
    }
    proc kuka_fri_joint_torque_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996098} { return {} }
        set r [dict create axis_index [read_i32_le $b 4] pos_q_mrad [read_i32_le $b 8] stiffness_nm_rad [read_i32_le $b 12] damping_permille [read_i32_le $b 16] torque_overlay_mnm [read_i32_le $b 20]]
        if {[kuka_fri_joint_torque_cmd_validate $r]} { return $r }; return {}
    }
    proc kuka_rsi_cartesian_cmd_sample {} { return [dict create rsi_frame_id 42 dx_um 1200 dy_um -500 dz_um 800 krc_dout_mask 1] }
    proc kuka_rsi_cartesian_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rsi_frame_id] || ![is_int_in [dict get $r rsi_frame_id] 1 99999]} { return 0 }
        if {![dict exists $r dx_um] || ![is_int_in [dict get $r dx_um] -50000 50000]} { return 0 }
        if {![dict exists $r dy_um] || ![is_int_in [dict get $r dy_um] -50000 50000]} { return 0 }
        if {![dict exists $r dz_um] || ![is_int_in [dict get $r dz_um] -50000 50000]} { return 0 }
        if {![dict exists $r krc_dout_mask] || ![is_int_in [dict get $r krc_dout_mask] 0 255]} { return 0 }
        return 1
    }
    proc kuka_rsi_cartesian_cmd_encode {r} {
        if {![kuka_rsi_cartesian_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996099]
        foreach _wb [write_i32_le [dict get $r rsi_frame_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dx_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dy_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dz_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r krc_dout_mask]] { lappend out $_wb }
        return $out
    }
    proc kuka_rsi_cartesian_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996099} { return {} }
        set r [dict create rsi_frame_id [read_i32_le $b 4] dx_um [read_i32_le $b 8] dy_um [read_i32_le $b 12] dz_um [read_i32_le $b 16] krc_dout_mask [read_i32_le $b 20]]
        if {[kuka_rsi_cartesian_cmd_validate $r]} { return $r }; return {}
    }
    proc kuka_fri_monitor_telemetry_sample {} { return [dict create session_state_code 4 tracking_perf_pct 98 meas_q_mrad 499 ext_tau_mnm 650 kss_drives_on_bit 1] }
    proc kuka_fri_monitor_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r session_state_code] || ![is_int_in [dict get $r session_state_code] 1 5]} { return 0 }
        if {![dict exists $r tracking_perf_pct] || ![is_int_in [dict get $r tracking_perf_pct] 0 100]} { return 0 }
        if {![dict exists $r meas_q_mrad] || ![is_int_in [dict get $r meas_q_mrad] -2967 2967]} { return 0 }
        if {![dict exists $r ext_tau_mnm] || ![is_int_in [dict get $r ext_tau_mnm] -176000 176000]} { return 0 }
        if {![dict exists $r kss_drives_on_bit] || ![is_int_in [dict get $r kss_drives_on_bit] 0 1]} { return 0 }
        return 1
    }
    proc kuka_fri_monitor_telemetry_encode {r} {
        if {![kuka_fri_monitor_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464996100]
        foreach _wb [write_i32_le [dict get $r session_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tracking_perf_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ext_tau_mnm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r kss_drives_on_bit]] { lappend out $_wb }
        return $out
    }
    proc kuka_fri_monitor_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996100} { return {} }
        set r [dict create session_state_code [read_i32_le $b 4] tracking_perf_pct [read_i32_le $b 8] meas_q_mrad [read_i32_le $b 12] ext_tau_mnm [read_i32_le $b 16] kss_drives_on_bit [read_i32_le $b 20]]
        if {[kuka_fri_monitor_telemetry_validate $r]} { return $r }; return {}
    }
    variable _kuka_fri_session_client_seq 1
    proc kuka_fri_session_client_configure_fri_session_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuka_fri_session_client_seq
        set wire [kuka_fri_session_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuka_fri_session_client_seq; incr _kuka_fri_session_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuka_fri_joint_overlay_client_seq 1
    proc kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuka_fri_joint_overlay_client_seq
        set wire [kuka_fri_joint_torque_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuka_fri_joint_overlay_client_seq; incr _kuka_fri_joint_overlay_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuka_rsi_cartesian_io_client_seq 1
    proc kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuka_rsi_cartesian_io_client_seq
        set wire [kuka_rsi_cartesian_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuka_rsi_cartesian_io_client_seq; incr _kuka_rsi_cartesian_io_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuka_fri_monitor_client_seq 1
    proc kuka_fri_monitor_client_read_kss_and_fri_telemetry {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuka_fri_monitor_client_seq
        set wire [kuka_fri_monitor_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuka_fri_monitor_client_seq; incr _kuka_fri_monitor_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 7
    variable mujoco_nv 7
    variable mujoco_nu 7
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition," \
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
