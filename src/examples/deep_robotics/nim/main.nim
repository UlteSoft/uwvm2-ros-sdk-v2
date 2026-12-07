import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_roll(data, v) or v != 0.25'f32: quit(1)
    if read_roll(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_yaw(data, v) or v != -0.75'f32: quit(1)
    if read_yaw(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_omega_z(data, v) or v != 1.5'f32: quit(1)
    if read_omega_z(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_acc_z(data, v) or v != 9.5'f32: quit(1)
    if read_acc_z(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3e'u8, 0x80'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0x40'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xc0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x41'u8, 0x18'u8, 0x00'u8, 0x00'u8]
check(bigFrame)
