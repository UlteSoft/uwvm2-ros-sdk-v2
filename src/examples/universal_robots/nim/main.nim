import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int8
    if not read_status(data, v) or v != 3: quit(1)
    if read_status(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x03'u8]
check(bigFrame)
