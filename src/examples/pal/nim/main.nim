import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int8
    if not read_charge_state(data, v) or v != 3: quit(1)
    if read_charge_state(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_battery_percentage(data, v) or v != 67.5'f32: quit(1)
    if read_battery_percentage(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
