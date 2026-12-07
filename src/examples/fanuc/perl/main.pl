use strict; use warnings;
require "uwrosv2/platform/fanuc/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_force_x = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "force_x" unless defined($got_force_x) && join(",", @$got_force_x) eq "0,0,32,192";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_force_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 0);
    die "force_z" unless defined($got_force_z) && join(",", @$got_force_z) eq "0,0,4,65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 0));
    my $got_moment_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 5, 0);
    die "moment_z" unless defined($got_moment_z) && join(",", @$got_moment_z) eq "0,0,0,190";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 5, 0));
    my $got_fs_type = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 6, 0);
    die "fs_type" unless defined($got_fs_type) && join(",", @$got_fs_type) eq "2,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 6, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2]);
