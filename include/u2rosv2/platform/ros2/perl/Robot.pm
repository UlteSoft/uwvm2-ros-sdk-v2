package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/ros2/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros2.v1";
our $DEFAULT_VERSION = 131072;
our $DEFAULT_PROFILE_ID = 1436092777;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 4;
our $WIRE_TYPE_COUNT = 6;
our $OFFICIAL_RECORD_COUNT = 21;
our $OFFICIAL_CONSTANT_COUNT = 13;
our $ROUTE_COUNT = 17;
our $ROUTE_SAMPLE_COUNT = 12;
our $FEEDBACK_ROUTE_COUNT = 13;
our $COMMAND_ROUTE_COUNT = 4;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "ros2.version", "ros2.profile", "ros2.wire.decode", "ros2.wire.encode",
    "ros2.feedback.submit", "ros2.feedback.take", "ros2.command.submit", "ros2.command.result"
);
our %PROFILES = (
    "PROFILE_HUMBLE_2_0_0" => 3154917560, "PROFILE_JAZZY_2_0_0" => 1436092777, "PROFILE_KHI_ROS2_1_0_0" => 2383469745, "PROFILE_MELFA_ROS2_1_0_0" => 1090713434
);
our %WIRE_TYPES = (
    "WIRE_TYPE_BUILTIN_INTERFACES_DURATION" => 1, "WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT" => 391925530, "WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO" => 1673698667, "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE" => 3875915072,
    "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE" => 3450438218, "WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE" => 1865653082
);
our %OFFICIAL_CONSTANTS = (
    "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" => 1, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" => 2, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" => 3, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" => 4,
    "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" => 1, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" => 3, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4,
    "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" => 4, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" => 2, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6
);
our @OFFICIAL_RECORDS = (
    "builtin_interfaces/Duration", "khi_msgs/msg/ActualCurrent", "khi_msgs/msg/ErrorInfo", "melfa_msgs/msg/ControlMode",
    "melfa_msgs/msg/ControllerType", "melfa_msgs/msg/GpioState", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time",
    "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
    "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/srv/ChangeState_Request", "lifecycle_msgs/srv/ChangeState_Response",
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
    "unique_identifier_msgs/msg/UUID"
);
our @ROUTES = (
    "/ros2/read", "/ros2/read", "/ros2/publish", "/ros2/publish",
    "/ros2/call", "/ros2/call", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info",
    "/gpio_controller/controller_type", "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/ros2/read" => 'feedback',
    "/khi_controller0/khi_publisher/actual_current" => 'feedback',
    "/khi_controller0/khi_publisher/error_info" => 'feedback',
    "/gpio_controller/controller_type" => 'feedback',
    "/gpio_controller/hand_io_state" => 'feedback',
    "/gpio_controller/io_control_mode" => 'feedback',
    "/gpio_controller/io_unit_state" => 'feedback',
    "/ros2/publish" => 'command',
    "/ros2/call" => 'command',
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
our @SAMPLE_FRAME = (0, 1, 0, 0, 254, 255, 255, 255, 0, 163, 225, 17);
my @RECORD_FIELDS = (
    { name => "sec", num => 0, idx => 0, off => 4, w => 4, big => 0, sample => [254, 255, 255, 255] },
    { name => "nanosec", num => 1, idx => 0, off => 8, w => 4, big => 0, sample => [0, 163, 225, 17] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('ros2.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('ros2.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('ros2.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('ros2.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('ros2.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('ros2.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('ros2.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('ros2.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 8;
our $DOMAIN_CONTROL_HZ = 500;
our $ROS2_LC_UNCONFIGURED = 1;
our $ROS2_LC_INACTIVE = 2;
our $ROS2_LC_ACTIVE = 3;
our $ROS2_LC_FINALIZED = 4;
our $ROS2_QOS_SYSTEM_DEFAULT = 0;
our $ROS2_QOS_SENSOR_DATA = 1;
our $ROS2_QOS_RELIABLE = 1;
our $ROS2_ACTION_EXECUTING = 2;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub ros2_lifecycle_transition_cmd_sample { return { transition_id => 3, target_state_id => 3, intra_process_bit => 1, executor_threads => 1, liveliness_ms => 500 }; }
sub ros2_lifecycle_transition_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{transition_id}, 1, 7); return 0 unless _wros_is_int_in($r->{target_state_id}, 1, 4); return 0 unless _wros_is_int_in($r->{intra_process_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{executor_threads}, 1, 16); return 0 unless _wros_is_int_in($r->{liveliness_ms}, 10, 10000); return 1; }
sub ros2_lifecycle_transition_cmd_encode { my ($r) = @_; return undef unless ros2_lifecycle_transition_cmd_validate($r); return [_wros_i32_le_bytes(1464999169), _wros_i32_le_bytes($r->{transition_id}), _wros_i32_le_bytes($r->{target_state_id}), _wros_i32_le_bytes($r->{intra_process_bit}), _wros_i32_le_bytes($r->{executor_threads}), _wros_i32_le_bytes($r->{liveliness_ms})]; }
sub ros2_lifecycle_transition_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464999169; my $r = { transition_id => _wros_read_i32_le($b, 4), target_state_id => _wros_read_i32_le($b, 8), intra_process_bit => _wros_read_i32_le($b, 12), executor_threads => _wros_read_i32_le($b, 16), liveliness_ms => _wros_read_i32_le($b, 20) }; return ros2_lifecycle_transition_cmd_validate($r) ? $r : undef; }
sub Ros2LifecycleTransitionCmd { return ros2_lifecycle_transition_cmd_sample(); }
sub ros2_qos_publish_cmd_sample { return { reliability_code => 1, durability_code => 1, history_depth => 10, deadline_ms => 20, duration_sec => 2 }; }
sub ros2_qos_publish_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{reliability_code}, 0, 2); return 0 unless _wros_is_int_in($r->{durability_code}, 0, 2); return 0 unless _wros_is_int_in($r->{history_depth}, 1, 1024); return 0 unless _wros_is_int_in($r->{deadline_ms}, 1, 10000); return 0 unless _wros_is_int_in($r->{duration_sec}, 0, 86400); return 1; }
sub ros2_qos_publish_cmd_encode { my ($r) = @_; return undef unless ros2_qos_publish_cmd_validate($r); return [_wros_i32_le_bytes(1464999170), _wros_i32_le_bytes($r->{reliability_code}), _wros_i32_le_bytes($r->{durability_code}), _wros_i32_le_bytes($r->{history_depth}), _wros_i32_le_bytes($r->{deadline_ms}), _wros_i32_le_bytes($r->{duration_sec})]; }
sub ros2_qos_publish_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464999170; my $r = { reliability_code => _wros_read_i32_le($b, 4), durability_code => _wros_read_i32_le($b, 8), history_depth => _wros_read_i32_le($b, 12), deadline_ms => _wros_read_i32_le($b, 16), duration_sec => _wros_read_i32_le($b, 20) }; return ros2_qos_publish_cmd_validate($r) ? $r : undef; }
sub Ros2QosPublishCmd { return ros2_qos_publish_cmd_sample(); }
sub ros2_action_goal_cmd_sample { return { goal_op_code => 1, uuid_tag_hi => 2048, feedback_rate_hz => 50, timeout_ms => 5000, cancel_all_bit => 0 }; }
sub ros2_action_goal_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{goal_op_code}, 1, 4); return 0 unless _wros_is_int_in($r->{uuid_tag_hi}, 1, 999999); return 0 unless _wros_is_int_in($r->{feedback_rate_hz}, 1, 500); return 0 unless _wros_is_int_in($r->{timeout_ms}, 10, 60000); return 0 unless _wros_is_int_in($r->{cancel_all_bit}, 0, 1); return 1; }
sub ros2_action_goal_cmd_encode { my ($r) = @_; return undef unless ros2_action_goal_cmd_validate($r); return [_wros_i32_le_bytes(1464999171), _wros_i32_le_bytes($r->{goal_op_code}), _wros_i32_le_bytes($r->{uuid_tag_hi}), _wros_i32_le_bytes($r->{feedback_rate_hz}), _wros_i32_le_bytes($r->{timeout_ms}), _wros_i32_le_bytes($r->{cancel_all_bit})]; }
sub ros2_action_goal_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464999171; my $r = { goal_op_code => _wros_read_i32_le($b, 4), uuid_tag_hi => _wros_read_i32_le($b, 8), feedback_rate_hz => _wros_read_i32_le($b, 12), timeout_ms => _wros_read_i32_le($b, 16), cancel_all_bit => _wros_read_i32_le($b, 20) }; return ros2_action_goal_cmd_validate($r) ? $r : undef; }
sub Ros2ActionGoalCmd { return ros2_action_goal_cmd_sample(); }
sub ros2_executor_telemetry_sample { return { lifecycle_state_id => 3, dur_sec => 4, dur_subsec_us => 50000, qos_deadline_missed => 0, executor_jitter_us => 42 }; }
sub ros2_executor_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{lifecycle_state_id}, 1, 4); return 0 unless _wros_is_int_in($r->{dur_sec}, -1000000, 1000000); return 0 unless _wros_is_int_in($r->{dur_subsec_us}, 0, 999999); return 0 unless _wros_is_int_in($r->{qos_deadline_missed}, 0, 10000); return 0 unless _wros_is_int_in($r->{executor_jitter_us}, 0, 50000); return 1; }
sub ros2_executor_telemetry_encode { my ($r) = @_; return undef unless ros2_executor_telemetry_validate($r); return [_wros_i32_le_bytes(1464999172), _wros_i32_le_bytes($r->{lifecycle_state_id}), _wros_i32_le_bytes($r->{dur_sec}), _wros_i32_le_bytes($r->{dur_subsec_us}), _wros_i32_le_bytes($r->{qos_deadline_missed}), _wros_i32_le_bytes($r->{executor_jitter_us})]; }
sub ros2_executor_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464999172; my $r = { lifecycle_state_id => _wros_read_i32_le($b, 4), dur_sec => _wros_read_i32_le($b, 8), dur_subsec_us => _wros_read_i32_le($b, 12), qos_deadline_missed => _wros_read_i32_le($b, 16), executor_jitter_us => _wros_read_i32_le($b, 20) }; return ros2_executor_telemetry_validate($r) ? $r : undef; }
sub Ros2ExecutorTelemetry { return ros2_executor_telemetry_sample(); }
sub new_ros2_lifecycle_node_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::Ros2LifecycleNodeClient'; }
package UwRosV2::PlatformRobot::Ros2LifecycleNodeClient;
sub trigger_lifecycle_transition { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ros2_lifecycle_transition_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ros2_qos_publisher_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::Ros2QosPublisherClient'; }
package UwRosV2::PlatformRobot::Ros2QosPublisherClient;
sub publish_with_qos_profile { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ros2_qos_publish_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ros2_action_service_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::Ros2ActionServiceClient'; }
package UwRosV2::PlatformRobot::Ros2ActionServiceClient;
sub send_goal_or_cancel_action { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ros2_action_goal_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_ros2_executor_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::Ros2ExecutorTelemetryClient'; }
package UwRosV2::PlatformRobot::Ros2ExecutorTelemetryClient;
sub read_duration_and_qos_metrics { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::ros2_executor_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 13;
our $MUJOCO_NV = 13;
our $MUJOCO_NU = 8;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,',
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
