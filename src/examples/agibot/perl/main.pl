use strict; use warnings;
require "uwrosv2/platform/agibot/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "position" unless defined($got_position) && join(",", @$got_position) eq "0,0,0,0,0,0,224,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
    my $got_velocity = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 0);
    die "velocity" unless defined($got_velocity) && join(",", @$got_velocity) eq "0,0,0,0,0,0,208,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 0));
    my $got_effort = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 3, 0);
    die "effort" unless defined($got_effort) && join(",", @$got_effort) eq "0,0,0,0,0,0,252,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 3, 0));
    my $got_error_code = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 0);
    die "error_code" unless defined($got_error_code) && join(",", @$got_error_code) eq "1,1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1]);
