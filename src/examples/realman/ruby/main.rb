require_relative "uwrosv2/platform/realman/observation"
def check(d)
  raise 'joint_error' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 1) == [2, 1]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 1).nil?
  raise 'dof' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [2]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2])
