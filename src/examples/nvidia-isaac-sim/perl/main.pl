use strict; use warnings;
require "uwrosv2/platform/nvidia-isaac-sim/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_clock_sec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "clock_sec" unless defined($got_clock_sec) && join(",", @$got_clock_sec) eq "5,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_clock_nanosec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "clock_nanosec" unless defined($got_clock_nanosec) && join(",", @$got_clock_nanosec) eq "160,172,185,3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160]);
