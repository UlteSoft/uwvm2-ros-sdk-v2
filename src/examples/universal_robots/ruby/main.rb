require_relative "uwrosv2/platform/universal_robots/observation"
def check(d)
  raise 'status' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 3])
