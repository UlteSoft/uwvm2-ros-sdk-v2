fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_status(data, len) != Some(1UL) { abort("status") }
  if read_bits_status(data, len - 1) != None { abort("trunc") }
  if read_bits_pin1(data, len) != Some(255UL) { abort("pin1") }
  if read_bits_pin1(data, len - 1) != None { abort("trunc") }
  if read_bits_pin2(data, len) != Some(2UL) { abort("pin2") }
  if read_bits_pin2(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
