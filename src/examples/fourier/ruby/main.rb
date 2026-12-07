require_relative "uwrosv2/platform/fourier/observation"
def check(d)
  raise 'timestamp' unless UwRosV2PlatformObs.project_bytes(d, d.length, 2, 0, 0) == [6, 0, 0, 0, 1, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 2, 0, 0).nil?
  raise 'q' unless UwRosV2PlatformObs.project_bytes(d, d.length, 2, 2, 1) == [0, 0, 0, 0, 0, 0, 192, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 2, 2, 1).nil?
  raise 'q_dot' unless UwRosV2PlatformObs.project_bytes(d, d.length, 2, 3, 1) == [0, 0, 0, 0, 0, 0, 224, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 2, 3, 1).nil?
  raise 'lf_touch' unless UwRosV2PlatformObs.project_bytes(d, d.length, 2, 7, 0) == [0, 0, 0, 0, 0, 0, 208, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 2, 7, 0).nil?
  raise 'rf_touch' unless UwRosV2PlatformObs.project_bytes(d, d.length, 2, 8, 0) == [0, 0, 0, 0, 0, 0, 232, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 2, 8, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
