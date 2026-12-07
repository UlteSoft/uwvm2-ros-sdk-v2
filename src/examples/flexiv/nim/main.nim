import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_pin(data, v) or v != 6: quit(1)
    if read_pin(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: bool
    if not read_state(data, v) or v != true: quit(1)
    if read_state(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x01'u8]
check(bigFrame)
