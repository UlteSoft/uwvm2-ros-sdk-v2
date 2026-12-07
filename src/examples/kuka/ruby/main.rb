require_relative "uwrosv2/platform/kuka/observation"
def check(d)
  raise 'cycle_time' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [2]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
  raise 'drives_powered' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 0) == [1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 0).nil?
  raise 'guard_stop' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 0) == [0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 0).nil?
  raise 'operation_mode' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 7, 0) == [3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 7, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0])
