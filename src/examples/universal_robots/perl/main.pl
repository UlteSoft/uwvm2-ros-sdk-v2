use strict; use warnings;
require "uwrosv2/platform/universal_robots/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_status = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "status" unless defined($got_status) && join(",", @$got_status) eq "3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 3]);
