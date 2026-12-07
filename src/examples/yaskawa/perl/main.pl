use strict; use warnings;
require "uwrosv2/platform/yaskawa/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_number = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "number" unless defined($got_number) && join(",", @$got_number) eq "3,4,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_sub_code = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 0);
    die "sub_code" unless defined($got_sub_code) && join(",", @$got_sub_code) eq "254,255,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 0));
    my $got_datetime_sec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 3, 0);
    die "datetime_sec" unless defined($got_datetime_sec) && join(",", @$got_datetime_sec) eq "255,255,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 3, 0));
    my $got_datetime_nanosec = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 0);
    die "datetime_nanosec" unless defined($got_datetime_nanosec) && join(",", @$got_datetime_nanosec) eq "232,3,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232]);
