if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.trossen.v1"
    variable default_version 65536
    variable default_profile_id 2513120984
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 1
    variable official_record_count 19
    variable official_constant_count 13
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list trossen.version] \
        [list trossen.profile] \
        [list trossen.wire.decode] \
        [list trossen.wire.encode] \
        [list trossen.feedback.submit] \
        [list trossen.feedback.take] \
        [list trossen.command.submit] \
        [list trossen.command.result] \
    ]
    variable sample_frame [list 2 0 0 0 6 0 0 0 106 111 105 110 116 48 6 0 0 0 106 111 105 110 116 49 2 0 0 0 0 0 0 0 41 0 0 0]
    variable record_fields [list {temps 1 1 32 4 0 {41 0 0 0}}]
    array set profiles {
        PROFILE_INTERBOTIX_ROS2_2_0_0 3548952230 PROFILE_INTERBOTIX_1_0_0 2513120984
    }
    array set wire_types {
        WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS 1
    }
    variable official_records [list \
        "interbotix_xs_msgs/JointTemps" \
        "interbotix_xs_msgs/msg/JointTemps" \
        "interbotix_xs_msgs/msg/JointGroupCommand" \
        "interbotix_xs_msgs/msg/JointSingleCommand" \
        "interbotix_xs_msgs/msg/JointTrajectoryCommand" \
        "interbotix_xs_msgs/msg/ArmJoy" \
        "interbotix_xs_msgs/srv/OperatingModes_Request" \
        "interbotix_xs_msgs/srv/OperatingModes_Response" \
        "interbotix_xs_msgs/srv/TorqueEnable_Request" \
        "interbotix_xs_msgs/srv/TorqueEnable_Response" \
        "interbotix_xs_msgs/srv/RegisterValues_Request" \
        "interbotix_xs_msgs/srv/RegisterValues_Response" \
        "interbotix_xs_msgs/srv/RobotInfo_Request" \
        "interbotix_xs_msgs/srv/RobotInfo_Response" \
        "interbotix_xs_msgs/msg/TurretJoy" \
        "interbotix_xs_msgs/msg/LocobotJoy" \
        "interbotix_xs_msgs/msg/HexJoy" \
        "interbotix_xs_msgs/srv/Reboot_Request" \
        "interbotix_xs_msgs/srv/Reboot_Response" \
    ]
    variable routes [list \
        "/trossen/read" \
        "/trossen/read" \
        "/trossen/publish" \
        "/trossen/call" \
        "/trossen/call" \
        "/trossen/publish" \
    ]
    array set official_constants {
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION 0
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION 1
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY 2
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM 3
        CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP 0
        CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE 1
        CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C 80
        CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM 250
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT 4
        CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS 5
        CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C 70
        CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM 150
        CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM 350
    }
    array set rt_operations {
    }
    array set route_roles {
        "/trossen/read" feedback
        "/trossen/publish" command
        "/trossen/call" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "trossen.command.result" $cap $mem $req]] }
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
    variable domain_records [list InterbotixOperatingModeCmd InterbotixJointGroupCmd InterbotixGripperPwmCmd InterbotixArmTelemetry]
    variable domain_subsystems [list InterbotixModeConfigClient InterbotixJointGroupClient InterbotixGripperPwmClient InterbotixArmTelemetryClient]
    array set domain_enums {
        INTERBOTIX_OP_POSITION 0
        INTERBOTIX_OP_EXT_POSITION 1
        INTERBOTIX_OP_VELOCITY 2
        INTERBOTIX_OP_PWM 3
        INTERBOTIX_TORQUE_ON 1
        INTERBOTIX_TORQUE_OFF 0
        INTERBOTIX_GRIPPER_RELEASE 0
        INTERBOTIX_GRIPPER_GRASP 1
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
    proc interbotix_operating_mode_cmd_sample {} { return [dict create cmd_target_type 0 operating_mode 0 torque_enable_bit 1 profile_vel_ms 1200 profile_acc_ms 300] }
    proc interbotix_operating_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r cmd_target_type] || ![is_int_in [dict get $r cmd_target_type] 0 2]} { return 0 }
        if {![dict exists $r operating_mode] || ![is_int_in [dict get $r operating_mode] 0 5]} { return 0 }
        if {![dict exists $r torque_enable_bit] || ![is_int_in [dict get $r torque_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r profile_vel_ms] || ![is_int_in [dict get $r profile_vel_ms] 0 10000]} { return 0 }
        if {![dict exists $r profile_acc_ms] || ![is_int_in [dict get $r profile_acc_ms] 0 5000]} { return 0 }
        return 1
    }
    proc interbotix_operating_mode_cmd_encode {r} {
        if {![interbotix_operating_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999425]
        foreach _wb [write_i32_le [dict get $r cmd_target_type]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r operating_mode]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r profile_vel_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r profile_acc_ms]] { lappend out $_wb }
        return $out
    }
    proc interbotix_operating_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999425} { return {} }
        set r [dict create cmd_target_type [read_i32_le $b 4] operating_mode [read_i32_le $b 8] torque_enable_bit [read_i32_le $b 12] profile_vel_ms [read_i32_le $b 16] profile_acc_ms [read_i32_le $b 20]]
        if {[interbotix_operating_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc interbotix_joint_group_cmd_sample {} { return [dict create group_idx 0 joint_idx 1 angle_mrad 520 moving_time_ms 1500 accel_time_ms 300] }
    proc interbotix_joint_group_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r group_idx] || ![is_int_in [dict get $r group_idx] 0 4]} { return 0 }
        if {![dict exists $r joint_idx] || ![is_int_in [dict get $r joint_idx] 0 5]} { return 0 }
        if {![dict exists $r angle_mrad] || ![is_int_in [dict get $r angle_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r moving_time_ms] || ![is_int_in [dict get $r moving_time_ms] 10 30000]} { return 0 }
        if {![dict exists $r accel_time_ms] || ![is_int_in [dict get $r accel_time_ms] 0 10000]} { return 0 }
        return 1
    }
    proc interbotix_joint_group_cmd_encode {r} {
        if {![interbotix_joint_group_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999426]
        foreach _wb [write_i32_le [dict get $r group_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angle_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r moving_time_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r accel_time_ms]] { lappend out $_wb }
        return $out
    }
    proc interbotix_joint_group_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999426} { return {} }
        set r [dict create group_idx [read_i32_le $b 4] joint_idx [read_i32_le $b 8] angle_mrad [read_i32_le $b 12] moving_time_ms [read_i32_le $b 16] accel_time_ms [read_i32_le $b 20]]
        if {[interbotix_joint_group_cmd_validate $r]} { return $r }; return {}
    }
    proc interbotix_gripper_pwm_cmd_sample {} { return [dict create gripper_mode_code 1 pwm_cmd_ticks 250 delay_ms 400 pressure_permille 550 sleep_pose_bit 0] }
    proc interbotix_gripper_pwm_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gripper_mode_code] || ![is_int_in [dict get $r gripper_mode_code] 0 2]} { return 0 }
        if {![dict exists $r pwm_cmd_ticks] || ![is_int_in [dict get $r pwm_cmd_ticks] -500 500]} { return 0 }
        if {![dict exists $r delay_ms] || ![is_int_in [dict get $r delay_ms] 0 5000]} { return 0 }
        if {![dict exists $r pressure_permille] || ![is_int_in [dict get $r pressure_permille] 100 1000]} { return 0 }
        if {![dict exists $r sleep_pose_bit] || ![is_int_in [dict get $r sleep_pose_bit] 0 1]} { return 0 }
        return 1
    }
    proc interbotix_gripper_pwm_cmd_encode {r} {
        if {![interbotix_gripper_pwm_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464999427]
        foreach _wb [write_i32_le [dict get $r gripper_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pwm_cmd_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r delay_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pressure_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sleep_pose_bit]] { lappend out $_wb }
        return $out
    }
    proc interbotix_gripper_pwm_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999427} { return {} }
        set r [dict create gripper_mode_code [read_i32_le $b 4] pwm_cmd_ticks [read_i32_le $b 8] delay_ms [read_i32_le $b 12] pressure_permille [read_i32_le $b 16] sleep_pose_bit [read_i32_le $b 20]]
        if {[interbotix_gripper_pwm_cmd_validate $r]} { return $r }; return {}
    }
    proc interbotix_arm_telemetry_sample {} { return [dict create joint_count 6 waist_temp_c 41 shoulder_temp_c 43 meas_q_mrad 518 torque_enabled_bit 1] }
    proc interbotix_arm_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r joint_count] || ![is_int_in [dict get $r joint_count] 1 8]} { return 0 }
        if {![dict exists $r waist_temp_c] || ![is_int_in [dict get $r waist_temp_c] 0 85]} { return 0 }
        if {![dict exists $r shoulder_temp_c] || ![is_int_in [dict get $r shoulder_temp_c] 0 85]} { return 0 }
        if {![dict exists $r meas_q_mrad] || ![is_int_in [dict get $r meas_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r torque_enabled_bit] || ![is_int_in [dict get $r torque_enabled_bit] 0 1]} { return 0 }
        return 1
    }
    proc interbotix_arm_telemetry_encode {r} {
        if {![interbotix_arm_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464999428]
        foreach _wb [write_i32_le [dict get $r joint_count]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r waist_temp_c]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r shoulder_temp_c]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r meas_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_enabled_bit]] { lappend out $_wb }
        return $out
    }
    proc interbotix_arm_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464999428} { return {} }
        set r [dict create joint_count [read_i32_le $b 4] waist_temp_c [read_i32_le $b 8] shoulder_temp_c [read_i32_le $b 12] meas_q_mrad [read_i32_le $b 16] torque_enabled_bit [read_i32_le $b 20]]
        if {[interbotix_arm_telemetry_validate $r]} { return $r }; return {}
    }
    variable _interbotix_mode_config_client_seq 1
    proc interbotix_mode_config_client_set_operating_mode_and_torque {cmd {cap 0} {mem 0} {transport {}}} {
        variable _interbotix_mode_config_client_seq
        set wire [interbotix_operating_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_interbotix_mode_config_client_seq; incr _interbotix_mode_config_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _interbotix_joint_group_client_seq 1
    proc interbotix_joint_group_client_publish_joint_group_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _interbotix_joint_group_client_seq
        set wire [interbotix_joint_group_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_interbotix_joint_group_client_seq; incr _interbotix_joint_group_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _interbotix_gripper_pwm_client_seq 1
    proc interbotix_gripper_pwm_client_actuate_gripper_pwm {cmd {cap 0} {mem 0} {transport {}}} {
        variable _interbotix_gripper_pwm_client_seq
        set wire [interbotix_gripper_pwm_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_interbotix_gripper_pwm_client_seq; incr _interbotix_gripper_pwm_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _interbotix_arm_telemetry_client_seq 1
    proc interbotix_arm_telemetry_client_read_joint_temps_and_loads {cmd {cap 0} {mem 0} {transport {}}} {
        variable _interbotix_arm_telemetry_client_seq
        set wire [interbotix_arm_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_interbotix_arm_telemetry_client_seq; incr _interbotix_arm_telemetry_client_seq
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
        ",InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure," \
    ]
    variable native_group_chunks [list \
        ",interbotix_xs_msgs,interbotix_xs_modules," \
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
