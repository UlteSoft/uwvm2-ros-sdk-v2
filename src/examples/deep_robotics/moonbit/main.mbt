fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_roll(data, len) != Some(1048576000UL) { abort("roll") }
  if read_bits_roll(data, len - 1) != None { abort("trunc") }
  if read_bits_yaw(data, len) != Some(3208642560UL) { abort("yaw") }
  if read_bits_yaw(data, len - 1) != None { abort("trunc") }
  if read_bits_omega_z(data, len) != Some(1069547520UL) { abort("omega_z") }
  if read_bits_omega_z(data, len - 1) != None { abort("trunc") }
  if read_bits_acc_z(data, len) != Some(1092091904UL) { abort("acc_z") }
  if read_bits_acc_z(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]
  check(be, be.length())
}
