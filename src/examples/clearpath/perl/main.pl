use strict; use warnings;
require "uwrosv2/platform/clearpath/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_state = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "state" unless defined($got_state) && join(",", @$got_state) eq "3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
