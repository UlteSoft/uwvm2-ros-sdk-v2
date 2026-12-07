require_relative "uwrosv2/platform/robotis/observation"
def check(d)
  raise 'bumper' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 4, 0) == [3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 4, 0).nil?
  raise 'left_encoder' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 11, 0) == [151, 255, 255, 255]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 11, 0).nil?
  raise 'right_encoder' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 12, 0) == [44, 1, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 12, 0).nil?
  raise 'battery' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 13, 0) == [0, 0, 68, 65]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 13, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
