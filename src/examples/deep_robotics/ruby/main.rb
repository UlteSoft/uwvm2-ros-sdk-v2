require_relative "uwrosv2/platform/deep_robotics/observation"
def check(d)
  raise 'roll' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [0, 0, 128, 62]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'yaw' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 0) == [0, 0, 64, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 0).nil?
  raise 'omega_z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 5, 0) == [0, 0, 192, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 5, 0).nil?
  raise 'acc_z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 8, 0) == [0, 0, 24, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 8, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0])
