fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_eef_9d(data, len, 1) != Some(1040187392UL) { abort("eef_9d") }
  if read_bits_eef_9d(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_gripper_position(data, len) != Some(1061158912UL) { abort("gripper_position") }
  if read_bits_gripper_position(data, len - 1) != None { abort("trunc") }
  if read_bits_joint_position(data, len, 1) != Some(3196059648UL) { abort("joint_position") }
  if read_bits_joint_position(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
