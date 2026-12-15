if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.ufactory.v1"
    variable default_version 65536
    variable default_profile_id 740312003
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 1
    variable official_record_count 20
    variable official_constant_count 13
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list ufactory.version] \
        [list ufactory.profile] \
        [list ufactory.wire.decode] \
        [list ufactory.wire.encode] \
        [list ufactory.feedback.submit] \
        [list ufactory.feedback.take] \
        [list ufactory.command.submit] \
        [list ufactory.command.result] \
    ]
    variable sample_frame [list 1 0 0 0 0 0 0 0 0 0 160 63 0 0 96 64]
    variable record_fields [list {digital_1 0 0 0 4 0 {1 0 0 0}} {digital_2 1 0 4 4 0 {0 0 0 0}} {analog_1 2 0 8 4 0 {0 0 160 63}} {analog_2 3 0 12 4 0 {0 0 96 64}}]
    array set profiles {
        PROFILE_XARM_ROS2_2_0_0 2924500240 PROFILE_XARM_ROS_1_0_0 740312003
    }
    array set wire_types {
        WIRE_TYPE_XARM_MSGS_IOSTATE 1
    }
    variable official_records [list \
        "xarm_msgs/IOState" \
        "xarm_msgs/msg/IOState" \
        "xarm_msgs/msg/RobotMsg" \
        "xarm_msgs/msg/CIOState" \
        "xarm_msgs/msg/MoveVelocity" \
        "xarm_msgs/srv/MoveJoint_Request" \
        "xarm_msgs/srv/MoveJoint_Response" \
        "xarm_msgs/srv/MoveCartesian_Request" \
        "xarm_msgs/srv/MoveCartesian_Response" \
        "xarm_msgs/srv/SetInt16_Request" \
        "xarm_msgs/srv/SetInt16_Response" \
        "xarm_msgs/srv/GripperMove_Request" \
        "xarm_msgs/srv/GripperMove_Response" \
        "xarm_msgs/srv/SetDigitalIO_Request" \
        "xarm_msgs/srv/SetDigitalIO_Response" \
        "xarm_msgs/msg/FtcSnapshot" \
        "xarm_msgs/srv/SetFloat32_Request" \
        "xarm_msgs/srv/SetFloat32_Response" \
        "xarm_msgs/srv/Call_Request" \
        "xarm_msgs/srv/Call_Response" \
    ]
    variable routes [list \
        "/ufactory/read" \
        "/ufactory/read" \
        "/ufactory/call" \
        "/ufactory/publish" \
        "/ufactory/call" \
        "/ufactory/publish" \
    ]
    array set official_constants {
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ 0
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J 1
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J 2
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL 5
        CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT 1
        CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY 2
        CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP 4
        CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT 8
        CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE 3
        CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR 5
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR 4
        CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG 6
        CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT 16
    }
    array set rt_operations {
    }
    array set route_roles {
        "/ufactory/read" feedback
        "/ufactory/call" command
        "/ufactory/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "ufactory.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 250
    variable domain_records [list XArmAxisStateModeCmd XArmServoJointCmd XArmGripperIoCmd XArmRealtimeTelemetry]
    variable domain_subsystems [list XArmMotionStateClient XArmServoMotionClient XArmGripperCioClient XArmRealtimeTelemetryClient]
    array set domain_enums {
        XARM_MODE_POS_TRAJ 0
        XARM_MODE_SERVO_J 1
        XARM_MODE_JOINT_TEACH 2
        XARM_MODE_CART_VEL 5
        XARM_STATE_SPORT 1
        XARM_STATE_READY 2
        XARM_STATE_STOP 4
        XARM_ERR_NONE 0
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
    proc x_arm_axis_state_mode_cmd_sample {} { return [dict create motion_enable_bit 1 ctrl_mode_code 1 robot_state_req 0 clean_error_bit 1 axis_dof_cnt 7] }
    proc x_arm_axis_state_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r motion_enable_bit] || ![is_int_in [dict get $r motion_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r ctrl_mode_code] || ![is_int_in [dict get $r ctrl_mode_code] 0 7]} { return 0 }
        if {![dict exists $r robot_state_req] || ![is_int_in [dict get $r robot_state_req] 0 5]} { return 0 }
        if {![dict exists $r clean_error_bit] || ![is_int_in [dict get $r clean_error_bit] 0 1]} { return 0 }
        if {![dict exists $r axis_dof_cnt] || ![is_int_in [dict get $r axis_dof_cnt] 5 7]} { return 0 }
        return 1
    }
    proc x_arm_axis_state_mode_cmd_encode {r} {
        if {![x_arm_axis_state_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999937]
        foreach _wb [write_i32_le [dict get $r motion_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r ctrl_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r robot_state_req]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clean_error_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_dof_cnt]] { lappend out $_wb }
        return $out
    }
    proc x_arm_axis_state_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999937} { return {} }
        set r [dict create motion_enable_bit [read_i32_le $b 4] ctrl_mode_code [read_i32_le $b 8] robot_state_req [read_i32_le $b 12] clean_error_bit [read_i32_le $b 16] axis_dof_cnt [read_i32_le $b 20]]
        if {[x_arm_axis_state_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc x_arm_servo_joint_cmd_sample {} { return [dict create servo_stream_bit 1 axis_index 2 angle_mdeg 45000 speed_mdeg_s 30000 acc_mdeg_s2 60000] }
    proc x_arm_servo_joint_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r servo_stream_bit] || ![is_int_in [dict get $r servo_stream_bit] 0 1]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 6]} { return 0 }
        if {![dict exists $r angle_mdeg] || ![is_int_in [dict get $r angle_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r speed_mdeg_s] || ![is_int_in [dict get $r speed_mdeg_s] 100 180000]} { return 0 }
        if {![dict exists $r acc_mdeg_s2] || ![is_int_in [dict get $r acc_mdeg_s2] 100 500000]} { return 0 }
        return 1
    }
    proc x_arm_servo_joint_cmd_encode {r} {
        if {![x_arm_servo_joint_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999938]
        foreach _wb [write_i32_le [dict get $r servo_stream_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angle_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_mdeg_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r acc_mdeg_s2]] { lappend out $_wb }
        return $out
    }
    proc x_arm_servo_joint_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999938} { return {} }
        set r [dict create servo_stream_bit [read_i32_le $b 4] axis_index [read_i32_le $b 8] angle_mdeg [read_i32_le $b 12] speed_mdeg_s [read_i32_le $b 16] acc_mdeg_s2 [read_i32_le $b 20]]
        if {[x_arm_servo_joint_cmd_validate $r]} { return $r }; return {}
    }
    proc x_arm_gripper_io_cmd_sample {} { return [dict create gripper_enable_bit 1 gripper_pos_ticks 450 gripper_speed_ticks 1500 tgpio_do_mask 1 cgpio_do_mask 2] }
    proc x_arm_gripper_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_enable_bit] || ![is_int_in [dict get $r gripper_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r gripper_pos_ticks] || ![is_int_in [dict get $r gripper_pos_ticks] 0 850]} { return 0 }
        if {![dict exists $r gripper_speed_ticks] || ![is_int_in [dict get $r gripper_speed_ticks] 100 5000]} { return 0 }
        if {![dict exists $r tgpio_do_mask] || ![is_int_in [dict get $r tgpio_do_mask] 0 3]} { return 0 }
        if {![dict exists $r cgpio_do_mask] || ![is_int_in [dict get $r cgpio_do_mask] 0 255]} { return 0 }
        return 1
    }
    proc x_arm_gripper_io_cmd_encode {r} {
        if {![x_arm_gripper_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999939]
        foreach _wb [write_i32_le [dict get $r gripper_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_pos_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gripper_speed_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tgpio_do_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cgpio_do_mask]] { lappend out $_wb }
        return $out
    }
    proc x_arm_gripper_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999939} { return {} }
        set r [dict create gripper_enable_bit [read_i32_le $b 4] gripper_pos_ticks [read_i32_le $b 8] gripper_speed_ticks [read_i32_le $b 12] tgpio_do_mask [read_i32_le $b 16] cgpio_do_mask [read_i32_le $b 20]]
        if {[x_arm_gripper_io_cmd_validate $r]} { return $r }; return {}
    }
    proc x_arm_realtime_telemetry_sample {} { return [dict create err_code 0 warn_code 0 digital_io_word 1 meas_q_mdeg 44990 collision_sens 3] }
    proc x_arm_realtime_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r err_code] || ![is_int_in [dict get $r err_code] 0 255]} { return 0 }
        if {![dict exists $r warn_code] || ![is_int_in [dict get $r warn_code] 0 255]} { return 0 }
        if {![dict exists $r digital_io_word] || ![is_int_in [dict get $r digital_io_word] 0 65535]} { return 0 }
        if {![dict exists $r meas_q_mdeg] || ![is_int_in [dict get $r meas_q_mdeg] -360000 360000]} { return 0 }
        if {![dict exists $r collision_sens] || ![is_int_in [dict get $r collision_sens] 0 5]} { return 0 }
        return 1
    }
    proc x_arm_realtime_telemetry_encode {r} {
        if {![x_arm_realtime_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464999940]
        foreach _wb [write_i32_le [dict get $r err_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r warn_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r digital_io_word]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_q_mdeg]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r collision_sens]] { lappend out $_wb }
        return $out
    }
    proc x_arm_realtime_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999940} { return {} }
        set r [dict create err_code [read_i32_le $b 4] warn_code [read_i32_le $b 8] digital_io_word [read_i32_le $b 12] meas_q_mdeg [read_i32_le $b 16] collision_sens [read_i32_le $b 20]]
        if {[x_arm_realtime_telemetry_validate $r]} { return $r }; return {}
    }
    variable _x_arm_motion_state_client_seq 1
    proc x_arm_motion_state_client_enable_and_configure_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _x_arm_motion_state_client_seq
        set wire [x_arm_axis_state_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_x_arm_motion_state_client_seq; incr _x_arm_motion_state_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _x_arm_servo_motion_client_seq 1
    proc x_arm_servo_motion_client_send_servo_joint_setpoint {cmd {cap 0} {mem 0} {transport {}}} {
        variable _x_arm_servo_motion_client_seq
        set wire [x_arm_servo_joint_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_x_arm_servo_motion_client_seq; incr _x_arm_servo_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _x_arm_gripper_cio_client_seq 1
    proc x_arm_gripper_cio_client_control_gripper_and_gpio {cmd {cap 0} {mem 0} {transport {}}} {
        variable _x_arm_gripper_cio_client_seq
        set wire [x_arm_gripper_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_x_arm_gripper_cio_client_seq; incr _x_arm_gripper_cio_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _x_arm_realtime_telemetry_client_seq 1
    proc x_arm_realtime_telemetry_client_decode_io_and_error_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _x_arm_realtime_telemetry_client_seq
        set wire [x_arm_realtime_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_x_arm_realtime_telemetry_client_seq; incr _x_arm_realtime_telemetry_client_seq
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
        ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop," \
    ]
    variable native_group_chunks [list \
        ",xarm_msgs,xarm_api,XArmAPI," \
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
