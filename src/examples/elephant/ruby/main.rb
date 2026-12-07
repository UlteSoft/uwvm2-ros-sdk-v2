require_relative "uwrosv2/platform/elephant/observation"
def check(d)
  raise 'status' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'pin1' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'pin2' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [2]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
