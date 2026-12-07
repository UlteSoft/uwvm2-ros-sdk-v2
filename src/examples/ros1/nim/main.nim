import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint32
    if not read_data_sec(data, v) or v != 301: quit(1)
    if read_data_sec(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_data_nsec(data, v) or v != 750000000: quit(1)
    if read_data_nsec(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
