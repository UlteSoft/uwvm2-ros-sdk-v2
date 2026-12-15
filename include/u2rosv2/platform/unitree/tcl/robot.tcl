if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.unitree.v1"
    variable default_version 131072
    variable default_profile_id 3146355910
    variable has_profile 1
    variable has_rt 0
    variable profile_count 1
    variable wire_type_count 3
    variable official_record_count 43
    variable official_constant_count 12
    variable route_count 3
    variable route_sample_count 3
    variable feedback_route_count 1
    variable command_route_count 2
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list unitree.version] \
        [list unitree.profile] \
        [list unitree.wire.decode] \
        [list unitree.wire.encode] \
        [list unitree.feedback.submit] \
        [list unitree.feedback.take] \
        [list unitree.command.submit] \
        [list unitree.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 0 85 30 251 255 255 42 0 0 0 0 0 0 0 140 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
    variable record_fields [list {soc 3 0 7 1 0 {85}} {current 4 0 8 4 0 {30 251 255 255}} {cycle 5 0 12 2 0 {42 0}} {cell_vol 8 1 20 2 0 {140 15}}]
    array set profiles {
        PROFILE_UNITREE_ROS2_2_0_0 3146355910
    }
    array set wire_types {
        WIRE_TYPE_UNITREE_GO_BMSSTATE 1 WIRE_TYPE_UNITREE_GO_IMUSTATE 2 WIRE_TYPE_UNITREE_GO_AUXFLOAT32 3
    }
    variable official_records [list \
        "unitree_api/msg/Request" \
        "unitree_api/msg/RequestHeader" \
        "unitree_api/msg/RequestIdentity" \
        "unitree_api/msg/RequestLease" \
        "unitree_api/msg/RequestPolicy" \
        "unitree_api/msg/Response" \
        "unitree_api/msg/ResponseHeader" \
        "unitree_api/msg/ResponseStatus" \
        "unitree_go/msg/AudioData" \
        "unitree_go/msg/BmsCmd" \
        "unitree_go/msg/BmsState" \
        "unitree_go/msg/Error" \
        "unitree_go/msg/Go2FrontVideoData" \
        "unitree_go/msg/HeightMap" \
        "unitree_go/msg/IMUState" \
        "unitree_go/msg/InterfaceConfig" \
        "unitree_go/msg/LidarState" \
        "unitree_go/msg/LowCmd" \
        "unitree_go/msg/LowState" \
        "unitree_go/msg/MotorCmd" \
        "unitree_go/msg/MotorCmds" \
        "unitree_go/msg/MotorState" \
        "unitree_go/msg/MotorStates" \
        "unitree_go/msg/PathPoint" \
        "unitree_go/msg/Req" \
        "unitree_go/msg/Res" \
        "unitree_go/msg/SportModeCmd" \
        "unitree_go/msg/SportModeState" \
        "unitree_go/msg/TimeSpec" \
        "unitree_go/msg/UwbState" \
        "unitree_go/msg/UwbSwitch" \
        "unitree_go/msg/WirelessController" \
        "unitree_hg/msg/BmsCmd" \
        "unitree_hg/msg/BmsState" \
        "unitree_hg/msg/HandCmd" \
        "unitree_hg/msg/HandState" \
        "unitree_hg/msg/IMUState" \
        "unitree_hg/msg/LowCmd" \
        "unitree_hg/msg/LowState" \
        "unitree_hg/msg/MainBoardState" \
        "unitree_hg/msg/MotorCmd" \
        "unitree_hg/msg/MotorState" \
        "unitree_hg/msg/PressSensorState" \
    ]
    variable routes [list \
        "/unitree/read" \
        "/unitree/call" \
        "/unitree/publish" \
    ]
    array set official_constants {
        CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES 1054
        CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES 44
        CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT 20
        CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES 1987
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP 1001
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND 1002
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP 1004
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN 1005
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE 1008
        CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT 1009
        CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT 20
        CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT 8
    }
    array set rt_operations {
    }
    array set route_roles {
        "/unitree/read" feedback
        "/unitree/call" command
        "/unitree/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "unitree.command.result" $cap $mem $req]] }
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
    variable domain_dof 20
    variable domain_control_hz 1000
    variable domain_records [list UnitreeSportModeCmd UnitreeLowMotorCmd UnitreeVuiAvoidCmd UnitreeBmsSportTelemetry]
    variable domain_subsystems [list UnitreeSportClient UnitreeLowLevelMotorClient UnitreeVuiObstacleClient UnitreeBmsTelemetryClient]
    array set domain_enums {
        UNITREE_SPORT_DAMP 1001
        UNITREE_SPORT_BALANCE_STAND 1002
        UNITREE_SPORT_STAND_UP 1004
        UNITREE_SPORT_SIT 1009
        UNITREE_SPORT_SPEED_LEVEL 1015
        UNITREE_MOTOR_POS_STOP 21460000
        UNITREE_VUI_GREEN 2
        UNITREE_BMS_ACTIVE 1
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
    proc unitree_sport_mode_cmd_sample {} { return [dict create sport_api_id 1004 speed_level 1 vx_mm_s 800 vy_mm_s 0 vyaw_mrad_s 500] }
    proc unitree_sport_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r sport_api_id] || ![is_int_in [dict get $r sport_api_id] 1001 1050]} { return 0 }
        if {![dict exists $r speed_level] || ![is_int_in [dict get $r speed_level] -1 1]} { return 0 }
        if {![dict exists $r vx_mm_s] || ![is_int_in [dict get $r vx_mm_s] -2500 3500]} { return 0 }
        if {![dict exists $r vy_mm_s] || ![is_int_in [dict get $r vy_mm_s] -1500 1500]} { return 0 }
        if {![dict exists $r vyaw_mrad_s] || ![is_int_in [dict get $r vyaw_mrad_s] -4000 4000]} { return 0 }
        return 1
    }
    proc unitree_sport_mode_cmd_encode {r} {
        if {![unitree_sport_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000193]
        foreach _wb [write_i32_le [dict get $r sport_api_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_level]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vx_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vy_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vyaw_mrad_s]] { lappend out $_wb }
        return $out
    }
    proc unitree_sport_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000193} { return {} }
        set r [dict create sport_api_id [read_i32_le $b 4] speed_level [read_i32_le $b 8] vx_mm_s [read_i32_le $b 12] vy_mm_s [read_i32_le $b 16] vyaw_mrad_s [read_i32_le $b 20]]
        if {[unitree_sport_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc unitree_low_motor_cmd_sample {} { return [dict create motor_index 0 q_mrad 125 dq_mrad_s 600 tau_mnm 3200 kp_milli 20000] }
    proc unitree_low_motor_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r motor_index] || ![is_int_in [dict get $r motor_index] 0 19]} { return 0 }
        if {![dict exists $r q_mrad] || ![is_int_in [dict get $r q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r dq_mrad_s] || ![is_int_in [dict get $r dq_mrad_s] -12000 12000]} { return 0 }
        if {![dict exists $r tau_mnm] || ![is_int_in [dict get $r tau_mnm] -45000 45000]} { return 0 }
        if {![dict exists $r kp_milli] || ![is_int_in [dict get $r kp_milli] 0 200000]} { return 0 }
        return 1
    }
    proc unitree_low_motor_cmd_encode {r} {
        if {![unitree_low_motor_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000194]
        foreach _wb [write_i32_le [dict get $r motor_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dq_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tau_mnm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r kp_milli]] { lappend out $_wb }
        return $out
    }
    proc unitree_low_motor_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000194} { return {} }
        set r [dict create motor_index [read_i32_le $b 4] q_mrad [read_i32_le $b 8] dq_mrad_s [read_i32_le $b 12] tau_mnm [read_i32_le $b 16] kp_milli [read_i32_le $b 20]]
        if {[unitree_low_motor_cmd_validate $r]} { return $r }; return {}
    }
    proc unitree_vui_avoid_cmd_sample {} { return [dict create vui_volume_lvl 6 led_brightness 8 led_color_code 2 avoid_enable_bit 1 radar_freq_hz 15] }
    proc unitree_vui_avoid_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r vui_volume_lvl] || ![is_int_in [dict get $r vui_volume_lvl] 0 10]} { return 0 }
        if {![dict exists $r led_brightness] || ![is_int_in [dict get $r led_brightness] 0 10]} { return 0 }
        if {![dict exists $r led_color_code] || ![is_int_in [dict get $r led_color_code] 0 6]} { return 0 }
        if {![dict exists $r avoid_enable_bit] || ![is_int_in [dict get $r avoid_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r radar_freq_hz] || ![is_int_in [dict get $r radar_freq_hz] 5 30]} { return 0 }
        return 1
    }
    proc unitree_vui_avoid_cmd_encode {r} {
        if {![unitree_vui_avoid_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000195]
        foreach _wb [write_i32_le [dict get $r vui_volume_lvl]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r led_brightness]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r led_color_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r avoid_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r radar_freq_hz]] { lappend out $_wb }
        return $out
    }
    proc unitree_vui_avoid_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000195} { return {} }
        set r [dict create vui_volume_lvl [read_i32_le $b 4] led_brightness [read_i32_le $b 8] led_color_code [read_i32_le $b 12] avoid_enable_bit [read_i32_le $b 16] radar_freq_hz [read_i32_le $b 20]]
        if {[unitree_vui_avoid_cmd_validate $r]} { return $r }; return {}
    }
    proc unitree_bms_sport_telemetry_sample {} { return [dict create bms_soc_pct 92 bms_current_ma -4200 bms_cycle_cnt 38 cell_temp_c 29 tick_ms 41347] }
    proc unitree_bms_sport_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r bms_soc_pct] || ![is_int_in [dict get $r bms_soc_pct] 0 100]} { return 0 }
        if {![dict exists $r bms_current_ma] || ![is_int_in [dict get $r bms_current_ma] -60000 60000]} { return 0 }
        if {![dict exists $r bms_cycle_cnt] || ![is_int_in [dict get $r bms_cycle_cnt] 0 5000]} { return 0 }
        if {![dict exists $r cell_temp_c] || ![is_int_in [dict get $r cell_temp_c] -20 80]} { return 0 }
        if {![dict exists $r tick_ms] || ![is_int_in [dict get $r tick_ms] 0 10000000]} { return 0 }
        return 1
    }
    proc unitree_bms_sport_telemetry_encode {r} {
        if {![unitree_bms_sport_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1465000196]
        foreach _wb [write_i32_le [dict get $r bms_soc_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bms_current_ma]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r bms_cycle_cnt]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cell_temp_c]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tick_ms]] { lappend out $_wb }
        return $out
    }
    proc unitree_bms_sport_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000196} { return {} }
        set r [dict create bms_soc_pct [read_i32_le $b 4] bms_current_ma [read_i32_le $b 8] bms_cycle_cnt [read_i32_le $b 12] cell_temp_c [read_i32_le $b 16] tick_ms [read_i32_le $b 20]]
        if {[unitree_bms_sport_telemetry_validate $r]} { return $r }; return {}
    }
    variable _unitree_sport_client_seq 1
    proc unitree_sport_client_call_sport_api_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _unitree_sport_client_seq
        set wire [unitree_sport_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_unitree_sport_client_seq; incr _unitree_sport_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _unitree_low_level_motor_client_seq 1
    proc unitree_low_level_motor_client_publish_low_cmd_motor {cmd {cap 0} {mem 0} {transport {}}} {
        variable _unitree_low_level_motor_client_seq
        set wire [unitree_low_motor_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_unitree_low_level_motor_client_seq; incr _unitree_low_level_motor_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _unitree_vui_obstacle_client_seq 1
    proc unitree_vui_obstacle_client_configure_vui_and_avoidance {cmd {cap 0} {mem 0} {transport {}}} {
        variable _unitree_vui_obstacle_client_seq
        set wire [unitree_vui_avoid_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_unitree_vui_obstacle_client_seq; incr _unitree_vui_obstacle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _unitree_bms_telemetry_client_seq 1
    proc unitree_bms_telemetry_client_decode_bms_and_sport_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _unitree_bms_telemetry_client_seq
        set wire [unitree_bms_sport_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_unitree_bms_telemetry_client_seq; incr _unitree_bms_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 19
    variable mujoco_nv 18
    variable mujoco_nu 12
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read," \
    ]
    variable native_group_chunks [list \
        ",unitree_api,unitree_go,unitree_hg," \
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
