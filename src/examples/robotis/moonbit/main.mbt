fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_bumper(data, len) != Some(3UL) { abort("bumper") }
  if read_bits_bumper(data, len - 1) != None { abort("trunc") }
  if read_bits_left_encoder(data, len) != Some(4294967191UL) { abort("left_encoder") }
  if read_bits_left_encoder(data, len - 1) != None { abort("trunc") }
  if read_bits_right_encoder(data, len) != Some(300UL) { abort("right_encoder") }
  if read_bits_right_encoder(data, len - 1) != None { abort("trunc") }
  if read_bits_battery(data, len) != Some(1094975488UL) { abort("battery") }
  if read_bits_battery(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
