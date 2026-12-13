# Complete kinova Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/kinova/Observation.pm";
require "uwrosv2/platform/kinova/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{feedback_id_identifier}}) eq join(",", @{$expected->{feedback_id_identifier}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 7 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && $UwRosV2::PlatformRobot::KORTEX_SERVO_SINGLE_LEVEL == 2;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 55 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 55 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 11489;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("action_msgs/msg/GoalInfo");
die "rte" unless UwRosV2::PlatformRobot::has_route("/arm_joint_angles/feedback");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('ethcomm.Ethernet_Communication_BroadcastSendPacket') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('kinova_classic');
{
    my $sub = UwRosV2::PlatformRobot->new_kortex_base_config_client($client);
    my $cmd = UwRosV2::PlatformRobot::KortexServoingModeCmd();
    my $bad = UwRosV2::PlatformRobot::KortexServoingModeCmd(); $bad->{servoing_mode_code} = 25;
    die "bad" if UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_encode($bad));
    my $br = $sub->configure_servoing_and_faults($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{servoing_mode_code} == $cmd->{servoing_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_decode($w24));
    my $or = $sub->configure_servoing_and_faults($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kortex_servoing_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kortex_base_cyclic_client($client);
    my $cmd = UwRosV2::PlatformRobot::KortexCyclicActuatorCmd();
    my $bad = UwRosV2::PlatformRobot::KortexCyclicActuatorCmd(); $bad->{actuator_idx} = 16;
    die "bad" if UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_encode($bad));
    my $br = $sub->refresh_cyclic_actuator_cmd($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{actuator_idx} == $cmd->{actuator_idx};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_decode($w24));
    my $or = $sub->refresh_cyclic_actuator_cmd($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kortex_gripper_client($client);
    my $cmd = UwRosV2::PlatformRobot::KortexGripperFingerCmd();
    my $bad = UwRosV2::PlatformRobot::KortexGripperFingerCmd(); $bad->{gripper_mode_code} = 18;
    die "bad" if UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_encode($bad));
    my $br = $sub->send_gripper_command($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{gripper_mode_code} == $cmd->{gripper_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_decode($w24));
    my $or = $sub->send_gripper_command($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kortex_gripper_finger_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kortex_feedback_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::KortexCyclicTelemetry();
    my $bad = UwRosV2::PlatformRobot::KortexCyclicTelemetry(); $bad->{arm_state_code} = 66;
    die "bad" if UwRosV2::PlatformRobot::kortex_cyclic_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::kortex_cyclic_telemetry_encode($bad));
    my $br = $sub->decode_actuator_cyclic_feedback($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kortex_cyclic_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kortex_cyclic_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{arm_state_code} == $cmd->{arm_state_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kortex_cyclic_telemetry_decode($w24));
    my $or = $sub->decode_actuator_cyclic_feedback($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kortex_cyclic_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_encode(UwRosV2::PlatformRobot::KortexCyclicActuatorCmd());
my $bw3 = UwRosV2::PlatformRobot::kortex_cyclic_telemetry_encode(UwRosV2::PlatformRobot::KortexCyclicTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::kortex_cyclic_actuator_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::kortex_cyclic_telemetry_decode($dp1->{payload}));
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
