use strict; use warnings;
require "uwrosv2/platform/trossen/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_temps = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 1);
    die "temps" unless defined($got_temps) && join(",", @$got_temps) eq "41,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
