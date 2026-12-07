require_relative "uwrosv2/platform/limx/observation"
def check(d)
  raise 'estimate_height' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 4, 0) == [0, 0, 0, 0, 0, 0, 228, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 4, 0).nil?
  raise 'header_seq' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [12, 2, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
