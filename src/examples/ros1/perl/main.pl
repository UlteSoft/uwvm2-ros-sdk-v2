use strict; use warnings;
require "uwrosv2/platform/ros1/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_data_sec = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "data_sec" unless defined($got_data_sec) && join(",", @$got_data_sec) eq "45,1,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_data_nsec = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "data_nsec" unless defined($got_data_nsec) && join(",", @$got_data_nsec) eq "128,23,180,44";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
