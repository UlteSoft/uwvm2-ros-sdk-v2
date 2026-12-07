require_relative "uwrosv2/platform/pal/observation"
def check(d)
  raise 'charge_state' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [3]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'battery_percentage' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 1, 0) == [0, 0, 135, 66]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 1, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
