import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint32
    if not read_voltage(data, v) or v != 48750: quit(1)
    if read_voltage(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_current(data, v) or v != -2100: quit(1)
    if read_current(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint8
    if not read_percentage(data, v) or v != 65: quit(1)
    if read_percentage(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int16
    if not read_temperatures(data, 1, v) or v != -3: quit(1)
    if read_temperatures(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
