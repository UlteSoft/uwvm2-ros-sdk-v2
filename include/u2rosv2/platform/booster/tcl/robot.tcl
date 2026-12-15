if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.booster.v1"
    variable default_version 0
    variable default_profile_id 1381128135
    variable has_profile 1
    variable has_rt 0
    variable profile_count 3
    variable wire_type_count 44
    variable official_record_count 44
    variable official_constant_count 22
    variable route_count 256
    variable route_sample_count 16
    variable feedback_route_count 77
    variable command_route_count 179
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list booster.version] \
        [list booster.profile] \
        [list booster.wire.decode] \
        [list booster.wire.encode] \
        [list booster.feedback.submit] \
        [list booster.feedback.take] \
        [list booster.command.submit] \
        [list booster.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 0 0 0 0 128 62 0 0 0 0 0 0 0 0 0 0 192 191 0 0 0 0 0 0 0 0 0 0 28 65 0 0 0 0]
    variable record_fields [list {rpy 0 1 8 4 0 {0 0 128 62}} {gyro 1 1 20 4 0 {0 0 192 191}} {acc 2 1 32 4 0 {0 0 28 65}}]
    array set profiles {
        PROFILE_DDS_0_1_0 2156572553 PROFILE_ROBOCUP_0_0_0 3719475107 PROFILE_ROS2_0_0_0 1381128135
    }
    array set wire_types {
        WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER 133884411 WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE 232456162 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489 WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG 921379441
        WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685 WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE 1212298560 WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO 1264000006 WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND 1328383740
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE 1403995258 WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 1505041768 WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG 1539807115 WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE 1566055396
        WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT 1571244019 WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD 1574650312 WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE 1590628540 WIRE_TYPE_SENSOR_MSGS_MSG_IMU 1719955074
        WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD 1741710169 WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG 1759816953 WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID 1794595277 WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE 1872740098
        WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS 1896550415 WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE 1912194301 WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY 1939916691 WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS 2035415419
        WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST 2356305858 WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST 2423911084 WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE 2430634955 WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG 2625770875
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST 2728878210 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE 2818941008 WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST 2949663358
        WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG 3202059037 WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE 3345205692 WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM 3398891788 WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD 3512663715
        WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE 3617021779 WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM 3634546013 WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE 3714408117
        WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED 3741478445 WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE 3785134926 WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE 3951959874 WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG 4207518768
    }
    variable official_records [list \
        "booster_interface/msg/BoosterApiReqMsg" \
        "booster_interface/msg/BoosterApiRespMsg" \
        "booster_interface/msg/ButtonEventMsg" \
        "booster_interface/msg/FallDownState" \
        "booster_interface/msg/HandActionStatus" \
        "booster_interface/msg/HandCommand" \
        "booster_interface/msg/HandDdsMsg" \
        "booster_interface/msg/HandParam" \
        "booster_interface/msg/ImuState" \
        "booster_interface/msg/LowCmd" \
        "booster_interface/msg/LowState" \
        "booster_interface/msg/MotorCmd" \
        "booster_interface/msg/MotorState" \
        "booster_interface/msg/Odometer" \
        "booster_interface/msg/ProneBodyControlStatus" \
        "booster_interface/msg/RawBytesMsg" \
        "booster_interface/msg/RemoteControllerState" \
        "booster_interface/msg/RobotReplayTrajID" \
        "booster_interface/msg/RobotStatesMsg" \
        "booster_interface/msg/Subtitle" \
        "booster_interface/srv/AgentService_Request" \
        "booster_interface/srv/AgentService_Response" \
        "booster_interface/srv/RpcService_Request" \
        "booster_interface/srv/RpcService_Response" \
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
        "sensor_msgs/msg/CameraInfo" \
        "sensor_msgs/msg/Image" \
        "sensor_msgs/msg/Imu" \
        "sensor_msgs/msg/JointState" \
        "sensor_msgs/msg/PointCloud2" \
        "sensor_msgs/msg/PointField" \
        "sensor_msgs/msg/RegionOfInterest" \
        "std_msgs/msg/Header" \
        "tf2_msgs/msg/TFMessage" \
    ]
    variable routes [list \
        "/ai_subtitle" \
        "/battery_state" \
        "/booster/audio/bluetooth_events" \
        "/booster/audio/errors" \
        "/booster/audio/events" \
        "/booster/audio/progress" \
        "/CameraApiTopic" \
        "/HandEyeCalibApiTopic" \
        "/HandEyeCalibApiTopic" \
        "/HandEyeCalibApiTopic" \
        "/LightControlApiTopic" \
        "/HandEyeCalibApiTopic" \
        "/HandEyeCalibApiTopic" \
        "/booster_rpc_service" \
        "/booster_rpc_service" \
        "/booster_rpc_service" \
    ]
    array set official_constants {
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK 1
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END 1
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD 0
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START 1
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN 0
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP 1
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK 0
        CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK 0
        CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN 2
        CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING 1
        CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP 3
        CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY 0
        CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL 0
        CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL 1
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 7
        CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 8
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 3
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 5
        CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 1
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 4
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 6
        CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 2
    }
    array set rt_operations {
    }
    array set route_roles {
        "/ai_subtitle" feedback
        "/battery_state" feedback
        "/booster/audio/bluetooth_events" feedback
        "/booster/audio/errors" feedback
        "/booster/audio/events" feedback
        "/booster/audio/progress" feedback
        "/CameraApiTopic" command
        "/HandEyeCalibApiTopic" command
        "/LightControlApiTopic" command
        "/booster_rpc_service" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "booster.command.result" $cap $mem $req]] }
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
    variable domain_dof 23
    variable domain_control_hz 500
    variable domain_records [list BoosterLocoModeCmd BoosterLowMotorCmd BoosterHeadHandAuxCmd BoosterDiagTelemetry]
    variable domain_subsystems [list BoosterLocoModeClient BoosterLowMotorClient BoosterHeadHandAuxClient BoosterDiagTelemetryClient]
    array set domain_enums {
        BOOSTER_MODE_DAMPING 0
        BOOSTER_MODE_PREPARE 1
        BOOSTER_MODE_WALKING 2
        BOOSTER_MODE_CUSTOM 3
        BOOSTER_HAND_LEFT 0
        BOOSTER_HAND_RIGHT 1
        BOOSTER_LED_READY 2
        BOOSTER_SUBTITLE_EN 1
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
    proc booster_loco_mode_cmd_sample {} { return [dict create loco_mode_code 2 prepare_height_mm 680 gait_enable_bit 1 recover_trigger_bit 0 api_token_id 2001] }
    proc booster_loco_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r loco_mode_code] || ![is_int_in [dict get $r loco_mode_code] 0 5]} { return 0 }
        if {![dict exists $r prepare_height_mm] || ![is_int_in [dict get $r prepare_height_mm] 200 900]} { return 0 }
        if {![dict exists $r gait_enable_bit] || ![is_int_in [dict get $r gait_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r recover_trigger_bit] || ![is_int_in [dict get $r recover_trigger_bit] 0 1]} { return 0 }
        if {![dict exists $r api_token_id] || ![is_int_in [dict get $r api_token_id] 1000 9999]} { return 0 }
        return 1
    }
    proc booster_loco_mode_cmd_encode {r} {
        if {![booster_loco_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992769]
        foreach _wb [write_i32_le [dict get $r loco_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r prepare_height_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gait_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r recover_trigger_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r api_token_id]] { lappend out $_wb }
        return $out
    }
    proc booster_loco_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992769} { return {} }
        set r [dict create loco_mode_code [read_i32_le $b 4] prepare_height_mm [read_i32_le $b 8] gait_enable_bit [read_i32_le $b 12] recover_trigger_bit [read_i32_le $b 16] api_token_id [read_i32_le $b 20]]
        if {[booster_loco_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc booster_low_motor_cmd_sample {} { return [dict create motor_slot_idx 4 pos_q_mrad 350 vel_dq_mrad_s 900 kp_gain_milli 45000 kd_gain_milli 2500] }
    proc booster_low_motor_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r motor_slot_idx] || ![is_int_in [dict get $r motor_slot_idx] 0 22]} { return 0 }
        if {![dict exists $r pos_q_mrad] || ![is_int_in [dict get $r pos_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r vel_dq_mrad_s] || ![is_int_in [dict get $r vel_dq_mrad_s] -8000 8000]} { return 0 }
        if {![dict exists $r kp_gain_milli] || ![is_int_in [dict get $r kp_gain_milli] 0 500000]} { return 0 }
        if {![dict exists $r kd_gain_milli] || ![is_int_in [dict get $r kd_gain_milli] 0 50000]} { return 0 }
        return 1
    }
    proc booster_low_motor_cmd_encode {r} {
        if {![booster_low_motor_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992770]
        foreach _wb [write_i32_le [dict get $r motor_slot_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vel_dq_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r kp_gain_milli]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r kd_gain_milli]] { lappend out $_wb }
        return $out
    }
    proc booster_low_motor_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992770} { return {} }
        set r [dict create motor_slot_idx [read_i32_le $b 4] pos_q_mrad [read_i32_le $b 8] vel_dq_mrad_s [read_i32_le $b 12] kp_gain_milli [read_i32_le $b 16] kd_gain_milli [read_i32_le $b 20]]
        if {[booster_low_motor_cmd_validate $r]} { return $r }; return {}
    }
    proc booster_head_hand_aux_cmd_sample {} { return [dict create hand_side_code 0 head_pitch_mrad 150 head_yaw_mrad -100 hand_close_permille 500 led_pattern_code 2] }
    proc booster_head_hand_aux_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r hand_side_code] || ![is_int_in [dict get $r hand_side_code] 0 1]} { return 0 }
        if {![dict exists $r head_pitch_mrad] || ![is_int_in [dict get $r head_pitch_mrad] -600 600]} { return 0 }
        if {![dict exists $r head_yaw_mrad] || ![is_int_in [dict get $r head_yaw_mrad] -1200 1200]} { return 0 }
        if {![dict exists $r hand_close_permille] || ![is_int_in [dict get $r hand_close_permille] 0 1000]} { return 0 }
        if {![dict exists $r led_pattern_code] || ![is_int_in [dict get $r led_pattern_code] 0 7]} { return 0 }
        return 1
    }
    proc booster_head_hand_aux_cmd_encode {r} {
        if {![booster_head_hand_aux_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464992771]
        foreach _wb [write_i32_le [dict get $r hand_side_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_pitch_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r head_yaw_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r hand_close_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r led_pattern_code]] { lappend out $_wb }
        return $out
    }
    proc booster_head_hand_aux_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992771} { return {} }
        set r [dict create hand_side_code [read_i32_le $b 4] head_pitch_mrad [read_i32_le $b 8] head_yaw_mrad [read_i32_le $b 12] hand_close_permille [read_i32_le $b 16] led_pattern_code [read_i32_le $b 20]]
        if {[booster_head_hand_aux_cmd_validate $r]} { return $r }; return {}
    }
    proc booster_diag_telemetry_sample {} { return [dict create loco_mode_code 2 imu_pitch_mrad 12 body_vx_mm_s 800 batt_soc_pct 89 temp_max_mc 41200] }
    proc booster_diag_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r loco_mode_code] || ![is_int_in [dict get $r loco_mode_code] 0 5]} { return 0 }
        if {![dict exists $r imu_pitch_mrad] || ![is_int_in [dict get $r imu_pitch_mrad] -1570 1570]} { return 0 }
        if {![dict exists $r body_vx_mm_s] || ![is_int_in [dict get $r body_vx_mm_s] -2000 2500]} { return 0 }
        if {![dict exists $r batt_soc_pct] || ![is_int_in [dict get $r batt_soc_pct] 0 100]} { return 0 }
        if {![dict exists $r temp_max_mc] || ![is_int_in [dict get $r temp_max_mc] -10000 95000]} { return 0 }
        return 1
    }
    proc booster_diag_telemetry_encode {r} {
        if {![booster_diag_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464992772]
        foreach _wb [write_i32_le [dict get $r loco_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r imu_pitch_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r body_vx_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r batt_soc_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r temp_max_mc]] { lappend out $_wb }
        return $out
    }
    proc booster_diag_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464992772} { return {} }
        set r [dict create loco_mode_code [read_i32_le $b 4] imu_pitch_mrad [read_i32_le $b 8] body_vx_mm_s [read_i32_le $b 12] batt_soc_pct [read_i32_le $b 16] temp_max_mc [read_i32_le $b 20]]
        if {[booster_diag_telemetry_validate $r]} { return $r }; return {}
    }
    variable _booster_loco_mode_client_seq 1
    proc booster_loco_mode_client_change_locomotion_mode {cmd {cap 0} {mem 0} {transport {}}} {
        variable _booster_loco_mode_client_seq
        set wire [booster_loco_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_booster_loco_mode_client_seq; incr _booster_loco_mode_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _booster_low_motor_client_seq 1
    proc booster_low_motor_client_publish_low_level_motor_cmd {cmd {cap 0} {mem 0} {transport {}}} {
        variable _booster_low_motor_client_seq
        set wire [booster_low_motor_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_booster_low_motor_client_seq; incr _booster_low_motor_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _booster_head_hand_aux_client_seq 1
    proc booster_head_hand_aux_client_rotate_head_and_control_hand {cmd {cap 0} {mem 0} {transport {}}} {
        variable _booster_head_hand_aux_client_seq
        set wire [booster_head_hand_aux_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_booster_head_hand_aux_client_seq; incr _booster_head_hand_aux_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _booster_diag_telemetry_client_seq 1
    proc booster_diag_telemetry_client_decode_imu_and_motor_diag {cmd {cap 0} {mem 0} {transport {}}} {
        variable _booster_diag_telemetry_client_seq
        set wire [booster_diag_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_booster_diag_telemetry_client_seq; incr _booster_diag_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 30
    variable mujoco_nv 29
    variable mujoco_nu 23
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle," \
    ]
    variable native_group_chunks [list \
        ",booster_interface,booster_robotics_sdk," \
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
