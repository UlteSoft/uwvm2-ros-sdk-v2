import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_state(data, v) or v != 3: quit(1)
    if read_state(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
