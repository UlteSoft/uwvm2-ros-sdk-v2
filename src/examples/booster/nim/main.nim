import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_rpy(data, 1, v) or v != 0.25'f32: quit(1)
    if read_rpy(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float32
    if not read_gyro(data, 1, v) or v != -1.5'f32: quit(1)
    if read_gyro(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float32
    if not read_acc(data, 1, v) or v != 9.75'f32: quit(1)
    if read_acc(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3e'u8, 0x80'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xc0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x41'u8, 0x1c'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
check(bigFrame)
