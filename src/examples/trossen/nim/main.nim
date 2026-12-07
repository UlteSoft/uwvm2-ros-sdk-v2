import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int32
    if not read_temps(data, 1, v) or v != 41: quit(1)
    if read_temps(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
