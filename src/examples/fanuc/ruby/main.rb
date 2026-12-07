require_relative "uwrosv2/platform/fanuc/observation"
def check(d)
  raise 'force_x' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [0, 0, 32, 192]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'force_z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 2, 0) == [0, 0, 4, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 2, 0).nil?
  raise 'moment_z' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 5, 0) == [0, 0, 0, 190]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 5, 0).nil?
  raise 'fs_type' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 6, 0) == [2, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 6, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2])
