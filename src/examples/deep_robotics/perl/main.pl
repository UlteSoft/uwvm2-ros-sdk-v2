# Complete deep_robotics Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/deep_robotics/Observation.pm";
require "uwrosv2/platform/deep_robotics/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{roll}}) eq join(",", @{$expected->{roll}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
check_obs([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]);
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 12 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && $UwRosV2::PlatformRobot::DR_MODE_PASSIVE == 0;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 44 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 44 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 435;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("builtin_interfaces/msg/Time");
die "rte" unless UwRosV2::PlatformRobot::has_route("/monitor/3145729/15728640");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('Sender::SendCmd') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('drdds');
{
    my $sub = UwRosV2::PlatformRobot->new_deep_robotics_gait_mode_client($client);
    my $cmd = UwRosV2::PlatformRobot::DeepRoboticsGaitModeCmd();
    my $bad = UwRosV2::PlatformRobot::DeepRoboticsGaitModeCmd(); $bad->{robot_mode_code} = 99;
    die "bad" if UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_encode($bad));
    my $br = $sub->set_locomotion_gait($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{robot_mode_code} == $cmd->{robot_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_decode($w24));
    my $or = $sub->set_locomotion_gait($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::deep_robotics_gait_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_deep_robotics_joint_torque_client($client);
    my $cmd = UwRosV2::PlatformRobot::DeepRoboticsJointTorqueCmd();
    my $bad = UwRosV2::PlatformRobot::DeepRoboticsJointTorqueCmd(); $bad->{leg_index} = 12;
    die "bad" if UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_encode($bad));
    my $br = $sub->send_leg_joint_command($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{leg_index} == $cmd->{leg_index};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_decode($w24));
    my $or = $sub->send_leg_joint_command($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_deep_robotics_payload_io_client($client);
    my $cmd = UwRosV2::PlatformRobot::DeepRoboticsPayloadIoCmd();
    my $bad = UwRosV2::PlatformRobot::DeepRoboticsPayloadIoCmd(); $bad->{payload_rail_bit} = 6;
    die "bad" if UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_encode($bad));
    my $br = $sub->configure_payload_rails($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{payload_rail_bit} == $cmd->{payload_rail_bit};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_decode($w24));
    my $or = $sub->configure_payload_rails($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::deep_robotics_payload_io_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_deep_robotics_state_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::DeepRoboticsStateTelemetry();
    my $bad = UwRosV2::PlatformRobot::DeepRoboticsStateTelemetry(); $bad->{robot_mode_code} = 77;
    die "bad" if UwRosV2::PlatformRobot::deep_robotics_state_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::deep_robotics_state_telemetry_encode($bad));
    my $br = $sub->decode_imu_and_contact($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::deep_robotics_state_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::deep_robotics_state_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{robot_mode_code} == $cmd->{robot_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::deep_robotics_state_telemetry_decode($w24));
    my $or = $sub->decode_imu_and_contact($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::deep_robotics_state_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_encode(UwRosV2::PlatformRobot::DeepRoboticsJointTorqueCmd());
my $bw3 = UwRosV2::PlatformRobot::deep_robotics_state_telemetry_encode(UwRosV2::PlatformRobot::DeepRoboticsStateTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::deep_robotics_joint_torque_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::deep_robotics_state_telemetry_decode($dp1->{payload}));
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
