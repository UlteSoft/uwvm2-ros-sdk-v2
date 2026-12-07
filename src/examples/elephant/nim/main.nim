import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: bool
    if not read_status(data, v) or v != true: quit(1)
    if read_status(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int8
    if not read_pin1(data, v) or v != -1: quit(1)
    if read_pin1(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int8
    if not read_pin2(data, v) or v != 2: quit(1)
    if read_pin2(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
