fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_voltage(data, len) != Some(48750UL) { abort("voltage") }
  if read_bits_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_current(data, len) != Some(4294965196UL) { abort("current") }
  if read_bits_current(data, len - 1) != None { abort("trunc") }
  if read_bits_percentage(data, len) != Some(65UL) { abort("percentage") }
  if read_bits_percentage(data, len - 1) != None { abort("trunc") }
  if read_bits_temperatures(data, len, 1) != Some(65533UL) { abort("temperatures") }
  if read_bits_temperatures(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
