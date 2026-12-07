require_relative "uwrosv2/platform/nvidia-isaac-sim/observation"
def check(d)
  raise 'clock_sec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 0, 0) == [5, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 0, 0).nil?
  raise 'clock_nanosec' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 1, 0) == [160, 172, 185, 3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160])
