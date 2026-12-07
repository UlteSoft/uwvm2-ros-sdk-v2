use strict; use warnings;
require "uwrosv2/platform/doosan/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_level = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "level" unless defined($got_level) && join(",", @$got_level) eq "2,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_group = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "group" unless defined($got_group) && join(",", @$got_group) eq "3,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
    my $got_index = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "index" unless defined($got_index) && join(",", @$got_index) eq "249,255,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
