require_relative "uwrosv2/platform/franka/observation"
def check(d)
  raise 'position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 1) == [0, 0, 0, 0, 0, 0, 240, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 1).nil?
  raise 'desired_position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 1) == [0, 0, 0, 0, 0, 0, 240, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 1).nil?
  raise 'commanded_position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 1) == [0, 0, 0, 0, 0, 0, 240, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 1).nil?
  raise 'commanded_velocity' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 3, 1) == [0, 0, 0, 0, 0, 0, 176, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 3, 1).nil?
  raise 'commanded_acceleration' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 1) == [0, 0, 0, 0, 0, 0, 208, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0])
