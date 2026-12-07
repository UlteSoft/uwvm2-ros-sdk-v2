require_relative "uwrosv2/platform/flexiv/observation"
def check(d)
  raise 'pin' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [6]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'state' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 6, 1])
