import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: int32
    if not read_sec(data, v) or v != -2: quit(1)
    if read_sec(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_nanosec(data, v) or v != 300000000: quit(1)
    if read_nanosec(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xff'u8, 0xff'u8, 0xff'u8, 0xfe'u8, 0x11'u8, 0xe1'u8, 0xa3'u8, 0x00'u8]
check(bigFrame)
