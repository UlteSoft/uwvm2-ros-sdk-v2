use strict; use warnings;
require "uwrosv2/platform/nvidia/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_left_ticks = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 3, 0);
    die "left_ticks" unless defined($got_left_ticks) && join(",", @$got_left_ticks) eq "120,86,52,18";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 3, 0));
    my $got_right_ticks = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 4, 0);
    die "right_ticks" unless defined($got_right_ticks) && join(",", @$got_right_ticks) eq "177,203,116,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 4, 0));
    my $got_encoder_timestamp = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 5, 0);
    die "encoder_timestamp" unless defined($got_encoder_timestamp) && join(",", @$got_encoder_timestamp) eq "5,0,0,0,1,0,0,0";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 5, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5]);
