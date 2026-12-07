fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_state(data, len) != Some(3UL) { abort("state") }
  if read_bits_state(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
