require_relative "uwrosv2/platform/unitree/observation"
def check(d)
  raise 'soc' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 3, 0) == [85]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 3, 0).nil?
  raise 'current' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 0) == [30, 251, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 0).nil?
  raise 'cycle' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 5, 0) == [42, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 5, 0).nil?
  raise 'cell_vol' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 8, 1) == [140, 15]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 8, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
