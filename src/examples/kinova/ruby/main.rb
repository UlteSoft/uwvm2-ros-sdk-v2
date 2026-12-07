require_relative "uwrosv2/platform/kinova/observation"
def check(d)
  raise 'feedback_id_identifier' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [210, 4, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'jitter_comm' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [150, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'voltage' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 7, 0) == [0, 0, 62, 66]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 7, 0).nil?
  raise 'temperature_motor' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 8, 0) == [0, 0, 41, 66]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 8, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
