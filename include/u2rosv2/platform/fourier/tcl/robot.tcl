if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.fourier.v1"
    variable default_version 262401
    variable default_profile_id 2370013281
    variable has_profile 1
    variable has_rt 0
    variable profile_count 107
    variable wire_type_count 45
    variable official_record_count 45
    variable official_constant_count 13
    variable route_count 7172
    variable route_sample_count 16
    variable feedback_route_count 229
    variable command_route_count 6943
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list fourier.version] \
        [list fourier.profile] \
        [list fourier.wire.decode] \
        [list fourier.wire.encode] \
        [list fourier.feedback.submit] \
        [list fourier.feedback.take] \
        [list fourier.command.submit] \
        [list fourier.command.result] \
    ]
    variable sample_frame [list 74 190 197 47 23 237 209 31 0 0 0 1 0 0 0 6 0 0 0 2 0 0 0 0 0 0 0 0 191 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 224 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 208 0 0 0 0 0 0 63 232 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
    variable record_fields [list {timestamp 0 0 8 8 1 {6 0 0 0 1 0 0 0}} {q 2 1 28 8 1 {0 0 0 0 0 0 192 191}} {q_dot 3 1 44 8 1 {0 0 0 0 0 0 224 63}} {lf_touch 7 0 132 8 1 {0 0 0 0 0 0 208 63}} {rf_touch 8 0 140 8 1 {0 0 0 0 0 0 232 63}}]
    array set profiles {
        PROFILE_AURORA_CLIENT_0_1_1 2892376631 PROFILE_AURORA_CLIENT_0_1_8 2741378060 PROFILE_AURORA_1_3_0 2011830247 PROFILE_AURORA_1_3_0_MAIN 2376261751
        PROFILE_AURORA_4_0_6 3978289731 PROFILE_AURORA_4_0_6_INTEGRATION 4240708892 PROFILE_AURORA_4_1_0 2353235662 PROFILE_AURORA_4_1_1 2370013281
        PROFILE_AURORA_4_1_1_PREMERGE 3803469215 PROFILE_DEXHAND_0_2_2 2943553531 PROFILE_DEXHAND_0_2_4 3044219245 PROFILE_DHX_0_0_2 1420821209
        PROFILE_DYNALINK_GR1_0_0_0 1436029982 PROFILE_DYNALINK_GR2_0_0_0 1218649427 PROFILE_DYNALINK_M4_0_0_0 1017925311 PROFILE_DYNALINK_N1_4_0_0 3786196247
        PROFILE_FSA_CPP_2_0_0_2 1514622335 PROFILE_FSA_CPP_3_0_0_15 411255628 PROFILE_FSA_0_1_1 578879137 PROFILE_FSA_0_2_4 3668693491
        PROFILE_FSA_0_2_6 3702248729 PROFILE_FSA_0_2_7 3685471110 PROFILE_FSA_0_2_8 3870024919 PROFILE_FSA_0_2_9 3853247300
        PROFILE_FSA_0_3_1 4174293867 PROFILE_FSA_0_3_10 139968577 PROFILE_FSA_0_3_11 123190958 PROFILE_FSA_0_3_12 106413339
        PROFILE_FSA_0_3_13 89635720 PROFILE_FSA_0_3_14 207079053 PROFILE_FSA_0_3_15 190301434 PROFILE_FSA_0_3_16 173523815
        PROFILE_FSA_0_3_17 156746196 PROFILE_FSA_0_3_2 4191071486 PROFILE_FSA_0_3_3 4207849105 PROFILE_FSA_0_3_6 4258181962
        PROFILE_FSA_0_3_7 4274959581 PROFILE_FSA_0_3_8 4023295296 PROFILE_FSA_0_3_9 4040072915 PROFILE_GRX_CLIENT_0_1_0 2637727115
        PROFILE_GRX_CLIENT_0_1_1 2620949496 PROFILE_GRX_CLIENT_0_1_1_RC_3 3537502543 PROFILE_GRX_CLIENT_0_1_1_RC_6 3453614448 PROFILE_GRX_CLIENT_0_1_2 2671282353
        PROFILE_GRX_CLIENT_0_1_3 2654504734 PROFILE_GRX_CLIENT_0_1_4 2704837591 PROFILE_GRX_CLIENT_0_1_5 2688059972 PROFILE_GRX_CLIENT_0_2_0_DEVEL 2570195493
        PROFILE_GRX_CLIENT_0_2_0_MAIN 4250951320 PROFILE_GRX_CLIENT_0_2_0A1 2055065136 PROFILE_GRX_CLIENT_0_2_0A3 2088620374 PROFILE_GRX_CLIENT_0_2_0A4 2138953231
        PROFILE_GRX_CLIENT_0_2_0A5 2122175612 PROFILE_GRX_CLIENT_0_2_0A6 2172508469 PROFILE_GRX_CLIENT_0_2_0A7 2155730850 PROFILE_GRX_CLIENT_0_2_0A8 2206063707
        PROFILE_GRX_DDS_0_1_0B0 89502285 PROFILE_GRX_DDS_0_1_2B0 3666791687 PROFILE_GRX_DDS_0_1_3B0 3818782136 PROFILE_GRX_DDS_0_1_4B0 1216222561
        PROFILE_GRX_DDS_0_1_5B0 3795812666 PROFILE_GRX_DDS_0_1_6B0 2645976731 PROFILE_GRX_DDS_0_1_7B0 660877708 PROFILE_GRX_DDS_0_1_8B0 2353285429
        PROFILE_GRX_DDS_0_1_9B0 627565646 PROFILE_GRX_DDS_0_2_1A0 2549930728 PROFILE_GRX_DDS_0_2_2A0 1206630649 PROFILE_GRX_DDS_0_2_3A0 986543986
        PROFILE_GRX_DDS_0_2_3B0 885731177 PROFILE_GRX_DDS_0_2_4A0 1643297115 PROFILE_GRX_DDS_0_2_4B0 3488290752 PROFILE_GRX_DDS_0_2_5_DEV1 3026990059
        PROFILE_GRX_DDS_0_2_5B0 1178422479 PROFILE_GRX_DDS_0_2_6_DEV1 3331445604 PROFILE_GRX_DDS_0_2_6_DEV2 3381778461 PROFILE_GRX_DDS_0_2_6B0 2328258414
        PROFILE_GRX_DDS_0_2_7A0 2007358942 PROFILE_GRX_DDS_0_2_7B0 1906546133 PROFILE_GRX_DDS_0_2_8_DEV1 962966290 PROFILE_GRX_DDS_0_2_8A0 2622535367
        PROFILE_GRX_DDS_0_2_8B0 172561708 PROFILE_GRX_DEPLOY_0_0_0 1209231448 PROFILE_NOETIC_0_0_0 2478883527 PROFILE_NOETIC_0_0_0_FEATURE_STAND 3090560993
        PROFILE_ROCS_1_1_3 2261680913 PROFILE_ROCS_1_1_4 2278458532 PROFILE_ROCS_1_2_0 341653109 PROFILE_ROCS_1_2_1 324875490
        PROFILE_ROCS_1_2_2 308097871 PROFILE_ROCS_1_2_3 291320252 PROFILE_ROCS_1_2_4 274542633 PROFILE_ROCS_1_2_6 240987395
        PROFILE_ROCS_1_2_7 224209776 PROFILE_ROCS_1_2_8 475874061 PROFILE_ROCS_1_3_0 2910900622 PROFILE_ROCS_1_3_1 2927678241
        PROFILE_ROCS_1_3_10 3318498243 PROFILE_ROCS_1_3_11 3301720624 PROFILE_ROCS_1_3_2 2877345384 PROFILE_ROCS_1_3_3 2894123003
        PROFILE_ROCS_1_3_4 2978011098 PROFILE_ROCS_1_3_5 2994788717 PROFILE_ROCS_1_3_6 2944455860 PROFILE_ROCS_1_3_7 2961233479
        PROFILE_ROCS_1_3_8 2776679670 PROFILE_ROCS_1_3_9 2793457289 PROFILE_WEBOTS_0_0_1 2437704512
    }
    array set wire_types {
        WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT 55612778 WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND 266683178 WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT 291363906 WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT 330320585
        WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY 365132990 WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT 439292324 WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS 533032029 WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT 576723152
        WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER 769455799 WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT 869664793 WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT 995209720 WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA 1180376929
        WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES 1188020143 WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY 1201726192 WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA 1260248895 WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE 1520577427
        WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND 1602578552 WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE 1616528380 WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO 1764886989 WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM 1799113704
        WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT 1983510070 WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY 2112844464 WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO 2245434116 WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE 2283311854
        WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE 2375212114 WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND 2486149816 WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE 2565791024 WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT 2728161305
        WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT 2734410941 WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND 2788916863 WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT 2954359500 WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND 3088926404
        WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT 3236017369 WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM 3236428031 WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS 3326552388 WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT 3355762774
        WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS 3577675531 WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION 3627151910 WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS 4017605162 WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT 4069950077
        WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT 4158059459 WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND 4186617398 WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND 4189478350 WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA 4255332106
        WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS 4294830324
    }
    variable official_records [list \
        "fourier_aurora/msg/AuroraState" \
        "fourier_aurora/msg/AuroraState_Result" \
        "fourier_aurora/msg/AuthorityResourceStatus" \
        "fourier_aurora/msg/BaseData" \
        "fourier_aurora/msg/BaseData_Result" \
        "fourier_aurora/msg/CartesianCommand" \
        "fourier_aurora/msg/CartesianStateEntry" \
        "fourier_aurora/msg/ConnectionOptions" \
        "fourier_aurora/msg/ContactData" \
        "fourier_aurora/msg/ContactData_Result" \
        "fourier_aurora/msg/ControlGroupCommand" \
        "fourier_aurora/msg/ControlGroupCommand_Result" \
        "fourier_aurora/msg/ControlGroupState" \
        "fourier_aurora/msg/ControlGroupStateEntry" \
        "fourier_aurora/msg/ControlGroupState_Result" \
        "fourier_aurora/msg/ControllerParam" \
        "fourier_aurora/msg/EndpointMatchStatus" \
        "fourier_aurora/msg/EndpointStatus" \
        "fourier_aurora/msg/ErrorCodeEntry" \
        "fourier_aurora/msg/ErrorCodes" \
        "fourier_aurora/msg/ErrorCodes_Result" \
        "fourier_aurora/msg/EstimatorData" \
        "fourier_aurora/msg/EstimatorData_Result" \
        "fourier_aurora/msg/GroupOverrideParam" \
        "fourier_aurora/msg/JointCommand" \
        "fourier_aurora/msg/LeaseOption" \
        "fourier_aurora/msg/LeaseResult" \
        "fourier_aurora/msg/MessageHeader" \
        "fourier_aurora/msg/MotionCommand" \
        "fourier_aurora/msg/MotionCommand_Result" \
        "fourier_aurora/msg/MotionState" \
        "fourier_aurora/msg/MotionState_Result" \
        "fourier_aurora/msg/MotorConfigurationCommand" \
        "fourier_aurora/msg/MotorConfigurationCommand_Result" \
        "fourier_aurora/msg/MotorConfigurationGroupCommand" \
        "fourier_aurora/msg/MotorConfigurationGroupState" \
        "fourier_aurora/msg/MotorConfigurationState" \
        "fourier_aurora/msg/MotorConfigurationState_Result" \
        "fourier_aurora/msg/OperationResult" \
        "fourier_aurora/msg/RobotInfo" \
        "fourier_aurora/msg/StateInfo" \
        "fourier_aurora/msg/SubControllerCommand" \
        "fourier_aurora/msg/SubControllerCommand_Result" \
        "fourier_bridge/msg/Arguments" \
        "fourier_bridge/msg/Result" \
    ]
    variable routes [list \
        "/aurora_state" \
        "/base_data_pub" \
        "/contact_data_pub" \
        "/dds/aurora_state" \
        "/dds/base_data_pub" \
        "/dds/contact_data_pub" \
        "/fourier_aurora_client/AuroraClient/get_base_data" \
        "/fourier_aurora_client/AuroraClient/get_cartesian_state" \
        "/fourier_aurora_client/AuroraClient/get_contact_data" \
        "/fourier_aurora_client/AuroraClient/get_fsm_state" \
        "/fourier_aurora_client/AuroraClient/get_group_state" \
        "/fourier_aurora_client/AuroraClient/close" \
        "/fourier_aurora_client/AuroraClient/set_fsm_state" \
        "/fourier_aurora_client/AuroraClient/set_joint_positions" \
        "/fourier_aurora_client/AuroraClient/set_motor_cfg" \
        "/fourier_aurora_client/AuroraClient/set_stand_pose" \
    ]
    array set official_constants {
        CONST_FOURIER_FSMSTATE_PASSIVE 0
        CONST_FOURIER_FSMSTATE_PD_STAND 1
        CONST_FOURIER_FSMSTATE_WALK 2
        CONST_FOURIER_FSMSTATE_RL_LOCOMOTION 10
        CONST_FOURIER_UPPERBODYMODE_IDLE 0
        CONST_FOURIER_UPPERBODYMODE_ACTUATED 1
        CONST_FOURIER_HANDSIDE_LEFT 0
        CONST_FOURIER_HANDSIDE_RIGHT 1
        CONST_FOURIER_CONTROLMODE_TORQUE 0
        CONST_FOURIER_CONTROLMODE_VELOCITY 1
        CONST_FOURIER_CONTROLMODE_POSITION 2
        CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE 3
        CONST_FOURIER_AURORASTATUS_OK 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/aurora_state" feedback
        "/base_data_pub" feedback
        "/contact_data_pub" feedback
        "/dds/aurora_state" feedback
        "/dds/base_data_pub" feedback
        "/dds/contact_data_pub" feedback
        "/fourier_aurora_client/AuroraClient/get_base_data" command
        "/fourier_aurora_client/AuroraClient/get_cartesian_state" command
        "/fourier_aurora_client/AuroraClient/get_contact_data" command
        "/fourier_aurora_client/AuroraClient/get_fsm_state" command
        "/fourier_aurora_client/AuroraClient/get_group_state" command
        "/fourier_aurora_client/AuroraClient/close" command
        "/fourier_aurora_client/AuroraClient/set_fsm_state" command
        "/fourier_aurora_client/AuroraClient/set_joint_positions" command
        "/fourier_aurora_client/AuroraClient/set_motor_cfg" command
        "/fourier_aurora_client/AuroraClient/set_stand_pose" command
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
            set v [::uwrosv2_obs::project_bytes $data $n 2 $num $idx loc]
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "fourier.command.result" $cap $mem $req]] }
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
    variable domain_dof 32
    variable domain_control_hz 500
    variable domain_records [list FourierFsmStateCmd FourierWholeBodyPdCmd FourierDexHandCmd FourierAuroraTelemetry]
    variable domain_subsystems [list FourierFsmLifecycleClient FourierWholeBodyPdClient FourierDexHandClient FourierAuroraTelemetryClient]
    array set domain_enums {
        FOURIER_FSM_PASSIVE 0
        FOURIER_FSM_STAND_UP 1
        FOURIER_FSM_WALK 2
        FOURIER_FSM_RL_CONTROL 10
        FOURIER_PD_LOW_LEVEL 1
        FOURIER_HAND_LEFT 0
        FOURIER_HAND_RIGHT 1
        FOURIER_UPPER_ACTIVE 1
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
    proc fourier_fsm_state_cmd_sample {} { return [dict create fsm_state_code 2 upper_mode_code 1 vx_cmd_mm_s 500 vyaw_mrad_s 0 safety_stand_bit 1] }
    proc fourier_fsm_state_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r fsm_state_code] || ![is_int_in [dict get $r fsm_state_code] 0 12]} { return 0 }
        if {![dict exists $r upper_mode_code] || ![is_int_in [dict get $r upper_mode_code] 0 4]} { return 0 }
        if {![dict exists $r vx_cmd_mm_s] || ![is_int_in [dict get $r vx_cmd_mm_s] -1500 2000]} { return 0 }
        if {![dict exists $r vyaw_mrad_s] || ![is_int_in [dict get $r vyaw_mrad_s] -1500 1500]} { return 0 }
        if {![dict exists $r safety_stand_bit] || ![is_int_in [dict get $r safety_stand_bit] 0 1]} { return 0 }
        return 1
    }
    proc fourier_fsm_state_cmd_encode {r} {
        if {![fourier_fsm_state_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995073]
        foreach _wb [write_i32_le [dict get $r fsm_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r upper_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vx_cmd_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r vyaw_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_stand_bit]] { lappend out $_wb }
        return $out
    }
    proc fourier_fsm_state_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995073} { return {} }
        set r [dict create fsm_state_code [read_i32_le $b 4] upper_mode_code [read_i32_le $b 8] vx_cmd_mm_s [read_i32_le $b 12] vyaw_mrad_s [read_i32_le $b 16] safety_stand_bit [read_i32_le $b 20]]
        if {[fourier_fsm_state_cmd_validate $r]} { return $r }; return {}
    }
    proc fourier_whole_body_pd_cmd_sample {} { return [dict create body_segment_code 0 joint_index 5 q_des_mrad 250 dq_des_mrad_s 400 kp_gain_milli 120000] }
    proc fourier_whole_body_pd_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r body_segment_code] || ![is_int_in [dict get $r body_segment_code] 0 4]} { return 0 }
        if {![dict exists $r joint_index] || ![is_int_in [dict get $r joint_index] 0 31]} { return 0 }
        if {![dict exists $r q_des_mrad] || ![is_int_in [dict get $r q_des_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r dq_des_mrad_s] || ![is_int_in [dict get $r dq_des_mrad_s] -8000 8000]} { return 0 }
        if {![dict exists $r kp_gain_milli] || ![is_int_in [dict get $r kp_gain_milli] 0 600000]} { return 0 }
        return 1
    }
    proc fourier_whole_body_pd_cmd_encode {r} {
        if {![fourier_whole_body_pd_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995074]
        foreach _wb [write_i32_le [dict get $r body_segment_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r q_des_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dq_des_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r kp_gain_milli]] { lappend out $_wb }
        return $out
    }
    proc fourier_whole_body_pd_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995074} { return {} }
        set r [dict create body_segment_code [read_i32_le $b 4] joint_index [read_i32_le $b 8] q_des_mrad [read_i32_le $b 12] dq_des_mrad_s [read_i32_le $b 16] kp_gain_milli [read_i32_le $b 20]]
        if {[fourier_whole_body_pd_cmd_validate $r]} { return $r }; return {}
    }
    proc fourier_dex_hand_cmd_sample {} { return [dict create hand_side_code 1 finger_idx 0 angle_permille 650 force_cap_mn 6000 speed_permille 500] }
    proc fourier_dex_hand_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r hand_side_code] || ![is_int_in [dict get $r hand_side_code] 0 1]} { return 0 }
        if {![dict exists $r finger_idx] || ![is_int_in [dict get $r finger_idx] 0 5]} { return 0 }
        if {![dict exists $r angle_permille] || ![is_int_in [dict get $r angle_permille] 0 1000]} { return 0 }
        if {![dict exists $r force_cap_mn] || ![is_int_in [dict get $r force_cap_mn] 200 20000]} { return 0 }
        if {![dict exists $r speed_permille] || ![is_int_in [dict get $r speed_permille] 10 1000]} { return 0 }
        return 1
    }
    proc fourier_dex_hand_cmd_encode {r} {
        if {![fourier_dex_hand_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464995075]
        foreach _wb [write_i32_le [dict get $r hand_side_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r finger_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r angle_permille]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r force_cap_mn]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r speed_permille]] { lappend out $_wb }
        return $out
    }
    proc fourier_dex_hand_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995075} { return {} }
        set r [dict create hand_side_code [read_i32_le $b 4] finger_idx [read_i32_le $b 8] angle_permille [read_i32_le $b 12] force_cap_mn [read_i32_le $b 16] speed_permille [read_i32_le $b 20]]
        if {[fourier_dex_hand_cmd_validate $r]} { return $r }; return {}
    }
    proc fourier_aurora_telemetry_sample {} { return [dict create fsm_state_code 2 base_vx_mm_s 495 joint_q_mrad 248 imu_pitch_mrad 15 batt_soc_pct 91] }
    proc fourier_aurora_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r fsm_state_code] || ![is_int_in [dict get $r fsm_state_code] 0 12]} { return 0 }
        if {![dict exists $r base_vx_mm_s] || ![is_int_in [dict get $r base_vx_mm_s] -2000 2500]} { return 0 }
        if {![dict exists $r joint_q_mrad] || ![is_int_in [dict get $r joint_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r imu_pitch_mrad] || ![is_int_in [dict get $r imu_pitch_mrad] -1570 1570]} { return 0 }
        if {![dict exists $r batt_soc_pct] || ![is_int_in [dict get $r batt_soc_pct] 0 100]} { return 0 }
        return 1
    }
    proc fourier_aurora_telemetry_encode {r} {
        if {![fourier_aurora_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464995076]
        foreach _wb [write_i32_le [dict get $r fsm_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r base_vx_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r imu_pitch_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r batt_soc_pct]] { lappend out $_wb }
        return $out
    }
    proc fourier_aurora_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464995076} { return {} }
        set r [dict create fsm_state_code [read_i32_le $b 4] base_vx_mm_s [read_i32_le $b 8] joint_q_mrad [read_i32_le $b 12] imu_pitch_mrad [read_i32_le $b 16] batt_soc_pct [read_i32_le $b 20]]
        if {[fourier_aurora_telemetry_validate $r]} { return $r }; return {}
    }
    variable _fourier_fsm_lifecycle_client_seq 1
    proc fourier_fsm_lifecycle_client_set_aurora_fsm_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fourier_fsm_lifecycle_client_seq
        set wire [fourier_fsm_state_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fourier_fsm_lifecycle_client_seq; incr _fourier_fsm_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fourier_whole_body_pd_client_seq 1
    proc fourier_whole_body_pd_client_set_joint_pd_command {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fourier_whole_body_pd_client_seq
        set wire [fourier_whole_body_pd_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fourier_whole_body_pd_client_seq; incr _fourier_whole_body_pd_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fourier_dex_hand_client_seq 1
    proc fourier_dex_hand_client_set_dex_hand_fingers {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fourier_dex_hand_client_seq
        set wire [fourier_dex_hand_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fourier_dex_hand_client_seq; incr _fourier_dex_hand_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _fourier_aurora_telemetry_client_seq 1
    proc fourier_aurora_telemetry_client_decode_aurora_state {cmd {cap 0} {mem 0} {transport {}}} {
        variable _fourier_aurora_telemetry_client_seq
        set wire [fourier_aurora_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_fourier_aurora_telemetry_client_seq; incr _fourier_aurora_telemetry_client_seq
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
        ",AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState," \
    ]
    variable native_group_chunks [list \
        ",fourier_aurora,lcm_wire," \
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
