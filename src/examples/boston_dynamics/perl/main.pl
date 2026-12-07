use strict; use warnings;
require "uwrosv2/platform/boston_dynamics/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_x = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 3);
    die "x" unless defined($got_x) && join(",", @$got_x) eq "0,0,0,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 3));
    my $got_y = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 4);
    die "y" unless defined($got_y) && join(",", @$got_y) eq "0,0,160,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 4));
    my $got_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 5);
    die "z" unless defined($got_z) && join(",", @$got_z) eq "0,0,64,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 5));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
