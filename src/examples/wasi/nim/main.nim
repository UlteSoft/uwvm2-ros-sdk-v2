import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_fs_filetype(data, v) or v != 4: quit(1)
    if read_fs_filetype(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint16
    if not read_fs_flags(data, v) or v != 1: quit(1)
    if read_fs_flags(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint64
    if not read_fs_rights_base(data, v) or v != 66'u64: quit(1)
    if read_fs_rights_base(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint64
    if not read_fs_rights_inheriting(data, v) or v != 4294967297'u64: quit(1)
    if read_fs_rights_inheriting(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
