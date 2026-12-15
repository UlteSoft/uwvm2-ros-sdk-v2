if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
    variable default_version 65536
    variable default_profile_id 3366076661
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
        [list nvidia_groot.version] \
        [list nvidia_groot.profile] \
        [list nvidia_groot.wire.decode] \
        [list nvidia_groot.wire.encode] \
        [list nvidia_groot.feedback.submit] \
        [list nvidia_groot.feedback.take] \
        [list nvidia_groot.command.submit] \
        [list nvidia_groot.command.result] \
    ]
    variable sample_frame [list 0 0 0 0 0 0 0 62 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 64 63 0 0 0 0 0 0 128 190 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
    variable record_fields [list {eef_9d 0 1 4 4 0 {0 0 0 62}} {gripper_position 1 0 36 4 0 {0 0 64 63}} {joint_position 2 1 44 4 0 {0 0 128 190}}]
    array set profiles {
        PROFILE_GROOT_1_0_0 3366076661
    }
    array set wire_types {
        WIRE_TYPE_DROID_OBSERVATION_STATE 1
    }
    variable official_records [list \
        "DROID observation.state" \
        "gr00t/ObservationBatch" \
        "gr00t/ActionChunk" \
        "gr00t/PolicyMetadata" \
        "gr00t/EmbodimentTag" \
        "gr00t/VideoFrameToken" \
        "gr00t/LanguageInstruction" \
        "gr00t/ProprioState32" \
        "gr00t/ActionHorizon16" \
        "gr00t/SafetyActionClamp" \
        "gr00t/GetActionRequest" \
        "gr00t/GetActionResponse" \
        "gr00t/EmbodimentStats" \
        "gr00t/ModalityConfig" \
        "gr00t/JointStateFrame" \
        "gr00t/DenoisingSchedule" \
        "gr00t/ResetPolicyRequest" \
        "gr00t/ResetPolicyResponse" \
    ]
    variable routes [list \
        "/nvidia_groot/read" \
        "/nvidia_groot/publish" \
        "/nvidia_groot/call" \
    ]
    array set official_constants {
        CONST_GR00T_EMBODIMENTTAG_GR1 1
        CONST_GR00T_EMBODIMENTTAG_OXE_DROID 2
        CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT 31
        CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON 16
        CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST 4
        CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES 68
        CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE 1
        CONST_GR00T_ACTIONCHUNK_MAX_DOF 32
        CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID 24
        CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 28
        CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS 16
        CONST_GR00T_POLICYMETADATA_INFERENCE_HZ 50
        CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/nvidia_groot/read" feedback
        "/nvidia_groot/publish" command
        "/nvidia_groot/call" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_groot.command.result" $cap $mem $req]] }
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
    variable domain_dof 16
    variable domain_control_hz 100
    variable domain_records [list GrootPolicyConfigCmd GrootActionChunkCmd GrootObservationTokenCmd GrootInferenceTelemetry]
    variable domain_subsystems [list GrootPolicyLifecycleClient GrootActionChunkClient GrootObservationTokenClient GrootInferenceTelemetryClient]
    array set domain_enums {
        GROOT_POLICY_IDLE 0
        GROOT_POLICY_WARMUP 1
        GROOT_POLICY_INFER 2
        GROOT_EMBODIMENT_GR1 1
        GROOT_EMBODIMENT_FRANKA 2
        GROOT_DIFFUSION_STEPS_4 4
        GROOT_CHUNK_READY 1
        GROOT_SAFETY_CLAMP_ON 1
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
    proc groot_policy_config_cmd_sample {} { return [dict create policy_mode_code 2 embodiment_id 1 denoising_steps 4 action_horizon 16 safety_clamp_bit 1] }
    proc groot_policy_config_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r policy_mode_code] || ![is_int_in [dict get $r policy_mode_code] 0 3]} { return 0 }
        if {![dict exists $r embodiment_id] || ![is_int_in [dict get $r embodiment_id] 1 16]} { return 0 }
        if {![dict exists $r denoising_steps] || ![is_int_in [dict get $r denoising_steps] 1 16]} { return 0 }
        if {![dict exists $r action_horizon] || ![is_int_in [dict get $r action_horizon] 1 32]} { return 0 }
        if {![dict exists $r safety_clamp_bit] || ![is_int_in [dict get $r safety_clamp_bit] 0 1]} { return 0 }
        return 1
    }
    proc groot_policy_config_cmd_encode {r} {
        if {![groot_policy_config_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997121]
        foreach _wb [write_i32_le [dict get $r policy_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r embodiment_id]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r denoising_steps]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r action_horizon]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r safety_clamp_bit]] { lappend out $_wb }
        return $out
    }
    proc groot_policy_config_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997121} { return {} }
        set r [dict create policy_mode_code [read_i32_le $b 4] embodiment_id [read_i32_le $b 8] denoising_steps [read_i32_le $b 12] action_horizon [read_i32_le $b 16] safety_clamp_bit [read_i32_le $b 20]]
        if {[groot_policy_config_cmd_validate $r]} { return $r }; return {}
    }
    proc groot_action_chunk_cmd_sample {} { return [dict create horizon_step_idx 0 dof_channel_idx 2 delta_q_mrad 85 eef_vel_mm_s 220 confidence_permille 940] }
    proc groot_action_chunk_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r horizon_step_idx] || ![is_int_in [dict get $r horizon_step_idx] 0 15]} { return 0 }
        if {![dict exists $r dof_channel_idx] || ![is_int_in [dict get $r dof_channel_idx] 0 15]} { return 0 }
        if {![dict exists $r delta_q_mrad] || ![is_int_in [dict get $r delta_q_mrad] -500 500]} { return 0 }
        if {![dict exists $r eef_vel_mm_s] || ![is_int_in [dict get $r eef_vel_mm_s] -800 800]} { return 0 }
        if {![dict exists $r confidence_permille] || ![is_int_in [dict get $r confidence_permille] 100 1000]} { return 0 }
        return 1
    }
    proc groot_action_chunk_cmd_encode {r} {
        if {![groot_action_chunk_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997122]
        foreach _wb [write_i32_le [dict get $r horizon_step_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r dof_channel_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r delta_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r eef_vel_mm_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r confidence_permille]] { lappend out $_wb }
        return $out
    }
    proc groot_action_chunk_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997122} { return {} }
        set r [dict create horizon_step_idx [read_i32_le $b 4] dof_channel_idx [read_i32_le $b 8] delta_q_mrad [read_i32_le $b 12] eef_vel_mm_s [read_i32_le $b 16] confidence_permille [read_i32_le $b 20]]
        if {[groot_action_chunk_cmd_validate $r]} { return $r }; return {}
    }
    proc groot_observation_token_cmd_sample {} { return [dict create camera_rig_mask 3 img_width_px 224 img_height_px 224 proprio_dim 17 prompt_hash_id 4201] }
    proc groot_observation_token_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r camera_rig_mask] || ![is_int_in [dict get $r camera_rig_mask] 1 15]} { return 0 }
        if {![dict exists $r img_width_px] || ![is_int_in [dict get $r img_width_px] 64 1280]} { return 0 }
        if {![dict exists $r img_height_px] || ![is_int_in [dict get $r img_height_px] 64 720]} { return 0 }
        if {![dict exists $r proprio_dim] || ![is_int_in [dict get $r proprio_dim] 7 64]} { return 0 }
        if {![dict exists $r prompt_hash_id] || ![is_int_in [dict get $r prompt_hash_id] 1 999999]} { return 0 }
        return 1
    }
    proc groot_observation_token_cmd_encode {r} {
        if {![groot_observation_token_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997123]
        foreach _wb [write_i32_le [dict get $r camera_rig_mask]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r img_width_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r img_height_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r proprio_dim]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r prompt_hash_id]] { lappend out $_wb }
        return $out
    }
    proc groot_observation_token_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997123} { return {} }
        set r [dict create camera_rig_mask [read_i32_le $b 4] img_width_px [read_i32_le $b 8] img_height_px [read_i32_le $b 12] proprio_dim [read_i32_le $b 16] prompt_hash_id [read_i32_le $b 20]]
        if {[groot_observation_token_cmd_validate $r]} { return $r }; return {}
    }
    proc groot_inference_telemetry_sample {} { return [dict create policy_state_code 2 infer_latency_us 14500 active_horizon_len 16 proprio_q_mrad 410 clamp_triggered_bit 0] }
    proc groot_inference_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r policy_state_code] || ![is_int_in [dict get $r policy_state_code] 0 3]} { return 0 }
        if {![dict exists $r infer_latency_us] || ![is_int_in [dict get $r infer_latency_us] 100 100000]} { return 0 }
        if {![dict exists $r active_horizon_len] || ![is_int_in [dict get $r active_horizon_len] 1 32]} { return 0 }
        if {![dict exists $r proprio_q_mrad] || ![is_int_in [dict get $r proprio_q_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r clamp_triggered_bit] || ![is_int_in [dict get $r clamp_triggered_bit] 0 1]} { return 0 }
        return 1
    }
    proc groot_inference_telemetry_encode {r} {
        if {![groot_inference_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464997124]
        foreach _wb [write_i32_le [dict get $r policy_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r infer_latency_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r active_horizon_len]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r proprio_q_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clamp_triggered_bit]] { lappend out $_wb }
        return $out
    }
    proc groot_inference_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997124} { return {} }
        set r [dict create policy_state_code [read_i32_le $b 4] infer_latency_us [read_i32_le $b 8] active_horizon_len [read_i32_le $b 12] proprio_q_mrad [read_i32_le $b 16] clamp_triggered_bit [read_i32_le $b 20]]
        if {[groot_inference_telemetry_validate $r]} { return $r }; return {}
    }
    variable _groot_policy_lifecycle_client_seq 1
    proc groot_policy_lifecycle_client_load_and_warmup_policy {cmd {cap 0} {mem 0} {transport {}}} {
        variable _groot_policy_lifecycle_client_seq
        set wire [groot_policy_config_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_groot_policy_lifecycle_client_seq; incr _groot_policy_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _groot_action_chunk_client_seq 1
    proc groot_action_chunk_client_validate_and_dispatch_action_chunk {cmd {cap 0} {mem 0} {transport {}}} {
        variable _groot_action_chunk_client_seq
        set wire [groot_action_chunk_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_groot_action_chunk_client_seq; incr _groot_action_chunk_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _groot_observation_token_client_seq 1
    proc groot_observation_token_client_encode_multi_modal_observation {cmd {cap 0} {mem 0} {transport {}}} {
        variable _groot_observation_token_client_seq
        set wire [groot_observation_token_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_groot_observation_token_client_seq; incr _groot_observation_token_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _groot_inference_telemetry_client_seq 1
    proc groot_inference_telemetry_client_monitor_policy_latency {cmd {cap 0} {mem 0} {transport {}}} {
        variable _groot_inference_telemetry_client_seq
        set wire [groot_inference_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_groot_inference_telemetry_client_seq; incr _groot_inference_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 36
    variable mujoco_nv 35
    variable mujoco_nu 29
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action," \
    ]
    variable native_group_chunks [list \
        ",gr00t.model.policy,gr00t.eval.service,DROID," \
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
