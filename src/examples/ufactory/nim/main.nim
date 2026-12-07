import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int32
    if not read_digital_1(data, v) or v != 1: quit(1)
    if read_digital_1(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_digital_2(data, v) or v != 0: quit(1)
    if read_digital_2(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_analog_1(data, v) or v != 1.25'f32: quit(1)
    if read_analog_1(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_analog_2(data, v) or v != 3.5'f32: quit(1)
    if read_analog_2(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
