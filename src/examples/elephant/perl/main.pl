use strict; use warnings;
require "uwrosv2/platform/elephant/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_status = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "status" unless defined($got_status) && join(",", @$got_status) eq "1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_pin1 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "pin1" unless defined($got_pin1) && join(",", @$got_pin1) eq "255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
    my $got_pin2 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "pin2" unless defined($got_pin2) && join(",", @$got_pin2) eq "2";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
