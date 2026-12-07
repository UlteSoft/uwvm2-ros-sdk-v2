require_relative "uwrosv2/platform/doosan/observation"
def check(d)
  raise 'level' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [2, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'group' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [3, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'index' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [249, 255, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
