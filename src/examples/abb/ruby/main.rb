require_relative "uwrosv2/platform/abb/observation"
def check(d)
  raise 'x' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [0, 0, 72, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'y' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [0, 0, 48, 192]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [0, 0, 0, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
