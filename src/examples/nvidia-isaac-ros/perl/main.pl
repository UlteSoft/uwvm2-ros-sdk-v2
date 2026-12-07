use strict; use warnings;
require "uwrosv2/platform/nvidia-isaac-ros/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_rank = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "rank" unless defined($got_rank) && join(",", @$got_rank) eq "2";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_dims = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 1);
    die "dims" unless defined($got_dims) && join(",", @$got_dims) eq "128,2,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128]);
