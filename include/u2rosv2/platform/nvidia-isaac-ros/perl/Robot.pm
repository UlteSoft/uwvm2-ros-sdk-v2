package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/nvidia-isaac-ros/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1";
our $DEFAULT_VERSION = 196864;
our $DEFAULT_PROFILE_ID = 3259767355;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 1;
our $WIRE_TYPE_COUNT = 1;
our $OFFICIAL_RECORD_COUNT = 18;
our $OFFICIAL_CONSTANT_COUNT = 13;
our $ROUTE_COUNT = 3;
our $ROUTE_SAMPLE_COUNT = 3;
our $FEEDBACK_ROUTE_COUNT = 1;
our $COMMAND_ROUTE_COUNT = 2;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "nvidia_isaac_ros.version", "nvidia_isaac_ros.profile", "nvidia_isaac_ros.wire.decode", "nvidia_isaac_ros.wire.encode",
    "nvidia_isaac_ros.feedback.submit", "nvidia_isaac_ros.feedback.take", "nvidia_isaac_ros.command.submit", "nvidia_isaac_ros.command.result"
);
our %PROFILES = (
    "PROFILE_ISAAC_ROS_3_1_0" => 3259767355
);
our %WIRE_TYPES = (
    "WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE" => 1
);
our %OFFICIAL_CONSTANTS = (
    "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN" => 0, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS" => 1, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED" => 2, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32" => 9,
    "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8" => 2, "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST" => 1000, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT" => 2, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED" => 1,
    "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST" => 3, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64" => 10, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32" => 5, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED" => 0,
    "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST" => 0
);
our @OFFICIAL_RECORDS = (
    "isaac_ros_tensor_list_interfaces/TensorShape", "isaac_ros_tensor_list_interfaces/msg/TensorShape", "isaac_ros_tensor_list_interfaces/msg/Tensor", "isaac_ros_tensor_list_interfaces/msg/TensorList",
    "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus", "isaac_ros_visual_slam_interfaces/srv/Reset_Request", "isaac_ros_visual_slam_interfaces/srv/Reset_Response", "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request",
    "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagDetection", "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray", "nvblox_msgs/msg/DistanceMapSlice",
    "nvblox_msgs/msg/Mesh", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response", "nvblox_msgs/srv/FilePath_Request",
    "nvblox_msgs/srv/FilePath_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagInfo"
);
our @ROUTES = (
    "/nvidia_isaac_ros/read", "/nvidia_isaac_ros/call", "/nvidia_isaac_ros/publish"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/nvidia_isaac_ros/read" => 'feedback',
    "/nvidia_isaac_ros/call" => 'command',
    "/nvidia_isaac_ros/publish" => 'command',
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 1, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 128, 2, 0, 0);
my @RECORD_FIELDS = (
    { name => "rank", num => 0, idx => 0, off => 4, w => 1, big => 0, sample => [2] },
    { name => "dims", num => 1, idx => 1, off => 16, w => 4, big => 0, sample => [128, 2, 0, 0] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('nvidia_isaac_ros.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('nvidia_isaac_ros.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 8;
our $DOMAIN_CONTROL_HZ = 120;
our $NITROS_GRAPH_UNCONFIGURED = 1;
our $NITROS_GRAPH_ACTIVE = 3;
our $NITROS_GPU_ZERO_COPY = 1;
our $VSLAM_TRACKING_OK = 1;
our $VSLAM_TRACKING_LOST = 2;
our $NVBLOX_ESDF_READY = 1;
our $APRILTAG_DETECTOR_ON = 1;
our $ISAAC_ROS_SUCCESS = 0;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub nitros_graph_config_cmd_sample { return { graph_state_req => 3, zero_copy_gpu_bit => 1, pool_slots_cnt => 32, cuda_device_idx => 0, fps_target_hz => 60 }; }
sub nitros_graph_config_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{graph_state_req}, 1, 4); return 0 unless _wros_is_int_in($r->{zero_copy_gpu_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{pool_slots_cnt}, 4, 128); return 0 unless _wros_is_int_in($r->{cuda_device_idx}, 0, 7); return 0 unless _wros_is_int_in($r->{fps_target_hz}, 10, 240); return 1; }
sub nitros_graph_config_cmd_encode { my ($r) = @_; return undef unless nitros_graph_config_cmd_validate($r); return [_wros_i32_le_bytes(1464997377), _wros_i32_le_bytes($r->{graph_state_req}), _wros_i32_le_bytes($r->{zero_copy_gpu_bit}), _wros_i32_le_bytes($r->{pool_slots_cnt}), _wros_i32_le_bytes($r->{cuda_device_idx}), _wros_i32_le_bytes($r->{fps_target_hz})]; }
sub nitros_graph_config_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464997377; my $r = { graph_state_req => _wros_read_i32_le($b, 4), zero_copy_gpu_bit => _wros_read_i32_le($b, 8), pool_slots_cnt => _wros_read_i32_le($b, 12), cuda_device_idx => _wros_read_i32_le($b, 16), fps_target_hz => _wros_read_i32_le($b, 20) }; return nitros_graph_config_cmd_validate($r) ? $r : undef; }
sub NitrosGraphConfigCmd { return nitros_graph_config_cmd_sample(); }
sub visual_slam_pose_query_cmd_sample { return { tracking_op_code => 1, imu_fusion_bit => 1, init_x_mm => 0, init_y_mm => 0, init_yaw_mrad => 0 }; }
sub visual_slam_pose_query_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{tracking_op_code}, 0, 4); return 0 unless _wros_is_int_in($r->{imu_fusion_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{init_x_mm}, -100000, 100000); return 0 unless _wros_is_int_in($r->{init_y_mm}, -100000, 100000); return 0 unless _wros_is_int_in($r->{init_yaw_mrad}, -3142, 3142); return 1; }
sub visual_slam_pose_query_cmd_encode { my ($r) = @_; return undef unless visual_slam_pose_query_cmd_validate($r); return [_wros_i32_le_bytes(1464997378), _wros_i32_le_bytes($r->{tracking_op_code}), _wros_i32_le_bytes($r->{imu_fusion_bit}), _wros_i32_le_bytes($r->{init_x_mm}), _wros_i32_le_bytes($r->{init_y_mm}), _wros_i32_le_bytes($r->{init_yaw_mrad})]; }
sub visual_slam_pose_query_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464997378; my $r = { tracking_op_code => _wros_read_i32_le($b, 4), imu_fusion_bit => _wros_read_i32_le($b, 8), init_x_mm => _wros_read_i32_le($b, 12), init_y_mm => _wros_read_i32_le($b, 16), init_yaw_mrad => _wros_read_i32_le($b, 20) }; return visual_slam_pose_query_cmd_validate($r) ? $r : undef; }
sub VisualSlamPoseQueryCmd { return visual_slam_pose_query_cmd_sample(); }
sub nvblox_mesh_slice_cmd_sample { return { esdf_slice_enable => 1, voxel_size_mm => 50, slice_height_mm => 450, clear_radius_mm => 8000, mesh_rate_hz => 10 }; }
sub nvblox_mesh_slice_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{esdf_slice_enable}, 0, 1); return 0 unless _wros_is_int_in($r->{voxel_size_mm}, 10, 500); return 0 unless _wros_is_int_in($r->{slice_height_mm}, -500, 3000); return 0 unless _wros_is_int_in($r->{clear_radius_mm}, 500, 50000); return 0 unless _wros_is_int_in($r->{mesh_rate_hz}, 1, 60); return 1; }
sub nvblox_mesh_slice_cmd_encode { my ($r) = @_; return undef unless nvblox_mesh_slice_cmd_validate($r); return [_wros_i32_le_bytes(1464997379), _wros_i32_le_bytes($r->{esdf_slice_enable}), _wros_i32_le_bytes($r->{voxel_size_mm}), _wros_i32_le_bytes($r->{slice_height_mm}), _wros_i32_le_bytes($r->{clear_radius_mm}), _wros_i32_le_bytes($r->{mesh_rate_hz})]; }
sub nvblox_mesh_slice_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464997379; my $r = { esdf_slice_enable => _wros_read_i32_le($b, 4), voxel_size_mm => _wros_read_i32_le($b, 8), slice_height_mm => _wros_read_i32_le($b, 12), clear_radius_mm => _wros_read_i32_le($b, 16), mesh_rate_hz => _wros_read_i32_le($b, 20) }; return nvblox_mesh_slice_cmd_validate($r) ? $r : undef; }
sub NvbloxMeshSliceCmd { return nvblox_mesh_slice_cmd_sample(); }
sub nitros_perf_telemetry_sample { return { vslam_state_code => 1, tracked_features => 420, tensor_height_px => 480, tensor_width_px => 640, pipeline_lat_us => 4800 }; }
sub nitros_perf_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{vslam_state_code}, 0, 4); return 0 unless _wros_is_int_in($r->{tracked_features}, 0, 8192); return 0 unless _wros_is_int_in($r->{tensor_height_px}, 64, 4096); return 0 unless _wros_is_int_in($r->{tensor_width_px}, 64, 4096); return 0 unless _wros_is_int_in($r->{pipeline_lat_us}, 100, 100000); return 1; }
sub nitros_perf_telemetry_encode { my ($r) = @_; return undef unless nitros_perf_telemetry_validate($r); return [_wros_i32_le_bytes(1464997380), _wros_i32_le_bytes($r->{vslam_state_code}), _wros_i32_le_bytes($r->{tracked_features}), _wros_i32_le_bytes($r->{tensor_height_px}), _wros_i32_le_bytes($r->{tensor_width_px}), _wros_i32_le_bytes($r->{pipeline_lat_us})]; }
sub nitros_perf_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464997380; my $r = { vslam_state_code => _wros_read_i32_le($b, 4), tracked_features => _wros_read_i32_le($b, 8), tensor_height_px => _wros_read_i32_le($b, 12), tensor_width_px => _wros_read_i32_le($b, 16), pipeline_lat_us => _wros_read_i32_le($b, 20) }; return nitros_perf_telemetry_validate($r) ? $r : undef; }
sub NitrosPerfTelemetry { return nitros_perf_telemetry_sample(); }
sub new_nitros_graph_lifecycle_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::NitrosGraphLifecycleClient'; }
package UwRosV2::PlatformRobot::NitrosGraphLifecycleClient;
sub activate_nitros_pipeline { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::nitros_graph_config_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_visual_slam_tracking_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::VisualSlamTrackingClient'; }
package UwRosV2::PlatformRobot::VisualSlamTrackingClient;
sub run_visual_slam_reset { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::visual_slam_pose_query_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_nvblox_reconstruction_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::NvbloxReconstructionClient'; }
package UwRosV2::PlatformRobot::NvbloxReconstructionClient;
sub update_nvblox_esdf_slice { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::nvblox_mesh_slice_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_nitros_perf_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::NitrosPerfTelemetryClient'; }
package UwRosV2::PlatformRobot::NitrosPerfTelemetryClient;
sub decode_tensor_and_slam_metrics { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::nitros_perf_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 7;
our $MUJOCO_NV = 7;
our $MUJOCO_NU = 7;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
