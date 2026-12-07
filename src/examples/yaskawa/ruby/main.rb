require_relative "uwrosv2/platform/yaskawa/observation"
def check(d)
  raise 'number' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [3, 4, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'sub_code' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 0) == [254, 255, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 0).nil?
  raise 'datetime_sec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 3, 0) == [255, 255, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 3, 0).nil?
  raise 'datetime_nanosec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 0) == [232, 3, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232])
