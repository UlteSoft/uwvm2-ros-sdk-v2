use strict; use warnings;
require "uwrosv2/platform/hello_robot/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_ax = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "ax" unless defined($got_ax) && join(",", @$got_ax) eq "0,0,0,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_az = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "az" unless defined($got_az) && join(",", @$got_az) eq "0,0,24,65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_a0 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 3, 0);
    die "a0" unless defined($got_a0) && join(",", @$got_a0) eq "136,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 3, 0));
    my $got_single_tap_count = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 8, 0);
    die "single_tap_count" unless defined($got_single_tap_count) && join(",", @$got_single_tap_count) eq "1,2,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 8, 0));
    my $got_timestamp = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 10, 0);
    die "timestamp" unless defined($got_timestamp) && join(",", @$got_timestamp) eq "120,86,52,18";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 10, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
