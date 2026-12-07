require_relative "uwrosv2/platform/nvidia-isaac-ros/observation"
def check(d)
  raise 'rank' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [2]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'dims' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 1) == [128, 2, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 1).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128])
