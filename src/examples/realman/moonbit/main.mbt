fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_joint_error(data, len, 1) != Some(258UL) { abort("joint_error") }
  if read_bits_joint_error(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_dof(data, len) != Some(2UL) { abort("dof") }
  if read_bits_dof(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2]
  check(be, be.length())
}
