use strict; use warnings;
require "uwrosv2/platform/robotis/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_bumper = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 4, 0);
    die "bumper" unless defined($got_bumper) && join(",", @$got_bumper) eq "3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 4, 0));
    my $got_left_encoder = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 11, 0);
    die "left_encoder" unless defined($got_left_encoder) && join(",", @$got_left_encoder) eq "151,255,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 11, 0));
    my $got_right_encoder = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 12, 0);
    die "right_encoder" unless defined($got_right_encoder) && join(",", @$got_right_encoder) eq "44,1,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 12, 0));
    my $got_battery = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 13, 0);
    die "battery" unless defined($got_battery) && join(",", @$got_battery) eq "0,0,68,65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 13, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
