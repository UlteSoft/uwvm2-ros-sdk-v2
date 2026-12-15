if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.deep_robotics.v1"
    variable default_version 65792
    variable default_profile_id 247606524
    variable has_profile 1
    variable has_rt 0
    variable profile_count 21
    variable wire_type_count 44
    variable official_record_count 44
    variable official_constant_count 14
    variable route_count 435
    variable route_sample_count 16
    variable feedback_route_count 197
    variable command_route_count 238
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list deep_robotics.version] \
        [list deep_robotics.profile] \
        [list deep_robotics.wire.decode] \
        [list deep_robotics.wire.encode] \
        [list deep_robotics.feedback.submit] \
        [list deep_robotics.feedback.take] \
        [list deep_robotics.command.submit] \
        [list deep_robotics.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 0 0 128 62 0 0 0 0 0 0 64 191 0 0 0 0 0 0 0 0 0 0 192 63 0 0 0 0 0 0 0 0 0 0 24 65]
    variable record_fields [list {roll 0 0 4 4 0 {0 0 128 62}} {yaw 2 0 12 4 0 {0 0 64 191}} {omega_z 5 0 24 4 0 {0 0 192 63}} {acc_z 8 0 36 4 0 {0 0 24 65}}]
    array set profiles {
        PROFILE_DR02_MONITOR_1_0_0 1560655757 PROFILE_DR02_PRO_SIM_1_2_0 4030549708 PROFILE_DR02_PRO_1_4_0 2278995488 PROFILE_DR02_STD_SIM_1_2_0 4005795130
        PROFILE_DR02_STD_1_3_0 2332643467 PROFILE_DRDDS_1_1_0 247606524 PROFILE_LITE3_TRANSFER_0_0_0 3410881450 PROFILE_LITE3_UDP_0_1_0 2832499959
        PROFILE_LITE3_1_3_0 3602970516 PROFILE_M20_MONITOR_1_0_0 2963382702 PROFILE_M20_PRO_1_4_1 2960084068 PROFILE_M20_1_4_1 1139889934
        PROFILE_M20S_MONITOR_1_0_0 3213968151 PROFILE_M20S_1_4_1 13283751 PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 749285645 PROFILE_S10_MONITOR_1_0_0 3586260183
        PROFILE_S10_PIPER_1_0_0 1476170863 PROFILE_S10_1_4_1 422194407 PROFILE_X30_MONITOR_3_0_26 4011931858 PROFILE_X30_ROS1_4_0_0 3741754872
        PROFILE_X30_UDP_2_2_90 83968907
    }
    array set wire_types {
        WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD 6503542 WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE 88451506 WIRE_TYPE_DRDDS_MSG_NAVSAT 320355540 WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 330273489
        WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE 455343043 WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT 500446598 WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE 898730677 WIRE_TYPE_STD_MSGS_MSG_HEADER 1051438685
        WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY 1169682312 WIRE_TYPE_STD_MSGS_MSG_STRING 1195749121 WIRE_TYPE_SENSOR_MSGS_MSG_IMU 1719955074 WIRE_TYPE_DRDDS_MSG_IMUDATA 1833565664
        WIRE_TYPE_DRDDS_MSG_MOTIONINFO 2075917733 WIRE_TYPE_DRDDS_MSG_GAITVALUE 2079150903 WIRE_TYPE_DRDDS_MSG_STDMSGINT32 2207489839 WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE 2261145161
        WIRE_TYPE_DRDDS_MSG_JOINTSCMD 2305776406 WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE 2431855057 WIRE_TYPE_DRDDS_MSG_JOINTS 2447685958 WIRE_TYPE_DRDDS_MSG_STEERVALUE 2508219293
        WIRE_TYPE_DRDDS_MSG_JOINTDATACMD 2528055727 WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME 2749373673 WIRE_TYPE_DRDDS_MSG_JOINTSDATA 2828764262 WIRE_TYPE_DRDDS_MSG_STEER 2889427812
        WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 2891988608 WIRE_TYPE_DRDDS_MSG_BATTERYDATA 2960186268 WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE 2985065866 WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE 3040727479
        WIRE_TYPE_DRDDS_MSG_NAVSATVALUE 3047259309 WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE 3090543092 WIRE_TYPE_DRDDS_MSG_JOINTDATA 3199845825 WIRE_TYPE_DRDDS_MSG_STDSTATUS 3224625190
        WIRE_TYPE_DRDDS_MSG_JOINTVALUE 3412194622 WIRE_TYPE_DRDDS_MSG_NAVCMD 3535129880 WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION 3542516987 WIRE_TYPE_DRDDS_MSG_FAULTEVENT 3551257139
        WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE 3644397911 WIRE_TYPE_DRDDS_MSG_GAIT 3723199382 WIRE_TYPE_DRDDS_MSG_METATYPE 3852858626 WIRE_TYPE_DRDDS_MSG_MOTIONSTATE 3862930198
        WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST 3865500445 WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE 3920556359 WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE 4030343271 WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST 4082438254
    }
    variable official_records [list \
        "builtin_interfaces/msg/Time" \
        "drdds/msg/BatteryData" \
        "drdds/msg/BatteryDataValue" \
        "drdds/msg/FaultEvent" \
        "drdds/msg/FaultEventArray" \
        "drdds/msg/Gait" \
        "drdds/msg/GaitValue" \
        "drdds/msg/ImuData" \
        "drdds/msg/ImuDataValue" \
        "drdds/msg/JointCmdValue" \
        "drdds/msg/JointData" \
        "drdds/msg/JointDataCmd" \
        "drdds/msg/JointValue" \
        "drdds/msg/Joints" \
        "drdds/msg/JointsCmd" \
        "drdds/msg/JointsData" \
        "drdds/msg/JointsDataCmd" \
        "drdds/msg/JointsDataCmdValue" \
        "drdds/msg/JointsDataValue" \
        "drdds/msg/LedStatusLight" \
        "drdds/msg/LedStatusLightValue" \
        "drdds/msg/MetaType" \
        "drdds/msg/MotionInfo" \
        "drdds/msg/MotionInfoValue" \
        "drdds/msg/MotionState" \
        "drdds/msg/MotionStateValue" \
        "drdds/msg/NavCmd" \
        "drdds/msg/NavCmdValue" \
        "drdds/msg/NavSat" \
        "drdds/msg/NavSatValue" \
        "drdds/msg/StdMsgFloat32" \
        "drdds/msg/StdMsgInt32" \
        "drdds/msg/StdStatus" \
        "drdds/msg/Steer" \
        "drdds/msg/SteerValue" \
        "drdds/srv/StdSrvInt32_Request" \
        "drdds/srv/StdSrvInt32_Response" \
        "drdds/srv/StdSrvString_Request" \
        "drdds/srv/StdSrvString_Response" \
        "geometry_msgs/msg/Quaternion" \
        "geometry_msgs/msg/Vector3" \
        "sensor_msgs/msg/Imu" \
        "std_msgs/msg/Header" \
        "std_msgs/msg/String" \
    ]
    variable routes [list \
        "/monitor/3145729/15728640" \
        "/monitor/3145730/15728640" \
        "/monitor/3145828/15728640" \
        "/monitor/3145855/15728640" \
        "/IMU_DATA_BASE" \
        "/IMU_DATA_HEAD" \
        "/monitor/3145730/4194305" \
        "/DEVELOPER_MODE" \
        "/site_bind/drdds/srv/StdSrvInt32" \
        "/DEVELOPER_MODE" \
        "/site_bind/drdds/srv/StdSrvInt32" \
        "/monitor/3145729/1048578" \
        "/monitor/3145729/2097154" \
        "/monitor/3145729/3145730" \
        "/monitor/3145730/4194306" \
        "/monitor/3145828/5" \
    ]
    array set official_constants {
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT 6
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL 5
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG 0
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG 7
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR 4
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO 1
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE 2
        CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN 3
        CONST_DRDDS_MSG_FAULTEVENT_TYPE_START 1
        CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP 2
        CONST_DRDDS_MSG_GAIT_GAIT_TROT 1
        CONST_DRDDS_MSG_GAIT_GAIT_PRONK 2
        CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND 1
        CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/monitor/3145729/15728640" feedback
        "/monitor/3145730/15728640" feedback
        "/monitor/3145828/15728640" feedback
        "/monitor/3145855/15728640" feedback
        "/IMU_DATA_BASE" feedback
        "/IMU_DATA_HEAD" feedback
        "/monitor/3145730/4194305" command
        "/DEVELOPER_MODE" command
        "/site_bind/drdds/srv/StdSrvInt32" command
        "/monitor/3145729/1048578" command
        "/monitor/3145729/2097154" command
        "/monitor/3145729/3145730" command
        "/monitor/3145730/4194306" command
        "/monitor/3145828/5" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "deep_robotics.command.result" $cap $mem $req]] }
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
    variable domain_dof 12
    variable domain_control_hz 1000
    variable domain_records [list DeepRoboticsGaitModeCmd DeepRoboticsJointTorqueCmd DeepRoboticsPayloadIoCmd DeepRoboticsStateTelemetry]
    variable domain_subsystems [list DeepRoboticsGaitModeClient DeepRoboticsJointTorqueClient DeepRoboticsPayloadIoClient DeepRoboticsStateTelemetryClient]
    array set domain_enums {
        DR_MODE_PASSIVE 0
        DR_MODE_STAND_UP 1
        DR_MODE_TROT 2
        DR_MODE_JOINT_RT 4
        DR_GAIT_NORMAL 0
        DR_GAIT_STAIRS 1
        DR_PAYLOAD_POWER_ON 1
        DR_IMU_NOMINAL 0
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
    proc deep_robotics_gait_mode_cmd_sample {} { return [dict create robot_mode_code 2 gait_type_code 1 body_height_mm 320 stand_enable_bit 1 watchdog_ms 100] }
    proc deep_robotics_gait_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_code] || ![is_int_in [dict get $r robot_mode_code] 0 6]} { return 0 }
        if {![dict exists $r gait_type_code] || ![is_int_in [dict get $r gait_type_code] 0 4]} { return 0 }
        if {![dict exists $r body_height_mm] || ![is_int_in [dict get $r body_height_mm] 180 480]} { return 0 }
        if {![dict exists $r stand_enable_bit] || ![is_int_in [dict get $r stand_enable_bit] 0 1]} { return 0 }
        if {![dict exists $r watchdog_ms] || ![is_int_in [dict get $r watchdog_ms] 10 2000]} { return 0 }
        return 1
    }
    proc deep_robotics_gait_mode_cmd_encode {r} {
        if {![deep_robotics_gait_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993537]
        foreach _wb [write_i32_le [dict get $r robot_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gait_type_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r body_height_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r stand_enable_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r watchdog_ms]] { lappend out $_wb }
        return $out
    }
    proc deep_robotics_gait_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993537} { return {} }
        set r [dict create robot_mode_code [read_i32_le $b 4] gait_type_code [read_i32_le $b 8] body_height_mm [read_i32_le $b 12] stand_enable_bit [read_i32_le $b 16] watchdog_ms [read_i32_le $b 20]]
        if {[deep_robotics_gait_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc deep_robotics_joint_torque_cmd_sample {} { return [dict create leg_index 0 joint_index 2 pos_q_mrad -780 vel_dq_mrad_s 1500 torque_ff_mnm 12000] }
    proc deep_robotics_joint_torque_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r leg_index] || ![is_int_in [dict get $r leg_index] 0 3]} { return 0 }
        if {![dict exists $r joint_index] || ![is_int_in [dict get $r joint_index] 0 11]} { return 0 }
        if {![dict exists $r pos_q_mrad] || ![is_int_in [dict get $r pos_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r vel_dq_mrad_s] || ![is_int_in [dict get $r vel_dq_mrad_s] -12000 12000]} { return 0 }
        if {![dict exists $r torque_ff_mnm] || ![is_int_in [dict get $r torque_ff_mnm] -80000 80000]} { return 0 }
        return 1
    }
    proc deep_robotics_joint_torque_cmd_encode {r} {
        if {![deep_robotics_joint_torque_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993538]
        foreach _wb [write_i32_le [dict get $r leg_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pos_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vel_dq_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r torque_ff_mnm]] { lappend out $_wb }
        return $out
    }
    proc deep_robotics_joint_torque_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993538} { return {} }
        set r [dict create leg_index [read_i32_le $b 4] joint_index [read_i32_le $b 8] pos_q_mrad [read_i32_le $b 12] vel_dq_mrad_s [read_i32_le $b 16] torque_ff_mnm [read_i32_le $b 20]]
        if {[deep_robotics_joint_torque_cmd_validate $r]} { return $r }; return {}
    }
    proc deep_robotics_payload_io_cmd_sample {} { return [dict create payload_rail_bit 1 lidar_power_bit 1 headlight_pct 75 gait_step_height_mm 90 aux_port_idx 1] }
    proc deep_robotics_payload_io_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r payload_rail_bit] || ![is_int_in [dict get $r payload_rail_bit] 0 1]} { return 0 }
        if {![dict exists $r lidar_power_bit] || ![is_int_in [dict get $r lidar_power_bit] 0 1]} { return 0 }
        if {![dict exists $r headlight_pct] || ![is_int_in [dict get $r headlight_pct] 0 100]} { return 0 }
        if {![dict exists $r gait_step_height_mm] || ![is_int_in [dict get $r gait_step_height_mm] 20 180]} { return 0 }
        if {![dict exists $r aux_port_idx] || ![is_int_in [dict get $r aux_port_idx] 0 7]} { return 0 }
        return 1
    }
    proc deep_robotics_payload_io_cmd_encode {r} {
        if {![deep_robotics_payload_io_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464993539]
        foreach _wb [write_i32_le [dict get $r payload_rail_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r lidar_power_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r headlight_pct]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gait_step_height_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r aux_port_idx]] { lappend out $_wb }
        return $out
    }
    proc deep_robotics_payload_io_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993539} { return {} }
        set r [dict create payload_rail_bit [read_i32_le $b 4] lidar_power_bit [read_i32_le $b 8] headlight_pct [read_i32_le $b 12] gait_step_height_mm [read_i32_le $b 16] aux_port_idx [read_i32_le $b 20]]
        if {[deep_robotics_payload_io_cmd_validate $r]} { return $r }; return {}
    }
    proc deep_robotics_state_telemetry_sample {} { return [dict create robot_mode_code 2 imu_roll_mrad 8 foot_contact_mask 10 batt_voltage_mv 49500 joint_temp_mc 43000] }
    proc deep_robotics_state_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_code] || ![is_int_in [dict get $r robot_mode_code] 0 6]} { return 0 }
        if {![dict exists $r imu_roll_mrad] || ![is_int_in [dict get $r imu_roll_mrad] -1570 1570]} { return 0 }
        if {![dict exists $r foot_contact_mask] || ![is_int_in [dict get $r foot_contact_mask] 0 15]} { return 0 }
        if {![dict exists $r batt_voltage_mv] || ![is_int_in [dict get $r batt_voltage_mv] 36000 58800]} { return 0 }
        if {![dict exists $r joint_temp_mc] || ![is_int_in [dict get $r joint_temp_mc] -10000 95000]} { return 0 }
        return 1
    }
    proc deep_robotics_state_telemetry_encode {r} {
        if {![deep_robotics_state_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464993540]
        foreach _wb [write_i32_le [dict get $r robot_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r imu_roll_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r foot_contact_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r batt_voltage_mv]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_temp_mc]] { lappend out $_wb }
        return $out
    }
    proc deep_robotics_state_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464993540} { return {} }
        set r [dict create robot_mode_code [read_i32_le $b 4] imu_roll_mrad [read_i32_le $b 8] foot_contact_mask [read_i32_le $b 12] batt_voltage_mv [read_i32_le $b 16] joint_temp_mc [read_i32_le $b 20]]
        if {[deep_robotics_state_telemetry_validate $r]} { return $r }; return {}
    }
    variable _deep_robotics_gait_mode_client_seq 1
    proc deep_robotics_gait_mode_client_set_locomotion_gait {cmd {cap 0} {mem 0} {transport {}}} {
        variable _deep_robotics_gait_mode_client_seq
        set wire [deep_robotics_gait_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_deep_robotics_gait_mode_client_seq; incr _deep_robotics_gait_mode_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _deep_robotics_joint_torque_client_seq 1
    proc deep_robotics_joint_torque_client_send_leg_joint_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _deep_robotics_joint_torque_client_seq
        set wire [deep_robotics_joint_torque_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_deep_robotics_joint_torque_client_seq; incr _deep_robotics_joint_torque_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _deep_robotics_payload_io_client_seq 1
    proc deep_robotics_payload_io_client_configure_payload_rails {cmd {cap 0} {mem 0} {transport {}}} {
        variable _deep_robotics_payload_io_client_seq
        set wire [deep_robotics_payload_io_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_deep_robotics_payload_io_client_seq; incr _deep_robotics_payload_io_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _deep_robotics_state_telemetry_client_seq 1
    proc deep_robotics_state_telemetry_client_decode_imu_and_contact {cmd {cap 0} {mem 0} {transport {}}} {
        variable _deep_robotics_state_telemetry_client_seq
        set wire [deep_robotics_state_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_deep_robotics_state_telemetry_client_seq; incr _deep_robotics_state_telemetry_client_seq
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
        ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents," \
    ]
    variable native_group_chunks [list \
        ",drdds,dr_sdk," \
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
