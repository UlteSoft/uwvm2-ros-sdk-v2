fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_temps(data, len, 1) != Some(41UL) { abort("temps") }
  if read_bits_temps(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
