require_relative "uwrosv2/platform/ubtech/observation"
def check(d)
  raise 'confidence' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 14, 0) == [0, 0, 64, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 14, 0).nil?
  raise 'pose_pose_position_z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 8, 0) == [0, 0, 0, 0, 0, 0, 192, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 8, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0])
