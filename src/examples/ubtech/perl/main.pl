use strict; use warnings;
require "uwrosv2/platform/ubtech/Observation.pm";
sub check {
    my ($arr) = @_;
    my $n = scalar(@$arr);
    my $got_confidence = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 14, 0);
    die "confidence" unless defined($got_confidence) && join(",", @$got_confidence) eq "0,0,64,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 14, 0));
    my $got_pose_pose_position_z = UwRosV2::PlatformObs::project_bytes($arr, $n, 1, 8, 0);
    die "pose_pose_position_z" unless defined($got_pose_pose_position_z) && join(",", @$got_pose_pose_position_z) eq "0,0,0,0,0,0,192,63";
    die "trunc" if defined(UwRosV2::PlatformObs::project_bytes($arr, $n - 1, 1, 8, 0));
}
check(\@UwRosV2::PlatformObs::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0]);
