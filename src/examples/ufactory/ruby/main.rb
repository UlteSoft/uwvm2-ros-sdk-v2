require_relative "uwrosv2/platform/ufactory/observation"
def check(d)
  raise 'digital_1' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [1, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'digital_2' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [0, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
  raise 'analog_1' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [0, 0, 160, 63]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'analog_2' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 3, 0) == [0, 0, 96, 64]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 3, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
