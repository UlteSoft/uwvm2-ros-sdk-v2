use strict; use warnings;
require "uwrosv2/platform/ros2/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_sec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "sec" unless defined($got_sec) && join(",", @$got_sec) eq "254,255,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_nanosec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "nanosec" unless defined($got_nanosec) && join(",", @$got_nanosec) eq "0,163,225,17";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0]);
