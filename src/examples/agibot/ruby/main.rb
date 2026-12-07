require_relative "uwrosv2/platform/agibot/observation"
def check(d)
  raise 'position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [0, 0, 0, 0, 0, 0, 224, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
  raise 'velocity' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 0) == [0, 0, 0, 0, 0, 0, 208, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 0).nil?
  raise 'effort' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 3, 0) == [0, 0, 0, 0, 0, 0, 252, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 3, 0).nil?
  raise 'error_code' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 0) == [1, 1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1])
