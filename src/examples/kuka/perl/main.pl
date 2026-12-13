# Complete kuka Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/kuka/Observation.pm";
require "uwrosv2/platform/kuka/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{cycle_time}}) eq join(",", @{$expected->{cycle_time}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
check_obs([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]);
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 7 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && $UwRosV2::PlatformRobot::KUKA_FRI_SESSION_IDLE == 1;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 67 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 67 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 3575;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("action_msgs/msg/GoalInfo");
die "rte" unless UwRosV2::PlatformRobot::has_route("/eac/MotionStateExternal");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('kuka.fri.CartesianVector') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('vendor_native');
{
    my $sub = UwRosV2::PlatformRobot->new_kuka_fri_session_client($client);
    my $cmd = UwRosV2::PlatformRobot::KukaFriSessionModeCmd();
    my $bad = UwRosV2::PlatformRobot::KukaFriSessionModeCmd(); $bad->{session_state_req} = 88;
    die "bad" if UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_encode($bad));
    my $br = $sub->configure_fri_session_mode($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{session_state_req} == $cmd->{session_state_req};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_decode($w24));
    my $or = $sub->configure_fri_session_mode($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kuka_fri_session_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kuka_fri_joint_overlay_client($client);
    my $cmd = UwRosV2::PlatformRobot::KukaFriJointTorqueCmd();
    my $bad = UwRosV2::PlatformRobot::KukaFriJointTorqueCmd(); $bad->{axis_index} = 18;
    die "bad" if UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_encode($bad));
    my $br = $sub->send_fri_joint_impedance_cmd($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{axis_index} == $cmd->{axis_index};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_decode($w24));
    my $or = $sub->send_fri_joint_impedance_cmd($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kuka_rsi_cartesian_io_client($client);
    my $cmd = UwRosV2::PlatformRobot::KukaRsiCartesianCmd();
    my $bad = UwRosV2::PlatformRobot::KukaRsiCartesianCmd(); $bad->{rsi_frame_id} = -3;
    die "bad" if UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_encode($bad));
    my $br = $sub->send_rsi_cartesian_corr($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{rsi_frame_id} == $cmd->{rsi_frame_id};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_decode($w24));
    my $or = $sub->send_rsi_cartesian_corr($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kuka_rsi_cartesian_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_kuka_fri_monitor_client($client);
    my $cmd = UwRosV2::PlatformRobot::KukaFriMonitorTelemetry();
    my $bad = UwRosV2::PlatformRobot::KukaFriMonitorTelemetry(); $bad->{session_state_code} = 77;
    die "bad" if UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_encode($bad));
    my $br = $sub->read_kss_and_fri_telemetry($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{session_state_code} == $cmd->{session_state_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_decode($w24));
    my $or = $sub->read_kss_and_fri_telemetry($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_encode(UwRosV2::PlatformRobot::KukaFriJointTorqueCmd());
my $bw3 = UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_encode(UwRosV2::PlatformRobot::KukaFriMonitorTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::kuka_fri_joint_torque_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::kuka_fri_monitor_telemetry_decode($dp1->{payload}));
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
