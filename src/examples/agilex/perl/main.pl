use strict; use warnings;
require "uwrosv2/platform/agilex/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_soc = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "soc" unless defined($got_soc) && join(",", @$got_soc) eq "0,0,0,0,0,96,82,64";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_battery_voltage = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "battery_voltage" unless defined($got_battery_voltage) && join(",", @$got_battery_voltage) eq "0,0,0,0,0,32,72,64";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_battery_current = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 3, 0);
    die "battery_current" unless defined($got_battery_current) && join(",", @$got_battery_current) eq "0,0,0,0,0,0,248,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 3, 0));
    my $got_alarm_status_1 = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 5, 0);
    die "alarm_status_1" unless defined($got_alarm_status_1) && join(",", @$got_alarm_status_1) eq "2";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 5, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
