fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_level(data, len) != Some(2UL) { abort("level") }
  if read_bits_level(data, len - 1) != None { abort("trunc") }
  if read_bits_group(data, len) != Some(3UL) { abort("group") }
  if read_bits_group(data, len - 1) != None { abort("trunc") }
  if read_bits_index(data, len) != Some(4294967289UL) { abort("index") }
  if read_bits_index(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
