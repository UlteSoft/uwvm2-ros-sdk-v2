use strict; use warnings;
require "uwrosv2/platform/dobot/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_is_enable = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "is_enable" unless defined($got_is_enable) && join(",", @$got_is_enable) eq "0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_is_connected = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "is_connected" unless defined($got_is_connected) && join(",", @$got_is_connected) eq "1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 1]);
