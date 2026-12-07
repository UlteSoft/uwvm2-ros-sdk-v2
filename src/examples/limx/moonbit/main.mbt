fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_estimate_height(data, len) != Some(4603804719079489536UL) { abort("estimate_height") }
  if read_bits_estimate_height(data, len - 1) != None { abort("trunc") }
  if read_bits_header_seq(data, len) != Some(524UL) { abort("header_seq") }
  if read_bits_header_seq(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
