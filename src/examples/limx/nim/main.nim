import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float64
    if not read_estimate_height(data, v) or v != 0.625: quit(1)
    if read_estimate_height(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_header_seq(data, v) or v != 524: quit(1)
    if read_header_seq(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
