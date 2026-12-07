import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_force_x(data, v) or v != -2.5'f32: quit(1)
    if read_force_x(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_force_z(data, v) or v != 8.25'f32: quit(1)
    if read_force_z(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_moment_z(data, v) or v != -0.125'f32: quit(1)
    if read_moment_z(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_fs_type(data, v) or v != 2: quit(1)
    if read_fs_type(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xc0'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x41'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbe'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8]
check(bigFrame)
