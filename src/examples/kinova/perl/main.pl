use strict; use warnings;
require "uwrosv2/platform/kinova/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_feedback_id_identifier = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 0, 0);
    die "feedback_id_identifier" unless defined($got_feedback_id_identifier) && join(",", @$got_feedback_id_identifier) eq "210,4,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 0, 0));
    my $got_jitter_comm = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 2, 0);
    die "jitter_comm" unless defined($got_jitter_comm) && join(",", @$got_jitter_comm) eq "150,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 2, 0));
    my $got_voltage = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 7, 0);
    die "voltage" unless defined($got_voltage) && join(",", @$got_voltage) eq "0,0,62,66";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 7, 0));
    my $got_temperature_motor = UwRosV2::PlatformObs::project_bytes($arr, $n, 0, 8, 0);
    die "temperature_motor" unless defined($got_temperature_motor) && join(",", @$got_temperature_motor) eq "0,0,41,66";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 0, 8, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
