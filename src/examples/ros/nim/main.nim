import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float64
    if not read_x(data, v) or v != 0.5: quit(1)
    if read_x(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_y(data, v) or v != -0.5: quit(1)
    if read_y(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_z(data, v) or v != 0.5: quit(1)
    if read_z(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_w(data, v) or v != 0.5: quit(1)
    if read_w(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
check(bigFrame)
check(sampleFrame.toOpenArray(4, sampleFrame.len - 1))
