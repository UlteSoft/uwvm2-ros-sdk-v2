use strict; use warnings;
require "uwrosv2/platform/franka/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 1);
    die "position" unless defined($got_position) && join(",", @$got_position) eq "0,0,0,0,0,0,240,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 1));
    my $got_desired_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 1);
    die "desired_position" unless defined($got_desired_position) && join(",", @$got_desired_position) eq "0,0,0,0,0,0,240,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 1));
    my $got_commanded_position = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 2, 1);
    die "commanded_position" unless defined($got_commanded_position) && join(",", @$got_commanded_position) eq "0,0,0,0,0,0,240,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 2, 1));
    my $got_commanded_velocity = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 3, 1);
    die "commanded_velocity" unless defined($got_commanded_velocity) && join(",", @$got_commanded_velocity) eq "0,0,0,0,0,0,176,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 3, 1));
    my $got_commanded_acceleration = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 1);
    die "commanded_acceleration" unless defined($got_commanded_acceleration) && join(",", @$got_commanded_acceleration) eq "0,0,0,0,0,0,208,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]);
