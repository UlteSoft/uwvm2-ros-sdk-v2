# Complete clearpath Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.
use strict; use warnings;
require "uwrosv2/platform/clearpath/Observation.pm";
require "uwrosv2/platform/clearpath/Robot.pm";
sub check_obs {
    my ($frame) = @_;
    my $expected = UwRosV2::PlatformRobot::sample_observation();
    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);
    die "decode" unless defined($actual);
    die "cmp" unless join(",", @{$actual->{state}}) eq join(",", @{$expected->{state}});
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
die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == 4 && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == 100 && $UwRosV2::PlatformRobot::CLEARPATH_DOCK_IDLE == 0;
die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == 96 && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == 96 && $UwRosV2::PlatformRobot::ROUTE_COUNT == 1240;
die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");
die "rec" unless UwRosV2::PlatformRobot::has_official_record("action_msgs/msg/GoalInfo");
die "rte" unless UwRosV2::PlatformRobot::has_route("/autonomy_api/v1_3/appliance/pallet_pose");
die "nm" unless UwRosV2::PlatformRobot::has_native_method('PlatformController::SetStopStatus') && !UwRosV2::PlatformRobot::has_native_method('__wros_nonexistent__');
die "ng" unless UwRosV2::PlatformRobot::has_native_group('clearpath_platform_msgs');
{
    my $sub = UwRosV2::PlatformRobot->new_clearpath_platform_mode_client($client);
    my $cmd = UwRosV2::PlatformRobot::ClearpathPlatformModeCmd();
    my $bad = UwRosV2::PlatformRobot::ClearpathPlatformModeCmd(); $bad->{platform_mode_code} = 44;
    die "bad" if UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_encode($bad));
    my $br = $sub->configure_safety_and_drive_mode($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{platform_mode_code} == $cmd->{platform_mode_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_decode($w24));
    my $or = $sub->configure_safety_and_drive_mode($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::clearpath_platform_mode_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_clearpath_drive_motion_client($client);
    my $cmd = UwRosV2::PlatformRobot::ClearpathCmdVelDriveCmd();
    my $bad = UwRosV2::PlatformRobot::ClearpathCmdVelDriveCmd(); $bad->{kinematics_mode} = 20;
    die "bad" if UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_encode($bad));
    my $br = $sub->publish_velocity_twist($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{kinematics_mode} == $cmd->{kinematics_mode};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_decode($w24));
    my $or = $sub->publish_velocity_twist($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_clearpath_dock_lighting_client($client);
    my $cmd = UwRosV2::PlatformRobot::ClearpathDockLightCmd();
    my $bad = UwRosV2::PlatformRobot::ClearpathDockLightCmd(); $bad->{dock_action_code} = 30;
    die "bad" if UwRosV2::PlatformRobot::clearpath_dock_light_cmd_validate($bad) || defined(UwRosV2::PlatformRobot::clearpath_dock_light_cmd_encode($bad));
    my $br = $sub->trigger_dock_and_lights($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::clearpath_dock_light_cmd_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::clearpath_dock_light_cmd_decode($w24); die "dec" unless defined($dec) && $dec->{dock_action_code} == $cmd->{dock_action_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::clearpath_dock_light_cmd_decode($w24));
    my $or = $sub->trigger_dock_and_lights($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::clearpath_dock_light_cmd_decode($opy));
}
{
    my $sub = UwRosV2::PlatformRobot->new_clearpath_bms_telemetry_client($client);
    my $cmd = UwRosV2::PlatformRobot::ClearpathBmsTelemetry();
    my $bad = UwRosV2::PlatformRobot::ClearpathBmsTelemetry(); $bad->{dock_state_code} = 77;
    die "bad" if UwRosV2::PlatformRobot::clearpath_bms_telemetry_validate($bad) || defined(UwRosV2::PlatformRobot::clearpath_bms_telemetry_encode($bad));
    my $br = $sub->decode_dock_and_battery($bad); die "sbad" unless $br->[0] == 22 && $sub->{next_seq} == 1;
    my $w24 = UwRosV2::PlatformRobot::clearpath_bms_telemetry_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;
    my $dec = UwRosV2::PlatformRobot::clearpath_bms_telemetry_decode($w24); die "dec" unless defined($dec) && $dec->{dock_state_code} == $cmd->{dock_state_code};
    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::clearpath_bms_telemetry_decode($w24));
    my $or = $sub->decode_dock_and_battery($cmd); die "sok" unless $or->[0] == 0 && $sub->{next_seq} == 2;
    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);
    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::clearpath_bms_telemetry_decode($opy));
}
my $bw1 = UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_encode(UwRosV2::PlatformRobot::ClearpathCmdVelDriveCmd());
my $bw3 = UwRosV2::PlatformRobot::clearpath_bms_telemetry_encode(UwRosV2::PlatformRobot::ClearpathBmsTelemetry());
die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;
my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);
my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);
die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;
die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));
my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);
die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;
die "agp_p" unless defined(UwRosV2::PlatformRobot::clearpath_cmd_vel_drive_cmd_decode($dp0->{payload})) && defined(UwRosV2::PlatformRobot::clearpath_bms_telemetry_decode($dp1->{payload}));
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
