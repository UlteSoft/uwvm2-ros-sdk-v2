import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_bumper(data, v) or v != 3: quit(1)
    if read_bumper(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_left_encoder(data, v) or v != -105: quit(1)
    if read_left_encoder(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_right_encoder(data, v) or v != 300: quit(1)
    if read_right_encoder(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_battery(data, v) or v != 12.25'f32: quit(1)
    if read_battery(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
