require_relative "uwrosv2/platform/nvidia-groot/observation"
def check(d)
  raise 'eef_9d' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 1) == [0, 0, 0, 62]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 1).nil?
  raise 'gripper_position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [0, 0, 64, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'joint_position' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 1) == [0, 0, 128, 190]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
