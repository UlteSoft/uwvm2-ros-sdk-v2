use strict; use warnings;
require "uwrosv2/platform/ufactory/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_digital_1 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "digital_1" unless defined($got_digital_1) && join(",", @$got_digital_1) eq "1,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_digital_2 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "digital_2" unless defined($got_digital_2) && join(",", @$got_digital_2) eq "0,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
    my $got_analog_1 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "analog_1" unless defined($got_analog_1) && join(",", @$got_analog_1) eq "0,0,160,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_analog_2 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 3, 0);
    die "analog_2" unless defined($got_analog_2) && join(",", @$got_analog_2) eq "0,0,96,64";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 3, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
