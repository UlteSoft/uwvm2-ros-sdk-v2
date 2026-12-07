fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_digital_1(data, len) != Some(1UL) { abort("digital_1") }
  if read_bits_digital_1(data, len - 1) != None { abort("trunc") }
  if read_bits_digital_2(data, len) != Some(0UL) { abort("digital_2") }
  if read_bits_digital_2(data, len - 1) != None { abort("trunc") }
  if read_bits_analog_1(data, len) != Some(1067450368UL) { abort("analog_1") }
  if read_bits_analog_1(data, len - 1) != None { abort("trunc") }
  if read_bits_analog_2(data, len) != Some(1080033280UL) { abort("analog_2") }
  if read_bits_analog_2(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
