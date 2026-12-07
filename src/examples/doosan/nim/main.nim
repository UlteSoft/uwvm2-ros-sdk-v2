import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int32
    if not read_level(data, v) or v != 2: quit(1)
    if read_level(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_group(data, v) or v != 3: quit(1)
    if read_group(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_index(data, v) or v != -7: quit(1)
    if read_index(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
