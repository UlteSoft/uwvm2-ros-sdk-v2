import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: uint16
    if not read_joint_error(data, 1, v) or v != 258: quit(1)
    if read_joint_error(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: uint8
    if not read_dof(data, v) or v != 2: quit(1)
    if read_dof(data.toOpenArray(0, data.len - 2), v): quit(1)
check(sampleFrame)
const bigFrame = [0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x02'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x02'u8, 0x02'u8]
check(bigFrame)
