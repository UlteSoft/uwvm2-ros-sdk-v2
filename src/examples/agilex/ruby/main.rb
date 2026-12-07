require_relative "uwrosv2/platform/agilex/observation"
def check(d)
  raise 'soc' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [0, 0, 0, 0, 0, 96, 82, 64]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'battery_voltage' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [0, 0, 0, 0, 0, 32, 72, 64]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'battery_current' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 3, 0) == [0, 0, 0, 0, 0, 0, 248, 191]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 3, 0).nil?
  raise 'alarm_status_1' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 5, 0) == [2]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 5, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
