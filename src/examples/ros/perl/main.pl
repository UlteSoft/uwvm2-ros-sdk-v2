use strict; use warnings;
require "uwrosv2/platform/ros/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_x = UwRosV2::PlatformObs::project_bytes($arr, $n, 3, 0, 0);
    die "x" unless defined($got_x) && join(",", @$got_x) eq "0,0,0,0,0,0,224,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 3, 0, 0));
    my $got_y = UwRosV2::PlatformObs::project_bytes($arr, $n, 3, 1, 0);
    die "y" unless defined($got_y) && join(",", @$got_y) eq "0,0,0,0,0,0,224,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 3, 1, 0));
    my $got_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 3, 2, 0);
    die "z" unless defined($got_z) && join(",", @$got_z) eq "0,0,0,0,0,0,224,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 3, 2, 0));
    my $got_w = UwRosV2::PlatformObs::project_bytes($arr, $n, 3, 3, 0);
    die "w" unless defined($got_w) && join(",", @$got_w) eq "0,0,0,0,0,0,224,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 3, 3, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0]);
