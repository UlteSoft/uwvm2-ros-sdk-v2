package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/booster/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1";
our $DEFAULT_VERSION = 0;
our $DEFAULT_PROFILE_ID = 1381128135;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 3;
our $WIRE_TYPE_COUNT = 44;
our $OFFICIAL_RECORD_COUNT = 44;
our $OFFICIAL_CONSTANT_COUNT = 22;
our $ROUTE_COUNT = 256;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 77;
our $COMMAND_ROUTE_COUNT = 179;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "booster.version", "booster.profile", "booster.wire.decode", "booster.wire.encode",
    "booster.feedback.submit", "booster.feedback.take", "booster.command.submit", "booster.command.result"
);
our %PROFILES = (
    "PROFILE_DDS_0_1_0" => 2156572553, "PROFILE_ROBOCUP_0_0_0" => 3719475107, "PROFILE_ROS2_0_0_0" => 1381128135
);
our %WIRE_TYPES = (
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER" => 133884411, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG" => 921379441,
    "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE" => 1212298560, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND" => 1328383740,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG" => 1539807115, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE" => 1566055396,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD" => 1574650312, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE" => 1590628540, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD" => 1741710169, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG" => 1759816953, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID" => 1794595277, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS" => 1896550415, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE" => 1912194301, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS" => 2035415419,
    "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST" => 2423911084, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG" => 2625770875,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST" => 2949663358,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG" => 3202059037, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE" => 3345205692, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM" => 3398891788, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE" => 3714408117,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE" => 3785134926, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE" => 3951959874, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG" => 4207518768
);
our %OFFICIAL_CONSTANTS = (
    "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START" => 1,
    "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK" => 0,
    "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN" => 2, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING" => 1, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP" => 3, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY" => 0,
    "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL" => 0, "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2
);
our @OFFICIAL_RECORDS = (
    "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
    "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
    "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
    "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
    "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
    "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
);
our @ROUTES = (
    "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
    "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/ai_subtitle" => 'feedback',
    "/battery_state" => 'feedback',
    "/booster/audio/bluetooth_events" => 'feedback',
    "/booster/audio/errors" => 'feedback',
    "/booster/audio/events" => 'feedback',
    "/booster/audio/progress" => 'feedback',
    "/CameraApiTopic" => 'command',
    "/HandEyeCalibApiTopic" => 'command',
    "/LightControlApiTopic" => 'command',
    "/booster_rpc_service" => 'command',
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
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 65, 0, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "rpy", num => 0, idx => 1, off => 8, w => 4, big => 0, sample => [0, 0, 128, 62] },
    { name => "gyro", num => 1, idx => 1, off => 20, w => 4, big => 0, sample => [0, 0, 192, 191] },
    { name => "acc", num => 2, idx => 1, off => 32, w => 4, big => 0, sample => [0, 0, 28, 65] },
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('booster.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('booster.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('booster.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('booster.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('booster.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('booster.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('booster.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('booster.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 23;
our $DOMAIN_CONTROL_HZ = 500;
our $BOOSTER_MODE_DAMPING = 0;
our $BOOSTER_MODE_PREPARE = 1;
our $BOOSTER_MODE_WALKING = 2;
our $BOOSTER_MODE_CUSTOM = 3;
our $BOOSTER_HAND_LEFT = 0;
our $BOOSTER_HAND_RIGHT = 1;
our $BOOSTER_LED_READY = 2;
our $BOOSTER_SUBTITLE_EN = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub booster_loco_mode_cmd_sample { return { loco_mode_code => 2, prepare_height_mm => 680, gait_enable_bit => 1, recover_trigger_bit => 0, api_token_id => 2001 }; }
sub booster_loco_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{loco_mode_code}, 0, 5); return 0 unless _wros_is_int_in($r->{prepare_height_mm}, 200, 900); return 0 unless _wros_is_int_in($r->{gait_enable_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{recover_trigger_bit}, 0, 1); return 0 unless _wros_is_int_in($r->{api_token_id}, 1000, 9999); return 1; }
sub booster_loco_mode_cmd_encode { my ($r) = @_; return undef unless booster_loco_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464992769), _wros_i32_le_bytes($r->{loco_mode_code}), _wros_i32_le_bytes($r->{prepare_height_mm}), _wros_i32_le_bytes($r->{gait_enable_bit}), _wros_i32_le_bytes($r->{recover_trigger_bit}), _wros_i32_le_bytes($r->{api_token_id})]; }
sub booster_loco_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992769; my $r = { loco_mode_code => _wros_read_i32_le($b, 4), prepare_height_mm => _wros_read_i32_le($b, 8), gait_enable_bit => _wros_read_i32_le($b, 12), recover_trigger_bit => _wros_read_i32_le($b, 16), api_token_id => _wros_read_i32_le($b, 20) }; return booster_loco_mode_cmd_validate($r) ? $r : undef; }
sub BoosterLocoModeCmd { return booster_loco_mode_cmd_sample(); }
sub booster_low_motor_cmd_sample { return { motor_slot_idx => 4, pos_q_mrad => 350, vel_dq_mrad_s => 900, kp_gain_milli => 45000, kd_gain_milli => 2500 }; }
sub booster_low_motor_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{motor_slot_idx}, 0, 22); return 0 unless _wros_is_int_in($r->{pos_q_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{vel_dq_mrad_s}, -8000, 8000); return 0 unless _wros_is_int_in($r->{kp_gain_milli}, 0, 500000); return 0 unless _wros_is_int_in($r->{kd_gain_milli}, 0, 50000); return 1; }
sub booster_low_motor_cmd_encode { my ($r) = @_; return undef unless booster_low_motor_cmd_validate($r); return [_wros_i32_le_bytes(1464992770), _wros_i32_le_bytes($r->{motor_slot_idx}), _wros_i32_le_bytes($r->{pos_q_mrad}), _wros_i32_le_bytes($r->{vel_dq_mrad_s}), _wros_i32_le_bytes($r->{kp_gain_milli}), _wros_i32_le_bytes($r->{kd_gain_milli})]; }
sub booster_low_motor_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992770; my $r = { motor_slot_idx => _wros_read_i32_le($b, 4), pos_q_mrad => _wros_read_i32_le($b, 8), vel_dq_mrad_s => _wros_read_i32_le($b, 12), kp_gain_milli => _wros_read_i32_le($b, 16), kd_gain_milli => _wros_read_i32_le($b, 20) }; return booster_low_motor_cmd_validate($r) ? $r : undef; }
sub BoosterLowMotorCmd { return booster_low_motor_cmd_sample(); }
sub booster_head_hand_aux_cmd_sample { return { hand_side_code => 0, head_pitch_mrad => 150, head_yaw_mrad => -100, hand_close_permille => 500, led_pattern_code => 2 }; }
sub booster_head_hand_aux_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{hand_side_code}, 0, 1); return 0 unless _wros_is_int_in($r->{head_pitch_mrad}, -600, 600); return 0 unless _wros_is_int_in($r->{head_yaw_mrad}, -1200, 1200); return 0 unless _wros_is_int_in($r->{hand_close_permille}, 0, 1000); return 0 unless _wros_is_int_in($r->{led_pattern_code}, 0, 7); return 1; }
sub booster_head_hand_aux_cmd_encode { my ($r) = @_; return undef unless booster_head_hand_aux_cmd_validate($r); return [_wros_i32_le_bytes(1464992771), _wros_i32_le_bytes($r->{hand_side_code}), _wros_i32_le_bytes($r->{head_pitch_mrad}), _wros_i32_le_bytes($r->{head_yaw_mrad}), _wros_i32_le_bytes($r->{hand_close_permille}), _wros_i32_le_bytes($r->{led_pattern_code})]; }
sub booster_head_hand_aux_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992771; my $r = { hand_side_code => _wros_read_i32_le($b, 4), head_pitch_mrad => _wros_read_i32_le($b, 8), head_yaw_mrad => _wros_read_i32_le($b, 12), hand_close_permille => _wros_read_i32_le($b, 16), led_pattern_code => _wros_read_i32_le($b, 20) }; return booster_head_hand_aux_cmd_validate($r) ? $r : undef; }
sub BoosterHeadHandAuxCmd { return booster_head_hand_aux_cmd_sample(); }
sub booster_diag_telemetry_sample { return { loco_mode_code => 2, imu_pitch_mrad => 12, body_vx_mm_s => 800, batt_soc_pct => 89, temp_max_mc => 41200 }; }
sub booster_diag_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{loco_mode_code}, 0, 5); return 0 unless _wros_is_int_in($r->{imu_pitch_mrad}, -1570, 1570); return 0 unless _wros_is_int_in($r->{body_vx_mm_s}, -2000, 2500); return 0 unless _wros_is_int_in($r->{batt_soc_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{temp_max_mc}, -10000, 95000); return 1; }
sub booster_diag_telemetry_encode { my ($r) = @_; return undef unless booster_diag_telemetry_validate($r); return [_wros_i32_le_bytes(1464992772), _wros_i32_le_bytes($r->{loco_mode_code}), _wros_i32_le_bytes($r->{imu_pitch_mrad}), _wros_i32_le_bytes($r->{body_vx_mm_s}), _wros_i32_le_bytes($r->{batt_soc_pct}), _wros_i32_le_bytes($r->{temp_max_mc})]; }
sub booster_diag_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464992772; my $r = { loco_mode_code => _wros_read_i32_le($b, 4), imu_pitch_mrad => _wros_read_i32_le($b, 8), body_vx_mm_s => _wros_read_i32_le($b, 12), batt_soc_pct => _wros_read_i32_le($b, 16), temp_max_mc => _wros_read_i32_le($b, 20) }; return booster_diag_telemetry_validate($r) ? $r : undef; }
sub BoosterDiagTelemetry { return booster_diag_telemetry_sample(); }
sub new_booster_loco_mode_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::BoosterLocoModeClient'; }
package UwRosV2::PlatformRobot::BoosterLocoModeClient;
sub change_locomotion_mode { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::booster_loco_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_booster_low_motor_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::BoosterLowMotorClient'; }
package UwRosV2::PlatformRobot::BoosterLowMotorClient;
sub publish_low_level_motor_cmd { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::booster_low_motor_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_booster_head_hand_aux_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::BoosterHeadHandAuxClient'; }
package UwRosV2::PlatformRobot::BoosterHeadHandAuxClient;
sub rotate_head_and_control_hand { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_booster_diag_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::BoosterDiagTelemetryClient'; }
package UwRosV2::PlatformRobot::BoosterDiagTelemetryClient;
sub decode_imu_and_motor_diag { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::booster_diag_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 30;
our $MUJOCO_NV = 29;
our $MUJOCO_NU = 23;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',booster_interface,booster_robotics_sdk,',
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
