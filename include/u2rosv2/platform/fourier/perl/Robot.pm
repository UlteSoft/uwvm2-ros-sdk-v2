package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/fourier/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.fourier.v1";
our $DEFAULT_VERSION = 262401;
our $DEFAULT_PROFILE_ID = 2370013281;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 107;
our $WIRE_TYPE_COUNT = 45;
our $OFFICIAL_RECORD_COUNT = 45;
our $OFFICIAL_CONSTANT_COUNT = 13;
our $ROUTE_COUNT = 7172;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 229;
our $COMMAND_ROUTE_COUNT = 6943;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "fourier.version", "fourier.profile", "fourier.wire.decode", "fourier.wire.encode",
    "fourier.feedback.submit", "fourier.feedback.take", "fourier.command.submit", "fourier.command.result"
);
our %PROFILES = (
    "PROFILE_AURORA_CLIENT_0_1_1" => 2892376631, "PROFILE_AURORA_CLIENT_0_1_8" => 2741378060, "PROFILE_AURORA_1_3_0" => 2011830247, "PROFILE_AURORA_1_3_0_MAIN" => 2376261751,
    "PROFILE_AURORA_4_0_6" => 3978289731, "PROFILE_AURORA_4_0_6_INTEGRATION" => 4240708892, "PROFILE_AURORA_4_1_0" => 2353235662, "PROFILE_AURORA_4_1_1" => 2370013281,
    "PROFILE_AURORA_4_1_1_PREMERGE" => 3803469215, "PROFILE_DEXHAND_0_2_2" => 2943553531, "PROFILE_DEXHAND_0_2_4" => 3044219245, "PROFILE_DHX_0_0_2" => 1420821209,
    "PROFILE_DYNALINK_GR1_0_0_0" => 1436029982, "PROFILE_DYNALINK_GR2_0_0_0" => 1218649427, "PROFILE_DYNALINK_M4_0_0_0" => 1017925311, "PROFILE_DYNALINK_N1_4_0_0" => 3786196247,
    "PROFILE_FSA_CPP_2_0_0_2" => 1514622335, "PROFILE_FSA_CPP_3_0_0_15" => 411255628, "PROFILE_FSA_0_1_1" => 578879137, "PROFILE_FSA_0_2_4" => 3668693491,
    "PROFILE_FSA_0_2_6" => 3702248729, "PROFILE_FSA_0_2_7" => 3685471110, "PROFILE_FSA_0_2_8" => 3870024919, "PROFILE_FSA_0_2_9" => 3853247300,
    "PROFILE_FSA_0_3_1" => 4174293867, "PROFILE_FSA_0_3_10" => 139968577, "PROFILE_FSA_0_3_11" => 123190958, "PROFILE_FSA_0_3_12" => 106413339,
    "PROFILE_FSA_0_3_13" => 89635720, "PROFILE_FSA_0_3_14" => 207079053, "PROFILE_FSA_0_3_15" => 190301434, "PROFILE_FSA_0_3_16" => 173523815,
    "PROFILE_FSA_0_3_17" => 156746196, "PROFILE_FSA_0_3_2" => 4191071486, "PROFILE_FSA_0_3_3" => 4207849105, "PROFILE_FSA_0_3_6" => 4258181962,
    "PROFILE_FSA_0_3_7" => 4274959581, "PROFILE_FSA_0_3_8" => 4023295296, "PROFILE_FSA_0_3_9" => 4040072915, "PROFILE_GRX_CLIENT_0_1_0" => 2637727115,
    "PROFILE_GRX_CLIENT_0_1_1" => 2620949496, "PROFILE_GRX_CLIENT_0_1_1_RC_3" => 3537502543, "PROFILE_GRX_CLIENT_0_1_1_RC_6" => 3453614448, "PROFILE_GRX_CLIENT_0_1_2" => 2671282353,
    "PROFILE_GRX_CLIENT_0_1_3" => 2654504734, "PROFILE_GRX_CLIENT_0_1_4" => 2704837591, "PROFILE_GRX_CLIENT_0_1_5" => 2688059972, "PROFILE_GRX_CLIENT_0_2_0_DEVEL" => 2570195493,
    "PROFILE_GRX_CLIENT_0_2_0_MAIN" => 4250951320, "PROFILE_GRX_CLIENT_0_2_0A1" => 2055065136, "PROFILE_GRX_CLIENT_0_2_0A3" => 2088620374, "PROFILE_GRX_CLIENT_0_2_0A4" => 2138953231,
    "PROFILE_GRX_CLIENT_0_2_0A5" => 2122175612, "PROFILE_GRX_CLIENT_0_2_0A6" => 2172508469, "PROFILE_GRX_CLIENT_0_2_0A7" => 2155730850, "PROFILE_GRX_CLIENT_0_2_0A8" => 2206063707,
    "PROFILE_GRX_DDS_0_1_0B0" => 89502285, "PROFILE_GRX_DDS_0_1_2B0" => 3666791687, "PROFILE_GRX_DDS_0_1_3B0" => 3818782136, "PROFILE_GRX_DDS_0_1_4B0" => 1216222561,
    "PROFILE_GRX_DDS_0_1_5B0" => 3795812666, "PROFILE_GRX_DDS_0_1_6B0" => 2645976731, "PROFILE_GRX_DDS_0_1_7B0" => 660877708, "PROFILE_GRX_DDS_0_1_8B0" => 2353285429,
    "PROFILE_GRX_DDS_0_1_9B0" => 627565646, "PROFILE_GRX_DDS_0_2_1A0" => 2549930728, "PROFILE_GRX_DDS_0_2_2A0" => 1206630649, "PROFILE_GRX_DDS_0_2_3A0" => 986543986,
    "PROFILE_GRX_DDS_0_2_3B0" => 885731177, "PROFILE_GRX_DDS_0_2_4A0" => 1643297115, "PROFILE_GRX_DDS_0_2_4B0" => 3488290752, "PROFILE_GRX_DDS_0_2_5_DEV1" => 3026990059,
    "PROFILE_GRX_DDS_0_2_5B0" => 1178422479, "PROFILE_GRX_DDS_0_2_6_DEV1" => 3331445604, "PROFILE_GRX_DDS_0_2_6_DEV2" => 3381778461, "PROFILE_GRX_DDS_0_2_6B0" => 2328258414,
    "PROFILE_GRX_DDS_0_2_7A0" => 2007358942, "PROFILE_GRX_DDS_0_2_7B0" => 1906546133, "PROFILE_GRX_DDS_0_2_8_DEV1" => 962966290, "PROFILE_GRX_DDS_0_2_8A0" => 2622535367,
    "PROFILE_GRX_DDS_0_2_8B0" => 172561708, "PROFILE_GRX_DEPLOY_0_0_0" => 1209231448, "PROFILE_NOETIC_0_0_0" => 2478883527, "PROFILE_NOETIC_0_0_0_FEATURE_STAND" => 3090560993,
    "PROFILE_ROCS_1_1_3" => 2261680913, "PROFILE_ROCS_1_1_4" => 2278458532, "PROFILE_ROCS_1_2_0" => 341653109, "PROFILE_ROCS_1_2_1" => 324875490,
    "PROFILE_ROCS_1_2_2" => 308097871, "PROFILE_ROCS_1_2_3" => 291320252, "PROFILE_ROCS_1_2_4" => 274542633, "PROFILE_ROCS_1_2_6" => 240987395,
    "PROFILE_ROCS_1_2_7" => 224209776, "PROFILE_ROCS_1_2_8" => 475874061, "PROFILE_ROCS_1_3_0" => 2910900622, "PROFILE_ROCS_1_3_1" => 2927678241,
    "PROFILE_ROCS_1_3_10" => 3318498243, "PROFILE_ROCS_1_3_11" => 3301720624, "PROFILE_ROCS_1_3_2" => 2877345384, "PROFILE_ROCS_1_3_3" => 2894123003,
    "PROFILE_ROCS_1_3_4" => 2978011098, "PROFILE_ROCS_1_3_5" => 2994788717, "PROFILE_ROCS_1_3_6" => 2944455860, "PROFILE_ROCS_1_3_7" => 2961233479,
    "PROFILE_ROCS_1_3_8" => 2776679670, "PROFILE_ROCS_1_3_9" => 2793457289, "PROFILE_WEBOTS_0_0_1" => 2437704512
);
our %WIRE_TYPES = (
    "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT" => 55612778, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND" => 266683178, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT" => 291363906, "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT" => 330320585,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY" => 365132990, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT" => 439292324, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS" => 533032029, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT" => 576723152,
    "WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER" => 769455799, "WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT" => 869664793, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT" => 995209720, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA" => 1180376929,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES" => 1188020143, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY" => 1201726192, "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA" => 1260248895, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE" => 1520577427,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND" => 1602578552, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE" => 1616528380, "WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO" => 1764886989, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM" => 1799113704,
    "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT" => 1983510070, "WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY" => 2112844464, "WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO" => 2245434116, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE" => 2283311854,
    "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE" => 2375212114, "WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND" => 2486149816, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE" => 2565791024, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT" => 2728161305,
    "WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT" => 2734410941, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND" => 2788916863, "WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT" => 2954359500, "WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND" => 3088926404,
    "WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT" => 3236017369, "WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM" => 3236428031, "WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS" => 3326552388, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT" => 3355762774,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS" => 3577675531, "WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION" => 3627151910, "WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS" => 4017605162, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT" => 4069950077,
    "WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT" => 4158059459, "WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND" => 4186617398, "WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND" => 4189478350, "WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA" => 4255332106,
    "WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS" => 4294830324
);
our %OFFICIAL_CONSTANTS = (
    "CONST_FOURIER_FSMSTATE_PASSIVE" => 0, "CONST_FOURIER_FSMSTATE_PD_STAND" => 1, "CONST_FOURIER_FSMSTATE_WALK" => 2, "CONST_FOURIER_FSMSTATE_RL_LOCOMOTION" => 10,
    "CONST_FOURIER_UPPERBODYMODE_IDLE" => 0, "CONST_FOURIER_UPPERBODYMODE_ACTUATED" => 1, "CONST_FOURIER_HANDSIDE_LEFT" => 0, "CONST_FOURIER_HANDSIDE_RIGHT" => 1,
    "CONST_FOURIER_CONTROLMODE_TORQUE" => 0, "CONST_FOURIER_CONTROLMODE_VELOCITY" => 1, "CONST_FOURIER_CONTROLMODE_POSITION" => 2, "CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE" => 3,
    "CONST_FOURIER_AURORASTATUS_OK" => 0
);
our @OFFICIAL_RECORDS = (
    "fourier_aurora/msg/AuroraState", "fourier_aurora/msg/AuroraState_Result", "fourier_aurora/msg/AuthorityResourceStatus", "fourier_aurora/msg/BaseData",
    "fourier_aurora/msg/BaseData_Result", "fourier_aurora/msg/CartesianCommand", "fourier_aurora/msg/CartesianStateEntry", "fourier_aurora/msg/ConnectionOptions",
    "fourier_aurora/msg/ContactData", "fourier_aurora/msg/ContactData_Result", "fourier_aurora/msg/ControlGroupCommand", "fourier_aurora/msg/ControlGroupCommand_Result",
    "fourier_aurora/msg/ControlGroupState", "fourier_aurora/msg/ControlGroupStateEntry", "fourier_aurora/msg/ControlGroupState_Result", "fourier_aurora/msg/ControllerParam",
    "fourier_aurora/msg/EndpointMatchStatus", "fourier_aurora/msg/EndpointStatus", "fourier_aurora/msg/ErrorCodeEntry", "fourier_aurora/msg/ErrorCodes",
    "fourier_aurora/msg/ErrorCodes_Result", "fourier_aurora/msg/EstimatorData", "fourier_aurora/msg/EstimatorData_Result", "fourier_aurora/msg/GroupOverrideParam",
    "fourier_aurora/msg/JointCommand", "fourier_aurora/msg/LeaseOption", "fourier_aurora/msg/LeaseResult", "fourier_aurora/msg/MessageHeader",
    "fourier_aurora/msg/MotionCommand", "fourier_aurora/msg/MotionCommand_Result", "fourier_aurora/msg/MotionState", "fourier_aurora/msg/MotionState_Result",
    "fourier_aurora/msg/MotorConfigurationCommand", "fourier_aurora/msg/MotorConfigurationCommand_Result", "fourier_aurora/msg/MotorConfigurationGroupCommand", "fourier_aurora/msg/MotorConfigurationGroupState",
    "fourier_aurora/msg/MotorConfigurationState", "fourier_aurora/msg/MotorConfigurationState_Result", "fourier_aurora/msg/OperationResult", "fourier_aurora/msg/RobotInfo",
    "fourier_aurora/msg/StateInfo", "fourier_aurora/msg/SubControllerCommand", "fourier_aurora/msg/SubControllerCommand_Result", "fourier_bridge/msg/Arguments",
    "fourier_bridge/msg/Result"
);
our @ROUTES = (
    "/aurora_state", "/base_data_pub", "/contact_data_pub", "/dds/aurora_state",
    "/dds/base_data_pub", "/dds/contact_data_pub", "/fourier_aurora_client/AuroraClient/get_base_data", "/fourier_aurora_client/AuroraClient/get_cartesian_state",
    "/fourier_aurora_client/AuroraClient/get_contact_data", "/fourier_aurora_client/AuroraClient/get_fsm_state", "/fourier_aurora_client/AuroraClient/get_group_state", "/fourier_aurora_client/AuroraClient/close",
    "/fourier_aurora_client/AuroraClient/set_fsm_state", "/fourier_aurora_client/AuroraClient/set_joint_positions", "/fourier_aurora_client/AuroraClient/set_motor_cfg", "/fourier_aurora_client/AuroraClient/set_stand_pose"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
    "/aurora_state" => 'feedback',
    "/base_data_pub" => 'feedback',
    "/contact_data_pub" => 'feedback',
    "/dds/aurora_state" => 'feedback',
    "/dds/base_data_pub" => 'feedback',
    "/dds/contact_data_pub" => 'feedback',
    "/fourier_aurora_client/AuroraClient/get_base_data" => 'command',
    "/fourier_aurora_client/AuroraClient/get_cartesian_state" => 'command',
    "/fourier_aurora_client/AuroraClient/get_contact_data" => 'command',
    "/fourier_aurora_client/AuroraClient/get_fsm_state" => 'command',
    "/fourier_aurora_client/AuroraClient/get_group_state" => 'command',
    "/fourier_aurora_client/AuroraClient/close" => 'command',
    "/fourier_aurora_client/AuroraClient/set_fsm_state" => 'command',
    "/fourier_aurora_client/AuroraClient/set_joint_positions" => 'command',
    "/fourier_aurora_client/AuroraClient/set_motor_cfg" => 'command',
    "/fourier_aurora_client/AuroraClient/set_stand_pose" => 'command',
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
our @SAMPLE_FRAME = (74, 190, 197, 47, 23, 237, 209, 31, 0, 0, 0, 1, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 63, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
my @RECORD_FIELDS = (
    { name => "timestamp", num => 0, idx => 0, off => 8, w => 8, big => 1, sample => [6, 0, 0, 0, 1, 0, 0, 0] },
    { name => "q", num => 2, idx => 1, off => 28, w => 8, big => 1, sample => [0, 0, 0, 0, 0, 0, 192, 191] },
    { name => "q_dot", num => 3, idx => 1, off => 44, w => 8, big => 1, sample => [0, 0, 0, 0, 0, 0, 224, 63] },
    { name => "lf_touch", num => 7, idx => 0, off => 132, w => 8, big => 1, sample => [0, 0, 0, 0, 0, 0, 208, 63] },
    { name => "rf_touch", num => 8, idx => 0, off => 140, w => 8, big => 1, sample => [0, 0, 0, 0, 0, 0, 232, 63] },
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
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 2, $f->{num}, $f->{idx}, $loc);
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
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('fourier.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('fourier.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('fourier.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('fourier.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fourier.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fourier.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fourier.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('fourier.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 32;
our $DOMAIN_CONTROL_HZ = 500;
our $FOURIER_FSM_PASSIVE = 0;
our $FOURIER_FSM_STAND_UP = 1;
our $FOURIER_FSM_WALK = 2;
our $FOURIER_FSM_RL_CONTROL = 10;
our $FOURIER_PD_LOW_LEVEL = 1;
our $FOURIER_HAND_LEFT = 0;
our $FOURIER_HAND_RIGHT = 1;
our $FOURIER_UPPER_ACTIVE = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub fourier_fsm_state_cmd_sample { return { fsm_state_code => 2, upper_mode_code => 1, vx_cmd_mm_s => 500, vyaw_mrad_s => 0, safety_stand_bit => 1 }; }
sub fourier_fsm_state_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{fsm_state_code}, 0, 12); return 0 unless _wros_is_int_in($r->{upper_mode_code}, 0, 4); return 0 unless _wros_is_int_in($r->{vx_cmd_mm_s}, -1500, 2000); return 0 unless _wros_is_int_in($r->{vyaw_mrad_s}, -1500, 1500); return 0 unless _wros_is_int_in($r->{safety_stand_bit}, 0, 1); return 1; }
sub fourier_fsm_state_cmd_encode { my ($r) = @_; return undef unless fourier_fsm_state_cmd_validate($r); return [_wros_i32_le_bytes(1464995073), _wros_i32_le_bytes($r->{fsm_state_code}), _wros_i32_le_bytes($r->{upper_mode_code}), _wros_i32_le_bytes($r->{vx_cmd_mm_s}), _wros_i32_le_bytes($r->{vyaw_mrad_s}), _wros_i32_le_bytes($r->{safety_stand_bit})]; }
sub fourier_fsm_state_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995073; my $r = { fsm_state_code => _wros_read_i32_le($b, 4), upper_mode_code => _wros_read_i32_le($b, 8), vx_cmd_mm_s => _wros_read_i32_le($b, 12), vyaw_mrad_s => _wros_read_i32_le($b, 16), safety_stand_bit => _wros_read_i32_le($b, 20) }; return fourier_fsm_state_cmd_validate($r) ? $r : undef; }
sub FourierFsmStateCmd { return fourier_fsm_state_cmd_sample(); }
sub fourier_whole_body_pd_cmd_sample { return { body_segment_code => 0, joint_index => 5, q_des_mrad => 250, dq_des_mrad_s => 400, kp_gain_milli => 120000 }; }
sub fourier_whole_body_pd_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{body_segment_code}, 0, 4); return 0 unless _wros_is_int_in($r->{joint_index}, 0, 31); return 0 unless _wros_is_int_in($r->{q_des_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{dq_des_mrad_s}, -8000, 8000); return 0 unless _wros_is_int_in($r->{kp_gain_milli}, 0, 600000); return 1; }
sub fourier_whole_body_pd_cmd_encode { my ($r) = @_; return undef unless fourier_whole_body_pd_cmd_validate($r); return [_wros_i32_le_bytes(1464995074), _wros_i32_le_bytes($r->{body_segment_code}), _wros_i32_le_bytes($r->{joint_index}), _wros_i32_le_bytes($r->{q_des_mrad}), _wros_i32_le_bytes($r->{dq_des_mrad_s}), _wros_i32_le_bytes($r->{kp_gain_milli})]; }
sub fourier_whole_body_pd_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995074; my $r = { body_segment_code => _wros_read_i32_le($b, 4), joint_index => _wros_read_i32_le($b, 8), q_des_mrad => _wros_read_i32_le($b, 12), dq_des_mrad_s => _wros_read_i32_le($b, 16), kp_gain_milli => _wros_read_i32_le($b, 20) }; return fourier_whole_body_pd_cmd_validate($r) ? $r : undef; }
sub FourierWholeBodyPdCmd { return fourier_whole_body_pd_cmd_sample(); }
sub fourier_dex_hand_cmd_sample { return { hand_side_code => 1, finger_idx => 0, angle_permille => 650, force_cap_mn => 6000, speed_permille => 500 }; }
sub fourier_dex_hand_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{hand_side_code}, 0, 1); return 0 unless _wros_is_int_in($r->{finger_idx}, 0, 5); return 0 unless _wros_is_int_in($r->{angle_permille}, 0, 1000); return 0 unless _wros_is_int_in($r->{force_cap_mn}, 200, 20000); return 0 unless _wros_is_int_in($r->{speed_permille}, 10, 1000); return 1; }
sub fourier_dex_hand_cmd_encode { my ($r) = @_; return undef unless fourier_dex_hand_cmd_validate($r); return [_wros_i32_le_bytes(1464995075), _wros_i32_le_bytes($r->{hand_side_code}), _wros_i32_le_bytes($r->{finger_idx}), _wros_i32_le_bytes($r->{angle_permille}), _wros_i32_le_bytes($r->{force_cap_mn}), _wros_i32_le_bytes($r->{speed_permille})]; }
sub fourier_dex_hand_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995075; my $r = { hand_side_code => _wros_read_i32_le($b, 4), finger_idx => _wros_read_i32_le($b, 8), angle_permille => _wros_read_i32_le($b, 12), force_cap_mn => _wros_read_i32_le($b, 16), speed_permille => _wros_read_i32_le($b, 20) }; return fourier_dex_hand_cmd_validate($r) ? $r : undef; }
sub FourierDexHandCmd { return fourier_dex_hand_cmd_sample(); }
sub fourier_aurora_telemetry_sample { return { fsm_state_code => 2, base_vx_mm_s => 495, joint_q_mrad => 248, imu_pitch_mrad => 15, batt_soc_pct => 91 }; }
sub fourier_aurora_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{fsm_state_code}, 0, 12); return 0 unless _wros_is_int_in($r->{base_vx_mm_s}, -2000, 2500); return 0 unless _wros_is_int_in($r->{joint_q_mrad}, -3142, 3142); return 0 unless _wros_is_int_in($r->{imu_pitch_mrad}, -1570, 1570); return 0 unless _wros_is_int_in($r->{batt_soc_pct}, 0, 100); return 1; }
sub fourier_aurora_telemetry_encode { my ($r) = @_; return undef unless fourier_aurora_telemetry_validate($r); return [_wros_i32_le_bytes(1464995076), _wros_i32_le_bytes($r->{fsm_state_code}), _wros_i32_le_bytes($r->{base_vx_mm_s}), _wros_i32_le_bytes($r->{joint_q_mrad}), _wros_i32_le_bytes($r->{imu_pitch_mrad}), _wros_i32_le_bytes($r->{batt_soc_pct})]; }
sub fourier_aurora_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464995076; my $r = { fsm_state_code => _wros_read_i32_le($b, 4), base_vx_mm_s => _wros_read_i32_le($b, 8), joint_q_mrad => _wros_read_i32_le($b, 12), imu_pitch_mrad => _wros_read_i32_le($b, 16), batt_soc_pct => _wros_read_i32_le($b, 20) }; return fourier_aurora_telemetry_validate($r) ? $r : undef; }
sub FourierAuroraTelemetry { return fourier_aurora_telemetry_sample(); }
sub new_fourier_fsm_lifecycle_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FourierFsmLifecycleClient'; }
package UwRosV2::PlatformRobot::FourierFsmLifecycleClient;
sub set_aurora_fsm_state { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fourier_fsm_state_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fourier_whole_body_pd_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FourierWholeBodyPdClient'; }
package UwRosV2::PlatformRobot::FourierWholeBodyPdClient;
sub set_joint_pd_command { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fourier_whole_body_pd_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fourier_dex_hand_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FourierDexHandClient'; }
package UwRosV2::PlatformRobot::FourierDexHandClient;
sub set_dex_hand_fingers { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fourier_dex_hand_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_fourier_aurora_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::FourierAuroraTelemetryClient'; }
package UwRosV2::PlatformRobot::FourierAuroraTelemetryClient;
sub decode_aurora_state { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::fourier_aurora_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 30;
our $MUJOCO_NV = 29;
our $MUJOCO_NU = 23;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',AuroraClient::Init,AuroraClient::SetFsmState,AuroraClient::GetFsmState,AuroraClient::SetVelocityCommand,AuroraClient::SetJointPosition,AuroraClient::SetJointPd,AuroraClient::SetUpperBodyMode,AuroraClient::GetJointPosition,AuroraClient::GetJointVelocity,AuroraClient::GetJointEffort,AuroraClient::GetBaseRpy,AuroraClient::GetBaseOmega,AuroraClient::SetDexHand,AuroraClient::GetDexHandState,AuroraClient::Close,AuroraClient::GetBatteryState,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',fourier_aurora,lcm_wire,',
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
