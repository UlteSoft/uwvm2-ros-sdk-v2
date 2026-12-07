fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_status(data, len) != Some(3UL) { abort("status") }
  if read_bits_status(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 3]
  check(be, be.length())
}
