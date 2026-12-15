package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/robotis/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1";
our $DEFAULT_VERSION = 66054;
our $DEFAULT_PROFILE_ID = 169880558;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 2;
our $WIRE_TYPE_COUNT = 1;
our $OFFICIAL_RECORD_COUNT = 18;
our $OFFICIAL_CONSTANT_COUNT = 16;
our $ROUTE_COUNT = 6;
our $ROUTE_SAMPLE_COUNT = 6;
our $FEEDBACK_ROUTE_COUNT = 2;
our $COMMAND_ROUTE_COUNT = 4;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "robotis.version", "robotis.profile", "robotis.wire.decode", "robotis.wire.encode",
    "robotis.feedback.submit", "robotis.feedback.take", "robotis.command.submit", "robotis.command.result"
);
our %PROFILES = (
    "PROFILE_TURTLEBOT3_ROS2_2_2_6" => 2017983292, "PROFILE_TURTLEBOT3_1_2_6" => 169880558
);
our %WIRE_TYPES = (
    "WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE" => 1
);
our %OFFICIAL_CONSTANTS = (
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR" => 1,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR" => 1,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE" => 0,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE" => 1, "CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0" => 2, "CONST_DYNAMIXEL_SDK_COMM_SUCCESS" => 0, "CONST_DYNAMIXEL_SDK_COMM_TX_FAIL" => -1001
);
our @OFFICIAL_RECORDS = (
    "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
    "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
    "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
    "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
    "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
);
our @ROUTES = (
    "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
    "/robotis/publish", "/robotis/publish"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/robotis/read" => 'feedback',
    "/robotis/call" => 'command',
    "/robotis/publish" => 'command',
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
our @SAMPLE_FRAME = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 151, 255, 255, 255, 44, 1, 0, 0, 0, 0, 68, 65);
my @RECORD_FIELDS = (
    { name => "bumper", num => 4, idx => 0, off => 21, w => 1, big => 0, sample => [3] },
    { name => "left_encoder", num => 11, idx => 0, off => 37, w => 4, big => 0, sample => [151, 255, 255, 255] },
    { name => "right_encoder", num => 12, idx => 0, off => 41, w => 4, big => 0, sample => [44, 1, 0, 0] },
    { name => "battery", num => 13, idx => 0, off => 45, w => 4, big => 0, sample => [0, 0, 68, 65] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('robotis.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('robotis.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('robotis.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('robotis.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('robotis.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('robotis.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('robotis.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('robotis.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 250;
our $DXL_TORQUE_DISABLE = 0;
our $DXL_TORQUE_ENABLE = 1;
our $DXL_MODE_CURRENT = 0;
our $DXL_MODE_VELOCITY = 1;
our $DXL_MODE_POSITION = 3;
our $DXL_MODE_EXT_POSITION = 4;
our $TB3_BUMPER_NONE = 0;
our $DXL_COMM_SUCCESS = 0;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub dynamixel_operating_mode_cmd_sample { return { dxl_motor_id => 1, operating_mode => 3, torque_enable_bit => 1, protocol_ver => 2, baudrate_code => 3 }; }
sub dynamixel_operating_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{dxl_motor_id}, 1, 252); return 0 unless _wros_is_int_in($r->{operating_mode}, 0, 16); return 0 unless _wros_is_int_in($r->{torque_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{protocol_ver}, 1, 2); return 0 unless _wros_is_int_in($r->{baudrate_code}, 0, 7); return 1; }
sub dynamixel_operating_mode_cmd_encode { my ($r) = @_; return undef unless dynamixel_operating_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464998401), _wros_i32_le_bytes($r->{dxl_motor_id}), _wros_i32_le_bytes($r->{operating_mode}), _wros_i32_le_bytes($r->{torque_enable_bit}), _wros_i32_le_bytes($r->{protocol_ver}), _wros_i32_le_bytes($r->{baudrate_code})]; }
sub dynamixel_operating_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464998401; my $r = { dxl_motor_id => _wros_read_i32_le($b, 4), operating_mode => _wros_read_i32_le($b, 8), torque_enable_bit => _wros_read_i32_le($b, 12), protocol_ver => _wros_read_i32_le($b, 16), baudrate_code => _wros_read_i32_le($b, 20) }; return dynamixel_operating_mode_cmd_validate($r) ? $r : undef; }
sub DynamixelOperatingModeCmd { return dynamixel_operating_mode_cmd_sample(); }
sub dynamixel_sync_goal_cmd_sample { return { servo_count => 4, target_motor_id => 2, goal_tick_pos => 2048, profile_vel_ticks => 150, goal_current_ma => 600 }; }
sub dynamixel_sync_goal_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{servo_count}, 1, 12); return 0 unless _wros_is_int_in($r->{target_motor_id}, 1, 252); return 0 unless _wros_is_int_in($r->{goal_tick_pos}, -1048575, 1048575); return 0 unless _wros_is_int_in($r->{profile_vel_ticks}, 0, 32767); return 0 unless _wros_is_int_in($r->{goal_current_ma}, -5000, 5000); return 1; }
sub dynamixel_sync_goal_cmd_encode { my ($r) = @_; return undef unless dynamixel_sync_goal_cmd_validate($r); return [_wros_i32_le_bytes(1464998402), _wros_i32_le_bytes($r->{servo_count}), _wros_i32_le_bytes($r->{target_motor_id}), _wros_i32_le_bytes($r->{goal_tick_pos}), _wros_i32_le_bytes($r->{profile_vel_ticks}), _wros_i32_le_bytes($r->{goal_current_ma})]; }
sub dynamixel_sync_goal_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464998402; my $r = { servo_count => _wros_read_i32_le($b, 4), target_motor_id => _wros_read_i32_le($b, 8), goal_tick_pos => _wros_read_i32_le($b, 12), profile_vel_ticks => _wros_read_i32_le($b, 16), goal_current_ma => _wros_read_i32_le($b, 20) }; return dynamixel_sync_goal_cmd_validate($r) ? $r : undef; }
sub DynamixelSyncGoalCmd { return dynamixel_sync_goal_cmd_sample(); }
sub dynamixel_register_io_cmd_sample { return { reg_addr => 116, reg_width_bytes => 4, reg_val => 2048, tb3_sound_id => 1, led_status_bit => 1 }; }
sub dynamixel_register_io_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{reg_addr}, 0, 650); return 0 unless _wros_is_int_in($r->{reg_width_bytes}, 1, 4); return 0 unless _wros_is_int_in($r->{reg_val}, -1000000, 1000000); return 0 unless _wros_is_int_in($r->{tb3_sound_id}, 0, 6); return 0 unless _wros_is_int_in($r->{led_status_bit}, 0, 1); return 1; }
sub dynamixel_register_io_cmd_encode { my ($r) = @_; return undef unless dynamixel_register_io_cmd_validate($r); return [_wros_i32_le_bytes(1464998403), _wros_i32_le_bytes($r->{reg_addr}), _wros_i32_le_bytes($r->{reg_width_bytes}), _wros_i32_le_bytes($r->{reg_val}), _wros_i32_le_bytes($r->{tb3_sound_id}), _wros_i32_le_bytes($r->{led_status_bit})]; }
sub dynamixel_register_io_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464998403; my $r = { reg_addr => _wros_read_i32_le($b, 4), reg_width_bytes => _wros_read_i32_le($b, 8), reg_val => _wros_read_i32_le($b, 12), tb3_sound_id => _wros_read_i32_le($b, 16), led_status_bit => _wros_read_i32_le($b, 20) }; return dynamixel_register_io_cmd_validate($r) ? $r : undef; }
sub DynamixelRegisterIoCmd { return dynamixel_register_io_cmd_sample(); }
sub dynamixel_bus_telemetry_sample { return { bumper_state_mask => 0, batt_voltage_mv => 11800, left_enc_ticks => 4096, right_enc_ticks => 4100, hw_err_status => 0 }; }
sub dynamixel_bus_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{bumper_state_mask}, 0, 15); return 0 unless _wros_is_int_in($r->{batt_voltage_mv}, 9500, 13200); return 0 unless _wros_is_int_in($r->{left_enc_ticks}, -10000000, 10000000); return 0 unless _wros_is_int_in($r->{right_enc_ticks}, -10000000, 10000000); return 0 unless _wros_is_int_in($r->{hw_err_status}, 0, 255); return 1; }
sub dynamixel_bus_telemetry_encode { my ($r) = @_; return undef unless dynamixel_bus_telemetry_validate($r); return [_wros_i32_le_bytes(1464998404), _wros_i32_le_bytes($r->{bumper_state_mask}), _wros_i32_le_bytes($r->{batt_voltage_mv}), _wros_i32_le_bytes($r->{left_enc_ticks}), _wros_i32_le_bytes($r->{right_enc_ticks}), _wros_i32_le_bytes($r->{hw_err_status})]; }
sub dynamixel_bus_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464998404; my $r = { bumper_state_mask => _wros_read_i32_le($b, 4), batt_voltage_mv => _wros_read_i32_le($b, 8), left_enc_ticks => _wros_read_i32_le($b, 12), right_enc_ticks => _wros_read_i32_le($b, 16), hw_err_status => _wros_read_i32_le($b, 20) }; return dynamixel_bus_telemetry_validate($r) ? $r : undef; }
sub DynamixelBusTelemetry { return dynamixel_bus_telemetry_sample(); }
sub new_dynamixel_torque_mode_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DynamixelTorqueModeClient'; }
package UwRosV2::PlatformRobot::DynamixelTorqueModeClient;
sub set_operating_mode_and_torque { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dynamixel_operating_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dynamixel_sync_write_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DynamixelSyncWriteClient'; }
package UwRosV2::PlatformRobot::DynamixelSyncWriteClient;
sub group_sync_write_goal_positions { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dynamixel_sync_goal_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dynamixel_control_table_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DynamixelControlTableClient'; }
package UwRosV2::PlatformRobot::DynamixelControlTableClient;
sub write_control_table_register { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dynamixel_register_io_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dynamixel_bus_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DynamixelBusTelemetryClient'; }
package UwRosV2::PlatformRobot::DynamixelBusTelemetryClient;
sub decode_turtle_bot3_sensor_state { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dynamixel_bus_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 27;
our $MUJOCO_NV = 26;
our $MUJOCO_NU = 20;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,',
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
