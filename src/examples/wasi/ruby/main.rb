require_relative "uwrosv2/platform/wasi/observation"
def check(d)
  raise 'fs_filetype' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 0, 0) == [4]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 0, 0).nil?
  raise 'fs_flags' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 2, 0) == [1, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 2, 0).nil?
  raise 'fs_rights_base' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 4, 0) == [66, 0, 0, 0, 0, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 4, 0).nil?
  raise 'fs_rights_inheriting' unless UwRosV2PlatformObs.project_bytes(d, d.length, 0, 5, 0) == [1, 0, 0, 0, 1, 0, 0, 0]
  raise 'trunc' unless UwRosV2PlatformObs.project_bytes(d, d.length - 1, 0, 5, 0).nil?
end
check(UwRosV2PlatformObs::SAMPLE)
