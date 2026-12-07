require_relative "uwrosv2/platform/trossen/observation"
def check(d)
  raise 'temps' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 1) == [41, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
