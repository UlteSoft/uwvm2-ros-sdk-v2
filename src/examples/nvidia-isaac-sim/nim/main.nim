import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int32
    if not read_clock_sec(data, v) or v != 5: quit(1)
    if read_clock_sec(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_clock_nanosec(data, v) or v != 62500000: quit(1)
    if read_clock_nanosec(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x05'u8, 0x03'u8, 0xb9'u8, 0xac'u8, 0xa0'u8]
check(bigFrame)
