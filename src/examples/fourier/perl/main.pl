use strict; use warnings;
require "uwrosv2/platform/fourier/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_timestamp = UwRosV2::PlatformObs::project_bytes($arr, $n, 2, 0, 0);
    die "timestamp" unless defined($got_timestamp) && join(",", @$got_timestamp) eq "6,0,0,0,1,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 2, 0, 0));
    my $got_q = UwRosV2::PlatformObs::project_bytes($arr, $n, 2, 2, 1);
    die "q" unless defined($got_q) && join(",", @$got_q) eq "0,0,0,0,0,0,192,191";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 2, 2, 1));
    my $got_q_dot = UwRosV2::PlatformObs::project_bytes($arr, $n, 2, 3, 1);
    die "q_dot" unless defined($got_q_dot) && join(",", @$got_q_dot) eq "0,0,0,0,0,0,224,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 2, 3, 1));
    my $got_lf_touch = UwRosV2::PlatformObs::project_bytes($arr, $n, 2, 7, 0);
    die "lf_touch" unless defined($got_lf_touch) && join(",", @$got_lf_touch) eq "0,0,0,0,0,0,208,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 2, 7, 0));
    my $got_rf_touch = UwRosV2::PlatformObs::project_bytes($arr, $n, 2, 8, 0);
    die "rf_touch" unless defined($got_rf_touch) && join(",", @$got_rf_touch) eq "0,0,0,0,0,0,232,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 2, 8, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
