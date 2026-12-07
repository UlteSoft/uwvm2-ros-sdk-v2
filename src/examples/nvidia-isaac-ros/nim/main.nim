import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_rank(data, v) or v != 2: quit(1)
    if read_rank(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_dims(data, 1, v) or v != 640: quit(1)
    if read_dims(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x80'u8]
check(bigFrame)
