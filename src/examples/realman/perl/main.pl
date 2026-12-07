use strict; use warnings;
require "uwrosv2/platform/realman/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_joint_error = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 0, 1);
    die "joint_error" unless defined($got_joint_error) && join(",", @$got_joint_error) eq "2,1";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 0, 1));
    my $got_dof = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 1, 0);
    die "dof" unless defined($got_dof) && join(",", @$got_dof) eq "2";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 1, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2]);
