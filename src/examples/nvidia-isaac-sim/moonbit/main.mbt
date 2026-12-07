fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_clock_sec(data, len) != Some(5UL) { abort("clock_sec") }
  if read_bits_clock_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_clock_nanosec(data, len) != Some(62500000UL) { abort("clock_nanosec") }
  if read_bits_clock_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160]
  check(be, be.length())
}
