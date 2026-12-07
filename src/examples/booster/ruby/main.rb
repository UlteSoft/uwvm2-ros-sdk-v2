require_relative "uwrosv2/platform/booster/observation"
def check(d)
  raise 'rpy' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 1) == [0, 0, 128, 62]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 1).nil?
  raise 'gyro' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 1) == [0, 0, 192, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 1).nil?
  raise 'acc' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 1) == [0, 0, 28, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0])
