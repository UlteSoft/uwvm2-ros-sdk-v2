fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_rpy(data, len, 1) != Some(1048576000UL) { abort("rpy") }
  if read_bits_rpy(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_gyro(data, len, 1) != Some(3217031168UL) { abort("gyro") }
  if read_bits_gyro(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_acc(data, len, 1) != Some(1092354048UL) { abort("acc") }
  if read_bits_acc(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]
  check(be, be.length())
}
