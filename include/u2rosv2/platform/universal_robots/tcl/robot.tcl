if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.universal_robots.v1"
    variable default_version 459520
    variable default_profile_id 3501097133
    variable has_profile 1
    variable has_rt 0
    variable profile_count 1
    variable wire_type_count 3
    variable official_record_count 96
    variable official_constant_count 114
    variable route_count 3
    variable route_sample_count 3
    variable feedback_route_count 1
    variable command_route_count 2
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list universal_robots.version] \
        [list universal_robots.profile] \
        [list universal_robots.wire.decode] \
        [list universal_robots.wire.encode] \
        [list universal_robots.feedback.submit] \
        [list universal_robots.feedback.take] \
        [list universal_robots.command.submit] \
        [list universal_robots.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 3]
    variable record_fields [list {status 0 0 4 1 0 {3}}]
    array set profiles {
        PROFILE_UR_ROS2_7_3_0 3501097133
    }
    array set wire_types {
        WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS 1 WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE 2 WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE 3
    }
    variable official_records [list \
        "ur_dashboard_msgs/msg/OperationalMode" \
        "ur_dashboard_msgs/msg/ProgramInformation" \
        "ur_dashboard_msgs/msg/ProgramState" \
        "ur_dashboard_msgs/msg/RobotMode" \
        "ur_dashboard_msgs/msg/SafetyMode" \
        "ur_dashboard_msgs/msg/SafetyStatus" \
        "ur_dashboard_msgs/msg/UserRole" \
        "ur_dashboard_msgs/msg/VersionInformation" \
        "ur_dashboard_msgs/srv/AddToLog_Request" \
        "ur_dashboard_msgs/srv/AddToLog_Response" \
        "ur_dashboard_msgs/srv/DownloadProgram_Request" \
        "ur_dashboard_msgs/srv/DownloadProgram_Response" \
        "ur_dashboard_msgs/srv/DownloadSupportFile_Request" \
        "ur_dashboard_msgs/srv/DownloadSupportFile_Response" \
        "ur_dashboard_msgs/srv/GenerateFlightReport_Request" \
        "ur_dashboard_msgs/srv/GenerateFlightReport_Response" \
        "ur_dashboard_msgs/srv/GenerateSupportFile_Request" \
        "ur_dashboard_msgs/srv/GenerateSupportFile_Response" \
        "ur_dashboard_msgs/srv/GetLoadedProgram_Request" \
        "ur_dashboard_msgs/srv/GetLoadedProgram_Response" \
        "ur_dashboard_msgs/srv/GetOperationalMode_Request" \
        "ur_dashboard_msgs/srv/GetOperationalMode_Response" \
        "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request" \
        "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response" \
        "ur_dashboard_msgs/srv/GetProgramState_Request" \
        "ur_dashboard_msgs/srv/GetProgramState_Response" \
        "ur_dashboard_msgs/srv/GetPrograms_Request" \
        "ur_dashboard_msgs/srv/GetPrograms_Response" \
        "ur_dashboard_msgs/srv/GetRobotMode_Request" \
        "ur_dashboard_msgs/srv/GetRobotMode_Response" \
        "ur_dashboard_msgs/srv/GetRobotModel_Request" \
        "ur_dashboard_msgs/srv/GetRobotModel_Response" \
        "ur_dashboard_msgs/srv/GetSafetyMode_Request" \
        "ur_dashboard_msgs/srv/GetSafetyMode_Response" \
        "ur_dashboard_msgs/srv/GetSafetyStatus_Request" \
        "ur_dashboard_msgs/srv/GetSafetyStatus_Response" \
        "ur_dashboard_msgs/srv/GetSerialNumber_Request" \
        "ur_dashboard_msgs/srv/GetSerialNumber_Response" \
        "ur_dashboard_msgs/srv/GetUserRole_Request" \
        "ur_dashboard_msgs/srv/GetUserRole_Response" \
        "ur_dashboard_msgs/srv/IsInRemoteControl_Request" \
        "ur_dashboard_msgs/srv/IsInRemoteControl_Response" \
        "ur_dashboard_msgs/srv/IsProgramRunning_Request" \
        "ur_dashboard_msgs/srv/IsProgramRunning_Response" \
        "ur_dashboard_msgs/srv/IsProgramSaved_Request" \
        "ur_dashboard_msgs/srv/IsProgramSaved_Response" \
        "ur_dashboard_msgs/srv/Load_Request" \
        "ur_dashboard_msgs/srv/Load_Response" \
        "ur_dashboard_msgs/srv/Popup_Request" \
        "ur_dashboard_msgs/srv/Popup_Response" \
        "ur_dashboard_msgs/srv/RawRequest_Request" \
        "ur_dashboard_msgs/srv/RawRequest_Response" \
        "ur_dashboard_msgs/srv/SetOperationalMode_Request" \
        "ur_dashboard_msgs/srv/SetOperationalMode_Response" \
        "ur_dashboard_msgs/srv/SetUserRole_Request" \
        "ur_dashboard_msgs/srv/SetUserRole_Response" \
        "ur_dashboard_msgs/srv/UploadProgram_Request" \
        "ur_dashboard_msgs/srv/UploadProgram_Response" \
        "ur_dashboard_msgs/action/SetMode_Goal" \
        "ur_dashboard_msgs/action/SetMode_Result" \
        "ur_dashboard_msgs/action/SetMode_Feedback" \
        "ur_msgs/msg/Analog" \
        "ur_msgs/msg/Digital" \
        "ur_msgs/msg/FrictionModelParameters" \
        "ur_msgs/msg/IOStates" \
        "ur_msgs/msg/MasterboardDataMsg" \
        "ur_msgs/msg/RobotModeDataMsg" \
        "ur_msgs/msg/RobotStateRTMsg" \
        "ur_msgs/msg/ToolDataMsg" \
        "ur_msgs/msg/ToolDataT1Msg" \
        "ur_msgs/msg/ToolDataT2Msg" \
        "ur_msgs/srv/GetRobotSoftwareVersion_Request" \
        "ur_msgs/srv/GetRobotSoftwareVersion_Response" \
        "ur_msgs/srv/SetAnalogOutput_Request" \
        "ur_msgs/srv/SetAnalogOutput_Response" \
        "ur_msgs/srv/SetForceMode_Request" \
        "ur_msgs/srv/SetForceMode_Response" \
        "ur_msgs/srv/SetFrictionModelParameters_Request" \
        "ur_msgs/srv/SetFrictionModelParameters_Response" \
        "ur_msgs/srv/SetGravity_Request" \
        "ur_msgs/srv/SetGravity_Response" \
        "ur_msgs/srv/SetIO_Request" \
        "ur_msgs/srv/SetIO_Response" \
        "ur_msgs/srv/SetPayload_Request" \
        "ur_msgs/srv/SetPayload_Response" \
        "ur_msgs/srv/SetSpeedSliderFraction_Request" \
        "ur_msgs/srv/SetSpeedSliderFraction_Response" \
        "ur_msgs/action/FollowJointTrajectoryUntil_Goal" \
        "ur_msgs/action/FollowJointTrajectoryUntil_Result" \
        "ur_msgs/action/FollowJointTrajectoryUntil_Feedback" \
        "ur_msgs/action/SendScript_Goal" \
        "ur_msgs/action/SendScript_Result" \
        "ur_msgs/action/SendScript_Feedback" \
        "ur_msgs/action/ToolContact_Goal" \
        "ur_msgs/action/ToolContact_Result" \
        "ur_msgs/action/ToolContact_Feedback" \
    ]
    variable routes [list \
        "/universal_robots/read" \
        "/universal_robots/call" \
        "/universal_robots/publish" \
    ]
    array set official_constants {
        CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL "MANUAL"
        CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC "AUTOMATIC"
        CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT "DRAFT"
        CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL "FINAL"
        CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED "STOPPED"
        CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING "PLAYING"
        CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED "PAUSED"
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER -1
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED 0
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY 1
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING 2
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF 3
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON 4
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE 5
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE 6
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING 7
        CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE 8
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL 1
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED 2
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP 3
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY 4
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP 5
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP 6
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP 7
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION 8
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT 9
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID 10
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE 11
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP 12
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP 13
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL 1
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED 2
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP 3
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY 4
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP 5
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP 6
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP 7
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION 8
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT 9
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID 10
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE 11
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP 12
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP 13
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP 14
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP 15
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP 16
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS 17
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP 18
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP 19
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP 20
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP 22
        CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP 23
        CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER "PROGRAMMER"
        CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR "OPERATOR"
        CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE "NONE"
        CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED "LOCKED"
        CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED "RESTRICTED"
        CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER "controller"
        CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE "software"
        CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM "system"
        CONST_UR_MSGS_MSG_ANALOG_CURRENT 0
        CONST_UR_MSGS_MSG_ANALOG_VOLTAGE 1
        CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT 0
        CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE 1
        CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE 249
        CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE 253
        CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE 255
        CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN 1
        CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM 2
        CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y 3
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 0
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 1
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 0
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 1
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 2
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 3
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 4
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 5
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 6
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 7
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 8
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 9
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 10
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 11
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 12
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 13
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 14
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 15
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 16
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 17
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 18
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 19
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 20
        CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 21
        CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT 1
        CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG 2
        CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT 3
        CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE 4
        CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 5
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF 0
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON 1
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V 0
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V 12
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V 24
        CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V 48
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT 0
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL 0
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL -1
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS -2
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP -3
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED -4
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED -5
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED 0
        CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED 1
    }
    array set rt_operations {
    }
    array set route_roles {
        "/universal_robots/read" feedback
        "/universal_robots/call" command
        "/universal_robots/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "universal_robots.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 500
    variable domain_records [list UrDashboardModeCmd UrRtdeServoJCmd UrToolIoPayloadCmd UrRtdeReceiveTelemetry]
    variable domain_subsystems [list UrDashboardClient UrRtdeControlClient UrToolIoClient UrRtdeReceiveClient]
    array set domain_enums {
        UR_MODE_POWER_OFF 3
        UR_MODE_IDLE 5
        UR_MODE_RUNNING 7
        UR_SAFETY_NORMAL 1
        UR_SAFETY_PROTECTIVE_STOP 3
        UR_PROG_STOPPED 0
        UR_PROG_PLAYING 1
        UR_TOOL_VOLTAGE_24V 24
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
    proc ur_dashboard_mode_cmd_sample {} { return [dict create dashboard_op_code 1 robot_mode_target 7 safety_reset_bit 1 program_slot_id 12 speed_slider_pct 80] }
    proc ur_dashboard_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r dashboard_op_code] || ![is_int_in [dict get $r dashboard_op_code] 0 8]} { return 0 }
        if {![dict exists $r robot_mode_target] || ![is_int_in [dict get $r robot_mode_target] 0 8]} { return 0 }
        if {![dict exists $r safety_reset_bit] || ![is_int_in [dict get $r safety_reset_bit] 0 1]} { return 0 }
        if {![dict exists $r program_slot_id] || ![is_int_in [dict get $r program_slot_id] 0 1024]} { return 0 }
        if {![dict exists $r speed_slider_pct] || ![is_int_in [dict get $r speed_slider_pct] 1 100]} { return 0 }
        return 1
    }
    proc ur_dashboard_mode_cmd_encode {r} {
        if {![ur_dashboard_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000449]
        foreach _wb [write_i32_le [dict get $r dashboard_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r robot_mode_target]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_reset_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r program_slot_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_slider_pct]] { lappend out $_wb }
        return $out
    }
    proc ur_dashboard_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000449} { return {} }
        set r [dict create dashboard_op_code [read_i32_le $b 4] robot_mode_target [read_i32_le $b 8] safety_reset_bit [read_i32_le $b 12] program_slot_id [read_i32_le $b 16] speed_slider_pct [read_i32_le $b 20]]
        if {[ur_dashboard_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc ur_rtde_servo_j_cmd_sample {} { return [dict create axis_index 2 q_des_mrad 1570 dq_des_mrad_s 900 lookahead_ms 100 gain_p 300] }
    proc ur_rtde_servo_j_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r axis_index] || ![is_int_in [dict get $r axis_index] 0 5]} { return 0 }
        if {![dict exists $r q_des_mrad] || ![is_int_in [dict get $r q_des_mrad] -6283 6283]} { return 0 }
        if {![dict exists $r dq_des_mrad_s] || ![is_int_in [dict get $r dq_des_mrad_s] -3300 3300]} { return 0 }
        if {![dict exists $r lookahead_ms] || ![is_int_in [dict get $r lookahead_ms] 30 200]} { return 0 }
        if {![dict exists $r gain_p] || ![is_int_in [dict get $r gain_p] 100 2000]} { return 0 }
        return 1
    }
    proc ur_rtde_servo_j_cmd_encode {r} {
        if {![ur_rtde_servo_j_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000450]
        foreach _wb [write_i32_le [dict get $r axis_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r q_des_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dq_des_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r lookahead_ms]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r gain_p]] { lappend out $_wb }
        return $out
    }
    proc ur_rtde_servo_j_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000450} { return {} }
        set r [dict create axis_index [read_i32_le $b 4] q_des_mrad [read_i32_le $b 8] dq_des_mrad_s [read_i32_le $b 12] lookahead_ms [read_i32_le $b 16] gain_p [read_i32_le $b 20]]
        if {[ur_rtde_servo_j_cmd_validate $r]} { return $r }; return {}
    }
    proc ur_tool_io_payload_cmd_sample {} { return [dict create tool_voltage_v 24 dout_pin_idx 2 dout_level_bit 1 payload_mass_g 1250 aout_permille 500] }
    proc ur_tool_io_payload_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r tool_voltage_v] || ![is_int_in [dict get $r tool_voltage_v] 0 24]} { return 0 }
        if {![dict exists $r dout_pin_idx] || ![is_int_in [dict get $r dout_pin_idx] 0 17]} { return 0 }
        if {![dict exists $r dout_level_bit] || ![is_int_in [dict get $r dout_level_bit] 0 1]} { return 0 }
        if {![dict exists $r payload_mass_g] || ![is_int_in [dict get $r payload_mass_g] 0 20000]} { return 0 }
        if {![dict exists $r aout_permille] || ![is_int_in [dict get $r aout_permille] 0 1000]} { return 0 }
        return 1
    }
    proc ur_tool_io_payload_cmd_encode {r} {
        if {![ur_tool_io_payload_cmd_validate $r]} { return {} }
        set out [write_i32_le 1465000451]
        foreach _wb [write_i32_le [dict get $r tool_voltage_v]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dout_pin_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dout_level_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r payload_mass_g]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r aout_permille]] { lappend out $_wb }
        return $out
    }
    proc ur_tool_io_payload_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000451} { return {} }
        set r [dict create tool_voltage_v [read_i32_le $b 4] dout_pin_idx [read_i32_le $b 8] dout_level_bit [read_i32_le $b 12] payload_mass_g [read_i32_le $b 16] aout_permille [read_i32_le $b 20]]
        if {[ur_tool_io_payload_cmd_validate $r]} { return $r }; return {}
    }
    proc ur_rtde_receive_telemetry_sample {} { return [dict create robot_mode_code 7 safety_mode_code 1 program_running 1 actual_q_mrad 1569 speed_scaling_pct 80] }
    proc ur_rtde_receive_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r robot_mode_code] || ![is_int_in [dict get $r robot_mode_code] 0 8]} { return 0 }
        if {![dict exists $r safety_mode_code] || ![is_int_in [dict get $r safety_mode_code] 1 11]} { return 0 }
        if {![dict exists $r program_running] || ![is_int_in [dict get $r program_running] 0 1]} { return 0 }
        if {![dict exists $r actual_q_mrad] || ![is_int_in [dict get $r actual_q_mrad] -6283 6283]} { return 0 }
        if {![dict exists $r speed_scaling_pct] || ![is_int_in [dict get $r speed_scaling_pct] 0 100]} { return 0 }
        return 1
    }
    proc ur_rtde_receive_telemetry_encode {r} {
        if {![ur_rtde_receive_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1465000452]
        foreach _wb [write_i32_le [dict get $r robot_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r program_running]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r actual_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_scaling_pct]] { lappend out $_wb }
        return $out
    }
    proc ur_rtde_receive_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1465000452} { return {} }
        set r [dict create robot_mode_code [read_i32_le $b 4] safety_mode_code [read_i32_le $b 8] program_running [read_i32_le $b 12] actual_q_mrad [read_i32_le $b 16] speed_scaling_pct [read_i32_le $b 20]]
        if {[ur_rtde_receive_telemetry_validate $r]} { return $r }; return {}
    }
    variable _ur_dashboard_client_seq 1
    proc ur_dashboard_client_power_on_and_release_brakes {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ur_dashboard_client_seq
        set wire [ur_dashboard_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ur_dashboard_client_seq; incr _ur_dashboard_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ur_rtde_control_client_seq 1
    proc ur_rtde_control_client_send_rtde_servo_j {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ur_rtde_control_client_seq
        set wire [ur_rtde_servo_j_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ur_rtde_control_client_seq; incr _ur_rtde_control_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ur_tool_io_client_seq 1
    proc ur_tool_io_client_set_tool_voltage_and_payload {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ur_tool_io_client_seq
        set wire [ur_tool_io_payload_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ur_tool_io_client_seq; incr _ur_tool_io_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _ur_rtde_receive_client_seq 1
    proc ur_rtde_receive_client_read_rtde_and_safety_status {cmd {cap 0} {mem 0} {transport {}}} {
        variable _ur_rtde_receive_client_seq
        set wire [ur_rtde_receive_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_ur_rtde_receive_client_seq; incr _ur_rtde_receive_client_seq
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
        ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut," \
    ]
    variable native_group_chunks [list \
        ",ur_dashboard_msgs,ur_msgs," \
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
