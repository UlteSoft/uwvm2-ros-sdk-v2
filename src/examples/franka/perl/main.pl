# Complete franka Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/franka/Observation.pm";
require "uwrosv2/platform/franka/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{position}}) eq join(",", @{$expected->{position}});
    my @trunc = @{$frame}[0 .. $#$frame - 1];
    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\@trunc));
}
check_obs(\@UwRosV2::PlatformRobot::SAMPLE_FRAME);
check_obs([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]);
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 7 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && $UwRosV2::PlatformRobot::FRANKA_MODE_OTHER == 0;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 172 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 200 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 13431;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("unique_identifier_msgs/msg/UUID");
die "rte" unless UwRosV2::PlatformRobot::has_route("/libfranka/Gripper/readOnce_2f7ea1253d54");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('franka::Torques::Torques') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('franka::ControllerMode');
{
    my $sub = UwRosV2::PlatformRobot->new_franka_mode_recovery_client($client);
    my $cmd = UwRosV2::PlatformRobot::FrankaModeCmd();
    my $bad = UwRosV2::PlatformRobot::FrankaModeCmd(); $bad->{robot_mode_req} = 99;
    die "bad" if UwRosV2::PlatformRobot::franka_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::franka_mode_cmd_encode($bad));
    my $br = $sub->recover_and_set_collision($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::franka_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::franka_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{robot_mode_req} == $cmd->{robot_mode_req};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::franka_mode_cmd_decode($w24));
    my $or = $sub->recover_and_set_collision($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::franka_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_franka_arm_motion_client($client);
    my $cmd = UwRosV2::PlatformRobot::FrankaJointMotionCmd();
    my $bad = UwRosV2::PlatformRobot::FrankaJointMotionCmd(); $bad->{motion_type_code} = 25;
    die "bad" if UwRosV2::PlatformRobot::franka_joint_motion_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::franka_joint_motion_cmd_encode($bad));
    my $br = $sub->send_rt_joint_command($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::franka_joint_motion_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::franka_joint_motion_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{motion_type_code} == $cmd->{motion_type_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::franka_joint_motion_cmd_decode($w24));
    my $or = $sub->send_rt_joint_command($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::franka_joint_motion_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_franka_gripper_client($client);
    my $cmd = UwRosV2::PlatformRobot::FrankaGripperGraspCmd();
    my $bad = UwRosV2::PlatformRobot::FrankaGripperGraspCmd(); $bad->{gripper_op_code} = 16;
    die "bad" if UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_encode($bad));
    my $br = $sub->execute_grasp_action($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{gripper_op_code} == $cmd->{gripper_op_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_decode($w24));
    my $or = $sub->execute_grasp_action($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::franka_gripper_grasp_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_franka_model_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::FrankaModelTelemetry();
    my $bad = UwRosV2::PlatformRobot::FrankaModelTelemetry(); $bad->{robot_mode_state} = 99;
    die "bad" if UwRosV2::PlatformRobot::franka_model_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::franka_model_telemetry_encode($bad));
    my $br = $sub->decode_robot_state_and_elbow($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::franka_model_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::franka_model_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{robot_mode_state} == $cmd->{robot_mode_state};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::franka_model_telemetry_decode($w24));
    my $or = $sub->decode_robot_state_and_elbow($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::franka_model_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::franka_joint_motion_cmd_encode(UwRosV2::PlatformRobot::FrankaJointMotionCmd());
my $bw3 = UwRosV2::PlatformRobot::franka_model_telemetry_encode(UwRosV2::PlatformRobot::FrankaModelTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::franka_joint_motion_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::franka_model_telemetry_decode($dp1->{payload}));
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
