require_relative "uwrosv2/platform/nvidia/observation"
def check(d)
  raise 'left_ticks' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 3, 0) == [120, 86, 52, 18]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 3, 0).nil?
  raise 'right_ticks' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 4, 0) == [177, 203, 116, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 4, 0).nil?
  raise 'encoder_timestamp' unless UwRosV2PlatformObs.project_bytes(d, d.length, 1, 5, 0) == [5, 0, 0, 0, 1, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 1, 5, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5])
