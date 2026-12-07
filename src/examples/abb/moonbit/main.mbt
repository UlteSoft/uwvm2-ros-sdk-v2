fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len) != Some(1095237632UL) { abort("x") }
  if read_bits_x(data, len - 1) != None { abort("trunc") }
  if read_bits_y(data, len) != Some(3224371200UL) { abort("y") }
  if read_bits_y(data, len - 1) != None { abort("trunc") }
  if read_bits_z(data, len) != Some(1056964608UL) { abort("z") }
  if read_bits_z(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
