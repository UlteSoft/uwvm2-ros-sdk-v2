require_relative "uwrosv2/platform/leju/observation"
def check(d)
  raise 'voltage' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [110, 190, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'current' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [204, 247, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'percentage' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 5, 0) == [65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 5, 0).nil?
  raise 'temperatures' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 8, 1) == [253, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 8, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
