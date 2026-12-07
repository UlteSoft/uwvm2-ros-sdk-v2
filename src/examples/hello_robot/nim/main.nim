import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_ax(data, v) or v != 0.5'f32: quit(1)
    if read_ax(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_az(data, v) or v != 9.5'f32: quit(1)
    if read_az(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int16
    if not read_a0(data, v) or v != -120: quit(1)
    if read_a0(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_single_tap_count(data, v) or v != 513: quit(1)
    if read_single_tap_count(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_timestamp(data, v) or v != 305419896: quit(1)
    if read_timestamp(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
