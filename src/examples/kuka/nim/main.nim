import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint8
    if not read_cycle_time(data, v) or v != 2: quit(1)
    if read_cycle_time(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: bool
    if not read_drives_powered(data, v) or v != true: quit(1)
    if read_drives_powered(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: bool
    if not read_guard_stop(data, v) or v != false: quit(1)
    if read_guard_stop(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint8
    if not read_operation_mode(data, v) or v != 3: quit(1)
    if read_operation_mode(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x03'u8, 0x00'u8]
check(bigFrame)
