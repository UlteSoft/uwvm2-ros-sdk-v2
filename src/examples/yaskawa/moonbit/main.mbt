fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_number(data, len) != Some(1027UL) { abort("number") }
  if read_bits_number(data, len - 1) != None { abort("trunc") }
  if read_bits_sub_code(data, len) != Some(4294967294UL) { abort("sub_code") }
  if read_bits_sub_code(data, len - 1) != None { abort("trunc") }
  if read_bits_datetime_sec(data, len) != Some(4294967295UL) { abort("datetime_sec") }
  if read_bits_datetime_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_datetime_nanosec(data, len) != Some(1000UL) { abort("datetime_nanosec") }
  if read_bits_datetime_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232]
  check(be, be.length())
}
