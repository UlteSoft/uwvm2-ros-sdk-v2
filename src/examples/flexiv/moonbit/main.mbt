fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_pin(data, len) != Some(6UL) { abort("pin") }
  if read_bits_pin(data, len - 1) != None { abort("trunc") }
  if read_bits_state(data, len) != Some(1UL) { abort("state") }
  if read_bits_state(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 6, 1]
  check(be, be.length())
}
