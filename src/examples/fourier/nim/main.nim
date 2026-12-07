import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int64
    if not read_timestamp(data, v) or v != 4294967302'i64: quit(1)
    if read_timestamp(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_q(data, 1, v) or v != -0.125: quit(1)
    if read_q(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_q_dot(data, 1, v) or v != 0.5: quit(1)
    if read_q_dot(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_lf_touch(data, v) or v != 0.25: quit(1)
    if read_lf_touch(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_rf_touch(data, v) or v != 0.75: quit(1)
    if read_rf_touch(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
