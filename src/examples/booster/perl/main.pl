# Complete booster Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/booster/Observation.pm";
require "uwrosv2/platform/booster/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{rpy}}) eq join(",", @{$expected->{rpy}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
check_obs([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]);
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 23 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 500 && $UwRosV2::PlatformRobot::BOOSTER_MODE_DAMPING == 0;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 44 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 44 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 256;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("booster_interface/msg/BoosterApiReqMsg");
die "rte" unless UwRosV2::PlatformRobot::has_route("/ai_subtitle");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('B1LocoClient::Init') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('booster_interface');
{
    my $sub = UwRosV2::PlatformRobot->new_booster_loco_mode_client($client);
    my $cmd = UwRosV2::PlatformRobot::BoosterLocoModeCmd();
    my $bad = UwRosV2::PlatformRobot::BoosterLocoModeCmd(); $bad->{loco_mode_code} = 77;
    die "bad" if UwRosV2::PlatformRobot::booster_loco_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::booster_loco_mode_cmd_encode($bad));
    my $br = $sub->change_locomotion_mode($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::booster_loco_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::booster_loco_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{loco_mode_code} == $cmd->{loco_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::booster_loco_mode_cmd_decode($w24));
    my $or = $sub->change_locomotion_mode($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::booster_loco_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_booster_low_motor_client($client);
    my $cmd = UwRosV2::PlatformRobot::BoosterLowMotorCmd();
    my $bad = UwRosV2::PlatformRobot::BoosterLowMotorCmd(); $bad->{motor_slot_idx} = 48;
    die "bad" if UwRosV2::PlatformRobot::booster_low_motor_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::booster_low_motor_cmd_encode($bad));
    my $br = $sub->publish_low_level_motor_cmd($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::booster_low_motor_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::booster_low_motor_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{motor_slot_idx} == $cmd->{motor_slot_idx};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::booster_low_motor_cmd_decode($w24));
    my $or = $sub->publish_low_level_motor_cmd($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::booster_low_motor_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_booster_head_hand_aux_client($client);
    my $cmd = UwRosV2::PlatformRobot::BoosterHeadHandAuxCmd();
    my $bad = UwRosV2::PlatformRobot::BoosterHeadHandAuxCmd(); $bad->{hand_side_code} = 4;
    die "bad" if UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_encode($bad));
    my $br = $sub->rotate_head_and_control_hand($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{hand_side_code} == $cmd->{hand_side_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_decode($w24));
    my $or = $sub->rotate_head_and_control_hand($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::booster_head_hand_aux_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_booster_diag_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::BoosterDiagTelemetry();
    my $bad = UwRosV2::PlatformRobot::BoosterDiagTelemetry(); $bad->{loco_mode_code} = 88;
    die "bad" if UwRosV2::PlatformRobot::booster_diag_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::booster_diag_telemetry_encode($bad));
    my $br = $sub->decode_imu_and_motor_diag($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::booster_diag_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::booster_diag_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{loco_mode_code} == $cmd->{loco_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::booster_diag_telemetry_decode($w24));
    my $or = $sub->decode_imu_and_motor_diag($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::booster_diag_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::booster_low_motor_cmd_encode(UwRosV2::PlatformRobot::BoosterLowMotorCmd());
my $bw3 = UwRosV2::PlatformRobot::booster_diag_telemetry_encode(UwRosV2::PlatformRobot::BoosterDiagTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::booster_low_motor_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::booster_diag_telemetry_decode($dp1->{payload}));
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
