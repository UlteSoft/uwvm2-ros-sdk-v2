import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: bool
    if not read_is_enable(data, v) or v != false: quit(1)
    if read_is_enable(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: bool
    if not read_is_connected(data, v) or v != true: quit(1)
    if read_is_connected(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8]
check(bigFrame)
