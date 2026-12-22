if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.kinova.v1"
    variable default_version 518
    variable default_profile_id 1530776326
    variable has_profile 1
    variable has_rt 0
    variable profile_count 55
    variable wire_type_count 55
    variable official_record_count 55
    variable official_constant_count 22
    variable route_count 11489
    variable route_sample_count 16
    variable feedback_route_count 1921
    variable command_route_count 9568
    variable rt_op_count 0
    variable native_method_count 601
    variable operations [list \
        [list kinova.version] \
        [list kinova.profile] \
        [list kinova.wire.decode] \
        [list kinova.wire.encode] \
        [list kinova.feedback.submit] \
        [list kinova.feedback.take] \
        [list kinova.command.submit] \
        [list kinova.command.result] \
    ]
    variable sample_frame [list 210 4 0 0 0 0 0 0 150 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 62 66 0 0 41 66 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
    variable record_fields [list {feedback_id_identifier 0 0 0 4 0 {210 4 0 0}} {jitter_comm 2 0 8 4 0 {150 0 0 0}} {voltage 7 0 28 4 0 {0 0 62 66}} {temperature_motor 8 0 32 4 0 {0 0 41 66}}]
    array set profiles {
        PROFILE_JACO_1_0_0_1_0_0 996754363 PROFILE_JACO_1_0_1_1_0_1 4252020531 PROFILE_JACO_INDIGO_0_0_1 2517841796 PROFILE_JACO_JACO_0_0_1_0_0_1 1537690239
        PROFILE_JACO_KINETIC_0_0_1 1110659435 PROFILE_JACO_MELODIC_0_0_1 2070572997 PROFILE_JACO_NOETIC_0_0_1 1004187800 PROFILE_JACO_V1_1_0_1_1_0 2626538407
        PROFILE_JACO_V1_1_1_1_1_1 3778592903 PROFILE_JACO_V1_2_1_1_2_1 237490063 PROFILE_KORTEX_2_0_0 1316056010 PROFILE_KORTEX_2_1_0 894343729
        PROFILE_KORTEX_2_2_0 2764038676 PROFILE_KORTEX_2_3_0 2342326395 PROFILE_KORTEX_2_5_0 161479101 PROFILE_KORTEX_2_6_0 3631379712
        PROFILE_KORTEX_2_7_0 3762116711 PROFILE_KORTEX_2_8_0 3618856002 PROFILE_KORTEX_3_2_0 654712647 PROFILE_KORTEX_3_3_0 544764000
        PROFILE_KORTEX_3_4_0 4250127377 PROFILE_LINK6_HUMBLE_1_0_0 1324670092 PROFILE_LINK6_JAZZY_1_0_0 1330559455 PROFILE_MOVO_KINETIC_1_0_0 1002977135
        PROFILE_MOVO_MASTER_1_0_0 551253184 PROFILE_MOVO_V1_0_0_1_0_0 395688067 PROFILE_MOVO_V1_1_0_1_1_0 1701847651 PROFILE_ROS1_1_1_4_1_1_4 2728073951
        PROFILE_ROS1_KINETIC_2_2_2 233354514 PROFILE_ROS1_MELODIC_2_2_2 3908212288 PROFILE_ROS1_NOETIC_2_2_2 1737363909 PROFILE_ROS1_V1_1_6_1_1_6 1224086875
        PROFILE_ROS1_V2_0_0_2_0_0 2412909835 PROFILE_ROS1_V2_1_0_2_1_0 3121615379 PROFILE_ROS1_V2_1_1_2_1_1 1120935907 PROFILE_ROS1_V2_2_0_2_2_0 523281883
        PROFILE_ROS1_V2_2_1_2_2_1 1445346019 PROFILE_ROS1_V2_2_2_2_2_2 3150080011 PROFILE_ROS1_V2_3_0_2_3_0 3458421539 PROFILE_ROS1_V2_5_2_2_5_2 3913900867
        PROFILE_ROS2_0_1_0_0_1_0 1953192282 PROFILE_ROS2_0_2_0_0_2_0 2493831218 PROFILE_ROS2_0_2_1_0_2_1 532909482 PROFILE_ROS2_0_2_2_0_2_2 1078484162
        PROFILE_ROS2_0_2_3_0_2_3 3236675610 PROFILE_ROS2_0_2_4_0_2_4 3299391026 PROFILE_ROS2_0_2_5_0_2_5 462246282 PROFILE_ROS2_0_2_6_0_2_6 1379672706
        PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 957899054 PROFILE_ROS2_HUMBLE_0_2_3 3128152166 PROFILE_ROS2_JAZZY_0_2_6 1530776326 PROFILE_ROS2_MAIN_0_2_5 826630046
        PROFILE_VISION1_1_1_4_1_1_4 3432281237 PROFILE_VISION1_MASTER_1_0_0 2160365658 PROFILE_VISION2_ROS2_1_0_0 1004327165
    }
    array set wire_types {
        WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL 73513993 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS 120001644 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT 190631043 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE 233314272
        WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST 384301588 WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND 386927652 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL 406361709
        WIRE_TYPE_STD_MSGS_MSG_FLOAT64 429464344 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE 444847766 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE 504552599 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE 674125851
        WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE 676667939 WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST 828386813 WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE 856739846 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE 966192562
        WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST 1082430533 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE 1127843338 WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY 1303890382
        WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE 1385888647 WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY 1468727807 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT 1954551322 WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION 2007778622
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT 2062206021 WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION 2076999440 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST 2078656193 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT 2159287147
        WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST 2164356777 WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY 2170580265 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK 2443909577 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST 2478991880
        WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST 2481692989 WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE 2612483939 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL 2709551861 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210
        WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE 2793640100 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST 2795060334 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008
        WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL 2875813468 WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST 2975255862 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE 2989102479 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK 3026667480
        WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT 3073711352 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE 3490289368 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE 3604609272
        WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO 3610239674 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE 3637406015 WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY 3690838273
        WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT 3732943991 WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID 4013926049 WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK 4103457345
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
        "control_msgs/action/ParallelGripperCommand_Feedback" \
        "control_msgs/action/ParallelGripperCommand_FeedbackMessage" \
        "control_msgs/action/ParallelGripperCommand_GetResult_Request" \
        "control_msgs/action/ParallelGripperCommand_GetResult_Response" \
        "control_msgs/action/ParallelGripperCommand_Goal" \
        "control_msgs/action/ParallelGripperCommand_Result" \
        "control_msgs/action/ParallelGripperCommand_SendGoal_Request" \
        "control_msgs/action/ParallelGripperCommand_SendGoal_Response" \
        "control_msgs/msg/GripperCommand" \
        "control_msgs/msg/JointComponentTolerance" \
        "control_msgs/msg/JointTolerance" \
        "control_msgs/msg/JointTrajectoryControllerState" \
        "control_msgs/srv/QueryTrajectoryState_Request" \
        "control_msgs/srv/QueryTrajectoryState_Response" \
        "example_interfaces/msg/Bool" \
        "example_interfaces/srv/Trigger_Request" \
        "example_interfaces/srv/Trigger_Response" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Vector3" \
        "sensor_msgs/msg/JointState" \
        "std_msgs/msg/Float64" \
        "std_msgs/msg/Float64MultiArray" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/MultiArrayDimension" \
        "std_msgs/msg/MultiArrayLayout" \
        "trajectory_msgs/msg/JointTrajectory" \
        "trajectory_msgs/msg/JointTrajectoryPoint" \
        "trajectory_msgs/msg/MultiDOFJointTrajectory" \
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/arm_joint_angles/feedback" \
        "/arm_joint_angles/result" \
        "/arm_joint_angles/status" \
        "/arm_pose/feedback" \
        "/arm_pose/result" \
        "/arm_pose/status" \
        "/classic/comm/GetDeviceCount" \
        "/classic/comm/GetDevices" \
        "/classic/usbcommand/GetAPIVersion" \
        "/classic/usbcommand/GetActualTrajectoryInfo" \
        "/classic/usbcommand/GetActuatorAcceleration" \
        "/classic/comm/CloseCommunication" \
        "/classic/comm/InitCommunication" \
        "/classic/comm/ScanForNewDevice" \
        "/classic/comm/SendPacket" \
        "/classic/comm/SetActiveDevice" \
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
    }
    array set rt_operations {
    }
    array set route_roles {
        "/arm_joint_angles/feedback" feedback
        "/arm_joint_angles/result" feedback
        "/arm_joint_angles/status" feedback
        "/arm_pose/feedback" feedback
        "/arm_pose/result" feedback
        "/arm_pose/status" feedback
        "/classic/comm/GetDeviceCount" command
        "/classic/comm/GetDevices" command
        "/classic/usbcommand/GetAPIVersion" command
        "/classic/usbcommand/GetActualTrajectoryInfo" command
        "/classic/usbcommand/GetActuatorAcceleration" command
        "/classic/comm/CloseCommunication" command
        "/classic/comm/InitCommunication" command
        "/classic/comm/ScanForNewDevice" command
        "/classic/comm/SendPacket" command
        "/classic/comm/SetActiveDevice" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "kinova.command.result" $cap $mem $req]] }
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
    variable domain_records [list KortexServoingModeCmd KortexCyclicActuatorCmd KortexGripperFingerCmd KortexCyclicTelemetry]
    variable domain_subsystems [list KortexBaseConfigClient KortexBaseCyclicClient KortexGripperClient KortexFeedbackTelemetryClient]
    array set domain_enums {
        KORTEX_SERVO_SINGLE_LEVEL 2
        KORTEX_SERVO_LOW_LEVEL 3
        KORTEX_ARM_READY 3
        KORTEX_FAULT_CLEAR 1
        KORTEX_CTRL_POSITION 1
        KORTEX_CTRL_TORQUE 3
        KORTEX_GRIPPER_POSITION 3
        KORTEX_TOOL_TWIST 2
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
    proc kortex_servoing_mode_cmd_sample {} { return [dict create servoing_mode_code 3 ctrl_mode_code 1 clear_faults_bit 1 brake_engage_bit 0 session_id 100] }
    proc kortex_servoing_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r servoing_mode_code] || ![is_int_in [dict get $r servoing_mode_code] 0 4]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 4]} { return 0 }
        if {![dict exists $r clear_faults_bit] || ![is_int_in [dict get $r clear_faults_bit] 0 1]} { return 0 }
        if {![dict exists $r brake_engage_bit] || ![is_int_in [dict get $r brake_engage_bit] 0 1]} { return 0 }
        if {![dict exists $r session_id] || ![is_int_in [dict get $r session_id] 1 99999]} { return 0 }
        return 1
    }
    proc kortex_servoing_mode_cmd_encode {r} {
        if {![kortex_servoing_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995841]
        foreach _wb [write_i32_le [dict get $r servoing_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clear_faults_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r brake_engage_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r session_id]] { lappend out $_wb }
        return $out
    }
    proc kortex_servoing_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995841} { return {} }
        set r [dict create servoing_mode_code [read_i32_le $b 4] ctrl_mode_code [read_i32_le $b 8] clear_faults_bit [read_i32_le $b 12] brake_engage_bit [read_i32_le $b 16] session_id [read_i32_le $b 20]]
        if {[kortex_servoing_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc kortex_cyclic_actuator_cmd_sample {} { return [dict create actuator_idx 2 cmd_flags 1 position_mdeg 90000 velocity_mdeg_s 12000 torque_mnm 4200] }
    proc kortex_cyclic_actuator_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r actuator_idx] || ![is_int_in [dict get $r actuator_idx] 0 6]} { return 0 }
        if {![dict exists $r cmd_flags] || ![is_int_in [dict get $r cmd_flags] 0 15]} { return 0 }
        if {![dict exists $r position_mdeg] || ![is_int_in [dict get $r position_mdeg] 0 360000]} { return 0 }
        if {![dict exists $r velocity_mdeg_s] || ![is_int_in [dict get $r velocity_mdeg_s] -80000 80000]} { return 0 }
        if {![dict exists $r torque_mnm] || ![is_int_in [dict get $r torque_mnm] -50000 50000]} { return 0 }
        return 1
    }
    proc kortex_cyclic_actuator_cmd_encode {r} {
        if {![kortex_cyclic_actuator_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995842]
        foreach _wb [write_i32_le [dict get $r actuator_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cmd_flags]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r position_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r velocity_mdeg_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_mnm]] { lappend out $_wb }
        return $out
    }
    proc kortex_cyclic_actuator_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995842} { return {} }
        set r [dict create actuator_idx [read_i32_le $b 4] cmd_flags [read_i32_le $b 8] position_mdeg [read_i32_le $b 12] velocity_mdeg_s [read_i32_le $b 16] torque_mnm [read_i32_le $b 20]]
        if {[kortex_cyclic_actuator_cmd_validate $r]} { return $r }; return {}
    }
    proc kortex_gripper_finger_cmd_sample {} { return [dict create gripper_mode_code 3 finger_id 0 position_permille 480 speed_permille 500 force_permille 350] }
    proc kortex_gripper_finger_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_mode_code] || ![is_int_in [dict get $r gripper_mode_code] 1 3]} { return 0 }
        if {![dict exists $r finger_id] || ![is_int_in [dict get $r finger_id] 0 1]} { return 0 }
        if {![dict exists $r position_permille] || ![is_int_in [dict get $r position_permille] 0 1000]} { return 0 }
        if {![dict exists $r speed_permille] || ![is_int_in [dict get $r speed_permille] 0 1000]} { return 0 }
        if {![dict exists $r force_permille] || ![is_int_in [dict get $r force_permille] 0 1000]} { return 0 }
        return 1
    }
    proc kortex_gripper_finger_cmd_encode {r} {
        if {![kortex_gripper_finger_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995843]
        foreach _wb [write_i32_le [dict get $r gripper_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r finger_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r position_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r force_permille]] { lappend out $_wb }
        return $out
    }
    proc kortex_gripper_finger_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995843} { return {} }
        set r [dict create gripper_mode_code [read_i32_le $b 4] finger_id [read_i32_le $b 8] position_permille [read_i32_le $b 12] speed_permille [read_i32_le $b 16] force_permille [read_i32_le $b 20]]
        if {[kortex_gripper_finger_cmd_validate $r]} { return $r }; return {}
    }
    proc kortex_cyclic_telemetry_sample {} { return [dict create arm_state_code 3 bus_voltage_mv 24100 actuator_pos_mdeg 89980 motor_current_ma 1450 fault_bank_a 0] }
    proc kortex_cyclic_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r arm_state_code] || ![is_int_in [dict get $r arm_state_code] 0 8]} { return 0 }
        if {![dict exists $r bus_voltage_mv] || ![is_int_in [dict get $r bus_voltage_mv] 18000 29000]} { return 0 }
        if {![dict exists $r actuator_pos_mdeg] || ![is_int_in [dict get $r actuator_pos_mdeg] 0 360000]} { return 0 }
        if {![dict exists $r motor_current_ma] || ![is_int_in [dict get $r motor_current_ma] -10000 10000]} { return 0 }
        if {![dict exists $r fault_bank_a] || ![is_int_in [dict get $r fault_bank_a] 0 65535]} { return 0 }
        return 1
    }
    proc kortex_cyclic_telemetry_encode {r} {
        if {![kortex_cyclic_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464995844]
        foreach _wb [write_i32_le [dict get $r arm_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bus_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r actuator_pos_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r motor_current_ma]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fault_bank_a]] { lappend out $_wb }
        return $out
    }
    proc kortex_cyclic_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995844} { return {} }
        set r [dict create arm_state_code [read_i32_le $b 4] bus_voltage_mv [read_i32_le $b 8] actuator_pos_mdeg [read_i32_le $b 12] motor_current_ma [read_i32_le $b 16] fault_bank_a [read_i32_le $b 20]]
        if {[kortex_cyclic_telemetry_validate $r]} { return $r }; return {}
    }
    variable _kortex_base_config_client_seq 1
    proc kortex_base_config_client_configure_servoing_and_faults {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kortex_base_config_client_seq
        set wire [kortex_servoing_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kortex_base_config_client_seq; incr _kortex_base_config_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kortex_base_cyclic_client_seq 1
    proc kortex_base_cyclic_client_refresh_cyclic_actuator_cmd {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kortex_base_cyclic_client_seq
        set wire [kortex_cyclic_actuator_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kortex_base_cyclic_client_seq; incr _kortex_base_cyclic_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kortex_gripper_client_seq 1
    proc kortex_gripper_client_send_gripper_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kortex_gripper_client_seq
        set wire [kortex_gripper_finger_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kortex_gripper_client_seq; incr _kortex_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kortex_feedback_telemetry_client_seq 1
    proc kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kortex_feedback_telemetry_client_seq
        set wire [kortex_cyclic_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kortex_feedback_telemetry_client_seq; incr _kortex_feedback_telemetry_client_seq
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
        ",ethcomm.Ethernet_Communication_BroadcastSendPacket,ethcomm.Ethernet_Communication_CloseCommunication,ethcomm.Ethernet_Communication_GetActiveDevice,ethcomm.Ethernet_Communication_GetDeviceCount,ethcomm.Ethernet_Communication_GetDevices,ethcomm.Ethernet_Communication_InitCommunication,ethcomm.Ethernet_Communication_InitCommunicationEthernet,ethcomm.Ethernet_Communication_InitDataStructures,ethcomm.Ethernet_Communication_OpenRS485_Activate,ethcomm.Ethernet_Communication_OpenRS485_Read,ethcomm.Ethernet_Communication_OpenRS485_Write,ethcomm.Ethernet_Communication_ScanForNewDevice,ethcomm.Ethernet_Communication_SendPacket,ethcomm.Ethernet_Communication_SendPacketList,ethcomm.Ethernet_Communication_SetActiveDevice,ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance,ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist,ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance,ethcommand.Ethernet_ClearErrorLog,ethcommand.Ethernet_CloseAPI,ethcommand.Ethernet_EraseAllProtectionZones,ethcommand.Ethernet_EraseAllTrajectories,ethcommand.Ethernet_GetAPIVersion,ethcommand.Ethernet_GetActualTrajectoryInfo,ethcommand.Ethernet_GetActuatorAcceleration,ethcommand.Ethernet_GetActuatorsPosition,ethcommand.Ethernet_GetAllRobotIdentity,ethcommand.Ethernet_GetAngularCommand,ethcommand.Ethernet_GetAngularCurrent,ethcommand.Ethernet_GetAngularCurrentMotor,ethcommand.Ethernet_GetAngularForce,ethcommand.Ethernet_GetAngularForceGravityFree,ethcommand.Ethernet_GetAngularPosition,ethcommand.Ethernet_GetAngularTorqueCommand,ethcommand.Ethernet_GetAngularTorqueGravityEstimation,ethcommand.Ethernet_GetAngularVelocity,ethcommand.Ethernet_GetCartesianCommand,ethcommand.Ethernet_GetCartesianForce,ethcommand.Ethernet_GetCartesianPosition,ethcommand.Ethernet_GetClientConfigurations," \
        ",ethcommand.Ethernet_GetCodeVersion,ethcommand.Ethernet_GetCommandVelocity,ethcommand.Ethernet_GetControlMapping,ethcommand.Ethernet_GetControlType,ethcommand.Ethernet_GetDevValue,ethcommand.Ethernet_GetDevices,ethcommand.Ethernet_GetEndEffectorOffset,ethcommand.Ethernet_GetEthernetConfiguration,ethcommand.Ethernet_GetForcesInfo,ethcommand.Ethernet_GetGeneralInformations,ethcommand.Ethernet_GetGlobalTrajectoryInfo,ethcommand.Ethernet_GetGripperStatus,ethcommand.Ethernet_GetJoystickValue,ethcommand.Ethernet_GetPeripheralInventory,ethcommand.Ethernet_GetPositionCurrentActuators,ethcommand.Ethernet_GetProtectionZone,ethcommand.Ethernet_GetQuickStatus,ethcommand.Ethernet_GetRobotIdentity,ethcommand.Ethernet_GetSensorsInfo,ethcommand.Ethernet_GetSingularityVector,ethcommand.Ethernet_GetSpasmFilterValues,ethcommand.Ethernet_GetSystemError,ethcommand.Ethernet_GetSystemErrorCount,ethcommand.Ethernet_GetTrajectoryTorqueMode,ethcommand.Ethernet_InitAPI,ethcommand.Ethernet_InitEthernetAPI,ethcommand.Ethernet_InitFingers,ethcommand.Ethernet_MoveHome,ethcommand.Ethernet_ProgramFlash,ethcommand.Ethernet_RefresDevicesList,ethcommand.Ethernet_RestoreFactoryDefault,ethcommand.Ethernet_RunGravityZEstimationSequence,ethcommand.Ethernet_RunGravityZEstimationSequence7DOF,ethcommand.Ethernet_SendAdvanceTrajectory,ethcommand.Ethernet_SendAngularTorqueCommand,ethcommand.Ethernet_SendBasicTrajectory,ethcommand.Ethernet_SendCartesianForceCommand,ethcommand.Ethernet_SendJoystickCommand,ethcommand.Ethernet_SetActiveDevice,ethcommand.Ethernet_SetActiveDeviceEthernet,ethcommand.Ethernet_SetActuatorAddress,ethcommand.Ethernet_SetActuatorMaxVelocity,ethcommand.Ethernet_SetActuatorPID,ethcommand.Ethernet_SetActuatorPIDFilter,ethcommand.Ethernet_SetAngularControl," \
        ",ethcommand.Ethernet_SetAngularInertiaDamping,ethcommand.Ethernet_SetAngularTorqueMinMax,ethcommand.Ethernet_SetCartesianControl,ethcommand.Ethernet_SetCartesianForceMinMax,ethcommand.Ethernet_SetCartesianInertiaDamping,ethcommand.Ethernet_SetClientConfigurations,ethcommand.Ethernet_SetControlMapping,ethcommand.Ethernet_SetDefaultGravityParam,ethcommand.Ethernet_SetDevValue,ethcommand.Ethernet_SetEndEffectorOffset,ethcommand.Ethernet_SetEthernetConfiguration,ethcommand.Ethernet_SetFrameType,ethcommand.Ethernet_SetGravityManualInputParam,ethcommand.Ethernet_SetGravityOptimalZParam,ethcommand.Ethernet_SetGravityPayload,ethcommand.Ethernet_SetGravityType,ethcommand.Ethernet_SetGravityVector,ethcommand.Ethernet_SetJointZero,ethcommand.Ethernet_SetLocalMACAddress,ethcommand.Ethernet_SetModel,ethcommand.Ethernet_SetPositionLimitDistance,ethcommand.Ethernet_SetProtectionZone,ethcommand.Ethernet_SetRobotConfiguration,ethcommand.Ethernet_SetSerialNumber,ethcommand.Ethernet_SetSpasmFilterValues,ethcommand.Ethernet_SetSwitchThreshold,ethcommand.Ethernet_SetTorqueActuatorDamping,ethcommand.Ethernet_SetTorqueActuatorGain,ethcommand.Ethernet_SetTorqueBrake,ethcommand.Ethernet_SetTorqueCommandMax,ethcommand.Ethernet_SetTorqueControlType,ethcommand.Ethernet_SetTorqueDampingMax,ethcommand.Ethernet_SetTorqueErrorDeadband,ethcommand.Ethernet_SetTorqueErrorResend,ethcommand.Ethernet_SetTorqueFeedCurrent,ethcommand.Ethernet_SetTorqueFeedCurrentVoltage,ethcommand.Ethernet_SetTorqueFeedFilter,ethcommand.Ethernet_SetTorqueFeedVelocity,ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain,ethcommand.Ethernet_SetTorqueFilterControlEffort,ethcommand.Ethernet_SetTorqueFilterError,ethcommand.Ethernet_SetTorqueFilterMeasuredTorque,ethcommand.Ethernet_SetTorqueFilterVelocity," \
        ",ethcommand.Ethernet_SetTorqueGain,ethcommand.Ethernet_SetTorqueGainMax,ethcommand.Ethernet_SetTorqueInactivityTimeActuator,ethcommand.Ethernet_SetTorqueInactivityTimeMainController,ethcommand.Ethernet_SetTorqueInactivityType,ethcommand.Ethernet_SetTorquePositionLimitDampingGain,ethcommand.Ethernet_SetTorquePositionLimitDampingMax,ethcommand.Ethernet_SetTorquePositionLimitRepulsGain,ethcommand.Ethernet_SetTorquePositionLimitRepulsMax,ethcommand.Ethernet_SetTorqueRateLimiter,ethcommand.Ethernet_SetTorqueRobotProtection,ethcommand.Ethernet_SetTorqueSafetyFactor,ethcommand.Ethernet_SetTorqueStaticFriction,ethcommand.Ethernet_SetTorqueStaticFrictionMax,ethcommand.Ethernet_SetTorqueVelocityLimitFilter,ethcommand.Ethernet_SetTorqueVibrationController,ethcommand.Ethernet_SetTorqueZero,ethcommand.Ethernet_StartControlAPI,ethcommand.Ethernet_StartCurrentLimitation,ethcommand.Ethernet_StartForceControl,ethcommand.Ethernet_StartRedundantJointNullSpaceMotion,ethcommand.Ethernet_StopControlAPI,ethcommand.Ethernet_StopCurrentLimitation,ethcommand.Ethernet_StopForceControl,ethcommand.Ethernet_StopRedundantJointNullSpaceMotion,ethcommand.Ethernet_SwitchTrajectoryTorque,usbcomm.BroadcastSendPacket,usbcomm.CloseCommunication,usbcomm.GetActiveDevice,usbcomm.GetDeviceCount,usbcomm.GetDevices,usbcomm.InitCommunication,usbcomm.InitCommunicationEthernet,usbcomm.InitDataStructures,usbcomm.OpenRS485_Activate,usbcomm.OpenRS485_Read,usbcomm.OpenRS485_Write,usbcomm.ScanForNewDevice,usbcomm.SendPacket,usbcomm.SendPacketList,usbcomm.SetActiveDevice,usbcommand.ActivateCollisionAutomaticAvoidance,usbcommand.ActivateExtraProtectionPinchingWrist,usbcommand.ActivateSingularityAutomaticAvoidance,usbcommand.ClearErrorLog,usbcommand.CloseAPI,usbcommand.EraseAllProtectionZones," \
        ",usbcommand.EraseAllTrajectories,usbcommand.GetAPIVersion,usbcommand.GetActualTrajectoryInfo,usbcommand.GetActuatorAcceleration,usbcommand.GetActuatorsPosition,usbcommand.GetAllRobotIdentity,usbcommand.GetAngularCommand,usbcommand.GetAngularCurrent,usbcommand.GetAngularCurrentMotor,usbcommand.GetAngularForce,usbcommand.GetAngularForceGravityFree,usbcommand.GetAngularPosition,usbcommand.GetAngularTorqueCommand,usbcommand.GetAngularTorqueGravityEstimation,usbcommand.GetAngularVelocity,usbcommand.GetCartesianCommand,usbcommand.GetCartesianForce,usbcommand.GetCartesianPosition,usbcommand.GetClientConfigurations,usbcommand.GetCodeVersion,usbcommand.GetCommandVelocity,usbcommand.GetControlMapping,usbcommand.GetControlType,usbcommand.GetDevValue,usbcommand.GetDevices,usbcommand.GetEndEffectorOffset,usbcommand.GetEthernetConfiguration,usbcommand.GetForcesInfo,usbcommand.GetGeneralInformations,usbcommand.GetGlobalTrajectoryInfo,usbcommand.GetGripperStatus,usbcommand.GetJoystickValue,usbcommand.GetPeripheralInventory,usbcommand.GetPositionCurrentActuators,usbcommand.GetProtectionZone,usbcommand.GetQuickStatus,usbcommand.GetRobotIdentity,usbcommand.GetSensorsInfo,usbcommand.GetSingularityVector,usbcommand.GetSpasmFilterValues,usbcommand.GetSystemError,usbcommand.GetSystemErrorCount,usbcommand.GetTrajectoryTorqueMode,usbcommand.InitAPI,usbcommand.InitEthernetAPI,usbcommand.InitFingers,usbcommand.MoveHome,usbcommand.ProgramFlash,usbcommand.RefresDevicesList,usbcommand.RestoreFactoryDefault,usbcommand.RunGravityZEstimationSequence,usbcommand.RunGravityZEstimationSequence7DOF,usbcommand.SendAdvanceTrajectory,usbcommand.SendAngularTorqueCommand,usbcommand.SendBasicTrajectory,usbcommand.SendCartesianForceCommand,usbcommand.SendJoystickCommand,usbcommand.SetActiveDevice," \
        ",usbcommand.SetActiveDeviceEthernet,usbcommand.SetActuatorAddress,usbcommand.SetActuatorMaxVelocity,usbcommand.SetActuatorPID,usbcommand.SetActuatorPIDFilter,usbcommand.SetAngularControl,usbcommand.SetAngularInertiaDamping,usbcommand.SetAngularTorqueMinMax,usbcommand.SetCartesianControl,usbcommand.SetCartesianForceMinMax,usbcommand.SetCartesianInertiaDamping,usbcommand.SetClientConfigurations,usbcommand.SetControlMapping,usbcommand.SetDefaultGravityParam,usbcommand.SetDevValue,usbcommand.SetEndEffectorOffset,usbcommand.SetEthernetConfiguration,usbcommand.SetFrameType,usbcommand.SetGravityManualInputParam,usbcommand.SetGravityOptimalZParam,usbcommand.SetGravityPayload,usbcommand.SetGravityType,usbcommand.SetGravityVector,usbcommand.SetJointZero,usbcommand.SetLocalMACAddress,usbcommand.SetModel,usbcommand.SetPositionLimitDistance,usbcommand.SetProtectionZone,usbcommand.SetRobotConfiguration,usbcommand.SetSerialNumber,usbcommand.SetSpasmFilterValues,usbcommand.SetSwitchThreshold,usbcommand.SetTorqueActuatorDamping,usbcommand.SetTorqueActuatorGain,usbcommand.SetTorqueBrake,usbcommand.SetTorqueCommandMax,usbcommand.SetTorqueControlType,usbcommand.SetTorqueDampingMax,usbcommand.SetTorqueErrorDeadband,usbcommand.SetTorqueErrorResend,usbcommand.SetTorqueFeedCurrent,usbcommand.SetTorqueFeedCurrentVoltage,usbcommand.SetTorqueFeedFilter,usbcommand.SetTorqueFeedVelocity,usbcommand.SetTorqueFeedVelocityUnderGain,usbcommand.SetTorqueFilterControlEffort,usbcommand.SetTorqueFilterError,usbcommand.SetTorqueFilterMeasuredTorque,usbcommand.SetTorqueFilterVelocity,usbcommand.SetTorqueGain,usbcommand.SetTorqueGainMax,usbcommand.SetTorqueInactivityTimeActuator,usbcommand.SetTorqueInactivityTimeMainController,usbcommand.SetTorqueInactivityType,usbcommand.SetTorquePositionLimitDampingGain," \
        ",usbcommand.SetTorquePositionLimitDampingMax,usbcommand.SetTorquePositionLimitRepulsGain,usbcommand.SetTorquePositionLimitRepulsMax,usbcommand.SetTorqueRateLimiter,usbcommand.SetTorqueRobotProtection,usbcommand.SetTorqueSafetyFactor,usbcommand.SetTorqueStaticFriction,usbcommand.SetTorqueStaticFrictionMax,usbcommand.SetTorqueVelocityLimitFilter,usbcommand.SetTorqueVibrationController,usbcommand.SetTorqueZero,usbcommand.StartControlAPI,usbcommand.StartCurrentLimitation,usbcommand.StartForceControl,usbcommand.StartRedundantJointNullSpaceMotion,usbcommand.StopControlAPI,usbcommand.StopCurrentLimitation,usbcommand.StopForceControl,usbcommand.StopRedundantJointNullSpaceMotion,usbcommand.SwitchTrajectoryTorque,Base/ActivateRobot,Base/ApplyQuickStop,Base/ChangePassword,Base/ClearFaults,Base/ComputeForwardKinematics,Base/ComputeInverseKinematics,Base/CreateUserProfile,Base/DeactivateRobot,Base/DeleteUserProfile,Base/ExecuteAction,Base/ExecuteWaypointTrajectory,Base/ExitRecoveryState,Base/FileRead,Base/FileSystemList,Base/FileWrite,Base/GetActuatorCount,Base/GetArmState,Base/GetCurrentOperatingMode,Base/GetFirmwareBundleVersions,Base/GetHandGuidingMode,Base/GetIPv4Configuration,Base/GetIPv4Information,Base/GetLastRecordedJointAngles,Base/GetMeasuredCartesianPose,Base/GetMeasuredJointAngles,Base/GetProductConfiguration,Base/GetServoingMode,Base/GetStorageList,Base/GetTrajectoryErrorReport,Base/GetUpdatingMode,Base/OnNotificationAcknowledgeActionTopic,Base/OnNotificationActionTopic,Base/OnNotificationArmStateTopic,Base/OnNotificationConfigurationChangeTopic,Base/OnNotificationControllerTopic,Base/OnNotificationEnablingDeviceTopic,Base/OnNotificationHandGuidingModeTopic,Base/OnNotificationMotionTopic,Base/OnNotificationOperatingModeTopic,Base/OnNotificationProgramRequestTopic," \
        ",Base/OnNotificationRobotEventTopic,Base/OnNotificationServoingModeTopic,Base/OnNotificationUpdatingModeTopic,Base/PauseAction,Base/ReadAllUserProfiles,Base/ReadAllUserRoles,Base/ReadAllUsers,Base/ReadUserProfile,Base/Reboot,Base/ResumeAction,Base/SelectOperatingMode,Base/SendJointSpeedsCommand,Base/SendJointSpeedsJoystickCommand,Base/SendSelectedJointSpeedCommand,Base/SendSelectedJointSpeedJoystickCommand,Base/SendTwistCommand,Base/SendTwistJoystickCommand,Base/SetHandGuidingMode,Base/SetServoingMode,Base/SetUpdatingMode,Base/Stop,Base/StopAction,Base/Unsubscribe,Base/UpdateUserProfile,Base/ValidateWaypointList,BaseCyclic/Refresh,BaseCyclic/RefreshFeedback,ControlConfig/GetAllCollisionDetectionLimits,ControlConfig/GetAllEnergyLimits,ControlConfig/GetArmSpeedFactor,ControlConfig/GetCartesianReferenceFrame,ControlConfig/GetCollisionDetectionRangesList,ControlConfig/GetControlMode,ControlConfig/GetDesiredSpeeds,ControlConfig/GetEnergyLimitsRangesList,ControlConfig/GetGravityVector,ControlConfig/GetKinematicHardLimits,ControlConfig/GetLockedCartesianAxes,ControlConfig/GetPayloadInformation,ControlConfig/GetTcpTranslationSpeedSaturation,ControlConfig/GetToolConfiguration,ControlConfig/OnNotificationArmSpeedFactorTopic,ControlConfig/OnNotificationControlConfigurationTopic,ControlConfig/OnNotificationControlModeTopic,ControlConfig/ResetExternalWrenchFromFTSensor,ControlConfig/ResetGravityVector,ControlConfig/ResetPayloadInformation,ControlConfig/SetAllCollisionDetectionLimits,ControlConfig/SetAllEnergyLimits,ControlConfig/SetArmSpeedFactor,ControlConfig/SetCartesianReferenceFrame,ControlConfig/SetDesiredAngularTwist,ControlConfig/SetDesiredJointSpeeds,ControlConfig/SetDesiredLinearTwist,ControlConfig/SetGravityVector,ControlConfig/SetLockedCartesianAxes," \
        ",ControlConfig/SetPayloadInformation,ControlConfig/Unsubscribe,ControlConfig/ZeroExternalWrenchFromFTSensor,ControllerDevices/Unsubscribe,DeviceConfig/GetBootloaderVersion,DeviceConfig/GetDeviceType,DeviceConfig/GetFirmwareVersion,DeviceConfig/GetMACAddress,DeviceConfig/GetModelNumber,DeviceConfig/GetPartNumber,DeviceConfig/GetPartNumberRevision,DeviceConfig/GetSerialNumber,DeviceManager/ReadAllDevices,EditingContext/SetEditingContext,EditingContext/UnsetEditingContext,EventBroker/ClearAllEvents,EventBroker/ClearEvent,EventBroker/GetEvents,EventBroker/LogEvent,EventBroker/LogEvents,EventBroker/OnNotificationEventTopic,EventBroker/Unsubscribe,IndustrialIO/ClearFaults,IndustrialIO/GetAllAnalogIOInfo,IndustrialIO/GetAllDigitalInputInfo,IndustrialIO/GetAllDigitalOutputInfo,IndustrialIO/GetAnalogIOConfiguration,IndustrialIO/GetAnalogIOInfo,IndustrialIO/GetDigitalInputConfiguration,IndustrialIO/GetDigitalInputInfo,IndustrialIO/GetDigitalOutputConfiguration,IndustrialIO/GetDigitalOutputInfo,IndustrialIO/OnNotificationAnalogIOChangeTopic,IndustrialIO/OnNotificationDigitalInputChangeTopic,IndustrialIO/OnNotificationDigitalOutputChangeTopic,IndustrialIO/OnNotificationWristAnalogIOChangeTopic,IndustrialIO/SetAnalogIOConfiguration,IndustrialIO/SetAnalogValue,IndustrialIO/SetDigitalInputConfiguration,IndustrialIO/SetDigitalOutputConfiguration,IndustrialIO/SetDigitalOutputHighState,IndustrialIO/SetDigitalOutputLowState,IndustrialIO/Unsubscribe,Modbus/CloseConnection,Modbus/InitConnection,Modbus/ReadCoils,Modbus/ReadDiscreteInputs,Modbus/ReadHoldingRegisters,Modbus/ReadInputRegisters,Modbus/WriteMultipleCoils,Modbus/WriteMultipleHoldRegisters,Modbus/WriteSingleCoil,Modbus/WriteSingleHoldRegister,Plugin/GetActionTypes,Plugin/GetConfiguration,Plugin/GetConfigurationSchema," \
        ",Plugin/GetFeedback,Plugin/GetFeedbackSchema,Plugin/GetMetaData,Plugin/GetStatus,Plugin/GetVisualizers,Plugin/OnNotificationActionTopic,Plugin/OnNotificationConfigurationChangeTopic,Plugin/OnNotificationInfoChangeTopic,Plugin/OnNotificationStateTopic,Plugin/PauseAction,Plugin/ResetConfiguration,Plugin/ResumeAction,Plugin/SetConfiguration,Plugin/StartAction,Plugin/StopAction,Plugin/Unsubscribe,PluginManager/GetPluginInfo,PluginManager/GetPluginsList,PluginManager/LaunchPlugin,PluginManager/OnNotificationPluginInstallationTopic,PluginManager/OnNotificationPluginUpdatedTopic,PluginManager/ShutDownAllPlugins,PluginManager/ShutDownPlugin,PluginManager/Unsubscribe,ProgramRunner/CreateProgram,ProgramRunner/DeleteProgram,ProgramRunner/ExportProgram,ProgramRunner/GetStatus,ProgramRunner/ImportProgram,ProgramRunner/MigrateAllPrograms,ProgramRunner/MigrateProgram,ProgramRunner/OnNotificationConfigurationChangeTopic,ProgramRunner/OnNotificationExecutionEventTopic,ProgramRunner/OnNotificationStateChangeTopic,ProgramRunner/OnNotificationStatusChangeTopic,ProgramRunner/Pause,ProgramRunner/ReadAllPrograms,ProgramRunner/ReadProgram,ProgramRunner/Resume,ProgramRunner/Start,ProgramRunner/StartActions,ProgramRunner/Stop,ProgramRunner/Unsubscribe,ProgramRunner/UpdateProgram,ProgramRunner/ValidateProgram,ProtectionZone/CreateProtectionZone,ProtectionZone/DeleteProtectionZone,ProtectionZone/GetToolSphere,ProtectionZone/OnNotificationProtectionZoneChangeTopic,ProtectionZone/OnNotificationToolSphereChangeTopic,ProtectionZone/ReadAllProtectionZones,ProtectionZone/ReadProtectionZone,ProtectionZone/SetToolSphere,ProtectionZone/Unsubscribe,ProtectionZone/UpdateProtectionZone,SafetyControlUnitConfig/Unsubscribe,SafetyFunctions/GetAllElbowSpeedLimit,SafetyFunctions/GetAllJointPositionLimits," \
        ",SafetyFunctions/GetAllJointSpeedLimit,SafetyFunctions/GetAllTcpSpeedLimits,SafetyFunctions/GetElbowSpeedLimit,SafetyFunctions/GetJointPositionLimits,SafetyFunctions/GetJointSpeedLimit,SafetyFunctions/GetProtectiveStopStatus,SafetyFunctions/GetSafetyFunctionsLimits,SafetyFunctions/GetSafetyFunctionsLimitsRange,SafetyFunctions/GetSafetyFunctionsStatus,SafetyFunctions/GetSafetySystemMode,SafetyFunctions/GetTcpSpeedLimits,SafetyFunctions/OnNotificationProtectiveStopChangeTopic,SafetyFunctions/OnNotificationSafetyFunctionChangeTopic,SafetyFunctions/OnNotificationSafetyModeChangeTopic,SafetyFunctions/SetAllElbowSpeedLimit,SafetyFunctions/SetAllJointPositionLimits,SafetyFunctions/SetAllJointSpeedLimit,SafetyFunctions/SetAllTcpSpeedLimits,SafetyFunctions/SetElbowSpeedLimit,SafetyFunctions/SetJointPositionLimits,SafetyFunctions/SetJointSpeedLimit,SafetyFunctions/SetSafetySystemMode,SafetyFunctions/SetTcpSpeedLimits,SafetyFunctions/Unsubscribe,SafetyIO/GetAllSafetyIOConfiguration,SafetyIO/GetSafetyIOConfiguration,SafetyIO/GetSafetyIOStatus,SafetyIO/OnNotificationSafetyIOChangeTopic,SafetyIO/SetAllSafetyIOConfiguration,SafetyIO/SetSafetyIOConfiguration,SafetyIO/Unsubscribe,Session/AddTemporaryUserRole,Session/CloseSession,Session/CreateSession,Session/GetConnections,Session/KeepAlive,Session/RemoveTemporaryUserRole,ToolManager/CreateCustomTool,ToolManager/DeleteCustomTool,ToolManager/GetActiveToolInformationList,ToolManager/GetAllToolsInformation,ToolManager/GetToolInformation,ToolManager/OnNotificationActiveToolInformationChangedTopic,ToolManager/OnNotificationToolInformationTopic,ToolManager/SelectActiveToolList,ToolManager/Unsubscribe,ToolManager/UpdateToolInformation,ToolPlugin/GetToolFeedback,ToolPlugin/GetToolInformation,ToolPlugin/GetToolsInformation,ToolPlugin/Jog," \
        ",ToolPlugin/MoveRelative,ToolPlugin/OnNotificationToolInformationTopic,ToolPlugin/Unsubscribe,VariableManager/CreateNamespace,VariableManager/DeleteNamespace,VariableManager/DeleteVariable,VariableManager/GetAllNamespaces,VariableManager/GetAllVariableJsonSchemas,VariableManager/GetAllVariables,VariableManager/GetVariable,VariableManager/Interpolate,VariableManager/OnNotificationVariableChangeTopic,VariableManager/OnNotificationVariableJsonSchemasChangedTopic,VariableManager/SetVariable,VariableManager/Unsubscribe,WristConfigC61/ClearFaults,WristConfigC61/GetAllAnalogIOInfo,WristConfigC61/GetAllDigitalIOInfo,WristConfigC61/GetAnalogIOConfiguration,WristConfigC61/GetAnalogIOInfo,WristConfigC61/GetArmSerialNumber,WristConfigC61/GetDigitalIOConfiguration,WristConfigC61/GetDigitalIOInfo,WristConfigC61/GetPowerSupply24VState,WristConfigC61/GetRS485Configuration,WristConfigC61/SetAnalogIOConfiguration,WristConfigC61/SetAnalogValue,WristConfigC61/SetDigitalIOConfiguration,WristConfigC61/SetDigitalOutputHighState,WristConfigC61/SetDigitalOutputLowState,WristConfigC61/SetPowerSupply24VState,WristConfigC61/SetRS485Configuration," \
    ]
    variable native_group_chunks [list \
        ",kinova_classic,kinova_cyclic,vendor_native," \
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
