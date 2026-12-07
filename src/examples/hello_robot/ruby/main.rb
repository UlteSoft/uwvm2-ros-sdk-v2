require_relative "uwrosv2/platform/hello_robot/observation"
def check(d)
  raise 'ax' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [0, 0, 0, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'az' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [0, 0, 24, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'a0' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 3, 0) == [136, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 3, 0).nil?
  raise 'single_tap_count' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 8, 0) == [1, 2, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 8, 0).nil?
  raise 'timestamp' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 10, 0) == [120, 86, 52, 18]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 10, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
