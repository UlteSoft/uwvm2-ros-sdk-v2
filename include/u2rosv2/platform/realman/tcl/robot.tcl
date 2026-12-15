if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.realman.v1"
    variable default_version 131584
    variable default_profile_id 1788676199
    variable has_profile 1
    variable has_rt 0
    variable profile_count 1
    variable wire_type_count 1
    variable official_record_count 18
    variable official_constant_count 13
    variable route_count 3
    variable route_sample_count 3
    variable feedback_route_count 1
    variable command_route_count 2
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list realman.version] \
        [list realman.profile] \
        [list realman.wire.decode] \
        [list realman.wire.encode] \
        [list realman.feedback.submit] \
        [list realman.feedback.take] \
        [list realman.command.submit] \
        [list realman.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 2 0 0 0 0 0 2 1 2]
    variable record_fields [list {joint_error 0 1 10 2 0 {2 1}} {dof 1 0 12 1 0 {2}}]
    array set profiles {
        PROFILE_RM_ROS2_2_2_0 1788676199
    }
    array set wire_types {
        WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE 1
    }
    variable official_records [list \
        "rm_ros_interfaces/Jointerrorcode" \
        "rm_ros_interfaces/msg/Jointerrorcode" \
        "rm_ros_interfaces/msg/Movej" \
        "rm_ros_interfaces/msg/Movel" \
        "rm_ros_interfaces/msg/Movec" \
        "rm_ros_interfaces/msg/Jointpos" \
        "rm_ros_interfaces/msg/Gripperpick" \
        "rm_ros_interfaces/msg/Gripperset" \
        "rm_ros_interfaces/msg/Handposture" \
        "rm_ros_interfaces/msg/Sixforce" \
        "rm_ros_interfaces/msg/Armcurrentstate" \
        "rm_ros_interfaces/msg/Setrealtimepush" \
        "rm_ros_interfaces/msg/Stop" \
        "rm_ros_interfaces/msg/Jointspeed" \
        "rm_ros_interfaces/msg/Cartepos" \
        "rm_ros_interfaces/msg/Liftstate" \
        "rm_ros_interfaces/srv/Getarmstate_Request" \
        "rm_ros_interfaces/srv/Getarmstate_Response" \
    ]
    variable routes [list \
        "/realman/read" \
        "/realman/call" \
        "/realman/publish" \
    ]
    array set official_constants {
        CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 6
        CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 7
        CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT 100
        CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE 350
        CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN 1
        CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP 2
        CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 2
        CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT 1
        CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT 20
        CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED 500
        CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 5
        CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 10
        CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/realman/read" feedback
        "/realman/call" command
        "/realman/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "realman.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 500
    variable domain_records [list RealmanArmEnableCmd RealmanMoveJServoCmd RealmanForceGripperCmd RealmanArmTelemetry]
    variable domain_subsystems [list RealmanArmStateClient RealmanCanfdMoveClient RealmanForceGripperClient RealmanRealtimeTelemetryClient]
    array set domain_enums {
        REALMAN_ARM_DISABLED 0
        REALMAN_ARM_ENABLED 1
        REALMAN_MOVE_JOINT 1
        REALMAN_MOVE_CANFD 2
        REALMAN_GRIPPER_RELEASE 0
        REALMAN_GRIPPER_PICK 1
        REALMAN_COLLISION_STAGE_2 2
        REALMAN_ERR_NONE 0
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
    proc realman_arm_enable_cmd_sample {} { return [dict create arm_enable_bit 1 clear_err_bit 1 collision_stage 3 work_frame_idx 0 tool_frame_idx 1] }
    proc realman_arm_enable_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r arm_enable_bit] || ![is_int_in [dict get $r arm_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r clear_err_bit] || ![is_int_in [dict get $r clear_err_bit] 0 1]} { return 0 }
        if {![dict exists $r collision_stage] || ![is_int_in [dict get $r collision_stage] 0 8]} { return 0 }
        if {![dict exists $r work_frame_idx] || ![is_int_in [dict get $r work_frame_idx] 0 10]} { return 0 }
        if {![dict exists $r tool_frame_idx] || ![is_int_in [dict get $r tool_frame_idx] 0 10]} { return 0 }
        return 1
    }
    proc realman_arm_enable_cmd_encode {r} {
        if {![realman_arm_enable_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998145]
        foreach _wb [write_i32_le [dict get $r arm_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clear_err_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r collision_stage]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r work_frame_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tool_frame_idx]] { lappend out $_wb }
        return $out
    }
    proc realman_arm_enable_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998145} { return {} }
        set r [dict create arm_enable_bit [read_i32_le $b 4] clear_err_bit [read_i32_le $b 8] collision_stage [read_i32_le $b 12] work_frame_idx [read_i32_le $b 16] tool_frame_idx [read_i32_le $b 20]]
        if {[realman_arm_enable_cmd_validate $r]} { return $r }; return {}
    }
    proc realman_move_j_servo_cmd_sample {} { return [dict create cmd_kind_code 2 joint_idx 2 angle_mdeg 45000 speed_pct 40 follow_flag_bit 1] }
    proc realman_move_j_servo_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r cmd_kind_code] || ![is_int_in [dict get $r cmd_kind_code] 1 3]} { return 0 }
        if {![dict exists $r joint_idx] || ![is_int_in [dict get $r joint_idx] 0 6]} { return 0 }
        if {![dict exists $r angle_mdeg] || ![is_int_in [dict get $r angle_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r speed_pct] || ![is_int_in [dict get $r speed_pct] 1 100]} { return 0 }
        if {![dict exists $r follow_flag_bit] || ![is_int_in [dict get $r follow_flag_bit] 0 1]} { return 0 }
        return 1
    }
    proc realman_move_j_servo_cmd_encode {r} {
        if {![realman_move_j_servo_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998146]
        foreach _wb [write_i32_le [dict get $r cmd_kind_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angle_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r follow_flag_bit]] { lappend out $_wb }
        return $out
    }
    proc realman_move_j_servo_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998146} { return {} }
        set r [dict create cmd_kind_code [read_i32_le $b 4] joint_idx [read_i32_le $b 8] angle_mdeg [read_i32_le $b 12] speed_pct [read_i32_le $b 16] follow_flag_bit [read_i32_le $b 20]]
        if {[realman_move_j_servo_cmd_validate $r]} { return $r }; return {}
    }
    proc realman_force_gripper_cmd_sample {} { return [dict create effector_op_code 1 gripper_speed_u16 500 gripper_force_u16 350 force_zero_bit 1 hand_posture_idx 2] }
    proc realman_force_gripper_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r effector_op_code] || ![is_int_in [dict get $r effector_op_code] 0 3]} { return 0 }
        if {![dict exists $r gripper_speed_u16] || ![is_int_in [dict get $r gripper_speed_u16] 1 1000]} { return 0 }
        if {![dict exists $r gripper_force_u16] || ![is_int_in [dict get $r gripper_force_u16] 50 1000]} { return 0 }
        if {![dict exists $r force_zero_bit] || ![is_int_in [dict get $r force_zero_bit] 0 1]} { return 0 }
        if {![dict exists $r hand_posture_idx] || ![is_int_in [dict get $r hand_posture_idx] 0 40]} { return 0 }
        return 1
    }
    proc realman_force_gripper_cmd_encode {r} {
        if {![realman_force_gripper_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998147]
        foreach _wb [write_i32_le [dict get $r effector_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_speed_u16]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_force_u16]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r force_zero_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r hand_posture_idx]] { lappend out $_wb }
        return $out
    }
    proc realman_force_gripper_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998147} { return {} }
        set r [dict create effector_op_code [read_i32_le $b 4] gripper_speed_u16 [read_i32_le $b 8] gripper_force_u16 [read_i32_le $b 12] force_zero_bit [read_i32_le $b 16] hand_posture_idx [read_i32_le $b 20]]
        if {[realman_force_gripper_cmd_validate $r]} { return $r }; return {}
    }
    proc realman_arm_telemetry_sample {} { return [dict create arm_err_code 0 joint_err_mask 0 meas_angle_mdeg 44990 joint_current_ma 1600 force_fz_mn 2400] }
    proc realman_arm_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r arm_err_code] || ![is_int_in [dict get $r arm_err_code] 0 65535]} { return 0 }
        if {![dict exists $r joint_err_mask] || ![is_int_in [dict get $r joint_err_mask] 0 255]} { return 0 }
        if {![dict exists $r meas_angle_mdeg] || ![is_int_in [dict get $r meas_angle_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r joint_current_ma] || ![is_int_in [dict get $r joint_current_ma] -20000 20000]} { return 0 }
        if {![dict exists $r force_fz_mn] || ![is_int_in [dict get $r force_fz_mn] -200000 200000]} { return 0 }
        return 1
    }
    proc realman_arm_telemetry_encode {r} {
        if {![realman_arm_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464998148]
        foreach _wb [write_i32_le [dict get $r arm_err_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_err_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_angle_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_current_ma]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r force_fz_mn]] { lappend out $_wb }
        return $out
    }
    proc realman_arm_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998148} { return {} }
        set r [dict create arm_err_code [read_i32_le $b 4] joint_err_mask [read_i32_le $b 8] meas_angle_mdeg [read_i32_le $b 12] joint_current_ma [read_i32_le $b 16] force_fz_mn [read_i32_le $b 20]]
        if {[realman_arm_telemetry_validate $r]} { return $r }; return {}
    }
    variable _realman_arm_state_client_seq 1
    proc realman_arm_state_client_set_arm_power_and_collision {cmd {cap 0} {mem 0} {transport {}}} {
        variable _realman_arm_state_client_seq
        set wire [realman_arm_enable_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_realman_arm_state_client_seq; incr _realman_arm_state_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _realman_canfd_move_client_seq 1
    proc realman_canfd_move_client_send_movej_canfd {cmd {cap 0} {mem 0} {transport {}}} {
        variable _realman_canfd_move_client_seq
        set wire [realman_move_j_servo_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_realman_canfd_move_client_seq; incr _realman_canfd_move_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _realman_force_gripper_client_seq 1
    proc realman_force_gripper_client_pick_gripper_and_zero_force {cmd {cap 0} {mem 0} {transport {}}} {
        variable _realman_force_gripper_client_seq
        set wire [realman_force_gripper_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_realman_force_gripper_client_seq; incr _realman_force_gripper_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _realman_realtime_telemetry_client_seq 1
    proc realman_realtime_telemetry_client_decode_joint_error_and_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _realman_realtime_telemetry_client_seq
        set wire [realman_arm_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_realman_realtime_telemetry_client_seq; incr _realman_realtime_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 6
    variable mujoco_nv 6
    variable mujoco_nu 0
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage," \
    ]
    variable native_group_chunks [list \
        ",rm_ros_interfaces,rm_driver,rm_control," \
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
