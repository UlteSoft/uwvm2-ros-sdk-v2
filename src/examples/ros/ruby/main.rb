require_relative "uwrosv2/platform/ros/observation"
def check(d)
  raise 'x' unless UwRosV2PlatformObs.project_bytes(d, d.length, 3, 0, 0) == [0, 0, 0, 0, 0, 0, 224, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 3, 0, 0).nil?
  raise 'y' unless UwRosV2PlatformObs.project_bytes(d, d.length, 3, 1, 0) == [0, 0, 0, 0, 0, 0, 224, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 3, 1, 0).nil?
  raise 'z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 3, 2, 0) == [0, 0, 0, 0, 0, 0, 224, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 3, 2, 0).nil?
  raise 'w' unless UwRosV2PlatformObs.project_bytes(d, d.length, 3, 3, 0) == [0, 0, 0, 0, 0, 0, 224, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 3, 3, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0])
