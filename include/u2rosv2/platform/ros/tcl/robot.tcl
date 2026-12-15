if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.ros.v1"
    variable default_version 131072
    variable default_profile_id 2483816442
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 1
    variable official_record_count 16
    variable official_constant_count 13
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list ros.version] \
        [list ros.profile] \
        [list ros.wire.decode] \
        [list ros.wire.encode] \
        [list ros.feedback.submit] \
        [list ros.feedback.take] \
        [list ros.command.submit] \
        [list ros.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 0 0 0 0 224 63 0 0 0 0 0 0 224 191 0 0 0 0 0 0 224 63 0 0 0 0 0 0 224 63]
    variable record_fields [list {x 0 0 4 8 0 {0 0 0 0 0 0 224 63}} {y 1 0 12 8 0 {0 0 0 0 0 0 224 191}} {z 2 0 20 8 0 {0 0 0 0 0 0 224 63}} {w 3 0 28 8 0 {0 0 0 0 0 0 224 63}}]
    array set profiles {
        PROFILE_COMMON_2_0_0 2483816442 PROFILE_ROS1_1_15_0 3097326217
    }
    array set wire_types {
        WIRE_TYPE_GEOMETRY_MSGS_QUATERNION 1
    }
    variable official_records [list \
        "geometry_msgs/Quaternion" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Vector3" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseStamped" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/TransformStamped" \
        "geometry_msgs/msg/WrenchStamped" \
        "tf2_msgs/msg/TFMessage" \
        "tf2_msgs/srv/FrameGraph_Request" \
        "tf2_msgs/srv/FrameGraph_Response" \
        "sensor_msgs/msg/JointState" \
        "nav_msgs/msg/Odometry" \
        "std_msgs/msg/Header" \
    ]
    variable routes [list \
        "/ros/read" \
        "/ros/read" \
        "/ros/publish" \
        "/ros/call" \
        "/ros/publish" \
        "/ros/call" \
    ]
    array set official_constants {
        CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 1
        CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 2
        CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL 3
        CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES 32
        CONST_TF2_ROS_TF_STATIC_TRUE 1
        CONST_TF2_ROS_TF_STATIC_FALSE 0
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING 1
        CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE 1
        CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES 56
        CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES 56
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING 2
        CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL 4
        CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/ros/read" feedback
        "/ros/publish" command
        "/ros/call" command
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
            set v [::uwrosv2_obs::project_bytes $data $n 3 $num $idx loc]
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ros.command.result" $cap $mem $req]] }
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
    variable domain_records [list RosBridgeRouteModeCmd RosTf2TransformFrameCmd RosRelayTopicCmd RosBridgeTelemetry]
    variable domain_subsystems [list RosBridgeLifecycleClient RosTf2TransformClient RosRelayChannelClient RosBridgeTelemetryClient]
    array set domain_enums {
        ROS_BRIDGE_INACTIVE 0
        ROS_BRIDGE_ROS1_TO_ROS2 1
        ROS_BRIDGE_ROS2_TO_ROS1 2
        ROS_BRIDGE_BIDIRECTIONAL 3
        ROS_QOS_RELIABLE 1
        ROS_QOS_BEST_EFFORT 2
        ROS_TF_STATIC 1
        ROS_TF_DYNAMIC 0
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
    proc ros_bridge_route_mode_cmd_sample {} { return [dict create bridge_dir_code 3 qos_reliability 1 latch_durability 1 queue_depth 16 bridge_channel_id 1] }
    proc ros_bridge_route_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r bridge_dir_code] || ![is_int_in [dict get $r bridge_dir_code] 0 3]} { return 0 }
        if {![dict exists $r qos_reliability] || ![is_int_in [dict get $r qos_reliability] 1 2]} { return 0 }
        if {![dict exists $r latch_durability] || ![is_int_in [dict get $r latch_durability] 0 2]} { return 0 }
        if {![dict exists $r queue_depth] || ![is_int_in [dict get $r queue_depth] 1 1024]} { return 0 }
        if {![dict exists $r bridge_channel_id] || ![is_int_in [dict get $r bridge_channel_id] 1 4096]} { return 0 }
        return 1
    }
    proc ros_bridge_route_mode_cmd_encode {r} {
        if {![ros_bridge_route_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998657]
        foreach _wb [write_i32_le [dict get $r bridge_dir_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r qos_reliability]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r latch_durability]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r queue_depth]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bridge_channel_id]] { lappend out $_wb }
        return $out
    }
    proc ros_bridge_route_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998657} { return {} }
        set r [dict create bridge_dir_code [read_i32_le $b 4] qos_reliability [read_i32_le $b 8] latch_durability [read_i32_le $b 12] queue_depth [read_i32_le $b 16] bridge_channel_id [read_i32_le $b 20]]
        if {[ros_bridge_route_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc ros_tf2_transform_frame_cmd_sample {} { return [dict create tf_static_bit 0 quat_x_milli 0 quat_y_milli 0 quat_z_milli 707 quat_w_milli 707] }
    proc ros_tf2_transform_frame_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r tf_static_bit] || ![is_int_in [dict get $r tf_static_bit] 0 1]} { return 0 }
        if {![dict exists $r quat_x_milli] || ![is_int_in [dict get $r quat_x_milli] -1000 1000]} { return 0 }
        if {![dict exists $r quat_y_milli] || ![is_int_in [dict get $r quat_y_milli] -1000 1000]} { return 0 }
        if {![dict exists $r quat_z_milli] || ![is_int_in [dict get $r quat_z_milli] -1000 1000]} { return 0 }
        if {![dict exists $r quat_w_milli] || ![is_int_in [dict get $r quat_w_milli] -1000 1000]} { return 0 }
        return 1
    }
    proc ros_tf2_transform_frame_cmd_encode {r} {
        if {![ros_tf2_transform_frame_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998658]
        foreach _wb [write_i32_le [dict get $r tf_static_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r quat_x_milli]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r quat_y_milli]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r quat_z_milli]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r quat_w_milli]] { lappend out $_wb }
        return $out
    }
    proc ros_tf2_transform_frame_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998658} { return {} }
        set r [dict create tf_static_bit [read_i32_le $b 4] quat_x_milli [read_i32_le $b 8] quat_y_milli [read_i32_le $b 12] quat_z_milli [read_i32_le $b 16] quat_w_milli [read_i32_le $b 20]]
        if {[ros_tf2_transform_frame_cmd_validate $r]} { return $r }; return {}
    }
    proc ros_relay_topic_cmd_sample {} { return [dict create topic_hash_mod 1042 payload_cap_bytes 512 big_endian_bit 0 rmw_wrap_bit 1 throttle_hz 50] }
    proc ros_relay_topic_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r topic_hash_mod] || ![is_int_in [dict get $r topic_hash_mod] 1 999999]} { return 0 }
        if {![dict exists $r payload_cap_bytes] || ![is_int_in [dict get $r payload_cap_bytes] 8 65536]} { return 0 }
        if {![dict exists $r big_endian_bit] || ![is_int_in [dict get $r big_endian_bit] 0 1]} { return 0 }
        if {![dict exists $r rmw_wrap_bit] || ![is_int_in [dict get $r rmw_wrap_bit] 0 1]} { return 0 }
        if {![dict exists $r throttle_hz] || ![is_int_in [dict get $r throttle_hz] 1 1000]} { return 0 }
        return 1
    }
    proc ros_relay_topic_cmd_encode {r} {
        if {![ros_relay_topic_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998659]
        foreach _wb [write_i32_le [dict get $r topic_hash_mod]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r payload_cap_bytes]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r big_endian_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rmw_wrap_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r throttle_hz]] { lappend out $_wb }
        return $out
    }
    proc ros_relay_topic_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998659} { return {} }
        set r [dict create topic_hash_mod [read_i32_le $b 4] payload_cap_bytes [read_i32_le $b 8] big_endian_bit [read_i32_le $b 12] rmw_wrap_bit [read_i32_le $b 16] throttle_hz [read_i32_le $b 20]]
        if {[ros_relay_topic_cmd_validate $r]} { return $r }; return {}
    }
    proc ros_bridge_telemetry_sample {} { return [dict create bridge_dir_code 3 tx_msg_count 1024 drop_count 0 transcode_lat_us 18 clock_skew_us 4] }
    proc ros_bridge_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r bridge_dir_code] || ![is_int_in [dict get $r bridge_dir_code] 0 3]} { return 0 }
        if {![dict exists $r tx_msg_count] || ![is_int_in [dict get $r tx_msg_count] 0 10000000]} { return 0 }
        if {![dict exists $r drop_count] || ![is_int_in [dict get $r drop_count] 0 100000]} { return 0 }
        if {![dict exists $r transcode_lat_us] || ![is_int_in [dict get $r transcode_lat_us] 1 50000]} { return 0 }
        if {![dict exists $r clock_skew_us] || ![is_int_in [dict get $r clock_skew_us] -100000 100000]} { return 0 }
        return 1
    }
    proc ros_bridge_telemetry_encode {r} {
        if {![ros_bridge_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464998660]
        foreach _wb [write_i32_le [dict get $r bridge_dir_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tx_msg_count]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r drop_count]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r transcode_lat_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clock_skew_us]] { lappend out $_wb }
        return $out
    }
    proc ros_bridge_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998660} { return {} }
        set r [dict create bridge_dir_code [read_i32_le $b 4] tx_msg_count [read_i32_le $b 8] drop_count [read_i32_le $b 12] transcode_lat_us [read_i32_le $b 16] clock_skew_us [read_i32_le $b 20]]
        if {[ros_bridge_telemetry_validate $r]} { return $r }; return {}
    }
    variable _ros_bridge_lifecycle_client_seq 1
    proc ros_bridge_lifecycle_client_configure_bridge_direction {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros_bridge_lifecycle_client_seq
        set wire [ros_bridge_route_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros_bridge_lifecycle_client_seq; incr _ros_bridge_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros_tf2_transform_client_seq 1
    proc ros_tf2_transform_client_broadcast_transform_quaternion {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros_tf2_transform_client_seq
        set wire [ros_tf2_transform_frame_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros_tf2_transform_client_seq; incr _ros_tf2_transform_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros_relay_channel_client_seq 1
    proc ros_relay_channel_client_transcode_and_relay_topic {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros_relay_channel_client_seq
        set wire [ros_relay_topic_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros_relay_channel_client_seq; incr _ros_relay_channel_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ros_bridge_telemetry_client_seq 1
    proc ros_bridge_telemetry_client_decode_bridge_health {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ros_bridge_telemetry_client_seq
        set wire [ros_bridge_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ros_bridge_telemetry_client_seq; incr _ros_bridge_telemetry_client_seq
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
        ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge," \
    ]
    variable native_group_chunks [list \
        ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge," \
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
