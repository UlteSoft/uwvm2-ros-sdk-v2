package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/leju/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1";
our $DEFAULT_VERSION = 65536;
our $DEFAULT_PROFILE_ID = 1738202912;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 2;
our $WIRE_TYPE_COUNT = 1;
our $OFFICIAL_RECORD_COUNT = 17;
our $OFFICIAL_CONSTANT_COUNT = 13;
our $ROUTE_COUNT = 6;
our $ROUTE_SAMPLE_COUNT = 6;
our $FEEDBACK_ROUTE_COUNT = 2;
our $COMMAND_ROUTE_COUNT = 4;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "leju.version", "leju.profile", "leju.wire.decode", "leju.wire.encode",
    "leju.feedback.submit", "leju.feedback.take", "leju.command.submit", "leju.command.result"
);
our %PROFILES = (
    "PROFILE_KUAVO_ROS2_1_0_0" => 3019308907, "PROFILE_KUAVO_1_0_0" => 1738202912
);
our %WIRE_TYPES = (
    "WIRE_TYPE_KUAVO_MSGS_BATTERYINFO" => 1
);
our %OFFICIAL_CONSTANTS = (
    "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP" => 0, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO" => 1, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN" => 2, "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING" => 0,
    "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING" => 1, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT" => 0, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT" => 1, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT" => 2,
    "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE" => 0, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK" => 1, "CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ" => 500, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL" => 3,
    "CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK" => 0
);
our @OFFICIAL_RECORDS = (
    "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
    "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
    "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
    "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
    "kuavo_msgs/srv/fkSrv_Response"
);
our @ROUTES = (
    "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
    "/leju/call", "/leju/publish"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/leju/read" => 'feedback',
    "/leju/publish" => 'command',
    "/leju/call" => 'command',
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
our @SAMPLE_FRAME = (0, 110, 190, 0, 0, 204, 247, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 253, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "voltage", num => 1, idx => 0, off => 1, w => 4, big => 0, sample => [110, 190, 0, 0] },
    { name => "current", num => 2, idx => 0, off => 5, w => 4, big => 0, sample => [204, 247, 255, 255] },
    { name => "percentage", num => 5, idx => 0, off => 17, w => 1, big => 0, sample => [65] },
    { name => "temperatures", num => 8, idx => 1, off => 26, w => 2, big => 0, sample => [253, 255] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('leju.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('leju.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('leju.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('leju.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('leju.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('leju.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('leju.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('leju.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 28;
our $DOMAIN_CONTROL_HZ = 500;
our $KUAVO_PHASE_PASSIVE = 0;
our $KUAVO_PHASE_STAND = 1;
our $KUAVO_PHASE_TROT_WALK = 2;
our $KUAVO_PHASE_ARM_TRAJ = 3;
our $KUAVO_ARM_MODE_AUTO = 2;
our $KUAVO_HAND_SIDE_LEFT = 0;
our $KUAVO_HAND_SIDE_RIGHT = 1;
our $KUAVO_BMS_NORMAL = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub kuavo_phase_mode_cmd_sample { return { gait_phase_code => 2, arm_ctrl_mode => 2, chassis_enable_bit => 1, calib_zero_bit => 0, watchdog_ms => 100 }; }
sub kuavo_phase_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{gait_phase_code}, 0, 6); return 0 unless _wros_is_int_in($r->{arm_ctrl_mode}, 0, 3); return 0 unless _wros_is_int_in($r->{chassis_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{calib_zero_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 10, 5000); return 1; }
sub kuavo_phase_mode_cmd_encode { my ($r) = @_; return undef unless kuavo_phase_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464996353), _wros_i32_le_bytes($r->{gait_phase_code}), _wros_i32_le_bytes($r->{arm_ctrl_mode}), _wros_i32_le_bytes($r->{chassis_enable_bit}), _wros_i32_le_bytes($r->{calib_zero_bit}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub kuavo_phase_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996353; my $r = { gait_phase_code => _wros_read_i32_le($b, 4), arm_ctrl_mode => _wros_read_i32_le($b, 8), chassis_enable_bit => _wros_read_i32_le($b, 12), calib_zero_bit => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return kuavo_phase_mode_cmd_validate($r) ? $r : undef; }
sub KuavoPhaseModeCmd { return kuavo_phase_mode_cmd_sample(); }
sub kuavo_whole_body_joint_cmd_sample { return { joint_slot_idx => 4, q_des_mrad => 320, dq_des_mrad_s => 600, cmd_vx_mm_s => 450, cmd_wz_mrad_s => 0 }; }
sub kuavo_whole_body_joint_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{joint_slot_idx}, 0, 27); return 0 unless _wros_is_int_in($r->{q_des_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{dq_des_mrad_s}, -8000, 8000); return 0 unless _wros_is_int_in($r->{cmd_vx_mm_s}, -1200, 1500); return 0 unless _wros_is_int_in($r->{cmd_wz_mrad_s}, -1200, 1200); return 1; }
sub kuavo_whole_body_joint_cmd_encode { my ($r) = @_; return undef unless kuavo_whole_body_joint_cmd_validate($r); return [_wros_i32_le_bytes(1464996354), _wros_i32_le_bytes($r->{joint_slot_idx}), _wros_i32_le_bytes($r->{q_des_mrad}), _wros_i32_le_bytes($r->{dq_des_mrad_s}), _wros_i32_le_bytes($r->{cmd_vx_mm_s}), _wros_i32_le_bytes($r->{cmd_wz_mrad_s})]; }
sub kuavo_whole_body_joint_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996354; my $r = { joint_slot_idx => _wros_read_i32_le($b, 4), q_des_mrad => _wros_read_i32_le($b, 8), dq_des_mrad_s => _wros_read_i32_le($b, 12), cmd_vx_mm_s => _wros_read_i32_le($b, 16), cmd_wz_mrad_s => _wros_read_i32_le($b, 20) }; return kuavo_whole_body_joint_cmd_validate($r) ? $r : undef; }
sub KuavoWholeBodyJointCmd { return kuavo_whole_body_joint_cmd_sample(); }
sub kuavo_dex_hand_head_cmd_sample { return { hand_side_code => 1, finger_mask => 31, grasp_permille => 700, head_yaw_mrad => 100, head_pitch_mrad => -150 }; }
sub kuavo_dex_hand_head_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{hand_side_code}, 0, 1); return 0 unless _wros_is_int_in($r->{finger_mask}, 0, 63); return 0 unless _wros_is_int_in($r->{grasp_permille}, 0, 1000); return 0 unless _wros_is_int_in($r->{head_yaw_mrad}, -1200, 1200); return 0 unless _wros_is_int_in($r->{head_pitch_mrad}, -600, 600); return 1; }
sub kuavo_dex_hand_head_cmd_encode { my ($r) = @_; return undef unless kuavo_dex_hand_head_cmd_validate($r); return [_wros_i32_le_bytes(1464996355), _wros_i32_le_bytes($r->{hand_side_code}), _wros_i32_le_bytes($r->{finger_mask}), _wros_i32_le_bytes($r->{grasp_permille}), _wros_i32_le_bytes($r->{head_yaw_mrad}), _wros_i32_le_bytes($r->{head_pitch_mrad})]; }
sub kuavo_dex_hand_head_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996355; my $r = { hand_side_code => _wros_read_i32_le($b, 4), finger_mask => _wros_read_i32_le($b, 8), grasp_permille => _wros_read_i32_le($b, 12), head_yaw_mrad => _wros_read_i32_le($b, 16), head_pitch_mrad => _wros_read_i32_le($b, 20) }; return kuavo_dex_hand_head_cmd_validate($r) ? $r : undef; }
sub KuavoDexHandHeadCmd { return kuavo_dex_hand_head_cmd_sample(); }
sub kuavo_humanoid_telemetry_sample { return { gait_phase_code => 2, pack_voltage_mv => 51200, batt_soc_pct => 86, joint_q_mrad => 318, temp_max_mc => 38500 }; }
sub kuavo_humanoid_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{gait_phase_code}, 0, 6); return 0 unless _wros_is_int_in($r->{pack_voltage_mv}, 38000, 58800); return 0 unless _wros_is_int_in($r->{batt_soc_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{joint_q_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{temp_max_mc}, -10000, 90000); return 1; }
sub kuavo_humanoid_telemetry_encode { my ($r) = @_; return undef unless kuavo_humanoid_telemetry_validate($r); return [_wros_i32_le_bytes(1464996356), _wros_i32_le_bytes($r->{gait_phase_code}), _wros_i32_le_bytes($r->{pack_voltage_mv}), _wros_i32_le_bytes($r->{batt_soc_pct}), _wros_i32_le_bytes($r->{joint_q_mrad}), _wros_i32_le_bytes($r->{temp_max_mc})]; }
sub kuavo_humanoid_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464996356; my $r = { gait_phase_code => _wros_read_i32_le($b, 4), pack_voltage_mv => _wros_read_i32_le($b, 8), batt_soc_pct => _wros_read_i32_le($b, 12), joint_q_mrad => _wros_read_i32_le($b, 16), temp_max_mc => _wros_read_i32_le($b, 20) }; return kuavo_humanoid_telemetry_validate($r) ? $r : undef; }
sub KuavoHumanoidTelemetry { return kuavo_humanoid_telemetry_sample(); }
sub new_kuavo_phase_lifecycle_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KuavoPhaseLifecycleClient'; }
package UwRosV2::PlatformRobot::KuavoPhaseLifecycleClient;
sub change_gait_phase_and_arm_mode { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuavo_phase_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuavo_whole_body_motion_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KuavoWholeBodyMotionClient'; }
package UwRosV2::PlatformRobot::KuavoWholeBodyMotionClient;
sub publish_whole_body_cmd { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuavo_whole_body_joint_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuavo_dex_hand_head_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KuavoDexHandHeadClient'; }
package UwRosV2::PlatformRobot::KuavoDexHandHeadClient;
sub control_dex_hand_and_head { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuavo_dex_hand_head_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_kuavo_humanoid_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::KuavoHumanoidTelemetryClient'; }
package UwRosV2::PlatformRobot::KuavoHumanoidTelemetryClient;
sub read_battery_and_sensors { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::kuavo_humanoid_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 15;
our $MUJOCO_NV = 13;
our $MUJOCO_NU = 3;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',kuavo_msgs,kuavo_sdk,',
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
