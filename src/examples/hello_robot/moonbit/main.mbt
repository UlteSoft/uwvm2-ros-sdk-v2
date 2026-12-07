fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_ax(data, len) != Some(1056964608UL) { abort("ax") }
  if read_bits_ax(data, len - 1) != None { abort("trunc") }
  if read_bits_az(data, len) != Some(1092091904UL) { abort("az") }
  if read_bits_az(data, len - 1) != None { abort("trunc") }
  if read_bits_a0(data, len) != Some(65416UL) { abort("a0") }
  if read_bits_a0(data, len - 1) != None { abort("trunc") }
  if read_bits_single_tap_count(data, len) != Some(513UL) { abort("single_tap_count") }
  if read_bits_single_tap_count(data, len - 1) != None { abort("trunc") }
  if read_bits_timestamp(data, len) != Some(305419896UL) { abort("timestamp") }
  if read_bits_timestamp(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
