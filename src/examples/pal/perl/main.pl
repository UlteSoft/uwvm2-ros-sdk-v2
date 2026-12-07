use strict; use warnings;
require "uwrosv2/platform/pal/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_charge_state = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "charge_state" unless defined($got_charge_state) && join(",", @$got_charge_state) eq "3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_battery_percentage = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 1, 0);
    die "battery_percentage" unless defined($got_battery_percentage) && join(",", @$got_battery_percentage) eq "0,0,135,66";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
