require_relative "uwrosv2/platform/boston_dynamics/observation"
def check(d)
  raise 'x' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 3) == [0, 0, 0, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 3).nil?
  raise 'y' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 4) == [0, 0, 160, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 4).nil?
  raise 'z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 5) == [0, 0, 64, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 5).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
