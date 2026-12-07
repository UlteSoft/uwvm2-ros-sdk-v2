use strict; use warnings;
require "uwrosv2/platform/limx/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_estimate_height = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 4, 0);
    die "estimate_height" unless defined($got_estimate_height) && join(",", @$got_estimate_height) eq "0,0,0,0,0,0,228,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 4, 0));
    my $got_header_seq = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "header_seq" unless defined($got_header_seq) && join(",", @$got_header_seq) eq "12,2,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
