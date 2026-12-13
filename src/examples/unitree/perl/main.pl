# Complete unitree Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/unitree/Observation.pm";
require "uwrosv2/platform/unitree/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{soc}}) eq join(",", @{$expected->{soc}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
check_obs([0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]);
my $reenc = UwRosV2::PlatformRobot::encode_observation(UwRosV2::PlatformRobot::sample_observation());
die "encode" unless defined($reenc) && join(",", @$reenc) eq join(",", @UwRosV2::PlatformRobot::SAMPLE_FRAME);
my $env = UwRosV2::PlatformRobot::encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44]);
my ($seq, $back) = UwRosV2::PlatformRobot::decode_feedback_envelope($env);
die "env" unless defined($seq) && $seq == 42 && join(",", @$back) eq "17,34,51,68";
my ($bs, $bb) = UwRosV2::PlatformRobot::decode_feedback_envelope([1, 2, 3]);
die "short" if defined($bs);
my $client = UwRosV2::PlatformRobot->new_client(0, 0);
die "ver" unless $client->version() == $UwRosV2::PlatformRobot::DEFAULT_VERSION;
die "prof" unless $client->profile() == $UwRosV2::PlatformRobot::DEFAULT_PROFILE_ID;
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 20 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && $UwRosV2::PlatformRobot::UNITREE_SPORT_DAMP == 1001;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 3 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 43 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 3;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("unitree_api/msg/Request");
die "rte" unless UwRosV2::PlatformRobot::has_route("/unitree/read");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('SportClient::Init') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('unitree_api');
{
    my $sub = UwRosV2::PlatformRobot->new_unitree_sport_client($client);
    my $cmd = UwRosV2::PlatformRobot::UnitreeSportModeCmd();
    my $bad = UwRosV2::PlatformRobot::UnitreeSportModeCmd(); $bad->{sport_api_id} = 9999;
    die "bad" if UwRosV2::PlatformRobot::unitree_sport_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::unitree_sport_mode_cmd_encode($bad));
    my $br = $sub->call_sport_api_command($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::unitree_sport_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::unitree_sport_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{sport_api_id} == $cmd->{sport_api_id};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::unitree_sport_mode_cmd_decode($w24));
    my $or = $sub->call_sport_api_command($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::unitree_sport_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_unitree_low_level_motor_client($client);
    my $cmd = UwRosV2::PlatformRobot::UnitreeLowMotorCmd();
    my $bad = UwRosV2::PlatformRobot::UnitreeLowMotorCmd(); $bad->{motor_index} = 48;
    die "bad" if UwRosV2::PlatformRobot::unitree_low_motor_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::unitree_low_motor_cmd_encode($bad));
    my $br = $sub->publish_low_cmd_motor($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::unitree_low_motor_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::unitree_low_motor_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{motor_index} == $cmd->{motor_index};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::unitree_low_motor_cmd_decode($w24));
    my $or = $sub->publish_low_cmd_motor($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::unitree_low_motor_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_unitree_vui_obstacle_client($client);
    my $cmd = UwRosV2::PlatformRobot::UnitreeVuiAvoidCmd();
    my $bad = UwRosV2::PlatformRobot::UnitreeVuiAvoidCmd(); $bad->{vui_volume_lvl} = 42;
    die "bad" if UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_encode($bad));
    my $br = $sub->configure_vui_and_avoidance($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{vui_volume_lvl} == $cmd->{vui_volume_lvl};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_decode($w24));
    my $or = $sub->configure_vui_and_avoidance($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::unitree_vui_avoid_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_unitree_bms_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::UnitreeBmsSportTelemetry();
    my $bad = UwRosV2::PlatformRobot::UnitreeBmsSportTelemetry(); $bad->{bms_soc_pct} = 180;
    die "bad" if UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_encode($bad));
    my $br = $sub->decode_bms_and_sport_state($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{bms_soc_pct} == $cmd->{bms_soc_pct};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_decode($w24));
    my $or = $sub->decode_bms_and_sport_state($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::unitree_low_motor_cmd_encode(UwRosV2::PlatformRobot::UnitreeLowMotorCmd());
my $bw3 = UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_encode(UwRosV2::PlatformRobot::UnitreeBmsSportTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::unitree_low_motor_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::unitree_bms_sport_telemetry_decode($dp1->{payload}));
$ap0->[0] = 0x42;
die "agp_m" if defined(UwRosV2::PlatformRobot::agp_decode_page($ap0));
die "mj_meta" unless $UwRosV2::PlatformRobot::MUJOCO_SUBMIT_BYTES == 288 && $UwRosV2::PlatformRobot::MUJOCO_RESULT_BYTES == 40;
die "mj_adm" unless UwRosV2::PlatformRobot::mujoco_admit_target_mrad(500) && !UwRosV2::PlatformRobot::mujoco_admit_target_mrad(2000);
die "mj_pd" unless UwRosV2::PlatformRobot::mujoco_compute_pd_milli(500, 100, 200) == 780 && UwRosV2::PlatformRobot::mujoco_compute_pd_milli(-500, 100, 200) == -1000;
die "mj_rej" if defined(UwRosV2::PlatformRobot::mujoco_encode_driver_submit(7, 1000000, 2000));
my $mj = UwRosV2::PlatformRobot::mujoco_encode_driver_submit(7, 1000000, 500);
die "mj_enc" unless defined($mj) && scalar(@$mj) == 288 && $mj->[262] == 0xe0 && $mj->[263] == 0x3f;
my $mj_r40 = [(0) x 40]; $mj_r40->[8] = 16; $mj_r40->[16] = 7;
my $mj_dec = UwRosV2::PlatformRobot::mujoco_decode_driver_result($mj_r40);
die "mj_dec" unless defined($mj_dec) && $mj_dec->{remote_status} == 0 && $mj_dec->{body_len} == 16 && $mj_dec->{echoed_seq} == 7;
