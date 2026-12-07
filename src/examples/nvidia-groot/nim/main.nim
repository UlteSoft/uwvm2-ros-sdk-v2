import wros_platform_obs
proc check(data: openArray[byte]) =
  block:
    var v: float32
    if not read_eef_9d(data, 1, v) or v != 0.125'f32: quit(1)
    if read_eef_9d(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
  block:
    var v: float32
    if not read_gripper_position(data, v) or v != 0.75'f32: quit(1)
    if read_gripper_position(data.toOpenArray(0, data.len - 2), v): quit(1)
  block:
    var v: float32
    if not read_joint_position(data, 1, v) or v != -0.25'f32: quit(1)
    if read_joint_position(data.toOpenArray(0, data.len - 2), 1, v): quit(1)
check(sampleFrame)
