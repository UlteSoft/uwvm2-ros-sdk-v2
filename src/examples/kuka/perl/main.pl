use strict; use warnings;
require "uwrosv2/platform/kuka/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_cycle_time = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "cycle_time" unless defined($got_cycle_time) && join(",", @$got_cycle_time) eq "2";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
    my $got_drives_powered = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 0);
    die "drives_powered" unless defined($got_drives_powered) && join(",", @$got_drives_powered) eq "1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 0));
    my $got_guard_stop = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 0);
    die "guard_stop" unless defined($got_guard_stop) && join(",", @$got_guard_stop) eq "0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 0));
    my $got_operation_mode = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 7, 0);
    die "operation_mode" unless defined($got_operation_mode) && join(",", @$got_operation_mode) eq "3";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 7, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]);
