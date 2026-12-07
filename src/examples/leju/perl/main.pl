use strict; use warnings;
require "uwrosv2/platform/leju/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_voltage = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "voltage" unless defined($got_voltage) && join(",", @$got_voltage) eq "110,190,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
    my $got_current = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "current" unless defined($got_current) && join(",", @$got_current) eq "204,247,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_percentage = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 5, 0);
    die "percentage" unless defined($got_percentage) && join(",", @$got_percentage) eq "65";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 5, 0));
    my $got_temperatures = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 8, 1);
    die "temperatures" unless defined($got_temperatures) && join(",", @$got_temperatures) eq "253,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 8, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
