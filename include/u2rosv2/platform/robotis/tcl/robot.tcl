if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.robotis.v1"
    variable default_version 66054
    variable default_profile_id 169880558
    variable has_profile 1
    variable has_rt 0
    variable profile_count 2
    variable wire_type_count 1
    variable official_record_count 18
    variable official_constant_count 16
    variable route_count 6
    variable route_sample_count 6
    variable feedback_route_count 2
    variable command_route_count 4
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list robotis.version] \
        [list robotis.profile] \
        [list robotis.wire.decode] \
        [list robotis.wire.encode] \
        [list robotis.feedback.submit] \
        [list robotis.feedback.take] \
        [list robotis.command.submit] \
        [list robotis.command.result] \
    ]
    variable sample_frame [list 0 0 0 0 0 0 0 0 0 0 0 0 5 0 0 0 102 114 97 109 101 3 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 151 255 255 255 44 1 0 0 0 0 68 65]
    variable record_fields [list {bumper 4 0 21 1 0 {3}} {left_encoder 11 0 37 4 0 {151 255 255 255}} {right_encoder 12 0 41 4 0 {44 1 0 0}} {battery 13 0 45 4 0 {0 0 68 65}}]
    array set profiles {
        PROFILE_TURTLEBOT3_ROS2_2_2_6 2017983292 PROFILE_TURTLEBOT3_1_2_6 169880558
    }
    array set wire_types {
        WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE 1
    }
    variable official_records [list \
        "turtlebot3_msgs/SensorState" \
        "turtlebot3_msgs/msg/SensorState" \
        "turtlebot3_msgs/msg/Sound" \
        "turtlebot3_msgs/msg/VersionInfo" \
        "turtlebot3_msgs/srv/Sound_Request" \
        "turtlebot3_msgs/srv/Sound_Response" \
        "dynamixel_sdk_custom_interfaces/msg/SetPosition" \
        "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request" \
        "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response" \
        "dynamixel_workbench_msgs/msg/DynamixelState" \
        "dynamixel_workbench_msgs/msg/DynamixelStateList" \
        "dynamixel_workbench_msgs/srv/DynamixelCommand_Request" \
        "dynamixel_workbench_msgs/srv/DynamixelCommand_Response" \
        "dynamixel_workbench_msgs/msg/XM" \
        "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request" \
        "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response" \
        "turtlebot3_msgs/srv/TakePanorama_Request" \
        "turtlebot3_msgs/srv/TakePanorama_Response" \
    ]
    variable routes [list \
        "/robotis/read" \
        "/robotis/read" \
        "/robotis/call" \
        "/robotis/call" \
        "/robotis/publish" \
        "/robotis/publish" \
    ]
    array set official_constants {
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD 2
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 2
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR 2
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON 1
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF 2
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE 0
        CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE 1
        CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 2
        CONST_DYNAMIXEL_SDK_COMM_SUCCESS 0
        CONST_DYNAMIXEL_SDK_COMM_TX_FAIL -1001
    }
    array set rt_operations {
    }
    array set route_roles {
        "/robotis/read" feedback
        "/robotis/call" command
        "/robotis/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "robotis.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 250
    variable domain_records [list DynamixelOperatingModeCmd DynamixelSyncGoalCmd DynamixelRegisterIoCmd DynamixelBusTelemetry]
    variable domain_subsystems [list DynamixelTorqueModeClient DynamixelSyncWriteClient DynamixelControlTableClient DynamixelBusTelemetryClient]
    array set domain_enums {
        DXL_TORQUE_DISABLE 0
        DXL_TORQUE_ENABLE 1
        DXL_MODE_CURRENT 0
        DXL_MODE_VELOCITY 1
        DXL_MODE_POSITION 3
        DXL_MODE_EXT_POSITION 4
        TB3_BUMPER_NONE 0
        DXL_COMM_SUCCESS 0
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
    proc dynamixel_operating_mode_cmd_sample {} { return [dict create dxl_motor_id 1 operating_mode 3 torque_enable_bit 1 protocol_ver 2 baudrate_code 3] }
    proc dynamixel_operating_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r dxl_motor_id] || ![is_int_in [dict get $r dxl_motor_id] 1 252]} { return 0 }
        if {![dict exists $r operating_mode] || ![is_int_in [dict get $r operating_mode] 0 16]} { return 0 }
        if {![dict exists $r torque_enable_bit] || ![is_int_in [dict get $r torque_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r protocol_ver] || ![is_int_in [dict get $r protocol_ver] 1 2]} { return 0 }
        if {![dict exists $r baudrate_code] || ![is_int_in [dict get $r baudrate_code] 0 7]} { return 0 }
        return 1
    }
    proc dynamixel_operating_mode_cmd_encode {r} {
        if {![dynamixel_operating_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998401]
        foreach _wb [write_i32_le [dict get $r dxl_motor_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r operating_mode]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r protocol_ver]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r baudrate_code]] { lappend out $_wb }
        return $out
    }
    proc dynamixel_operating_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998401} { return {} }
        set r [dict create dxl_motor_id [read_i32_le $b 4] operating_mode [read_i32_le $b 8] torque_enable_bit [read_i32_le $b 12] protocol_ver [read_i32_le $b 16] baudrate_code [read_i32_le $b 20]]
        if {[dynamixel_operating_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc dynamixel_sync_goal_cmd_sample {} { return [dict create servo_count 4 target_motor_id 2 goal_tick_pos 2048 profile_vel_ticks 150 goal_current_ma 600] }
    proc dynamixel_sync_goal_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r servo_count] || ![is_int_in [dict get $r servo_count] 1 12]} { return 0 }
        if {![dict exists $r target_motor_id] || ![is_int_in [dict get $r target_motor_id] 1 252]} { return 0 }
        if {![dict exists $r goal_tick_pos] || ![is_int_in [dict get $r goal_tick_pos] -1048575 1048575]} { return 0 }
        if {![dict exists $r profile_vel_ticks] || ![is_int_in [dict get $r profile_vel_ticks] 0 32767]} { return 0 }
        if {![dict exists $r goal_current_ma] || ![is_int_in [dict get $r goal_current_ma] -5000 5000]} { return 0 }
        return 1
    }
    proc dynamixel_sync_goal_cmd_encode {r} {
        if {![dynamixel_sync_goal_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998402]
        foreach _wb [write_i32_le [dict get $r servo_count]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_motor_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r goal_tick_pos]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r profile_vel_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r goal_current_ma]] { lappend out $_wb }
        return $out
    }
    proc dynamixel_sync_goal_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998402} { return {} }
        set r [dict create servo_count [read_i32_le $b 4] target_motor_id [read_i32_le $b 8] goal_tick_pos [read_i32_le $b 12] profile_vel_ticks [read_i32_le $b 16] goal_current_ma [read_i32_le $b 20]]
        if {[dynamixel_sync_goal_cmd_validate $r]} { return $r }; return {}
    }
    proc dynamixel_register_io_cmd_sample {} { return [dict create reg_addr 116 reg_width_bytes 4 reg_val 2048 tb3_sound_id 1 led_status_bit 1] }
    proc dynamixel_register_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r reg_addr] || ![is_int_in [dict get $r reg_addr] 0 650]} { return 0 }
        if {![dict exists $r reg_width_bytes] || ![is_int_in [dict get $r reg_width_bytes] 1 4]} { return 0 }
        if {![dict exists $r reg_val] || ![is_int_in [dict get $r reg_val] -1000000 1000000]} { return 0 }
        if {![dict exists $r tb3_sound_id] || ![is_int_in [dict get $r tb3_sound_id] 0 6]} { return 0 }
        if {![dict exists $r led_status_bit] || ![is_int_in [dict get $r led_status_bit] 0 1]} { return 0 }
        return 1
    }
    proc dynamixel_register_io_cmd_encode {r} {
        if {![dynamixel_register_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464998403]
        foreach _wb [write_i32_le [dict get $r reg_addr]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r reg_width_bytes]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r reg_val]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tb3_sound_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r led_status_bit]] { lappend out $_wb }
        return $out
    }
    proc dynamixel_register_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998403} { return {} }
        set r [dict create reg_addr [read_i32_le $b 4] reg_width_bytes [read_i32_le $b 8] reg_val [read_i32_le $b 12] tb3_sound_id [read_i32_le $b 16] led_status_bit [read_i32_le $b 20]]
        if {[dynamixel_register_io_cmd_validate $r]} { return $r }; return {}
    }
    proc dynamixel_bus_telemetry_sample {} { return [dict create bumper_state_mask 0 batt_voltage_mv 11800 left_enc_ticks 4096 right_enc_ticks 4100 hw_err_status 0] }
    proc dynamixel_bus_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r bumper_state_mask] || ![is_int_in [dict get $r bumper_state_mask] 0 15]} { return 0 }
        if {![dict exists $r batt_voltage_mv] || ![is_int_in [dict get $r batt_voltage_mv] 9500 13200]} { return 0 }
        if {![dict exists $r left_enc_ticks] || ![is_int_in [dict get $r left_enc_ticks] -10000000 10000000]} { return 0 }
        if {![dict exists $r right_enc_ticks] || ![is_int_in [dict get $r right_enc_ticks] -10000000 10000000]} { return 0 }
        if {![dict exists $r hw_err_status] || ![is_int_in [dict get $r hw_err_status] 0 255]} { return 0 }
        return 1
    }
    proc dynamixel_bus_telemetry_encode {r} {
        if {![dynamixel_bus_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464998404]
        foreach _wb [write_i32_le [dict get $r bumper_state_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r batt_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r left_enc_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r right_enc_ticks]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r hw_err_status]] { lappend out $_wb }
        return $out
    }
    proc dynamixel_bus_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464998404} { return {} }
        set r [dict create bumper_state_mask [read_i32_le $b 4] batt_voltage_mv [read_i32_le $b 8] left_enc_ticks [read_i32_le $b 12] right_enc_ticks [read_i32_le $b 16] hw_err_status [read_i32_le $b 20]]
        if {[dynamixel_bus_telemetry_validate $r]} { return $r }; return {}
    }
    variable _dynamixel_torque_mode_client_seq 1
    proc dynamixel_torque_mode_client_set_operating_mode_and_torque {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dynamixel_torque_mode_client_seq
        set wire [dynamixel_operating_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dynamixel_torque_mode_client_seq; incr _dynamixel_torque_mode_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dynamixel_sync_write_client_seq 1
    proc dynamixel_sync_write_client_group_sync_write_goal_positions {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dynamixel_sync_write_client_seq
        set wire [dynamixel_sync_goal_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dynamixel_sync_write_client_seq; incr _dynamixel_sync_write_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dynamixel_control_table_client_seq 1
    proc dynamixel_control_table_client_write_control_table_register {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dynamixel_control_table_client_seq
        set wire [dynamixel_register_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dynamixel_control_table_client_seq; incr _dynamixel_control_table_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _dynamixel_bus_telemetry_client_seq 1
    proc dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _dynamixel_bus_telemetry_client_seq
        set wire [dynamixel_bus_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_dynamixel_bus_telemetry_client_seq; incr _dynamixel_bus_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 27
    variable mujoco_nv 26
    variable mujoco_nu 20
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError," \
    ]
    variable native_group_chunks [list \
        ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs," \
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
