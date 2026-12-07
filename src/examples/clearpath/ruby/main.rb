require_relative "uwrosv2/platform/clearpath/observation"
def check(d)
  raise 'state' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
