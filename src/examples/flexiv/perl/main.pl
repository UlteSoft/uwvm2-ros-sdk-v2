use strict; use warnings;
require "uwrosv2/platform/flexiv/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_pin = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 0);
    die "pin" unless defined($got_pin) && join(",", @$got_pin) eq "6";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 0));
    my $got_state = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "state" unless defined($got_state) && join(",", @$got_state) eq "1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 6, 1]);
