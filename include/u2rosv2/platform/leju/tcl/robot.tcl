if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.leju.v1"
    variable default_version 65536
    variable default_profile_id 1738202912
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 1
    variable official_record_count 17
    variable official_constant_count 13
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list leju.version] \
        [list leju.profile] \
        [list leju.wire.decode] \
        [list leju.wire.encode] \
        [list leju.feedback.submit] \
        [list leju.feedback.take] \
        [list leju.command.submit] \
        [list leju.command.result] \
    ]
    variable sample_frame [list 0 110 190 0 0 204 247 255 255 0 0 0 0 0 0 0 0 65 0 0 0 0 0 0 0 0 253 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
    variable record_fields [list {voltage 1 0 1 4 0 {110 190 0 0}} {current 2 0 5 4 0 {204 247 255 255}} {percentage 5 0 17 1 0 {65}} {temperatures 8 1 26 2 0 {253 255}}]
    array set profiles {
        PROFILE_KUAVO_ROS2_1_0_0 3019308907 PROFILE_KUAVO_1_0_0 1738202912
    }
    array set wire_types {
        WIRE_TYPE_KUAVO_MSGS_BATTERYINFO 1
    }
    variable official_records [list \
        "kuavo_msgs/BatteryInfo" \
        "kuavo_msgs/msg/BatteryInfo" \
        "kuavo_msgs/msg/sensorsData" \
        "kuavo_msgs/msg/jointCmd" \
        "kuavo_msgs/msg/jointData" \
        "kuavo_msgs/msg/imuData" \
        "kuavo_msgs/msg/endEffectorData" \
        "kuavo_msgs/msg/robotHandPosition" \
        "kuavo_msgs/msg/robotHeadMotionData" \
        "kuavo_msgs/msg/gaitTimeName" \
        "kuavo_msgs/msg/footPose" \
        "kuavo_msgs/srv/changeArmCtrlMode_Request" \
        "kuavo_msgs/srv/changeArmCtrlMode_Response" \
        "kuavo_msgs/srv/changeTorsoCtrlMode_Request" \
        "kuavo_msgs/srv/changeTorsoCtrlMode_Response" \
        "kuavo_msgs/srv/fkSrv_Request" \
        "kuavo_msgs/srv/fkSrv_Response" \
    ]
    variable routes [list \
        "/leju/read" \
        "/leju/read" \
        "/leju/publish" \
        "/leju/call" \
        "/leju/call" \
        "/leju/publish" \
    ]
    array set official_constants {
        CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP 0
        CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO 1
        CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN 2
        CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING 0
        CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING 1
        CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT 0
        CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT 1
        CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT 2
        CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE 0
        CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK 1
        CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ 500
        CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL 3
        CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/leju/read" feedback
        "/leju/publish" command
        "/leju/call" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "leju.command.result" $cap $mem $req]] }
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
    variable domain_dof 28
    variable domain_control_hz 500
    variable domain_records [list KuavoPhaseModeCmd KuavoWholeBodyJointCmd KuavoDexHandHeadCmd KuavoHumanoidTelemetry]
    variable domain_subsystems [list KuavoPhaseLifecycleClient KuavoWholeBodyMotionClient KuavoDexHandHeadClient KuavoHumanoidTelemetryClient]
    array set domain_enums {
        KUAVO_PHASE_PASSIVE 0
        KUAVO_PHASE_STAND 1
        KUAVO_PHASE_TROT_WALK 2
        KUAVO_PHASE_ARM_TRAJ 3
        KUAVO_ARM_MODE_AUTO 2
        KUAVO_HAND_SIDE_LEFT 0
        KUAVO_HAND_SIDE_RIGHT 1
        KUAVO_BMS_NORMAL 1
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
    proc kuavo_phase_mode_cmd_sample {} { return [dict create gait_phase_code 2 arm_ctrl_mode 2 chassis_enable_bit 1 calib_zero_bit 0 watchdog_ms 100] }
    proc kuavo_phase_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gait_phase_code] || ![is_int_in [dict get $r gait_phase_code] 0 6]} { return 0 }
        if {![dict exists $r arm_ctrl_mode] || ![is_int_in [dict get $r arm_ctrl_mode] 0 3]} { return 0 }
        if {![dict exists $r chassis_enable_bit] || ![is_int_in [dict get $r chassis_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r calib_zero_bit] || ![is_int_in [dict get $r calib_zero_bit] 0 1]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 10 5000]} { return 0 }
        return 1
    }
    proc kuavo_phase_mode_cmd_encode {r} {
        if {![kuavo_phase_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996353]
        foreach _wb [write_i32_le [dict get $r gait_phase_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r arm_ctrl_mode]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r chassis_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r calib_zero_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc kuavo_phase_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996353} { return {} }
        set r [dict create gait_phase_code [read_i32_le $b 4] arm_ctrl_mode [read_i32_le $b 8] chassis_enable_bit [read_i32_le $b 12] calib_zero_bit [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[kuavo_phase_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc kuavo_whole_body_joint_cmd_sample {} { return [dict create joint_slot_idx 4 q_des_mrad 320 dq_des_mrad_s 600 cmd_vx_mm_s 450 cmd_wz_mrad_s 0] }
    proc kuavo_whole_body_joint_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r joint_slot_idx] || ![is_int_in [dict get $r joint_slot_idx] 0 27]} { return 0 }
        if {![dict exists $r q_des_mrad] || ![is_int_in [dict get $r q_des_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r dq_des_mrad_s] || ![is_int_in [dict get $r dq_des_mrad_s] -8000 8000]} { return 0 }
        if {![dict exists $r cmd_vx_mm_s] || ![is_int_in [dict get $r cmd_vx_mm_s] -1200 1500]} { return 0 }
        if {![dict exists $r cmd_wz_mrad_s] || ![is_int_in [dict get $r cmd_wz_mrad_s] -1200 1200]} { return 0 }
        return 1
    }
    proc kuavo_whole_body_joint_cmd_encode {r} {
        if {![kuavo_whole_body_joint_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996354]
        foreach _wb [write_i32_le [dict get $r joint_slot_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r q_des_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dq_des_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cmd_vx_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cmd_wz_mrad_s]] { lappend out $_wb }
        return $out
    }
    proc kuavo_whole_body_joint_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996354} { return {} }
        set r [dict create joint_slot_idx [read_i32_le $b 4] q_des_mrad [read_i32_le $b 8] dq_des_mrad_s [read_i32_le $b 12] cmd_vx_mm_s [read_i32_le $b 16] cmd_wz_mrad_s [read_i32_le $b 20]]
        if {[kuavo_whole_body_joint_cmd_validate $r]} { return $r }; return {}
    }
    proc kuavo_dex_hand_head_cmd_sample {} { return [dict create hand_side_code 1 finger_mask 31 grasp_permille 700 head_yaw_mrad 100 head_pitch_mrad -150] }
    proc kuavo_dex_hand_head_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r hand_side_code] || ![is_int_in [dict get $r hand_side_code] 0 1]} { return 0 }
        if {![dict exists $r finger_mask] || ![is_int_in [dict get $r finger_mask] 0 63]} { return 0 }
        if {![dict exists $r grasp_permille] || ![is_int_in [dict get $r grasp_permille] 0 1000]} { return 0 }
        if {![dict exists $r head_yaw_mrad] || ![is_int_in [dict get $r head_yaw_mrad] -1200 1200]} { return 0 }
        if {![dict exists $r head_pitch_mrad] || ![is_int_in [dict get $r head_pitch_mrad] -600 600]} { return 0 }
        return 1
    }
    proc kuavo_dex_hand_head_cmd_encode {r} {
        if {![kuavo_dex_hand_head_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464996355]
        foreach _wb [write_i32_le [dict get $r hand_side_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r finger_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r grasp_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_yaw_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_pitch_mrad]] { lappend out $_wb }
        return $out
    }
    proc kuavo_dex_hand_head_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996355} { return {} }
        set r [dict create hand_side_code [read_i32_le $b 4] finger_mask [read_i32_le $b 8] grasp_permille [read_i32_le $b 12] head_yaw_mrad [read_i32_le $b 16] head_pitch_mrad [read_i32_le $b 20]]
        if {[kuavo_dex_hand_head_cmd_validate $r]} { return $r }; return {}
    }
    proc kuavo_humanoid_telemetry_sample {} { return [dict create gait_phase_code 2 pack_voltage_mv 51200 batt_soc_pct 86 joint_q_mrad 318 temp_max_mc 38500] }
    proc kuavo_humanoid_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r gait_phase_code] || ![is_int_in [dict get $r gait_phase_code] 0 6]} { return 0 }
        if {![dict exists $r pack_voltage_mv] || ![is_int_in [dict get $r pack_voltage_mv] 38000 58800]} { return 0 }
        if {![dict exists $r batt_soc_pct] || ![is_int_in [dict get $r batt_soc_pct] 0 100]} { return 0 }
        if {![dict exists $r joint_q_mrad] || ![is_int_in [dict get $r joint_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r temp_max_mc] || ![is_int_in [dict get $r temp_max_mc] -10000 90000]} { return 0 }
        return 1
    }
    proc kuavo_humanoid_telemetry_encode {r} {
        if {![kuavo_humanoid_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464996356]
        foreach _wb [write_i32_le [dict get $r gait_phase_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pack_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r batt_soc_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r temp_max_mc]] { lappend out $_wb }
        return $out
    }
    proc kuavo_humanoid_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464996356} { return {} }
        set r [dict create gait_phase_code [read_i32_le $b 4] pack_voltage_mv [read_i32_le $b 8] batt_soc_pct [read_i32_le $b 12] joint_q_mrad [read_i32_le $b 16] temp_max_mc [read_i32_le $b 20]]
        if {[kuavo_humanoid_telemetry_validate $r]} { return $r }; return {}
    }
    variable _kuavo_phase_lifecycle_client_seq 1
    proc kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuavo_phase_lifecycle_client_seq
        set wire [kuavo_phase_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuavo_phase_lifecycle_client_seq; incr _kuavo_phase_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuavo_whole_body_motion_client_seq 1
    proc kuavo_whole_body_motion_client_publish_whole_body_cmd {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuavo_whole_body_motion_client_seq
        set wire [kuavo_whole_body_joint_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuavo_whole_body_motion_client_seq; incr _kuavo_whole_body_motion_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuavo_dex_hand_head_client_seq 1
    proc kuavo_dex_hand_head_client_control_dex_hand_and_head {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuavo_dex_hand_head_client_seq
        set wire [kuavo_dex_hand_head_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuavo_dex_hand_head_client_seq; incr _kuavo_dex_hand_head_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _kuavo_humanoid_telemetry_client_seq 1
    proc kuavo_humanoid_telemetry_client_read_battery_and_sensors {cmd {cap 0} {mem 0} {transport {}}} {
        variable _kuavo_humanoid_telemetry_client_seq
        set wire [kuavo_humanoid_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_kuavo_humanoid_telemetry_client_seq; incr _kuavo_humanoid_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 15
    variable mujoco_nv 13
    variable mujoco_nu 3
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault," \
    ]
    variable native_group_chunks [list \
        ",kuavo_msgs,kuavo_sdk," \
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
