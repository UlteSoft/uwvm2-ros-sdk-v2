fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_data_sec(data, len) != Some(301UL) { abort("data_sec") }
  if read_bits_data_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_data_nsec(data, len) != Some(750000000UL) { abort("data_nsec") }
  if read_bits_data_nsec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
