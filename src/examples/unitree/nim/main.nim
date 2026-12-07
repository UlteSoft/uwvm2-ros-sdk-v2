import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_soc(data, v) or v != 85: quit(1)
    if read_soc(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_current(data, v) or v != -1250: quit(1)
    if read_current(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint16
    if not read_cycle(data, v) or v != 42: quit(1)
    if read_cycle(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint16
    if not read_cell_vol(data, 1, v) or v != 3980: quit(1)
    if read_cell_vol(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x55'u8, 0xff'u8, 0xff'u8, 0xfb'u8, 0x1e'u8, 0x00'u8, 0x2a'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x0f'u8, 0x8c'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8]
check(bigFrame)
