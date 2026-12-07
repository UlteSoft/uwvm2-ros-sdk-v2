import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float64
    if not read_soc(data, v) or v != 73.5: quit(1)
    if read_soc(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_battery_voltage(data, v) or v != 48.25: quit(1)
    if read_battery_voltage(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_battery_current(data, v) or v != -1.5: quit(1)
    if read_battery_current(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint8
    if not read_alarm_status_1(data, v) or v != 2: quit(1)
    if read_alarm_status_1(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
