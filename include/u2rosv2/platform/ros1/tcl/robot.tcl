if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.ros1.v1"
    variable default_version 69376
    variable default_profile_id 2787983830
    variable has_profile 1
    variable has_rt 0
    variable profile_count 1
    variable wire_type_count 1
    variable official_record_count 20
    variable official_constant_count 13
    variable route_count 3
    variable route_sample_count 3
    variable feedback_route_count 1
    variable command_route_count 2
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list ros1.version] \
        [list ros1.profile] \
        [list ros1.wire.decode] \
        [list ros1.wire.encode] \
        [list ros1.feedback.submit] \
        [list ros1.feedback.take] \
        [list ros1.command.submit] \
        [list ros1.command.result] \
    ]
    variable sample_frame [list 45 1 0 0 128 23 180 44]
    variable record_fields [list {data_sec 0 0 0 4 0 {45 1 0 0}} {data_nsec 1 0 4 4 0 {128 23 180 44}}]
    array set profiles {
        PROFILE_NOETIC_1_15_0 2787983830
    }
    array set wire_types {
        WIRE_TYPE_STD_MSGS_TIME 1
    }
    variable official_records [list \
        "std_msgs/Time" \
        "std_msgs/Duration" \
        "std_msgs/Header" \
        "std_msgs/String" \
        "std_msgs/Bool" \
        "std_msgs/Float64MultiArray" \
        "std_srvs/EmptyRequest" \
        "std_srvs/EmptyResponse" \
        "std_srvs/SetBoolRequest" \
        "std_srvs/SetBoolResponse" \
        "std_srvs/TriggerRequest" \
        "std_srvs/TriggerResponse" \
        "actionlib_msgs/GoalID" \
        "actionlib_msgs/GoalStatus" \
        "actionlib_msgs/GoalStatusArray" \
        "std_srvs/SetBool" \
        "std_srvs/Trigger" \
        "actionlib_msgs/GoalIDArray" \
        "rosgraph_msgs/Log" \
        "geometry_msgs/Twist" \
    ]
    variable routes [list \
        "/ros1/read" \
        "/ros1/call" \
        "/ros1/publish" \
    ]
    array set official_constants {
        CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING 0
        CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE 1
        CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED 2
        CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED 3
        CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED 4
        CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED 5
        CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY 1
        CONST_STD_MSGS_TIME_TIME_WIRE_BYTES 8
        CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING 7
        CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED 8
        CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST 9
        CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE 2
        CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES 8
    }
    array set rt_operations {
    }
    array set route_roles {
        "/ros1/read" feedback
        "/ros1/call" command
        "/ros1/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros1.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 200
    variable domain_records [list Ros1NodeLifecycleCmd Ros1TopicPublishCmd Ros1ServiceGoalCmd Ros1MasterGraphTelemetry]
    variable domain_subsystems [list Ros1NodeHandleClient Ros1TopicPublisherClient Ros1ServiceActionClient Ros1GraphTelemetryClient]
    array set domain_enums {
        ROS1_NODE_STOPPED 0
        ROS1_NODE_SPINNING 1
        ROS1_TCP_NODELAY 1
        ROS1_LATCH_TRUE 1
        ROS1_GOAL_PENDING 0
        ROS1_GOAL_ACTIVE 1
        ROS1_GOAL_SUCCEEDED 3
        ROS1_PARAM_FOUND 1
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
    proc ros1_node_lifecycle_cmd_sample {} { return [dict create spin_mode_code 1 spin_rate_hz 100 tcp_nodelay_bit 1 param_cache_kb 64 master_poll_ms 500] }
    proc ros1_node_lifecycle_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r spin_mode_code] || ![is_int_in [dict get $r spin_mode_code] 0 2]} { return 0 }
        if {![dict exists $r spin_rate_hz] || ![is_int_in [dict get $r spin_rate_hz] 1 1000]} { return 0 }
        if {![dict exists $r tcp_nodelay_bit] || ![is_int_in [dict get $r tcp_nodelay_bit] 0 1]} { return 0 }
        if {![dict exists $r param_cache_kb] || ![is_int_in [dict get $r param_cache_kb] 1 4096]} { return 0 }
        if {![dict exists $r master_poll_ms] || ![is_int_in [dict get $r master_poll_ms] 10 10000]} { return 0 }
        return 1
    }
    proc ros1_node_lifecycle_cmd_encode {r} {
        if {![ros1_node_lifecycle_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998913]
        foreach _wb [write_i32_le [dict get $r spin_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r spin_rate_hz]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tcp_nodelay_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r param_cache_kb]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r master_poll_ms]] { lappend out $_wb }
        return $out
    }
    proc ros1_node_lifecycle_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998913} { return {} }
        set r [dict create spin_mode_code [read_i32_le $b 4] spin_rate_hz [read_i32_le $b 8] tcp_nodelay_bit [read_i32_le $b 12] param_cache_kb [read_i32_le $b 16] master_poll_ms [read_i32_le $b 20]]
        if {[ros1_node_lifecycle_cmd_validate $r]} { return $r }; return {}
    }
    proc ros1_topic_publish_cmd_sample {} { return [dict create queue_size_msgs 10 latch_flag_bit 0 header_seq_num 42 stamp_sec 1700000 stamp_subsec_us 25000] }
    proc ros1_topic_publish_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r queue_size_msgs] || ![is_int_in [dict get $r queue_size_msgs] 1 1024]} { return 0 }
        if {![dict exists $r latch_flag_bit] || ![is_int_in [dict get $r latch_flag_bit] 0 1]} { return 0 }
        if {![dict exists $r header_seq_num] || ![is_int_in [dict get $r header_seq_num] 0 10000000]} { return 0 }
        if {![dict exists $r stamp_sec] || ![is_int_in [dict get $r stamp_sec] 0 10000000]} { return 0 }
        if {![dict exists $r stamp_subsec_us] || ![is_int_in [dict get $r stamp_subsec_us] 0 999999]} { return 0 }
        return 1
    }
    proc ros1_topic_publish_cmd_encode {r} {
        if {![ros1_topic_publish_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998914]
        foreach _wb [write_i32_le [dict get $r queue_size_msgs]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r latch_flag_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r header_seq_num]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stamp_sec]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stamp_subsec_us]] { lappend out $_wb }
        return $out
    }
    proc ros1_topic_publish_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998914} { return {} }
        set r [dict create queue_size_msgs [read_i32_le $b 4] latch_flag_bit [read_i32_le $b 8] header_seq_num [read_i32_le $b 12] stamp_sec [read_i32_le $b 16] stamp_subsec_us [read_i32_le $b 20]]
        if {[ros1_topic_publish_cmd_validate $r]} { return $r }; return {}
    }
    proc ros1_service_goal_cmd_sample {} { return [dict create rpc_kind_code 1 goal_id_num 77 wait_timeout_ms 2000 persistent_bit 1 preempt_req_bit 0] }
    proc ros1_service_goal_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rpc_kind_code] || ![is_int_in [dict get $r rpc_kind_code] 1 2]} { return 0 }
        if {![dict exists $r goal_id_num] || ![is_int_in [dict get $r goal_id_num] 1 999999]} { return 0 }
        if {![dict exists $r wait_timeout_ms] || ![is_int_in [dict get $r wait_timeout_ms] 10 60000]} { return 0 }
        if {![dict exists $r persistent_bit] || ![is_int_in [dict get $r persistent_bit] 0 1]} { return 0 }
        if {![dict exists $r preempt_req_bit] || ![is_int_in [dict get $r preempt_req_bit] 0 1]} { return 0 }
        return 1
    }
    proc ros1_service_goal_cmd_encode {r} {
        if {![ros1_service_goal_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998915]
        foreach _wb [write_i32_le [dict get $r rpc_kind_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r goal_id_num]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r wait_timeout_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r persistent_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r preempt_req_bit]] { lappend out $_wb }
        return $out
    }
    proc ros1_service_goal_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998915} { return {} }
        set r [dict create rpc_kind_code [read_i32_le $b 4] goal_id_num [read_i32_le $b 8] wait_timeout_ms [read_i32_le $b 12] persistent_bit [read_i32_le $b 16] preempt_req_bit [read_i32_le $b 20]]
        if {[ros1_service_goal_cmd_validate $r]} { return $r }; return {}
    }
    proc ros1_master_graph_telemetry_sample {} { return [dict create node_state_code 1 time_sec 1700000 time_subsec_us 50000 sub_count 4 dropped_msgs 0] }
    proc ros1_master_graph_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r node_state_code] || ![is_int_in [dict get $r node_state_code] 0 2]} { return 0 }
        if {![dict exists $r time_sec] || ![is_int_in [dict get $r time_sec] 0 10000000]} { return 0 }
        if {![dict exists $r time_subsec_us] || ![is_int_in [dict get $r time_subsec_us] 0 999999]} { return 0 }
        if {![dict exists $r sub_count] || ![is_int_in [dict get $r sub_count] 0 512]} { return 0 }
        if {![dict exists $r dropped_msgs] || ![is_int_in [dict get $r dropped_msgs] 0 100000]} { return 0 }
        return 1
    }
    proc ros1_master_graph_telemetry_encode {r} {
        if {![ros1_master_graph_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464998916]
        foreach _wb [write_i32_le [dict get $r node_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r time_sec]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r time_subsec_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sub_count]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dropped_msgs]] { lappend out $_wb }
        return $out
    }
    proc ros1_master_graph_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998916} { return {} }
        set r [dict create node_state_code [read_i32_le $b 4] time_sec [read_i32_le $b 8] time_subsec_us [read_i32_le $b 12] sub_count [read_i32_le $b 16] dropped_msgs [read_i32_le $b 20]]
        if {[ros1_master_graph_telemetry_validate $r]} { return $r }; return {}
    }
    variable _ros1_node_handle_client_seq 1
    proc ros1_node_handle_client_init_node_handle_and_rate {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros1_node_handle_client_seq
        set wire [ros1_node_lifecycle_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros1_node_handle_client_seq; incr _ros1_node_handle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros1_topic_publisher_client_seq 1
    proc ros1_topic_publisher_client_publish_ros1_message {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros1_topic_publisher_client_seq
        set wire [ros1_topic_publish_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros1_topic_publisher_client_seq; incr _ros1_topic_publisher_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros1_service_action_client_seq 1
    proc ros1_service_action_client_call_service_or_action_goal {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros1_service_action_client_seq
        set wire [ros1_service_goal_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros1_service_action_client_seq; incr _ros1_service_action_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros1_graph_telemetry_client_seq 1
    proc ros1_graph_telemetry_client_decode_ros1_time_and_stats {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros1_graph_telemetry_client_seq
        set wire [ros1_master_graph_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros1_graph_telemetry_client_seq; incr _ros1_graph_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 6
    variable mujoco_nv 6
    variable mujoco_nu 6
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep," \
    ]
    variable native_group_chunks [list \
        ",roscpp,std_msgs,std_srvs,actionlib_msgs," \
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
