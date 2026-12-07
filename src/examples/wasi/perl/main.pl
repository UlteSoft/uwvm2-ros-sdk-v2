use strict; use warnings;
require "uwrosv2/platform/wasi/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_fs_filetype = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "fs_filetype" unless defined($got_fs_filetype) && join(",", @$got_fs_filetype) eq "4";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_fs_flags = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "fs_flags" unless defined($got_fs_flags) && join(",", @$got_fs_flags) eq "1,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_fs_rights_base = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 4, 0);
    die "fs_rights_base" unless defined($got_fs_rights_base) && join(",", @$got_fs_rights_base) eq "66,0,0,0,0,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 4, 0));
    my $got_fs_rights_inheriting = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 5, 0);
    die "fs_rights_inheriting" unless defined($got_fs_rights_inheriting) && join(",", @$got_fs_rights_inheriting) eq "1,0,0,0,1,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 5, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
