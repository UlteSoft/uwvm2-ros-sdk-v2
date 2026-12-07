import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint32
    if not read_feedback_id_identifier(data, v) or v != 1234: quit(1)
    if read_feedback_id_identifier(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_jitter_comm(data, v) or v != 150: quit(1)
    if read_jitter_comm(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_voltage(data, v) or v != 47.5'f32: quit(1)
    if read_voltage(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_temperature_motor(data, v) or v != 42.25'f32: quit(1)
    if read_temperature_motor(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
