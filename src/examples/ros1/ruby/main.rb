require_relative "uwrosv2/platform/ros1/observation"
def check(d)
  raise 'data_sec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [45, 1, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'data_nsec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [128, 23, 180, 44]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
