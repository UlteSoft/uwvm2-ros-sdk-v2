use strict; use warnings;
require "uwrosv2/platform/booster/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_rpy = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 1);
    die "rpy" unless defined($got_rpy) && join(",", @$got_rpy) eq "0,0,128,62";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 1));
    my $got_gyro = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 1);
    die "gyro" unless defined($got_gyro) && join(",", @$got_gyro) eq "0,0,192,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 1));
    my $got_acc = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 1);
    die "acc" unless defined($got_acc) && join(",", @$got_acc) eq "0,0,28,65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]);
