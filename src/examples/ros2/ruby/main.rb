require_relative "uwrosv2/platform/ros2/observation"
def check(d)
  raise 'sec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [254, 255, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'nanosec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [0, 163, 225, 17]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0])
