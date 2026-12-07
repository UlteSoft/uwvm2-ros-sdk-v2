fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_sec(data, len) != Some(4294967294UL) { abort("sec") }
  if read_bits_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_nanosec(data, len) != Some(300000000UL) { abort("nanosec") }
  if read_bits_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0]
  check(be, be.length())
}
