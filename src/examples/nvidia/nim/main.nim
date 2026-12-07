import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint32
    if not read_left_ticks(data, v) or v != 305419896: quit(1)
    if read_left_ticks(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint32
    if not read_right_ticks(data, v) or v != 7654321: quit(1)
    if read_right_ticks(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: uint64
    if not read_encoder_timestamp(data, v) or v != 4294967301'u64: quit(1)
    if read_encoder_timestamp(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x06'u8, 0x66'u8, 0x72'u8, 0x61'u8, 0x6d'u8, 0x65'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x12'u8, 0x34'u8, 0x56'u8, 0x78'u8, 0x00'u8, 0x74'u8, 0xcb'u8, 0xb1'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x05'u8]
check(bigFrame)
