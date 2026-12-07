import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float64
    if not read_position(data, 1, v) or v != -1.0: quit(1)
    if read_position(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_desired_position(data, 1, v) or v != 1.0: quit(1)
    if read_desired_position(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_commanded_position(data, 1, v) or v != -1.0: quit(1)
    if read_commanded_position(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_commanded_velocity(data, 1, v) or v != -0.0625: quit(1)
    if read_commanded_velocity(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float64
    if not read_commanded_acceleration(data, 1, v) or v != -0.25: quit(1)
    if read_commanded_acceleration(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xf2'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xf0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xe8'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xf0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xd0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xf0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xa0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xb0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xc0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xd0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
check(bigFrame)
