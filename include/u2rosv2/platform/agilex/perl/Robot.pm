package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/agilex/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1";
our $DEFAULT_VERSION = 771;
our $DEFAULT_PROFILE_ID = 3566125322;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 14;
our $WIRE_TYPE_COUNT = 20;
our $OFFICIAL_RECORD_COUNT = 20;
our $OFFICIAL_CONSTANT_COUNT = 14;
our $ROUTE_COUNT = 89;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 66;
our $COMMAND_ROUTE_COUNT = 23;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "agilex.version", "agilex.profile", "agilex.wire.decode", "agilex.wire.encode",
    "agilex.feedback.submit", "agilex.feedback.take", "agilex.command.submit", "agilex.command.result"
);
our %PROFILES = (
    "PROFILE_BUNKER_ROS2_0_1_0" => 4088204024, "PROFILE_BUNKER_ROS_0_3_3" => 1158266563, "PROFILE_HUNTER_ROS2_0_0_0" => 602953770, "PROFILE_HUNTER_ROS_0_0_0" => 2556491372,
    "PROFILE_LIMO_ROS2_0_0_1" => 1803409470, "PROFILE_LIMO_ROS_0_0_0" => 2011160489, "PROFILE_RANGER_ROS2_0_0_1" => 3843848140, "PROFILE_RANGER_ROS_0_1_0" => 1994716960,
    "PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3" => 3115481864, "PROFILE_SCOUT_ROS2_0_1_0" => 2966649747, "PROFILE_SCOUT_ROS_0_3_3" => 3566125322, "PROFILE_TITAN_ROS_0_1_0" => 371417601,
    "PROFILE_TRACER_ROS2_0_1_0" => 3984242740, "PROFILE_TRACER_ROS_0_0_0" => 1704217659
);
our %WIRE_TYPES = (
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS" => 756478153, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS" => 1545351409, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE" => 1904982770,
    "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673,
    "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE" => 3246500489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD" => 3284720527, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE" => 3772078606, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS" => 4263365726
);
our %OFFICIAL_CONSTANTS = (
    "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM" => 3,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT" => 0,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT" => 3, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP" => 1,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN" => 1
);
our @OFFICIAL_RECORDS = (
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
    "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
    "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
);
our @ROUTES = (
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
    "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
    "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/bunker_rc_state" => 'feedback',
    "/bunker_status" => 'feedback',
    "/odom" => 'feedback',
    "/tf" => 'feedback',
    "/bms_status_msg" => 'feedback',
    "/reset_odom_integrator" => 'command',
    "/ranger_light_control" => 'command',
    "/scout_light_control" => 'command',
    "/light_control" => 'command',
    "/cmd_vel" => 'command',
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
our @SAMPLE_FRAME = (0, 0, 0, 0, 0, 96, 82, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 72, 64, 0, 0, 0, 0, 0, 0, 248, 191, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "soc", num => 0, idx => 0, off => 0, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 96, 82, 64] },
    { name => "battery_voltage", num => 2, idx => 0, off => 16, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 32, 72, 64] },
    { name => "battery_current", num => 3, idx => 0, off => 24, w => 8, big => 0, sample => [0, 0, 0, 0, 0, 0, 248, 191] },
    { name => "alarm_status_1", num => 5, idx => 0, off => 40, w => 1, big => 0, sample => [2] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('agilex.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('agilex.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('agilex.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('agilex.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agilex.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agilex.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agilex.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('agilex.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 200;
our $AGILEX_CTRL_IDLE = 0;
our $AGILEX_CTRL_CAN = 1;
our $AGILEX_CTRL_RC = 2;
our $AGILEX_LIGHT_CONST_ON = 1;
our $AGILEX_LIGHT_BREATH = 2;
our $AGILEX_PARK_OFF = 0;
our $AGILEX_PARK_ON = 1;
our $AGILEX_GRIPPER_ENABLE = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub agilex_chassis_mode_cmd_sample { return { ctrl_mode_code => 1, park_brake_flag => 0, can_bus_idx => 0, base_state_req => 1, watchdog_ms => 100 }; }
sub agilex_chassis_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{ctrl_mode_code}, 0, 3); return 0 unless _wros_is_int_in($r->{park_brake_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{can_bus_idx}, 0, 3); return 0 unless _wros_is_int_in($r->{base_state_req}, 0, 4); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 20, 2000); return 1; }
sub agilex_chassis_mode_cmd_encode { my ($r) = @_; return undef unless agilex_chassis_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464992513), _wros_i32_le_bytes($r->{ctrl_mode_code}), _wros_i32_le_bytes($r->{park_brake_flag}), _wros_i32_le_bytes($r->{can_bus_idx}), _wros_i32_le_bytes($r->{base_state_req}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub agilex_chassis_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992513; my $r = { ctrl_mode_code => _wros_read_i32_le($b, 4), park_brake_flag => _wros_read_i32_le($b, 8), can_bus_idx => _wros_read_i32_le($b, 12), base_state_req => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return agilex_chassis_mode_cmd_validate($r) ? $r : undef; }
sub AgilexChassisModeCmd { return agilex_chassis_mode_cmd_sample(); }
sub agilex_twist_arm_cmd_sample { return { drive_mode_code => 1, arm_joint_idx => 0, linear_x_mm_s => 600, angular_z_mrad_s => 300, joint_pos_mrad => 420 }; }
sub agilex_twist_arm_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{drive_mode_code}, 0, 3); return 0 unless _wros_is_int_in($r->{arm_joint_idx}, 0, 5); return 0 unless _wros_is_int_in($r->{linear_x_mm_s}, -3000, 3000); return 0 unless _wros_is_int_in($r->{angular_z_mrad_s}, -2500, 2500); return 0 unless _wros_is_int_in($r->{joint_pos_mrad}, -3142, 3142); return 1; }
sub agilex_twist_arm_cmd_encode { my ($r) = @_; return undef unless agilex_twist_arm_cmd_validate($r); return [_wros_i32_le_bytes(1464992514), _wros_i32_le_bytes($r->{drive_mode_code}), _wros_i32_le_bytes($r->{arm_joint_idx}), _wros_i32_le_bytes($r->{linear_x_mm_s}), _wros_i32_le_bytes($r->{angular_z_mrad_s}), _wros_i32_le_bytes($r->{joint_pos_mrad})]; }
sub agilex_twist_arm_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992514; my $r = { drive_mode_code => _wros_read_i32_le($b, 4), arm_joint_idx => _wros_read_i32_le($b, 8), linear_x_mm_s => _wros_read_i32_le($b, 12), angular_z_mrad_s => _wros_read_i32_le($b, 16), joint_pos_mrad => _wros_read_i32_le($b, 20) }; return agilex_twist_arm_cmd_validate($r) ? $r : undef; }
sub AgilexTwistArmCmd { return agilex_twist_arm_cmd_sample(); }
sub agilex_piper_gripper_cmd_sample { return { gripper_enable_flag => 1, stroke_um => 35000, effort_mn => 15000, light_mode_code => 1, light_pct => 80 }; }
sub agilex_piper_gripper_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{gripper_enable_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{stroke_um}, 0, 70000); return 0 unless _wros_is_int_in($r->{effort_mn}, 500, 50000); return 0 unless _wros_is_int_in($r->{light_mode_code}, 0, 3); return 0 unless _wros_is_int_in($r->{light_pct}, 0, 100); return 1; }
sub agilex_piper_gripper_cmd_encode { my ($r) = @_; return undef unless agilex_piper_gripper_cmd_validate($r); return [_wros_i32_le_bytes(1464992515), _wros_i32_le_bytes($r->{gripper_enable_flag}), _wros_i32_le_bytes($r->{stroke_um}), _wros_i32_le_bytes($r->{effort_mn}), _wros_i32_le_bytes($r->{light_mode_code}), _wros_i32_le_bytes($r->{light_pct})]; }
sub agilex_piper_gripper_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992515; my $r = { gripper_enable_flag => _wros_read_i32_le($b, 4), stroke_um => _wros_read_i32_le($b, 8), effort_mn => _wros_read_i32_le($b, 12), light_mode_code => _wros_read_i32_le($b, 16), light_pct => _wros_read_i32_le($b, 20) }; return agilex_piper_gripper_cmd_validate($r) ? $r : undef; }
sub AgilexPiperGripperCmd { return agilex_piper_gripper_cmd_sample(); }
sub agilex_platform_telemetry_sample { return { ctrl_mode_code => 1, bms_voltage_mv => 26400, bms_current_ma => 3200, meas_vel_mm_s => 595, fault_code_word => 0 }; }
sub agilex_platform_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{ctrl_mode_code}, 0, 3); return 0 unless _wros_is_int_in($r->{bms_voltage_mv}, 20000, 30500); return 0 unless _wros_is_int_in($r->{bms_current_ma}, -50000, 50000); return 0 unless _wros_is_int_in($r->{meas_vel_mm_s}, -3000, 3000); return 0 unless _wros_is_int_in($r->{fault_code_word}, 0, 65535); return 1; }
sub agilex_platform_telemetry_encode { my ($r) = @_; return undef unless agilex_platform_telemetry_validate($r); return [_wros_i32_le_bytes(1464992516), _wros_i32_le_bytes($r->{ctrl_mode_code}), _wros_i32_le_bytes($r->{bms_voltage_mv}), _wros_i32_le_bytes($r->{bms_current_ma}), _wros_i32_le_bytes($r->{meas_vel_mm_s}), _wros_i32_le_bytes($r->{fault_code_word})]; }
sub agilex_platform_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992516; my $r = { ctrl_mode_code => _wros_read_i32_le($b, 4), bms_voltage_mv => _wros_read_i32_le($b, 8), bms_current_ma => _wros_read_i32_le($b, 12), meas_vel_mm_s => _wros_read_i32_le($b, 16), fault_code_word => _wros_read_i32_le($b, 20) }; return agilex_platform_telemetry_validate($r) ? $r : undef; }
sub AgilexPlatformTelemetry { return agilex_platform_telemetry_sample(); }
sub new_agilex_chassis_mode_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AgilexChassisModeClient'; }
package UwRosV2::PlatformRobot::AgilexChassisModeClient;
sub enable_can_control_mode { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::agilex_chassis_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_agilex_mobility_arm_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AgilexMobilityArmClient'; }
package UwRosV2::PlatformRobot::AgilexMobilityArmClient;
sub send_motion_twist_or_joint { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::agilex_twist_arm_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_agilex_piper_gripper_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AgilexPiperGripperClient'; }
package UwRosV2::PlatformRobot::AgilexPiperGripperClient;
sub set_gripper_and_lights { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::agilex_piper_gripper_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_agilex_platform_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::AgilexPlatformTelemetryClient'; }
package UwRosV2::PlatformRobot::AgilexPlatformTelemetryClient;
sub decode_bms_and_motion { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::agilex_platform_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 8;
our $MUJOCO_NV = 8;
our $MUJOCO_NU = 7;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',scout_msgs,piper_msgs,ugv_sdk,',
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
