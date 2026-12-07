use strict; use warnings;
require "uwrosv2/platform/deep_robotics/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_roll = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "roll" unless defined($got_roll) && join(",", @$got_roll) eq "0,0,128,62";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_yaw = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 0);
    die "yaw" unless defined($got_yaw) && join(",", @$got_yaw) eq "0,0,64,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 0));
    my $got_omega_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 5, 0);
    die "omega_z" unless defined($got_omega_z) && join(",", @$got_omega_z) eq "0,0,192,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 5, 0));
    my $got_acc_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 8, 0);
    die "acc_z" unless defined($got_acc_z) && join(",", @$got_acc_z) eq "0,0,24,65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 8, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]);
