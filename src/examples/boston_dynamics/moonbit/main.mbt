fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len, 1) != Some(3204448256UL) { abort("x") }
  if read_bits_x(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_y(data, len, 1) != Some(1067450368UL) { abort("y") }
  if read_bits_y(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_z(data, len, 1) != Some(1061158912UL) { abort("z") }
  if read_bits_z(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
