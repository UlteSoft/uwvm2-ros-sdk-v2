if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
    variable default_version 262656
    variable default_profile_id 3884460128
    variable has_profile 1
    variable has_rt 0
    variable profile_count 1
    variable wire_type_count 1
    variable official_record_count 19
    variable official_constant_count 13
    variable route_count 3
    variable route_sample_count 3
    variable feedback_route_count 1
    variable command_route_count 2
    variable rt_op_count 0
    variable native_method_count 16
    variable operations [list \
        [list nvidia_isaac_sim.version] \
        [list nvidia_isaac_sim.profile] \
        [list nvidia_isaac_sim.wire.decode] \
        [list nvidia_isaac_sim.wire.encode] \
        [list nvidia_isaac_sim.feedback.submit] \
        [list nvidia_isaac_sim.feedback.take] \
        [list nvidia_isaac_sim.command.submit] \
        [list nvidia_isaac_sim.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 5 0 0 0 160 172 185 3]
    variable record_fields [list {clock_sec 0 0 4 4 0 {5 0 0 0}} {clock_nanosec 1 0 8 4 0 {160 172 185 3}}]
    array set profiles {
        PROFILE_ISAAC_SIM_4_2_0 3884460128
    }
    array set wire_types {
        WIRE_TYPE_ROSGRAPH_MSGS_CLOCK 1
    }
    variable official_records [list \
        "rosgraph_msgs/Clock" \
        "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock" \
        "rosgraph_msgs/msg/Clock" \
        "builtin_interfaces/msg/Time" \
        "simulation_interfaces/msg/SimulationState" \
        "simulation_interfaces/srv/SetSimulationState_Request" \
        "simulation_interfaces/srv/SetSimulationState_Response" \
        "simulation_interfaces/srv/StepSimulation_Request" \
        "simulation_interfaces/srv/StepSimulation_Response" \
        "simulation_interfaces/srv/GetEntityState_Request" \
        "simulation_interfaces/srv/GetEntityState_Response" \
        "sensor_msgs/msg/JointState" \
        "sensor_msgs/msg/Image" \
        "sensor_msgs/msg/PointCloud2" \
        "simulation_interfaces/srv/GetSimulationState_Request" \
        "simulation_interfaces/srv/GetSimulationState_Response" \
        "simulation_interfaces/srv/ResetSimulation_Request" \
        "simulation_interfaces/srv/ResetSimulation_Response" \
        "rosgraph_msgs/msg/TopicStatistics" \
    ]
    variable routes [list \
        "/nvidia_isaac_sim/read" \
        "/nvidia_isaac_sim/call" \
        "/nvidia_isaac_sim/publish" \
    ]
    array set official_constants {
        CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED 0
        CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING 1
        CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED 2
        CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING 3
        CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE 1
        CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ 240
        CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED 1
        CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH 4
        CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING 4
        CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ 60
        CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED 1
        CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF 21
        CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH 4
    }
    array set rt_operations {
    }
    array set route_roles {
        "/nvidia_isaac_sim/read" feedback
        "/nvidia_isaac_sim/call" command
        "/nvidia_isaac_sim/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_sim.command.result" $cap $mem $req]] }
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
    variable domain_dof 8
    variable domain_control_hz 240
    variable domain_records [list IsaacSimStepModeCmd IsaacSimArticulationCmd IsaacSimSensorRigCmd IsaacSimPhysicsTelemetry]
    variable domain_subsystems [list IsaacSimTimelineClient IsaacSimArticulationClient IsaacSimSensorCaptureClient IsaacSimPhysicsTelemetryClient]
    array set domain_enums {
        ISAAC_SIM_TIMELINE_STOP 0
        ISAAC_SIM_TIMELINE_PLAY 1
        ISAAC_SIM_TIMELINE_PAUSE 2
        ISAAC_SIM_CTRL_POSITION 1
        ISAAC_SIM_CTRL_VELOCITY 2
        ISAAC_SIM_SENSOR_RGBD 1
        ISAAC_SIM_PHYSX_GPU 1
        ISAAC_SIM_STEP_OK 0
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
    proc isaac_sim_step_mode_cmd_sample {} { return [dict create timeline_state_code 1 physx_gpu_bit 1 physics_dt_us 4166 substeps_cnt 2 step_frames_cnt 1] }
    proc isaac_sim_step_mode_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r timeline_state_code] || ![is_int_in [dict get $r timeline_state_code] 0 3]} { return 0 }
        if {![dict exists $r physx_gpu_bit] || ![is_int_in [dict get $r physx_gpu_bit] 0 1]} { return 0 }
        if {![dict exists $r physics_dt_us] || ![is_int_in [dict get $r physics_dt_us] 1000 50000]} { return 0 }
        if {![dict exists $r substeps_cnt] || ![is_int_in [dict get $r substeps_cnt] 1 32]} { return 0 }
        if {![dict exists $r step_frames_cnt] || ![is_int_in [dict get $r step_frames_cnt] 0 1000]} { return 0 }
        return 1
    }
    proc isaac_sim_step_mode_cmd_encode {r} {
        if {![isaac_sim_step_mode_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997633]
        foreach _wb [write_i32_le [dict get $r timeline_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r physx_gpu_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r physics_dt_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r substeps_cnt]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r step_frames_cnt]] { lappend out $_wb }
        return $out
    }
    proc isaac_sim_step_mode_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997633} { return {} }
        set r [dict create timeline_state_code [read_i32_le $b 4] physx_gpu_bit [read_i32_le $b 8] physics_dt_us [read_i32_le $b 12] substeps_cnt [read_i32_le $b 16] step_frames_cnt [read_i32_le $b 20]]
        if {[isaac_sim_step_mode_cmd_validate $r]} { return $r }; return {}
    }
    proc isaac_sim_articulation_cmd_sample {} { return [dict create drive_mode_code 1 joint_index 3 target_pos_mrad 785 target_vel_mrad_s 1200 max_effort_mnm 25000] }
    proc isaac_sim_articulation_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r drive_mode_code] || ![is_int_in [dict get $r drive_mode_code] 1 3]} { return 0 }
        if {![dict exists $r joint_index] || ![is_int_in [dict get $r joint_index] 0 31]} { return 0 }
        if {![dict exists $r target_pos_mrad] || ![is_int_in [dict get $r target_pos_mrad] -3142 3142]} { return 0 }
        if {![dict exists $r target_vel_mrad_s] || ![is_int_in [dict get $r target_vel_mrad_s] -8000 8000]} { return 0 }
        if {![dict exists $r max_effort_mnm] || ![is_int_in [dict get $r max_effort_mnm] 0 200000]} { return 0 }
        return 1
    }
    proc isaac_sim_articulation_cmd_encode {r} {
        if {![isaac_sim_articulation_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997634]
        foreach _wb [write_i32_le [dict get $r drive_mode_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r joint_index]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_pos_mrad]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r target_vel_mrad_s]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r max_effort_mnm]] { lappend out $_wb }
        return $out
    }
    proc isaac_sim_articulation_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997634} { return {} }
        set r [dict create drive_mode_code [read_i32_le $b 4] joint_index [read_i32_le $b 8] target_pos_mrad [read_i32_le $b 12] target_vel_mrad_s [read_i32_le $b 16] max_effort_mnm [read_i32_le $b 20]]
        if {[isaac_sim_articulation_cmd_validate $r]} { return $r }; return {}
    }
    proc isaac_sim_sensor_rig_cmd_sample {} { return [dict create rtx_lidar_enable 1 rgbd_camera_enable 1 render_width_px 640 render_height_px 480 publish_fps_hz 30] }
    proc isaac_sim_sensor_rig_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r rtx_lidar_enable] || ![is_int_in [dict get $r rtx_lidar_enable] 0 1]} { return 0 }
        if {![dict exists $r rgbd_camera_enable] || ![is_int_in [dict get $r rgbd_camera_enable] 0 1]} { return 0 }
        if {![dict exists $r render_width_px] || ![is_int_in [dict get $r render_width_px] 64 1920]} { return 0 }
        if {![dict exists $r render_height_px] || ![is_int_in [dict get $r render_height_px] 64 1080]} { return 0 }
        if {![dict exists $r publish_fps_hz] || ![is_int_in [dict get $r publish_fps_hz] 5 120]} { return 0 }
        return 1
    }
    proc isaac_sim_sensor_rig_cmd_encode {r} {
        if {![isaac_sim_sensor_rig_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997635]
        foreach _wb [write_i32_le [dict get $r rtx_lidar_enable]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r rgbd_camera_enable]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r render_width_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r render_height_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r publish_fps_hz]] { lappend out $_wb }
        return $out
    }
    proc isaac_sim_sensor_rig_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997635} { return {} }
        set r [dict create rtx_lidar_enable [read_i32_le $b 4] rgbd_camera_enable [read_i32_le $b 8] render_width_px [read_i32_le $b 12] render_height_px [read_i32_le $b 16] publish_fps_hz [read_i32_le $b 20]]
        if {[isaac_sim_sensor_rig_cmd_validate $r]} { return $r }; return {}
    }
    proc isaac_sim_physics_telemetry_sample {} { return [dict create timeline_state_code 1 sim_sec 42 sim_subsec_us 50000 physx_step_us 1250 active_contacts 4] }
    proc isaac_sim_physics_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r timeline_state_code] || ![is_int_in [dict get $r timeline_state_code] 0 3]} { return 0 }
        if {![dict exists $r sim_sec] || ![is_int_in [dict get $r sim_sec] 0 8640000]} { return 0 }
        if {![dict exists $r sim_subsec_us] || ![is_int_in [dict get $r sim_subsec_us] 0 999999]} { return 0 }
        if {![dict exists $r physx_step_us] || ![is_int_in [dict get $r physx_step_us] 10 50000]} { return 0 }
        if {![dict exists $r active_contacts] || ![is_int_in [dict get $r active_contacts] 0 10000]} { return 0 }
        return 1
    }
    proc isaac_sim_physics_telemetry_encode {r} {
        if {![isaac_sim_physics_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464997636]
        foreach _wb [write_i32_le [dict get $r timeline_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sim_sec]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r sim_subsec_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r physx_step_us]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r active_contacts]] { lappend out $_wb }
        return $out
    }
    proc isaac_sim_physics_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997636} { return {} }
        set r [dict create timeline_state_code [read_i32_le $b 4] sim_sec [read_i32_le $b 8] sim_subsec_us [read_i32_le $b 12] physx_step_us [read_i32_le $b 16] active_contacts [read_i32_le $b 20]]
        if {[isaac_sim_physics_telemetry_validate $r]} { return $r }; return {}
    }
    variable _isaac_sim_timeline_client_seq 1
    proc isaac_sim_timeline_client_set_simulation_timeline {cmd {cap 0} {mem 0} {transport {}}} {
        variable _isaac_sim_timeline_client_seq
        set wire [isaac_sim_step_mode_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_isaac_sim_timeline_client_seq; incr _isaac_sim_timeline_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _isaac_sim_articulation_client_seq 1
    proc isaac_sim_articulation_client_command_articulation_joints {cmd {cap 0} {mem 0} {transport {}}} {
        variable _isaac_sim_articulation_client_seq
        set wire [isaac_sim_articulation_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_isaac_sim_articulation_client_seq; incr _isaac_sim_articulation_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _isaac_sim_sensor_capture_client_seq 1
    proc isaac_sim_sensor_capture_client_configure_rtx_sensor_rig {cmd {cap 0} {mem 0} {transport {}}} {
        variable _isaac_sim_sensor_capture_client_seq
        set wire [isaac_sim_sensor_rig_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_isaac_sim_sensor_capture_client_seq; incr _isaac_sim_sensor_capture_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _isaac_sim_physics_telemetry_client_seq 1
    proc isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry {cmd {cap 0} {mem 0} {transport {}}} {
        variable _isaac_sim_physics_telemetry_client_seq
        set wire [isaac_sim_physics_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_isaac_sim_physics_telemetry_client_seq; incr _isaac_sim_physics_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 28
    variable mujoco_nv 27
    variable mujoco_nu 21
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset," \
    ]
    variable native_group_chunks [list \
        ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge," \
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
