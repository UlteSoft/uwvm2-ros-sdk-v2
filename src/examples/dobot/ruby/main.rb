require_relative "uwrosv2/platform/dobot/observation"
def check(d)
  raise 'is_enable' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'is_connected' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 1])
