import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint32
    if not read_number(data, v) or v != 1027: quit(1)
    if read_number(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_sub_code(data, v) or v != -2: quit(1)
    if read_sub_code(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: int32
    if not read_datetime_sec(data, v) or v != -1: quit(1)
    if read_datetime_sec(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_datetime_nanosec(data, v) or v != 1000: quit(1)
    if read_datetime_nanosec(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x04'u8, 0x03'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x66'u8, 0x72'u8, 0x61'u8, 0x6d'u8, 0x65'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0xff'u8, 0xff'u8, 0xff'u8, 0xfe'u8, 0xff'u8, 0xff'u8, 0xff'u8, 0xff'u8, 0x00'u8, 0x00'u8, 0x03'u8, 0xe8'u8]
check(bigFrame)
