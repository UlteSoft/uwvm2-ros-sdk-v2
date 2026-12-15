if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.flexiv.v1"
    variable default_version 131328
    variable default_profile_id 4005340290
    variable has_profile 1
    variable has_rt 0
    variable profile_count 38
    variable wire_type_count 80
    variable official_record_count 80
    variable official_constant_count 34
    variable route_count 4915
    variable route_sample_count 16
    variable feedback_route_count 977
    variable command_route_count 3938
    variable rt_op_count 0
    variable native_method_count 55
    variable operations [list \
        [list flexiv.version] \
        [list flexiv.profile] \
        [list flexiv.wire.decode] \
        [list flexiv.wire.encode] \
        [list flexiv.feedback.submit] \
        [list flexiv.feedback.take] \
        [list flexiv.command.submit] \
        [list flexiv.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 6 1]
    variable record_fields [list {pin 0 0 4 1 0 {6}} {state 1 0 5 1 0 {1}}]
    array set profiles {
        PROFILE_FOXY_HEAD_0_9_0 1266375369 PROFILE_FOXY_0_6_0 1190304571 PROFILE_FOXY_0_6_1 1173526952 PROFILE_FOXY_0_7_0 1612016852
        PROFILE_FOXY_0_8_0 3464912213 PROFILE_FOXY_0_9_0 3886624494 PROFILE_HUMBLE_V1_HEAD_1_9_4 1920793017 PROFILE_HUMBLE_0_10_0 2516920271
        PROFILE_HUMBLE_0_8_0 1324895238 PROFILE_HUMBLE_0_9_1 3570721210 PROFILE_HUMBLE_1_4_0 1633839325 PROFILE_HUMBLE_1_5_0 1508325206
        PROFILE_HUMBLE_1_5_1 1525102825 PROFILE_HUMBLE_1_6_0 3066256519 PROFILE_HUMBLE_1_7_0 2956307872 PROFILE_HUMBLE_1_8_0 353748297
        PROFILE_HUMBLE_1_9_0 775460578 PROFILE_HUMBLE_1_9_1 792238197 PROFILE_HUMBLE_1_9_3 758682959 PROFILE_HUMBLE_1_9_4 708350102
        PROFILE_HUMBLE_2_0_0 3154917560 PROFILE_HUMBLE_2_1_0 585670047 PROFILE_JAZZY_V1_HEAD_1_9_4 2661580080 PROFILE_JAZZY_1_8_0 3577699592
        PROFILE_JAZZY_1_9_0 998109487 PROFILE_JAZZY_1_9_1 981331868 PROFILE_JAZZY_1_9_3 1014887106 PROFILE_JAZZY_1_9_4 930999011
        PROFILE_JAZZY_2_0_0 1436092777 PROFILE_JAZZY_2_1_0 4005340290 PROFILE_LYRICAL_V1_HEAD_1_9_4 84290 PROFILE_LYRICAL_1_9_4 373838385
        PROFILE_MAIN_HEAD_0_10_0 284276998 PROFILE_NOETIC_0_10_0 3574946932 PROFILE_NOETIC_0_6_1 1762553342 PROFILE_NOETIC_0_7_0 53611178
        PROFILE_NOETIC_0_8_0 2634148287 PROFILE_NOETIC_0_9_0 3055860568
    }
    array set wire_types {
        WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE 197772519 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE 233314272
        WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE 278190254 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND 386927652 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED 400168000
        WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL 406361709 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE 444847766 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE 504552599 WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST 584285883
        WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST 619031929 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846 WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT 946705105
        WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST 953873090 WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND 962767339 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE 1358283133 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258
        WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES 1457557399 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND 1733319775
        WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE 1788634425 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST 1797818901 WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS 1860562381 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT 1896446479
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT 2159287147
        WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES 2162092298 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST 2164356777 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_FLEXIV_MSGS_MSG_MODE 2190926896
        WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH 2294980202 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE 2338475580 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK 2443909577 WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND 2454548332
        WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST 2478991880 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST 2481692989 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE 2612483939 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861
        WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE 2710083051 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE 2792403301
        WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE 2793640100 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL 2814043129 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED 2848275800
        WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED 2868157576 WIRE_TYPE_STD_MSGS_MSG_BOOL 2889004680 WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK 2896592893 WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL 2917857312
        WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL 3018271517 WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE 3423280686 WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS 3481344324
        WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL 3495628699 WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE 3505427558 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987
        WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES 3644633318
        WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991 WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS 3998284360 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049
        WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK 4103074159 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345 WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST 4120596831 WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST 4123542794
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
        "control_msgs/msg/JointTrajectoryControllerState" \
        "control_msgs/srv/QueryTrajectoryState_Request" \
        "control_msgs/srv/QueryTrajectoryState_Response" \
        "flexiv_msgs/action/Grasp_Feedback" \
        "flexiv_msgs/action/Grasp_FeedbackMessage" \
        "flexiv_msgs/action/Grasp_GetResult_Request" \
        "flexiv_msgs/action/Grasp_GetResult_Response" \
        "flexiv_msgs/action/Grasp_Goal" \
        "flexiv_msgs/action/Grasp_Result" \
        "flexiv_msgs/action/Grasp_SendGoal_Request" \
        "flexiv_msgs/action/Grasp_SendGoal_Response" \
        "flexiv_msgs/action/Move_Feedback" \
        "flexiv_msgs/action/Move_FeedbackMessage" \
        "flexiv_msgs/action/Move_GetResult_Request" \
        "flexiv_msgs/action/Move_GetResult_Response" \
        "flexiv_msgs/action/Move_Goal" \
        "flexiv_msgs/action/Move_Result" \
        "flexiv_msgs/action/Move_SendGoal_Request" \
        "flexiv_msgs/action/Move_SendGoal_Response" \
        "flexiv_msgs/msg/Digital" \
        "flexiv_msgs/msg/GPIOStates" \
        "flexiv_msgs/msg/JointPosVel" \
        "flexiv_msgs/msg/Mode" \
        "flexiv_msgs/msg/RobotStates" \
        "flexiv_rdk/msg/CartesianCommand" \
        "flexiv_rdk/msg/CartesianCommands" \
        "flexiv_rdk/msg/JointPositionCommand" \
        "flexiv_rdk/msg/JointPositionCommands" \
        "flexiv_rdk/msg/JointTorqueCommand" \
        "flexiv_rdk/msg/JointTorqueCommands" \
        "flexiv_rdk/msg/RobotState" \
        "flexiv_rdk/msg/RobotStates" \
        "flexiv_rdk/srv/Invoke_Request" \
        "flexiv_rdk/srv/Invoke_Response" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseStamped" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/TwistStamped" \
        "geometry_msgs/msg/Vector3" \
        "geometry_msgs/msg/Wrench" \
        "geometry_msgs/msg/WrenchStamped" \
        "sensor_msgs/msg/JointState" \
        "std_msgs/msg/Bool" \
        "std_msgs/msg/Header" \
        "std_srvs/srv/Trigger_Request" \
        "std_srvs/srv/Trigger_Response" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/dynamic_joint_states" \
        "/external_wrench_in_base_broadcaster/external_wrench_in_base" \
        "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" \
        "/force_torque_sensor_broadcaster/wrench" \
        "/joint_states" \
        "/rdk/getRobotStates" \
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" \
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" \
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" \
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" \
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" \
        "/rdk/Gripper/getGripperStates" \
        "/rdk/Gripper/grasp" \
        "/rdk/Gripper/move" \
        "/rdk/Gripper/stop" \
        "/rdk/Model/getCoriolisForce" \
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
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE 0
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE 9
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE 3
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION 5
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION 6
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION 7
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE 10
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE 8
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE 2
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION 4
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE 1
        CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN -1
    }
    array set rt_operations {
    }
    array set route_roles {
        "/dynamic_joint_states" feedback
        "/external_wrench_in_base_broadcaster/external_wrench_in_base" feedback
        "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" feedback
        "/force_torque_sensor_broadcaster/wrench" feedback
        "/joint_states" feedback
        "/rdk/getRobotStates" feedback
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" command
        "/rdk/Gripper/getGripperStates" command
        "/rdk/Gripper/grasp" command
        "/rdk/Gripper/move" command
        "/rdk/Gripper/stop" command
        "/rdk/Model/getCoriolisForce" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "flexiv.command.result" $cap $mem $req]] }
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
    variable domain_records [list FlexivOperationalModeCmd FlexivRtJointTorqueCmd FlexivCartesianImpedanceCmd FlexivRobotStatesTelemetry]
    variable domain_subsystems [list FlexivModeLifecycleClient FlexivRtTorqueMotionClient FlexivCartesianGripperClient FlexivRobotStatesClient]
    array set domain_enums {
        FLEXIV_MODE_IDLE 0
        FLEXIV_MODE_RT_JOINT_POSITION 1
        FLEXIV_MODE_RT_JOINT_TORQUE 2
        FLEXIV_MODE_NRT_CARTESIAN 4
        FLEXIV_MODE_NRT_PLAN_EXEC 5
        FLEXIV_GRIPPER_MOVE 1
        FLEXIV_GRIPPER_GRASP 2
        FLEXIV_FAULT_NONE 0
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
    proc flexiv_operational_mode_cmd_sample {} { return [dict create rdk_mode_code 2 enable_drive_bit 1 clear_fault_bit 1 plan_index_id 0 watchdog_ms 100] }
    proc flexiv_operational_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rdk_mode_code] || ![is_int_in [dict get $r rdk_mode_code] 0 7]} { return 0 }
        if {![dict exists $r enable_drive_bit] || ![is_int_in [dict get $r enable_drive_bit] 0 1]} { return 0 }
        if {![dict exists $r clear_fault_bit] || ![is_int_in [dict get $r clear_fault_bit] 0 1]} { return 0 }
        if {![dict exists $r plan_index_id] || ![is_int_in [dict get $r plan_index_id] 0 255]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 1 2000]} { return 0 }
        return 1
    }
    proc flexiv_operational_mode_cmd_encode {r} {
        if {![flexiv_operational_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994817]
        foreach _wb [write_i32_le [dict get $r rdk_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r enable_drive_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clear_fault_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r plan_index_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc flexiv_operational_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994817} { return {} }
        set r [dict create rdk_mode_code [read_i32_le $b 4] enable_drive_bit [read_i32_le $b 8] clear_fault_bit [read_i32_le $b 12] plan_index_id [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[flexiv_operational_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc flexiv_rt_joint_torque_cmd_sample {} { return [dict create control_mode_code 2 axis_index 3 pos_q_mrad 400 torque_mnm 6500 max_vel_mrad_s 1500] }
    proc flexiv_rt_joint_torque_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r control_mode_code] || ![is_int_in [dict get $r control_mode_code] 1 3]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 6]} { return 0 }
        if {![dict exists $r pos_q_mrad] || ![is_int_in [dict get $r pos_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r torque_mnm] || ![is_int_in [dict get $r torque_mnm] -120000 120000]} { return 0 }
        if {![dict exists $r max_vel_mrad_s] || ![is_int_in [dict get $r max_vel_mrad_s] 50 4000]} { return 0 }
        return 1
    }
    proc flexiv_rt_joint_torque_cmd_encode {r} {
        if {![flexiv_rt_joint_torque_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994818]
        foreach _wb [write_i32_le [dict get $r control_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_mnm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r max_vel_mrad_s]] { lappend out $_wb }
        return $out
    }
    proc flexiv_rt_joint_torque_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994818} { return {} }
        set r [dict create control_mode_code [read_i32_le $b 4] axis_index [read_i32_le $b 8] pos_q_mrad [read_i32_le $b 12] torque_mnm [read_i32_le $b 16] max_vel_mrad_s [read_i32_le $b 20]]
        if {[flexiv_rt_joint_torque_cmd_validate $r]} { return $r }; return {}
    }
    proc flexiv_cartesian_impedance_cmd_sample {} { return [dict create gripper_op_code 2 width_um 42000 force_limit_mn 25000 trans_stiff_n_m 2500 do_port_mask 1] }
    proc flexiv_cartesian_impedance_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_op_code] || ![is_int_in [dict get $r gripper_op_code] 0 3]} { return 0 }
        if {![dict exists $r width_um] || ![is_int_in [dict get $r width_um] 0 100000]} { return 0 }
        if {![dict exists $r force_limit_mn] || ![is_int_in [dict get $r force_limit_mn] 1000 60000]} { return 0 }
        if {![dict exists $r trans_stiff_n_m] || ![is_int_in [dict get $r trans_stiff_n_m] 100 10000]} { return 0 }
        if {![dict exists $r do_port_mask] || ![is_int_in [dict get $r do_port_mask] 0 65535]} { return 0 }
        return 1
    }
    proc flexiv_cartesian_impedance_cmd_encode {r} {
        if {![flexiv_cartesian_impedance_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464994819]
        foreach _wb [write_i32_le [dict get $r gripper_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r width_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r force_limit_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r trans_stiff_n_m]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r do_port_mask]] { lappend out $_wb }
        return $out
    }
    proc flexiv_cartesian_impedance_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994819} { return {} }
        set r [dict create gripper_op_code [read_i32_le $b 4] width_um [read_i32_le $b 8] force_limit_mn [read_i32_le $b 12] trans_stiff_n_m [read_i32_le $b 16] do_port_mask [read_i32_le $b 20]]
        if {[flexiv_cartesian_impedance_cmd_validate $r]} { return $r }; return {}
    }
    proc flexiv_robot_states_telemetry_sample {} { return [dict create rdk_mode_code 2 fault_state_bit 0 joint_q_mrad 398 ext_force_mn 1250 digital_in_mask 5] }
    proc flexiv_robot_states_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rdk_mode_code] || ![is_int_in [dict get $r rdk_mode_code] 0 7]} { return 0 }
        if {![dict exists $r fault_state_bit] || ![is_int_in [dict get $r fault_state_bit] 0 1]} { return 0 }
        if {![dict exists $r joint_q_mrad] || ![is_int_in [dict get $r joint_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r ext_force_mn] || ![is_int_in [dict get $r ext_force_mn] -200000 200000]} { return 0 }
        if {![dict exists $r digital_in_mask] || ![is_int_in [dict get $r digital_in_mask] 0 65535]} { return 0 }
        return 1
    }
    proc flexiv_robot_states_telemetry_encode {r} {
        if {![flexiv_robot_states_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464994820]
        foreach _wb [write_i32_le [dict get $r rdk_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fault_state_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ext_force_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r digital_in_mask]] { lappend out $_wb }
        return $out
    }
    proc flexiv_robot_states_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464994820} { return {} }
        set r [dict create rdk_mode_code [read_i32_le $b 4] fault_state_bit [read_i32_le $b 8] joint_q_mrad [read_i32_le $b 12] ext_force_mn [read_i32_le $b 16] digital_in_mask [read_i32_le $b 20]]
        if {[flexiv_robot_states_telemetry_validate $r]} { return $r }; return {}
    }
    variable _flexiv_mode_lifecycle_client_seq 1
    proc flexiv_mode_lifecycle_client_enable_and_set_rdk_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _flexiv_mode_lifecycle_client_seq
        set wire [flexiv_operational_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_flexiv_mode_lifecycle_client_seq; incr _flexiv_mode_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _flexiv_rt_torque_motion_client_seq 1
    proc flexiv_rt_torque_motion_client_stream_joint_torque_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _flexiv_rt_torque_motion_client_seq
        set wire [flexiv_rt_joint_torque_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_flexiv_rt_torque_motion_client_seq; incr _flexiv_rt_torque_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _flexiv_cartesian_gripper_client_seq 1
    proc flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper {cmd {cap 0} {mem 0} {transport {}}} {
        variable _flexiv_cartesian_gripper_client_seq
        set wire [flexiv_cartesian_impedance_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_flexiv_cartesian_gripper_client_seq; incr _flexiv_cartesian_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _flexiv_robot_states_client_seq 1
    proc flexiv_robot_states_client_decode_robot_states_and_digital_io {cmd {cap 0} {mem 0} {transport {}}} {
        variable _flexiv_robot_states_client_seq
        set wire [flexiv_robot_states_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_flexiv_robot_states_client_seq; incr _flexiv_robot_states_client_seq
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
        ",Gripper.getGripperStates,Gripper.grasp,Gripper.move,Gripper.stop,Model.getCoriolisForce,Model.getCoriolisMatrix,Model.getGravityForce,Model.getJacobian,Model.getJacobianDot,Model.getMassMatrix,Model.reload,Model.update,Robot.clearFault,Robot.connect,Robot.disconnect,Robot.enable,Robot.executePlan,Robot.executePrimitive,Robot.getGlobalVariables,Robot.getMode,Robot.getPlanInfo,Robot.getPlanNameList,Robot.getPrimitiveStates,Robot.info,Robot.isBusy,Robot.isConnected,Robot.isEnablingButtonPressed,Robot.isEstopReleased,Robot.isFault,Robot.isOperational,Robot.isRecoveryState,Robot.isStopped,Robot.pausePlan,Robot.readDigitalInput,Robot.resetCartesianStiffness,Robot.resetMaxContactWrench,Robot.resetNullSpacePosture,Robot.runAutoRecovery,Robot.sendCartesianMotionForce,Robot.sendJointPosition,Robot.setCartesianStiffness,Robot.setForceControlAxis,Robot.setForceControlFrame,Robot.setGlobalVariables,Robot.setMaxContactWrench,Robot.setMode,Robot.setNullSpacePosture,Robot.setPassiveForceControl,Robot.stop,Robot.switchTcp,Robot.writeDigitalOutput,getRobotStates,streamCartesianMotionForce,streamJointPosition,streamJointTorque," \
    ]
    variable native_group_chunks [list \
        ",flexiv_rdk," \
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
