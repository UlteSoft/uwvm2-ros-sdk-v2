package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/limx/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.limx.v1";
our $DEFAULT_VERSION = 65536;
our $DEFAULT_PROFILE_ID = 1313700722;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 2;
our $WIRE_TYPE_COUNT = 1;
our $OFFICIAL_RECORD_COUNT = 18;
our $OFFICIAL_CONSTANT_COUNT = 13;
our $ROUTE_COUNT = 6;
our $ROUTE_SAMPLE_COUNT = 6;
our $FEEDBACK_ROUTE_COUNT = 2;
our $COMMAND_ROUTE_COUNT = 4;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "limx.version", "limx.profile", "limx.wire.decode", "limx.wire.encode",
    "limx.feedback.submit", "limx.feedback.take", "limx.command.submit", "limx.command.result"
);
our %PROFILES = (
    "PROFILE_LIMXSDK_ROS2_1_0_0" => 3293243281, "PROFILE_LIMXSDK_1_0_0" => 1313700722
);
our %WIRE_TYPES = (
    "WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT" => 1
);
our %OFFICIAL_CONSTANTS = (
    "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO" => 0, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND" => 1, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK" => 2, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING" => 3,
    "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK" => 0, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN" => 1, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR" => 2, "CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF" => 6,
    "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION" => 4, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL" => 3, "CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF" => 31, "CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF" => 8,
    "CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ" => 500
);
our @OFFICIAL_RECORDS = (
    "limxsdk::msg::perception_msgs::HeightEstimateResult", "limxsdk::msg::RobotCmd", "limxsdk::msg::RobotState", "limxsdk::msg::ImuData",
    "limxsdk::msg::SensorJoy", "limxsdk::msg::DiagnosticValue", "limxsdk::msg::TwistCmd", "limxsdk::msg::WheelState",
    "limxsdk::msg::MotorControlParam", "limxsdk::msg::SafetyLimit", "limxsdk::msg::CalibrationRequest", "limxsdk::msg::CalibrationResponse",
    "limxsdk::srv::SetModeRequest", "limxsdk::srv::SetModeResponse", "limxsdk::srv::CalibrateImuRequest", "limxsdk::srv::CalibrateImuResponse",
    "limxsdk::msg::FootContactState", "limxsdk::msg::PowerMetrics"
);
our @ROUTES = (
    "/limx/read", "/limx/read", "/limx/call", "/limx/publish",
    "/limx/publish", "/limx/call"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/limx/read" => 'feedback',
    "/limx/call" => 'command',
    "/limx/publish" => 'command',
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
our @SAMPLE_FRAME = (12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 228, 63, 5, 0, 0, 0, 102, 114, 97, 109, 101);
my @RECORD_FIELDS = (
    { name => "estimate_height", num => 4, idx => 0, off => 21, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 228, 63] },
    { name => "header_seq", num => 0, idx => 0, off => 0, w => 4, big => 0, sample => [12, 2, 0, 0] },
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
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 0, $f->{num}, $f->{idx}, $loc);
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('limx.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('limx.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('limx.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('limx.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('limx.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('limx.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('limx.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('limx.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 12;
our $DOMAIN_CONTROL_HZ = 1000;
our $LIMX_MODE_IDLE = 0;
our $LIMX_MODE_STAND = 1;
our $LIMX_MODE_WALK = 2;
our $LIMX_MODE_DAMPING = 3;
our $LIMX_MOTOR_KP_ACTIVE = 1;
our $LIMX_PERCEPT_FLAT = 0;
our $LIMX_PERCEPT_STAIRS = 1;
our $LIMX_IMU_CALIB_OK = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub limx_locomotion_mode_cmd_sample { return { loco_mode_code => 2, percept_mode_code => 1, motor_enable_bit => 1, stand_height_mm => 620, watchdog_ms => 50 }; }
sub limx_locomotion_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{loco_mode_code}, 0, 5); return 0 unless _wros_is_int_in($r->{percept_mode_code}, 0, 3); return 0 unless _wros_is_int_in($r->{motor_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{stand_height_mm}, 350, 850); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 5, 2000); return 1; }
sub limx_locomotion_mode_cmd_encode { my ($r) = @_; return undef unless limx_locomotion_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464996609), _wros_i32_le_bytes($r->{loco_mode_code}), _wros_i32_le_bytes($r->{percept_mode_code}), _wros_i32_le_bytes($r->{motor_enable_bit}), _wros_i32_le_bytes($r->{stand_height_mm}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub limx_locomotion_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996609; my $r = { loco_mode_code => _wros_read_i32_le($b, 4), percept_mode_code => _wros_read_i32_le($b, 8), motor_enable_bit => _wros_read_i32_le($b, 12), stand_height_mm => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return limx_locomotion_mode_cmd_validate($r) ? $r : undef; }
sub LimxLocomotionModeCmd { return limx_locomotion_mode_cmd_sample(); }
sub limx_point_foot_motor_cmd_sample { return { leg_slot_idx => 0, motor_idx => 2, q_des_mrad => -450, dq_des_mrad_s => 800, tau_ff_mnm => 9500 }; }
sub limx_point_foot_motor_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{leg_slot_idx}, 0, 1); return 0 unless _wros_is_int_in($r->{motor_idx}, 0, 11); return 0 unless _wros_is_int_in($r->{q_des_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{dq_des_mrad_s}, -12000, 12000); return 0 unless _wros_is_int_in($r->{tau_ff_mnm}, -80000, 80000); return 1; }
sub limx_point_foot_motor_cmd_encode { my ($r) = @_; return undef unless limx_point_foot_motor_cmd_validate($r); return [_wros_i32_le_bytes(1464996610), _wros_i32_le_bytes($r->{leg_slot_idx}), _wros_i32_le_bytes($r->{motor_idx}), _wros_i32_le_bytes($r->{q_des_mrad}), _wros_i32_le_bytes($r->{dq_des_mrad_s}), _wros_i32_le_bytes($r->{tau_ff_mnm})]; }
sub limx_point_foot_motor_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996610; my $r = { leg_slot_idx => _wros_read_i32_le($b, 4), motor_idx => _wros_read_i32_le($b, 8), q_des_mrad => _wros_read_i32_le($b, 12), dq_des_mrad_s => _wros_read_i32_le($b, 16), tau_ff_mnm => _wros_read_i32_le($b, 20) }; return limx_point_foot_motor_cmd_validate($r) ? $r : undef; }
sub LimxPointFootMotorCmd { return limx_point_foot_motor_cmd_sample(); }
sub limx_sensor_calib_cmd_sample { return { calib_action_code => 1, height_grid_hz => 30, imu_rate_hz => 500, frame_width_cells => 64, diag_verbose_bit => 1 }; }
sub limx_sensor_calib_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{calib_action_code}, 0, 3); return 0 unless _wros_is_int_in($r->{height_grid_hz}, 5, 100); return 0 unless _wros_is_int_in($r->{imu_rate_hz}, 100, 1000); return 0 unless _wros_is_int_in($r->{frame_width_cells}, 8, 256); return 0 unless _wros_is_int_in($r->{diag_verbose_bit}, 0, 1); return 1; }
sub limx_sensor_calib_cmd_encode { my ($r) = @_; return undef unless limx_sensor_calib_cmd_validate($r); return [_wros_i32_le_bytes(1464996611), _wros_i32_le_bytes($r->{calib_action_code}), _wros_i32_le_bytes($r->{height_grid_hz}), _wros_i32_le_bytes($r->{imu_rate_hz}), _wros_i32_le_bytes($r->{frame_width_cells}), _wros_i32_le_bytes($r->{diag_verbose_bit})]; }
sub limx_sensor_calib_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996611; my $r = { calib_action_code => _wros_read_i32_le($b, 4), height_grid_hz => _wros_read_i32_le($b, 8), imu_rate_hz => _wros_read_i32_le($b, 12), frame_width_cells => _wros_read_i32_le($b, 16), diag_verbose_bit => _wros_read_i32_le($b, 20) }; return limx_sensor_calib_cmd_validate($r) ? $r : undef; }
sub LimxSensorCalibCmd { return limx_sensor_calib_cmd_sample(); }
sub limx_diagnostic_telemetry_sample { return { loco_mode_code => 2, est_height_mm => 615, imu_pitch_mrad => 10, batt_voltage_mv => 50400, diag_fault_mask => 0 }; }
sub limx_diagnostic_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{loco_mode_code}, 0, 5); return 0 unless _wros_is_int_in($r->{est_height_mm}, 0, 1200); return 0 unless _wros_is_int_in($r->{imu_pitch_mrad}, -1570, 1570); return 0 unless _wros_is_int_in($r->{batt_voltage_mv}, 36000, 58800); return 0 unless _wros_is_int_in($r->{diag_fault_mask}, 0, 255); return 1; }
sub limx_diagnostic_telemetry_encode { my ($r) = @_; return undef unless limx_diagnostic_telemetry_validate($r); return [_wros_i32_le_bytes(1464996612), _wros_i32_le_bytes($r->{loco_mode_code}), _wros_i32_le_bytes($r->{est_height_mm}), _wros_i32_le_bytes($r->{imu_pitch_mrad}), _wros_i32_le_bytes($r->{batt_voltage_mv}), _wros_i32_le_bytes($r->{diag_fault_mask})]; }
sub limx_diagnostic_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996612; my $r = { loco_mode_code => _wros_read_i32_le($b, 4), est_height_mm => _wros_read_i32_le($b, 8), imu_pitch_mrad => _wros_read_i32_le($b, 12), batt_voltage_mv => _wros_read_i32_le($b, 16), diag_fault_mask => _wros_read_i32_le($b, 20) }; return limx_diagnostic_telemetry_validate($r) ? $r : undef; }
sub LimxDiagnosticTelemetry { return limx_diagnostic_telemetry_sample(); }
sub new_limx_stand_lifecycle_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::LimxStandLifecycleClient'; }
package UwRosV2::PlatformRobot::LimxStandLifecycleClient;
sub switch_locomotion_mode { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::limx_locomotion_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_limx_low_level_motor_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::LimxLowLevelMotorClient'; }
package UwRosV2::PlatformRobot::LimxLowLevelMotorClient;
sub publish_robot_cmd { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::limx_point_foot_motor_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_limx_imu_calibration_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::LimxImuCalibrationClient'; }
package UwRosV2::PlatformRobot::LimxImuCalibrationClient;
sub trigger_perception_and_calib { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::limx_sensor_calib_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_limx_diagnostic_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::LimxDiagnosticTelemetryClient'; }
package UwRosV2::PlatformRobot::LimxDiagnosticTelemetryClient;
sub decode_height_and_diag { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::limx_diagnostic_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 13;
our $MUJOCO_NV = 12;
our $MUJOCO_NU = 6;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',limxsdk,limxsdk::msg::perception_msgs,',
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
