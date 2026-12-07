import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_x(data, 1, v) or v != -0.5'f32: quit(1)
    if read_x(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float32
    if not read_y(data, 1, v) or v != 1.25'f32: quit(1)
    if read_y(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float32
    if not read_z(data, 1, v) or v != 0.75'f32: quit(1)
    if read_z(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
