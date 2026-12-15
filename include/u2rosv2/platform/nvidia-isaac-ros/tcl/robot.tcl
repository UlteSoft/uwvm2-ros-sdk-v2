if {![namespace exists ::uwrosv2_obs]} {
    source [file join [file dirname [info script]] observation.tcl]
}
namespace eval ::uwrosv2_robot {
    variable extension_module "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
    variable default_version 196864
    variable default_profile_id 3259767355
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
        [list nvidia_isaac_ros.version] \
        [list nvidia_isaac_ros.profile] \
        [list nvidia_isaac_ros.wire.decode] \
        [list nvidia_isaac_ros.wire.encode] \
        [list nvidia_isaac_ros.feedback.submit] \
        [list nvidia_isaac_ros.feedback.take] \
        [list nvidia_isaac_ros.command.submit] \
        [list nvidia_isaac_ros.command.result] \
    ]
    variable sample_frame [list 0 1 0 0 2 0 0 0 2 0 0 0 0 0 0 0 128 2 0 0]
    variable record_fields [list {rank 0 0 4 1 0 {2}} {dims 1 1 16 4 0 {128 2 0 0}}]
    array set profiles {
        PROFILE_ISAAC_ROS_3_1_0 3259767355
    }
    array set wire_types {
        WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE 1
    }
    variable official_records [list \
        "isaac_ros_tensor_list_interfaces/TensorShape" \
        "isaac_ros_tensor_list_interfaces/msg/TensorShape" \
        "isaac_ros_tensor_list_interfaces/msg/Tensor" \
        "isaac_ros_tensor_list_interfaces/msg/TensorList" \
        "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus" \
        "isaac_ros_visual_slam_interfaces/srv/Reset_Request" \
        "isaac_ros_visual_slam_interfaces/srv/Reset_Response" \
        "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request" \
        "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response" \
        "isaac_ros_apriltag_interfaces/msg/AprilTagDetection" \
        "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray" \
        "nvblox_msgs/msg/DistanceMapSlice" \
        "nvblox_msgs/msg/Mesh" \
        "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request" \
        "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response" \
        "nvblox_msgs/srv/FilePath_Request" \
        "nvblox_msgs/srv/FilePath_Response" \
        "isaac_ros_apriltag_interfaces/msg/AprilTagInfo" \
    ]
    variable routes [list \
        "/nvidia_isaac_ros/read" \
        "/nvidia_isaac_ros/call" \
        "/nvidia_isaac_ros/publish" \
    ]
    array set official_constants {
        CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN 0
        CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS 1
        CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED 2
        CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 9
        CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 2
        CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST 1000
        CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT 2
        CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED 1
        CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST 3
        CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 10
        CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 5
        CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED 0
        CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST 0
    }
    array set rt_operations {
    }
    array set route_roles {
        "/nvidia_isaac_ros/read" feedback
        "/nvidia_isaac_ros/call" command
        "/nvidia_isaac_ros/publish" command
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
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.version"]] }
        return $default_version
    }
    proc profile {{transport {}}} {
        variable has_profile; variable default_profile_id
        if {!$has_profile} { return 0 }
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.profile"]] }
        return $default_profile_id
    }
    proc encode_wire {tid payload {big 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.wire.encode" $tid $big $mem $payload]] }
        return [list 0 $payload]
    }
    proc decode_wire {tid wire {rmw 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.wire.decode" $tid $rmw $mem $wire]] }
        return [list 0 $wire]
    }
    proc feedback_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.feedback.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc feedback_take {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.feedback.take" $cap $mem $req]] }
        return [list 0 {}]
    }
    proc command_submit {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.command.submit" $cap $mem $req]] }
        return [list 0 $req]
    }
    proc command_result {req {cap 0} {mem 0} {transport {}}} {
        if {$transport ne ""} { return [uplevel #0 [list $transport "nvidia_isaac_ros.command.result" $cap $mem $req]] }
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
    variable domain_control_hz 120
    variable domain_records [list NitrosGraphConfigCmd VisualSlamPoseQueryCmd NvbloxMeshSliceCmd NitrosPerfTelemetry]
    variable domain_subsystems [list NitrosGraphLifecycleClient VisualSlamTrackingClient NvbloxReconstructionClient NitrosPerfTelemetryClient]
    array set domain_enums {
        NITROS_GRAPH_UNCONFIGURED 1
        NITROS_GRAPH_ACTIVE 3
        NITROS_GPU_ZERO_COPY 1
        VSLAM_TRACKING_OK 1
        VSLAM_TRACKING_LOST 2
        NVBLOX_ESDF_READY 1
        APRILTAG_DETECTOR_ON 1
        ISAAC_ROS_SUCCESS 0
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
    proc nitros_graph_config_cmd_sample {} { return [dict create graph_state_req 3 zero_copy_gpu_bit 1 pool_slots_cnt 32 cuda_device_idx 0 fps_target_hz 60] }
    proc nitros_graph_config_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r graph_state_req] || ![is_int_in [dict get $r graph_state_req] 1 4]} { return 0 }
        if {![dict exists $r zero_copy_gpu_bit] || ![is_int_in [dict get $r zero_copy_gpu_bit] 0 1]} { return 0 }
        if {![dict exists $r pool_slots_cnt] || ![is_int_in [dict get $r pool_slots_cnt] 4 128]} { return 0 }
        if {![dict exists $r cuda_device_idx] || ![is_int_in [dict get $r cuda_device_idx] 0 7]} { return 0 }
        if {![dict exists $r fps_target_hz] || ![is_int_in [dict get $r fps_target_hz] 10 240]} { return 0 }
        return 1
    }
    proc nitros_graph_config_cmd_encode {r} {
        if {![nitros_graph_config_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997377]
        foreach _wb [write_i32_le [dict get $r graph_state_req]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r zero_copy_gpu_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pool_slots_cnt]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r cuda_device_idx]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r fps_target_hz]] { lappend out $_wb }
        return $out
    }
    proc nitros_graph_config_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997377} { return {} }
        set r [dict create graph_state_req [read_i32_le $b 4] zero_copy_gpu_bit [read_i32_le $b 8] pool_slots_cnt [read_i32_le $b 12] cuda_device_idx [read_i32_le $b 16] fps_target_hz [read_i32_le $b 20]]
        if {[nitros_graph_config_cmd_validate $r]} { return $r }; return {}
    }
    proc visual_slam_pose_query_cmd_sample {} { return [dict create tracking_op_code 1 imu_fusion_bit 1 init_x_mm 0 init_y_mm 0 init_yaw_mrad 0] }
    proc visual_slam_pose_query_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r tracking_op_code] || ![is_int_in [dict get $r tracking_op_code] 0 4]} { return 0 }
        if {![dict exists $r imu_fusion_bit] || ![is_int_in [dict get $r imu_fusion_bit] 0 1]} { return 0 }
        if {![dict exists $r init_x_mm] || ![is_int_in [dict get $r init_x_mm] -100000 100000]} { return 0 }
        if {![dict exists $r init_y_mm] || ![is_int_in [dict get $r init_y_mm] -100000 100000]} { return 0 }
        if {![dict exists $r init_yaw_mrad] || ![is_int_in [dict get $r init_yaw_mrad] -3142 3142]} { return 0 }
        return 1
    }
    proc visual_slam_pose_query_cmd_encode {r} {
        if {![visual_slam_pose_query_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997378]
        foreach _wb [write_i32_le [dict get $r tracking_op_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r imu_fusion_bit]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r init_x_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r init_y_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r init_yaw_mrad]] { lappend out $_wb }
        return $out
    }
    proc visual_slam_pose_query_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997378} { return {} }
        set r [dict create tracking_op_code [read_i32_le $b 4] imu_fusion_bit [read_i32_le $b 8] init_x_mm [read_i32_le $b 12] init_y_mm [read_i32_le $b 16] init_yaw_mrad [read_i32_le $b 20]]
        if {[visual_slam_pose_query_cmd_validate $r]} { return $r }; return {}
    }
    proc nvblox_mesh_slice_cmd_sample {} { return [dict create esdf_slice_enable 1 voxel_size_mm 50 slice_height_mm 450 clear_radius_mm 8000 mesh_rate_hz 10] }
    proc nvblox_mesh_slice_cmd_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r esdf_slice_enable] || ![is_int_in [dict get $r esdf_slice_enable] 0 1]} { return 0 }
        if {![dict exists $r voxel_size_mm] || ![is_int_in [dict get $r voxel_size_mm] 10 500]} { return 0 }
        if {![dict exists $r slice_height_mm] || ![is_int_in [dict get $r slice_height_mm] -500 3000]} { return 0 }
        if {![dict exists $r clear_radius_mm] || ![is_int_in [dict get $r clear_radius_mm] 500 50000]} { return 0 }
        if {![dict exists $r mesh_rate_hz] || ![is_int_in [dict get $r mesh_rate_hz] 1 60]} { return 0 }
        return 1
    }
    proc nvblox_mesh_slice_cmd_encode {r} {
        if {![nvblox_mesh_slice_cmd_validate $r]} { return {} }
        set out [write_i32_le 1464997379]
        foreach _wb [write_i32_le [dict get $r esdf_slice_enable]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r voxel_size_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r slice_height_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r clear_radius_mm]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r mesh_rate_hz]] { lappend out $_wb }
        return $out
    }
    proc nvblox_mesh_slice_cmd_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997379} { return {} }
        set r [dict create esdf_slice_enable [read_i32_le $b 4] voxel_size_mm [read_i32_le $b 8] slice_height_mm [read_i32_le $b 12] clear_radius_mm [read_i32_le $b 16] mesh_rate_hz [read_i32_le $b 20]]
        if {[nvblox_mesh_slice_cmd_validate $r]} { return $r }; return {}
    }
    proc nitros_perf_telemetry_sample {} { return [dict create vslam_state_code 1 tracked_features 420 tensor_height_px 480 tensor_width_px 640 pipeline_lat_us 4800] }
    proc nitros_perf_telemetry_validate {r} {
        if {[catch {dict size $r}]} { return 0 }
        if {![dict exists $r vslam_state_code] || ![is_int_in [dict get $r vslam_state_code] 0 4]} { return 0 }
        if {![dict exists $r tracked_features] || ![is_int_in [dict get $r tracked_features] 0 8192]} { return 0 }
        if {![dict exists $r tensor_height_px] || ![is_int_in [dict get $r tensor_height_px] 64 4096]} { return 0 }
        if {![dict exists $r tensor_width_px] || ![is_int_in [dict get $r tensor_width_px] 64 4096]} { return 0 }
        if {![dict exists $r pipeline_lat_us] || ![is_int_in [dict get $r pipeline_lat_us] 100 100000]} { return 0 }
        return 1
    }
    proc nitros_perf_telemetry_encode {r} {
        if {![nitros_perf_telemetry_validate $r]} { return {} }
        set out [write_i32_le 1464997380]
        foreach _wb [write_i32_le [dict get $r vslam_state_code]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tracked_features]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tensor_height_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r tensor_width_px]] { lappend out $_wb }
        foreach _wb [write_i32_le [dict get $r pipeline_lat_us]] { lappend out $_wb }
        return $out
    }
    proc nitros_perf_telemetry_decode {b} {
        if {![is_bytes24 $b] || [read_i32_le $b 0] != 1464997380} { return {} }
        set r [dict create vslam_state_code [read_i32_le $b 4] tracked_features [read_i32_le $b 8] tensor_height_px [read_i32_le $b 12] tensor_width_px [read_i32_le $b 16] pipeline_lat_us [read_i32_le $b 20]]
        if {[nitros_perf_telemetry_validate $r]} { return $r }; return {}
    }
    variable _nitros_graph_lifecycle_client_seq 1
    proc nitros_graph_lifecycle_client_activate_nitros_pipeline {cmd {cap 0} {mem 0} {transport {}}} {
        variable _nitros_graph_lifecycle_client_seq
        set wire [nitros_graph_config_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_nitros_graph_lifecycle_client_seq; incr _nitros_graph_lifecycle_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _visual_slam_tracking_client_seq 1
    proc visual_slam_tracking_client_run_visual_slam_reset {cmd {cap 0} {mem 0} {transport {}}} {
        variable _visual_slam_tracking_client_seq
        set wire [visual_slam_pose_query_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_visual_slam_tracking_client_seq; incr _visual_slam_tracking_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _nvblox_reconstruction_client_seq 1
    proc nvblox_reconstruction_client_update_nvblox_esdf_slice {cmd {cap 0} {mem 0} {transport {}}} {
        variable _nvblox_reconstruction_client_seq
        set wire [nvblox_mesh_slice_cmd_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_nvblox_reconstruction_client_seq; incr _nvblox_reconstruction_client_seq
        return [submit_command_seq $seq $wire $cap $mem $transport]
    }
    variable _nitros_perf_telemetry_client_seq 1
    proc nitros_perf_telemetry_client_decode_tensor_and_slam_metrics {cmd {cap 0} {mem 0} {transport {}}} {
        variable _nitros_perf_telemetry_client_seq
        set wire [nitros_perf_telemetry_encode $cmd]
        if {[llength $wire] == 0} { return [list 22 {}] }
        set seq $_nitros_perf_telemetry_client_seq; incr _nitros_perf_telemetry_client_seq
        return [submit_feedback_seq $seq $wire $cap $mem $transport]
    }
    variable mujoco_submit_bytes 288
    variable mujoco_result_bytes 40
    variable mujoco_status_out_of_range 13
    variable mujoco_nq 7
    variable mujoco_nv 7
    variable mujoco_nu 7
    variable mujoco_direct_steps 128
    variable native_method_chunks [list \
        ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections," \
    ]
    variable native_group_chunks [list \
        ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces," \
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
