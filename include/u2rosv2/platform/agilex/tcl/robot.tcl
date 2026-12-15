if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.agilex.v1"
    variable default_version 771
    variable default_profile_id 3566125322
    variable has_profile 1
    variable has_rt 0
    variable profile_count 14
    variable wire_type_count 20
    variable official_record_count 20
    variable official_constant_count 14
    variable route_count 89
    variable route_sample_count 16
    variable feedback_route_count 66
    variable command_route_count 23
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list agilex.version] \
        [list agilex.profile] \
        [list agilex.wire.decode] \
        [list agilex.wire.encode] \
        [list agilex.feedback.submit] \
        [list agilex.feedback.take] \
        [list agilex.command.submit] \
        [list agilex.command.result] \
    ]
    variable sample_frame [list 0 0 0 0 0 96 82 64 0 0 0 0 0 0 0 0 0 0 0 0 0 32 72 64 0 0 0 0 0 0 248 191 0 0 0 0 0 0 0 0 2 0 0 0]
    variable record_fields [list {soc 0 0 0 8 0 {0 0 0 0 0 96 82 64}} {battery_voltage 2 0 16 8 0 {0 0 0 0 0 32 72 64}} {battery_current 3 0 24 8 0 {0 0 0 0 0 0 248 191}} {alarm_status_1 5 0 40 1 0 {2}}]
    array set profiles {
        PROFILE_BUNKER_ROS2_0_1_0 4088204024 PROFILE_BUNKER_ROS_0_3_3 1158266563 PROFILE_HUNTER_ROS2_0_0_0 602953770 PROFILE_HUNTER_ROS_0_0_0 2556491372
        PROFILE_LIMO_ROS2_0_0_1 1803409470 PROFILE_LIMO_ROS_0_0_0 2011160489 PROFILE_RANGER_ROS2_0_0_1 3843848140 PROFILE_RANGER_ROS_0_1_0 1994716960
        PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 3115481864 PROFILE_SCOUT_ROS2_0_1_0 2966649747 PROFILE_SCOUT_ROS_0_3_3 3566125322 PROFILE_TITAN_ROS_0_1_0 371417601
        PROFILE_TRACER_ROS2_0_1_0 3984242740 PROFILE_TRACER_ROS_0_0_0 1704217659
    }
    array set wire_types {
        WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS 756478153 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258
        WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS 1545351409 WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE 1872740098 WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE 1904982770
        WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY 1939916691 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE 2430634955 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673
        WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE 3246500489 WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD 3284720527 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE 3617021779
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED 3741478445 WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE 3772078606 WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS 4263365726
    }
    variable official_records [list \
        "builtin_interfaces/msg/Time" \
        "geometry_msgs/msg/Point" \
        "geometry_msgs/msg/Pose" \
        "geometry_msgs/msg/PoseWithCovariance" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Transform" \
        "geometry_msgs/msg/TransformStamped" \
        "geometry_msgs/msg/Twist" \
        "geometry_msgs/msg/TwistWithCovariance" \
        "geometry_msgs/msg/Vector3" \
        "nav_msgs/msg/Odometry" \
        "scout_msgs/msg/ScoutBmsStatus" \
        "scout_msgs/msg/ScoutDriverState" \
        "scout_msgs/msg/ScoutLightCmd" \
        "scout_msgs/msg/ScoutLightState" \
        "scout_msgs/msg/ScoutMotorState" \
        "scout_msgs/msg/ScoutRsStatus" \
        "scout_msgs/msg/ScoutStatus" \
        "std_msgs/msg/Header" \
        "tf2_msgs/msg/TFMessage" \
    ]
    variable routes [list \
        "/bunker_rc_state" \
        "/bunker_status" \
        "/odom" \
        "/tf" \
        "/bms_status_msg" \
        "/bunker_status" \
        "/reset_odom_integrator" \
        "/ranger_light_control" \
        "/scout_light_control" \
        "/light_control" \
        "/scout_light_control" \
        "/cmd_vel" \
        "/cmd_vel" \
        "/cmd_vel" \
        "/cmd_vel" \
        "/cmd_vel" \
    ]
    array set official_constants {
        CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH 2
        CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF 0
        CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON 1
        CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM 3
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT 0
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR 1
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT 1
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT 0
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT 3
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT 2
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL 0
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP 1
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC 0
        CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN 1
    }
    array set rt_operations {
    }
    array set route_roles {
        "/bunker_rc_state" feedback
        "/bunker_status" feedback
        "/odom" feedback
        "/tf" feedback
        "/bms_status_msg" feedback
        "/reset_odom_integrator" command
        "/ranger_light_control" command
        "/scout_light_control" command
        "/light_control" command
        "/cmd_vel" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "agilex.command.result" $cap $mem $req]] }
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
    variable domain_dof 6
    variable domain_control_hz 200
    variable domain_records [list AgilexChassisModeCmd AgilexTwistArmCmd AgilexPiperGripperCmd AgilexPlatformTelemetry]
    variable domain_subsystems [list AgilexChassisModeClient AgilexMobilityArmClient AgilexPiperGripperClient AgilexPlatformTelemetryClient]
    array set domain_enums {
        AGILEX_CTRL_IDLE 0
        AGILEX_CTRL_CAN 1
        AGILEX_CTRL_RC 2
        AGILEX_LIGHT_CONST_ON 1
        AGILEX_LIGHT_BREATH 2
        AGILEX_PARK_OFF 0
        AGILEX_PARK_ON 1
        AGILEX_GRIPPER_ENABLE 1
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
    proc agilex_chassis_mode_cmd_sample {} { return [dict create ctrl_mode_code 1 park_brake_flag 0 can_bus_idx 0 base_state_req 1 watchdog_ms 100] }
    proc agilex_chassis_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 3]} { return 0 }
        if {![dict exists $r park_brake_flag] || ![is_int_in [dict get $r park_brake_flag] 0 1]} { return 0 }
        if {![dict exists $r can_bus_idx] || ![is_int_in [dict get $r can_bus_idx] 0 3]} { return 0 }
        if {![dict exists $r base_state_req] || ![is_int_in [dict get $r base_state_req] 0 4]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 20 2000]} { return 0 }
        return 1
    }
    proc agilex_chassis_mode_cmd_encode {r} {
        if {![agilex_chassis_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992513]
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r park_brake_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r can_bus_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r base_state_req]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc agilex_chassis_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992513} { return {} }
        set r [dict create ctrl_mode_code [read_i32_le $b 4] park_brake_flag [read_i32_le $b 8] can_bus_idx [read_i32_le $b 12] base_state_req [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[agilex_chassis_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc agilex_twist_arm_cmd_sample {} { return [dict create drive_mode_code 1 arm_joint_idx 0 linear_x_mm_s 600 angular_z_mrad_s 300 joint_pos_mrad 420] }
    proc agilex_twist_arm_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r drive_mode_code] || ![is_int_in [dict get $r drive_mode_code] 0 3]} { return 0 }
        if {![dict exists $r arm_joint_idx] || ![is_int_in [dict get $r arm_joint_idx] 0 5]} { return 0 }
        if {![dict exists $r linear_x_mm_s] || ![is_int_in [dict get $r linear_x_mm_s] -3000 3000]} { return 0 }
        if {![dict exists $r angular_z_mrad_s] || ![is_int_in [dict get $r angular_z_mrad_s] -2500 2500]} { return 0 }
        if {![dict exists $r joint_pos_mrad] || ![is_int_in [dict get $r joint_pos_mrad] -3142 3142]} { return 0 }
        return 1
    }
    proc agilex_twist_arm_cmd_encode {r} {
        if {![agilex_twist_arm_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992514]
        foreach _wb [write_i32_le [dict get $r drive_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r arm_joint_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r linear_x_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angular_z_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_pos_mrad]] { lappend out $_wb }
        return $out
    }
    proc agilex_twist_arm_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992514} { return {} }
        set r [dict create drive_mode_code [read_i32_le $b 4] arm_joint_idx [read_i32_le $b 8] linear_x_mm_s [read_i32_le $b 12] angular_z_mrad_s [read_i32_le $b 16] joint_pos_mrad [read_i32_le $b 20]]
        if {[agilex_twist_arm_cmd_validate $r]} { return $r }; return {}
    }
    proc agilex_piper_gripper_cmd_sample {} { return [dict create gripper_enable_flag 1 stroke_um 35000 effort_mn 15000 light_mode_code 1 light_pct 80] }
    proc agilex_piper_gripper_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_enable_flag] || ![is_int_in [dict get $r gripper_enable_flag] 0 1]} { return 0 }
        if {![dict exists $r stroke_um] || ![is_int_in [dict get $r stroke_um] 0 70000]} { return 0 }
        if {![dict exists $r effort_mn] || ![is_int_in [dict get $r effort_mn] 500 50000]} { return 0 }
        if {![dict exists $r light_mode_code] || ![is_int_in [dict get $r light_mode_code] 0 3]} { return 0 }
        if {![dict exists $r light_pct] || ![is_int_in [dict get $r light_pct] 0 100]} { return 0 }
        return 1
    }
    proc agilex_piper_gripper_cmd_encode {r} {
        if {![agilex_piper_gripper_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992515]
        foreach _wb [write_i32_le [dict get $r gripper_enable_flag]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stroke_um]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r effort_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r light_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r light_pct]] { lappend out $_wb }
        return $out
    }
    proc agilex_piper_gripper_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992515} { return {} }
        set r [dict create gripper_enable_flag [read_i32_le $b 4] stroke_um [read_i32_le $b 8] effort_mn [read_i32_le $b 12] light_mode_code [read_i32_le $b 16] light_pct [read_i32_le $b 20]]
        if {[agilex_piper_gripper_cmd_validate $r]} { return $r }; return {}
    }
    proc agilex_platform_telemetry_sample {} { return [dict create ctrl_mode_code 1 bms_voltage_mv 26400 bms_current_ma 3200 meas_vel_mm_s 595 fault_code_word 0] }
    proc agilex_platform_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 3]} { return 0 }
        if {![dict exists $r bms_voltage_mv] || ![is_int_in [dict get $r bms_voltage_mv] 20000 30500]} { return 0 }
        if {![dict exists $r bms_current_ma] || ![is_int_in [dict get $r bms_current_ma] -50000 50000]} { return 0 }
        if {![dict exists $r meas_vel_mm_s] || ![is_int_in [dict get $r meas_vel_mm_s] -3000 3000]} { return 0 }
        if {![dict exists $r fault_code_word] || ![is_int_in [dict get $r fault_code_word] 0 65535]} { return 0 }
        return 1
    }
    proc agilex_platform_telemetry_encode {r} {
        if {![agilex_platform_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464992516]
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bms_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bms_current_ma]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_vel_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fault_code_word]] { lappend out $_wb }
        return $out
    }
    proc agilex_platform_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992516} { return {} }
        set r [dict create ctrl_mode_code [read_i32_le $b 4] bms_voltage_mv [read_i32_le $b 8] bms_current_ma [read_i32_le $b 12] meas_vel_mm_s [read_i32_le $b 16] fault_code_word [read_i32_le $b 20]]
        if {[agilex_platform_telemetry_validate $r]} { return $r }; return {}
    }
    variable _agilex_chassis_mode_client_seq 1
    proc agilex_chassis_mode_client_enable_can_control_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _agilex_chassis_mode_client_seq
        set wire [agilex_chassis_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_agilex_chassis_mode_client_seq; incr _agilex_chassis_mode_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _agilex_mobility_arm_client_seq 1
    proc agilex_mobility_arm_client_send_motion_twist_or_joint {cmd {cap 0} {mem 0} {transport {}}} {
        variable _agilex_mobility_arm_client_seq
        set wire [agilex_twist_arm_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_agilex_mobility_arm_client_seq; incr _agilex_mobility_arm_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _agilex_piper_gripper_client_seq 1
    proc agilex_piper_gripper_client_set_gripper_and_lights {cmd {cap 0} {mem 0} {transport {}}} {
        variable _agilex_piper_gripper_client_seq
        set wire [agilex_piper_gripper_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_agilex_piper_gripper_client_seq; incr _agilex_piper_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _agilex_platform_telemetry_client_seq 1
    proc agilex_platform_telemetry_client_decode_bms_and_motion {cmd {cap 0} {mem 0} {transport {}}} {
        variable _agilex_platform_telemetry_client_seq
        set wire [agilex_platform_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_agilex_platform_telemetry_client_seq; incr _agilex_platform_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 8
    variable mujoco_nv 8
    variable mujoco_nu 7
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback," \
    ]
    variable native_group_chunks [list \
        ",scout_msgs,piper_msgs,ugv_sdk," \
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
