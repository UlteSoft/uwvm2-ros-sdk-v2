import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float64
    if not read_position(data, v) or v != 0.5: quit(1)
    if read_position(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_velocity(data, v) or v != -0.25: quit(1)
    if read_velocity(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float64
    if not read_effort(data, v) or v != 1.75: quit(1)
    if read_effort(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint16
    if not read_error_code(data, v) or v != 257: quit(1)
    if read_error_code(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x66'u8, 0x72'u8, 0x61'u8, 0x6d'u8, 0x65'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xe0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xbf'u8, 0xd0'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x3f'u8, 0xfc'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x01'u8]
check(bigFrame)
