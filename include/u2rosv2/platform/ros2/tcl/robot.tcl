if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.ros2.v1"
    variable default_version 131072
    variable default_profile_id 1436092777
    variable has_profile 1
    variable has_rt 0
    variable profile_count 4
    variable wire_type_count 6
    variable official_record_count 21
    variable official_constant_count 13
    variable route_count 17
    variable route_sample_count 12
    variable feedback_route_count 13
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list ros2.version] \
        [list ros2.profile] \
        [list ros2.wire.decode] \
        [list ros2.wire.encode] \
        [list ros2.feedback.submit] \
        [list ros2.feedback.take] \
        [list ros2.command.submit] \
        [list ros2.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 254 255 255 255 0 163 225 17]
    variable record_fields [list {sec 0 0 4 4 0 {254 255 255 255}} {nanosec 1 0 8 4 0 {0 163 225 17}}]
    array set profiles {
        PROFILE_HUMBLE_2_0_0 3154917560 PROFILE_JAZZY_2_0_0 1436092777 PROFILE_KHI_ROS2_1_0_0 2383469745 PROFILE_MELFA_ROS2_1_0_0 1090713434
    }
    array set wire_types {
        WIRE_TYPE_BUILTIN_INTERFACES_DURATION 1 WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT 391925530 WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO 1673698667 WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE 3875915072
        WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE 3450438218 WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE 1865653082
    }
    variable official_records [list \
        "builtin_interfaces/Duration" \
        "khi_msgs/msg/ActualCurrent" \
        "khi_msgs/msg/ErrorInfo" \
        "melfa_msgs/msg/ControlMode" \
        "melfa_msgs/msg/ControllerType" \
        "melfa_msgs/msg/GpioState" \
        "builtin_interfaces/msg/Duration" \
        "builtin_interfaces/msg/Time" \
        "rcl_interfaces/msg/Parameter" \
        "rcl_interfaces/msg/ParameterValue" \
        "rcl_interfaces/srv/SetParameters_Request" \
        "rcl_interfaces/srv/SetParameters_Response" \
        "lifecycle_msgs/msg/State" \
        "lifecycle_msgs/msg/Transition" \
        "lifecycle_msgs/srv/ChangeState_Request" \
        "lifecycle_msgs/srv/ChangeState_Response" \
        "action_msgs/msg/GoalInfo" \
        "action_msgs/msg/GoalStatus" \
        "action_msgs/srv/CancelGoal_Request" \
        "action_msgs/srv/CancelGoal_Response" \
        "unique_identifier_msgs/msg/UUID" \
    ]
    variable routes [list \
        "/ros2/read" \
        "/ros2/read" \
        "/ros2/publish" \
        "/ros2/publish" \
        "/ros2/call" \
        "/ros2/call" \
        "/khi_controller0/khi_publisher/actual_current" \
        "/khi_controller0/khi_publisher/error_info" \
        "/gpio_controller/controller_type" \
        "/gpio_controller/hand_io_state" \
        "/gpio_controller/io_control_mode" \
        "/gpio_controller/io_unit_state" \
    ]
    array set official_constants {
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED 1
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE 2
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE 3
        CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED 4
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE 1
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE 3
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING 2
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED 4
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE 4
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP 2
        CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN 5
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN 0
        CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED 6
    }
    array set rt_operations {
    }
    array set route_roles {
        "/ros2/read" feedback
        "/khi_controller0/khi_publisher/actual_current" feedback
        "/khi_controller0/khi_publisher/error_info" feedback
        "/gpio_controller/controller_type" feedback
        "/gpio_controller/hand_io_state" feedback
        "/gpio_controller/io_control_mode" feedback
        "/gpio_controller/io_unit_state" feedback
        "/ros2/publish" command
        "/ros2/call" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros2.command.result" $cap $mem $req]] }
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
    variable domain_dof 8
    variable domain_control_hz 500
    variable domain_records [list Ros2LifecycleTransitionCmd Ros2QosPublishCmd Ros2ActionGoalCmd Ros2ExecutorTelemetry]
    variable domain_subsystems [list Ros2LifecycleNodeClient Ros2QosPublisherClient Ros2ActionServiceClient Ros2ExecutorTelemetryClient]
    array set domain_enums {
        ROS2_LC_UNCONFIGURED 1
        ROS2_LC_INACTIVE 2
        ROS2_LC_ACTIVE 3
        ROS2_LC_FINALIZED 4
        ROS2_QOS_SYSTEM_DEFAULT 0
        ROS2_QOS_SENSOR_DATA 1
        ROS2_QOS_RELIABLE 1
        ROS2_ACTION_EXECUTING 2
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
    proc ros2_lifecycle_transition_cmd_sample {} { return [dict create transition_id 3 target_state_id 3 intra_process_bit 1 executor_threads 1 liveliness_ms 500] }
    proc ros2_lifecycle_transition_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r transition_id] || ![is_int_in [dict get $r transition_id] 1 7]} { return 0 }
        if {![dict exists $r target_state_id] || ![is_int_in [dict get $r target_state_id] 1 4]} { return 0 }
        if {![dict exists $r intra_process_bit] || ![is_int_in [dict get $r intra_process_bit] 0 1]} { return 0 }
        if {![dict exists $r executor_threads] || ![is_int_in [dict get $r executor_threads] 1 16]} { return 0 }
        if {![dict exists $r liveliness_ms] || ![is_int_in [dict get $r liveliness_ms] 10 10000]} { return 0 }
        return 1
    }
    proc ros2_lifecycle_transition_cmd_encode {r} {
        if {![ros2_lifecycle_transition_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999169]
        foreach _wb [write_i32_le [dict get $r transition_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_state_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r intra_process_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r executor_threads]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r liveliness_ms]] { lappend out $_wb }
        return $out
    }
    proc ros2_lifecycle_transition_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999169} { return {} }
        set r [dict create transition_id [read_i32_le $b 4] target_state_id [read_i32_le $b 8] intra_process_bit [read_i32_le $b 12] executor_threads [read_i32_le $b 16] liveliness_ms [read_i32_le $b 20]]
        if {[ros2_lifecycle_transition_cmd_validate $r]} { return $r }; return {}
    }
    proc ros2_qos_publish_cmd_sample {} { return [dict create reliability_code 1 durability_code 1 history_depth 10 deadline_ms 20 duration_sec 2] }
    proc ros2_qos_publish_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r reliability_code] || ![is_int_in [dict get $r reliability_code] 0 2]} { return 0 }
        if {![dict exists $r durability_code] || ![is_int_in [dict get $r durability_code] 0 2]} { return 0 }
        if {![dict exists $r history_depth] || ![is_int_in [dict get $r history_depth] 1 1024]} { return 0 }
        if {![dict exists $r deadline_ms] || ![is_int_in [dict get $r deadline_ms] 1 10000]} { return 0 }
        if {![dict exists $r duration_sec] || ![is_int_in [dict get $r duration_sec] 0 86400]} { return 0 }
        return 1
    }
    proc ros2_qos_publish_cmd_encode {r} {
        if {![ros2_qos_publish_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999170]
        foreach _wb [write_i32_le [dict get $r reliability_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r durability_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r history_depth]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r deadline_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r duration_sec]] { lappend out $_wb }
        return $out
    }
    proc ros2_qos_publish_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999170} { return {} }
        set r [dict create reliability_code [read_i32_le $b 4] durability_code [read_i32_le $b 8] history_depth [read_i32_le $b 12] deadline_ms [read_i32_le $b 16] duration_sec [read_i32_le $b 20]]
        if {[ros2_qos_publish_cmd_validate $r]} { return $r }; return {}
    }
    proc ros2_action_goal_cmd_sample {} { return [dict create goal_op_code 1 uuid_tag_hi 2048 feedback_rate_hz 50 timeout_ms 5000 cancel_all_bit 0] }
    proc ros2_action_goal_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r goal_op_code] || ![is_int_in [dict get $r goal_op_code] 1 4]} { return 0 }
        if {![dict exists $r uuid_tag_hi] || ![is_int_in [dict get $r uuid_tag_hi] 1 999999]} { return 0 }
        if {![dict exists $r feedback_rate_hz] || ![is_int_in [dict get $r feedback_rate_hz] 1 500]} { return 0 }
        if {![dict exists $r timeout_ms] || ![is_int_in [dict get $r timeout_ms] 10 60000]} { return 0 }
        if {![dict exists $r cancel_all_bit] || ![is_int_in [dict get $r cancel_all_bit] 0 1]} { return 0 }
        return 1
    }
    proc ros2_action_goal_cmd_encode {r} {
        if {![ros2_action_goal_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999171]
        foreach _wb [write_i32_le [dict get $r goal_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r uuid_tag_hi]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r feedback_rate_hz]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r timeout_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cancel_all_bit]] { lappend out $_wb }
        return $out
    }
    proc ros2_action_goal_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999171} { return {} }
        set r [dict create goal_op_code [read_i32_le $b 4] uuid_tag_hi [read_i32_le $b 8] feedback_rate_hz [read_i32_le $b 12] timeout_ms [read_i32_le $b 16] cancel_all_bit [read_i32_le $b 20]]
        if {[ros2_action_goal_cmd_validate $r]} { return $r }; return {}
    }
    proc ros2_executor_telemetry_sample {} { return [dict create lifecycle_state_id 3 dur_sec 4 dur_subsec_us 50000 qos_deadline_missed 0 executor_jitter_us 42] }
    proc ros2_executor_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r lifecycle_state_id] || ![is_int_in [dict get $r lifecycle_state_id] 1 4]} { return 0 }
        if {![dict exists $r dur_sec] || ![is_int_in [dict get $r dur_sec] -1000000 1000000]} { return 0 }
        if {![dict exists $r dur_subsec_us] || ![is_int_in [dict get $r dur_subsec_us] 0 999999]} { return 0 }
        if {![dict exists $r qos_deadline_missed] || ![is_int_in [dict get $r qos_deadline_missed] 0 10000]} { return 0 }
        if {![dict exists $r executor_jitter_us] || ![is_int_in [dict get $r executor_jitter_us] 0 50000]} { return 0 }
        return 1
    }
    proc ros2_executor_telemetry_encode {r} {
        if {![ros2_executor_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464999172]
        foreach _wb [write_i32_le [dict get $r lifecycle_state_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dur_sec]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dur_subsec_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r qos_deadline_missed]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r executor_jitter_us]] { lappend out $_wb }
        return $out
    }
    proc ros2_executor_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999172} { return {} }
        set r [dict create lifecycle_state_id [read_i32_le $b 4] dur_sec [read_i32_le $b 8] dur_subsec_us [read_i32_le $b 12] qos_deadline_missed [read_i32_le $b 16] executor_jitter_us [read_i32_le $b 20]]
        if {[ros2_executor_telemetry_validate $r]} { return $r }; return {}
    }
    variable _ros2_lifecycle_node_client_seq 1
    proc ros2_lifecycle_node_client_trigger_lifecycle_transition {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros2_lifecycle_node_client_seq
        set wire [ros2_lifecycle_transition_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros2_lifecycle_node_client_seq; incr _ros2_lifecycle_node_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros2_qos_publisher_client_seq 1
    proc ros2_qos_publisher_client_publish_with_qos_profile {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros2_qos_publisher_client_seq
        set wire [ros2_qos_publish_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros2_qos_publisher_client_seq; incr _ros2_qos_publisher_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros2_action_service_client_seq 1
    proc ros2_action_service_client_send_goal_or_cancel_action {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros2_action_service_client_seq
        set wire [ros2_action_goal_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros2_action_service_client_seq; incr _ros2_action_service_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros2_executor_telemetry_client_seq 1
    proc ros2_executor_telemetry_client_read_duration_and_qos_metrics {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros2_executor_telemetry_client_seq
        set wire [ros2_executor_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros2_executor_telemetry_client_seq; incr _ros2_executor_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 13
    variable mujoco_nv 13
    variable mujoco_nu 8
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup," \
    ]
    variable native_group_chunks [list \
        ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces," \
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
