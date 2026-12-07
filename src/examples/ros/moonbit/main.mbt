fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len) != Some(4602678819172646912UL) { abort("x") }
  if read_bits_x(data, len - 1) != None { abort("trunc") }
  if read_bits_y(data, len) != Some(13826050856027422720UL) { abort("y") }
  if read_bits_y(data, len - 1) != None { abort("trunc") }
  if read_bits_z(data, len) != Some(4602678819172646912UL) { abort("z") }
  if read_bits_z(data, len - 1) != None { abort("trunc") }
  if read_bits_w(data, len) != Some(4602678819172646912UL) { abort("w") }
  if read_bits_w(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0]
  check(be, be.length())
}
