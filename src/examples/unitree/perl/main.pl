use strict; use warnings;
require "uwrosv2/platform/unitree/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_soc = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 3, 0);
    die "soc" unless defined($got_soc) && join(",", @$got_soc) eq "85";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 3, 0));
    my $got_current = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 0);
    die "current" unless defined($got_current) && join(",", @$got_current) eq "30,251,255,255";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 0));
    my $got_cycle = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 5, 0);
    die "cycle" unless defined($got_cycle) && join(",", @$got_cycle) eq "42,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 5, 0));
    my $got_cell_vol = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 8, 1);
    die "cell_vol" unless defined($got_cell_vol) && join(",", @$got_cell_vol) eq "140,15";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 8, 1));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]);
