package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/deep_robotics/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1";
our $DEFAULT_VERSION = 65792;
our $DEFAULT_PROFILE_ID = 247606524;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 21;
our $WIRE_TYPE_COUNT = 44;
our $OFFICIAL_RECORD_COUNT = 44;
our $OFFICIAL_CONSTANT_COUNT = 14;
our $ROUTE_COUNT = 435;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 197;
our $COMMAND_ROUTE_COUNT = 238;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "deep_robotics.version", "deep_robotics.profile", "deep_robotics.wire.decode", "deep_robotics.wire.encode",
    "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"
);
our %PROFILES = (
    "PROFILE_DR02_MONITOR_1_0_0" => 1560655757, "PROFILE_DR02_PRO_SIM_1_2_0" => 4030549708, "PROFILE_DR02_PRO_1_4_0" => 2278995488, "PROFILE_DR02_STD_SIM_1_2_0" => 4005795130,
    "PROFILE_DR02_STD_1_3_0" => 2332643467, "PROFILE_DRDDS_1_1_0" => 247606524, "PROFILE_LITE3_TRANSFER_0_0_0" => 3410881450, "PROFILE_LITE3_UDP_0_1_0" => 2832499959,
    "PROFILE_LITE3_1_3_0" => 3602970516, "PROFILE_M20_MONITOR_1_0_0" => 2963382702, "PROFILE_M20_PRO_1_4_1" => 2960084068, "PROFILE_M20_1_4_1" => 1139889934,
    "PROFILE_M20S_MONITOR_1_0_0" => 3213968151, "PROFILE_M20S_1_4_1" => 13283751, "PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0" => 749285645, "PROFILE_S10_MONITOR_1_0_0" => 3586260183,
    "PROFILE_S10_PIPER_1_0_0" => 1476170863, "PROFILE_S10_1_4_1" => 422194407, "PROFILE_X30_MONITOR_3_0_26" => 4011931858, "PROFILE_X30_ROS1_4_0_0" => 3741754872,
    "PROFILE_X30_UDP_2_2_90" => 83968907
);
our %WIRE_TYPES = (
    "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD" => 6503542, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE" => 88451506, "WIRE_TYPE_DRDDS_MSG_NAVSAT" => 320355540, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
    "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE" => 455343043, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT" => 500446598, "WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE" => 898730677, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685,
    "WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY" => 1169682312, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074, "WIRE_TYPE_DRDDS_MSG_IMUDATA" => 1833565664,
    "WIRE_TYPE_DRDDS_MSG_MOTIONINFO" => 2075917733, "WIRE_TYPE_DRDDS_MSG_GAITVALUE" => 2079150903, "WIRE_TYPE_DRDDS_MSG_STDMSGINT32" => 2207489839, "WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE" => 2261145161,
    "WIRE_TYPE_DRDDS_MSG_JOINTSCMD" => 2305776406, "WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE" => 2431855057, "WIRE_TYPE_DRDDS_MSG_JOINTS" => 2447685958, "WIRE_TYPE_DRDDS_MSG_STEERVALUE" => 2508219293,
    "WIRE_TYPE_DRDDS_MSG_JOINTDATACMD" => 2528055727, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_DRDDS_MSG_JOINTSDATA" => 2828764262, "WIRE_TYPE_DRDDS_MSG_STEER" => 2889427812,
    "WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32" => 2891988608, "WIRE_TYPE_DRDDS_MSG_BATTERYDATA" => 2960186268, "WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE" => 2985065866, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE" => 3040727479,
    "WIRE_TYPE_DRDDS_MSG_NAVSATVALUE" => 3047259309, "WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE" => 3090543092, "WIRE_TYPE_DRDDS_MSG_JOINTDATA" => 3199845825, "WIRE_TYPE_DRDDS_MSG_STDSTATUS" => 3224625190,
    "WIRE_TYPE_DRDDS_MSG_JOINTVALUE" => 3412194622, "WIRE_TYPE_DRDDS_MSG_NAVCMD" => 3535129880, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_DRDDS_MSG_FAULTEVENT" => 3551257139,
    "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE" => 3644397911, "WIRE_TYPE_DRDDS_MSG_GAIT" => 3723199382, "WIRE_TYPE_DRDDS_MSG_METATYPE" => 3852858626, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATE" => 3862930198,
    "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST" => 3865500445, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE" => 3920556359, "WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE" => 4030343271, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST" => 4082438254
);
our %OFFICIAL_CONSTANTS = (
    "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT" => 6, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL" => 5, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG" => 0, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG" => 7,
    "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR" => 4, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO" => 1, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE" => 2, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN" => 3,
    "CONST_DRDDS_MSG_FAULTEVENT_TYPE_START" => 1, "CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP" => 2, "CONST_DRDDS_MSG_GAIT_GAIT_TROT" => 1, "CONST_DRDDS_MSG_GAIT_GAIT_PRONK" => 2,
    "CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND" => 1, "CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING" => 0
);
our @OFFICIAL_RECORDS = (
    "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
    "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
    "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
    "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
    "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
    "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
    "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
    "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
    "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
    "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
);
our @ROUTES = (
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
    "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/monitor/3145729/15728640" => 'feedback',
    "/monitor/3145730/15728640" => 'feedback',
    "/monitor/3145828/15728640" => 'feedback',
    "/monitor/3145855/15728640" => 'feedback',
    "/IMU_DATA_BASE" => 'feedback',
    "/IMU_DATA_HEAD" => 'feedback',
    "/monitor/3145730/4194305" => 'command',
    "/DEVELOPER_MODE" => 'command',
    "/site_bind/drdds/srv/StdSrvInt32" => 'command',
    "/monitor/3145729/1048578" => 'command',
    "/monitor/3145729/2097154" => 'command',
    "/monitor/3145729/3145730" => 'command',
    "/monitor/3145730/4194306" => 'command',
    "/monitor/3145828/5" => 'command',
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
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 64, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 65);
my @RECORD_FIELDS = (
    { name => "roll", num => 0, idx => 0, off => 4, w => 4, big => 0, sample => [0, 0, 128, 62] },
    { name => "yaw", num => 2, idx => 0, off => 12, w => 4, big => 0, sample => [0, 0, 64, 191] },
    { name => "omega_z", num => 5, idx => 0, off => 24, w => 4, big => 0, sample => [0, 0, 192, 63] },
    { name => "acc_z", num => 8, idx => 0, off => 36, w => 4, big => 0, sample => [0, 0, 24, 65] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('deep_robotics.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('deep_robotics.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 12;
our $DOMAIN_CONTROL_HZ = 1000;
our $DR_MODE_PASSIVE = 0;
our $DR_MODE_STAND_UP = 1;
our $DR_MODE_TROT = 2;
our $DR_MODE_JOINT_RT = 4;
our $DR_GAIT_NORMAL = 0;
our $DR_GAIT_STAIRS = 1;
our $DR_PAYLOAD_POWER_ON = 1;
our $DR_IMU_NOMINAL = 0;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub deep_robotics_gait_mode_cmd_sample { return { robot_mode_code => 2, gait_type_code => 1, body_height_mm => 320, stand_enable_bit => 1, watchdog_ms => 100 }; }
sub deep_robotics_gait_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_code}, 0, 6); return 0 unless _wros_is_int_in($r->{gait_type_code}, 0, 4); return 0 unless _wros_is_int_in($r->{body_height_mm}, 180, 480); return 0 unless _wros_is_int_in($r->{stand_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{watchdog_ms}, 10, 2000); return 1; }
sub deep_robotics_gait_mode_cmd_encode { my ($r) = @_; return undef unless deep_robotics_gait_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464993537), _wros_i32_le_bytes($r->{robot_mode_code}), _wros_i32_le_bytes($r->{gait_type_code}), _wros_i32_le_bytes($r->{body_height_mm}), _wros_i32_le_bytes($r->{stand_enable_bit}), _wros_i32_le_bytes($r->{watchdog_ms})]; }
sub deep_robotics_gait_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993537; my $r = { robot_mode_code => _wros_read_i32_le($b, 4), gait_type_code => _wros_read_i32_le($b, 8), body_height_mm => _wros_read_i32_le($b, 12), stand_enable_bit => _wros_read_i32_le($b, 16), watchdog_ms => _wros_read_i32_le($b, 20) }; return deep_robotics_gait_mode_cmd_validate($r) ? $r : undef; }
sub DeepRoboticsGaitModeCmd { return deep_robotics_gait_mode_cmd_sample(); }
sub deep_robotics_joint_torque_cmd_sample { return { leg_index => 0, joint_index => 2, pos_q_mrad => -780, vel_dq_mrad_s => 1500, torque_ff_mnm => 12000 }; }
sub deep_robotics_joint_torque_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{leg_index}, 0, 3); return 0 unless _wros_is_int_in($r->{joint_index}, 0, 11); return 0 unless _wros_is_int_in($r->{pos_q_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{vel_dq_mrad_s}, -12000, 12000); return 0 unless _wros_is_int_in($r->{torque_ff_mnm}, -80000, 80000); return 1; }
sub deep_robotics_joint_torque_cmd_encode { my ($r) = @_; return undef unless deep_robotics_joint_torque_cmd_validate($r); return [_wros_i32_le_bytes(1464993538), _wros_i32_le_bytes($r->{leg_index}), _wros_i32_le_bytes($r->{joint_index}), _wros_i32_le_bytes($r->{pos_q_mrad}), _wros_i32_le_bytes($r->{vel_dq_mrad_s}), _wros_i32_le_bytes($r->{torque_ff_mnm})]; }
sub deep_robotics_joint_torque_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993538; my $r = { leg_index => _wros_read_i32_le($b, 4), joint_index => _wros_read_i32_le($b, 8), pos_q_mrad => _wros_read_i32_le($b, 12), vel_dq_mrad_s => _wros_read_i32_le($b, 16), torque_ff_mnm => _wros_read_i32_le($b, 20) }; return deep_robotics_joint_torque_cmd_validate($r) ? $r : undef; }
sub DeepRoboticsJointTorqueCmd { return deep_robotics_joint_torque_cmd_sample(); }
sub deep_robotics_payload_io_cmd_sample { return { payload_rail_bit => 1, lidar_power_bit => 1, headlight_pct => 75, gait_step_height_mm => 90, aux_port_idx => 1 }; }
sub deep_robotics_payload_io_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{payload_rail_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{lidar_power_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{headlight_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{gait_step_height_mm}, 20, 180); return 0 unless _wros_is_int_in($r->{aux_port_idx}, 0, 7); return 1; }
sub deep_robotics_payload_io_cmd_encode { my ($r) = @_; return undef unless deep_robotics_payload_io_cmd_validate($r); return [_wros_i32_le_bytes(1464993539), _wros_i32_le_bytes($r->{payload_rail_bit}), _wros_i32_le_bytes($r->{lidar_power_bit}), _wros_i32_le_bytes($r->{headlight_pct}), _wros_i32_le_bytes($r->{gait_step_height_mm}), _wros_i32_le_bytes($r->{aux_port_idx})]; }
sub deep_robotics_payload_io_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993539; my $r = { payload_rail_bit => _wros_read_i32_le($b, 4), lidar_power_bit => _wros_read_i32_le($b, 8), headlight_pct => _wros_read_i32_le($b, 12), gait_step_height_mm => _wros_read_i32_le($b, 16), aux_port_idx => _wros_read_i32_le($b, 20) }; return deep_robotics_payload_io_cmd_validate($r) ? $r : undef; }
sub DeepRoboticsPayloadIoCmd { return deep_robotics_payload_io_cmd_sample(); }
sub deep_robotics_state_telemetry_sample { return { robot_mode_code => 2, imu_roll_mrad => 8, foot_contact_mask => 10, batt_voltage_mv => 49500, joint_temp_mc => 43000 }; }
sub deep_robotics_state_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_code}, 0, 6); return 0 unless _wros_is_int_in($r->{imu_roll_mrad}, -1570, 1570); return 0 unless _wros_is_int_in($r->{foot_contact_mask}, 0, 15); return 0 unless _wros_is_int_in($r->{batt_voltage_mv}, 36000, 58800); return 0 unless _wros_is_int_in($r->{joint_temp_mc}, -10000, 95000); return 1; }
sub deep_robotics_state_telemetry_encode { my ($r) = @_; return undef unless deep_robotics_state_telemetry_validate($r); return [_wros_i32_le_bytes(1464993540), _wros_i32_le_bytes($r->{robot_mode_code}), _wros_i32_le_bytes($r->{imu_roll_mrad}), _wros_i32_le_bytes($r->{foot_contact_mask}), _wros_i32_le_bytes($r->{batt_voltage_mv}), _wros_i32_le_bytes($r->{joint_temp_mc})]; }
sub deep_robotics_state_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993540; my $r = { robot_mode_code => _wros_read_i32_le($b, 4), imu_roll_mrad => _wros_read_i32_le($b, 8), foot_contact_mask => _wros_read_i32_le($b, 12), batt_voltage_mv => _wros_read_i32_le($b, 16), joint_temp_mc => _wros_read_i32_le($b, 20) }; return deep_robotics_state_telemetry_validate($r) ? $r : undef; }
sub DeepRoboticsStateTelemetry { return deep_robotics_state_telemetry_sample(); }
sub new_deep_robotics_gait_mode_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DeepRoboticsGaitModeClient'; }
package UwRosV2::PlatformRobot::DeepRoboticsGaitModeClient;
sub set_locomotion_gait { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_deep_robotics_joint_torque_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DeepRoboticsJointTorqueClient'; }
package UwRosV2::PlatformRobot::DeepRoboticsJointTorqueClient;
sub send_leg_joint_command { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_deep_robotics_payload_io_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DeepRoboticsPayloadIoClient'; }
package UwRosV2::PlatformRobot::DeepRoboticsPayloadIoClient;
sub configure_payload_rails { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_deep_robotics_state_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DeepRoboticsStateTelemetryClient'; }
package UwRosV2::PlatformRobot::DeepRoboticsStateTelemetryClient;
sub decode_imu_and_contact { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::deep_robotics_state_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 19;
our $MUJOCO_NV = 18;
our $MUJOCO_NU = 12;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',drdds,dr_sdk,',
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
