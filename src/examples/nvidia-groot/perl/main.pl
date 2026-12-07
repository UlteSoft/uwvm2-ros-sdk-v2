use strict; use warnings;
require "uwrosv2/platform/nvidia-groot/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_eef_9d = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 1);
    die "eef_9d" unless defined($got_eef_9d) && join(",", @$got_eef_9d) eq "0,0,0,62";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 1));
    my $got_gripper_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "gripper_position" unless defined($got_gripper_position) && join(",", @$got_gripper_position) eq "0,0,64,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
    my $got_joint_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 1);
    die "joint_position" unless defined($got_joint_position) && join(",", @$got_joint_position) eq "0,0,128,190";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
