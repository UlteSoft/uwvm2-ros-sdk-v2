fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_force_x(data, len) != Some(3223322624UL) { abort("force_x") }
  if read_bits_force_x(data, len - 1) != None { abort("trunc") }
  if read_bits_force_z(data, len) != Some(1090781184UL) { abort("force_z") }
  if read_bits_force_z(data, len - 1) != None { abort("trunc") }
  if read_bits_moment_z(data, len) != Some(3187671040UL) { abort("moment_z") }
  if read_bits_moment_z(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_type(data, len) != Some(2UL) { abort("fs_type") }
  if read_bits_fs_type(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2]
  check(be, be.length())
}
