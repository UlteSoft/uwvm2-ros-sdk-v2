fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_is_enable(data, len) != Some(0UL) { abort("is_enable") }
  if read_bits_is_enable(data, len - 1) != None { abort("trunc") }
  if read_bits_is_connected(data, len) != Some(1UL) { abort("is_connected") }
  if read_bits_is_connected(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 1]
  check(be, be.length())
}
